#include <assert.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <windows.h>

#include "../common/protocol.h"
#include "../common/sensor_math.h"
#include "../host/db_worker.h"

static int g_pass = 0;

#define CHECK(cond, msg) do { \
    if (!(cond)) { \
        fprintf(stderr, "[FAIL] %s (line %d)\n", msg, __LINE__); \
        exit(1); \
    } \
    g_pass++; \
} while (0)

static void test_protocol(void) {
    /* 1. Standard CRC16 CCITT-FALSE test vector: "123456789" -> 0x29B1 */
    const uint8_t vec[] = "123456789";
    CHECK(da_crc16(vec, 9) == 0x29B1u, "CRC16 CCITT-FALSE standard vector");

    /* 2. Config pack/unpack + bounds enforcement (min 500 ms) */
    da_config cfg = {1000, 500, 1, 1}, out_cfg = {0};
    uint8_t cbuf[DA_CONFIG_SIZE];
    CHECK(da_config_valid(&cfg), "Valid config accepted");
    da_config_pack(&cfg, cbuf);
    CHECK(da_config_unpack(&out_cfg, cbuf, sizeof(cbuf)), "Config unpack succeeds");
    CHECK(out_cfg.sample_ms == 1000 && out_cfg.adv_ms == 500 && out_cfg.filter == 1 && out_cfg.display == 1,
          "Config round-trip exact");

    da_config bad = {200, 500, 0, 1};
    CHECK(!da_config_valid(&bad), "<500ms sample interval rejected");

    /* 3. COBS frame encode/decode round-trip for AHT20 + GY-BME/BMP280 sample */
    uint8_t payload[DA_SAMPLE_SIZE];
    da_sample s = {
        .device_id = 0x1122334455667788ULL,
        .session = 42u,
        .sequence = 7u,
        .uptime_ms = 123456u,
        .aht_temp = 2543,
        .aht_rh = 6120u,
        .bme_temp = 2508,
        .bme_press_pa = 100653u,
        .bme_rh = 5430u,
        .aht_status = DA_SENSOR_OK,
        .bme_status = DA_SENSOR_OK,
        .bme_chip_id = DA_CHIP_ID_BME280,
        .flags = 1u
    };
    da_sample_pack(&s, payload);

    uint8_t frame[DA_MAX_FRAME];
    size_t flen = da_encode(DA_SAMPLE, 7u, payload, sizeof(payload), frame, sizeof(frame));
    CHECK(flen > 0 && frame[flen - 1] == 0u, "COBS encode produces 0-delimited frame");
    for (size_t i = 0; i + 1 < flen; ++i) {
        CHECK(frame[i] != 0u, "No internal 0x00 byte inside COBS frame");
    }

    da_parser p = {0};
    da_message m = {0};
    bool got = false;
    for (size_t i = 0; i < flen; ++i) got = da_parser_push(&p, frame[i], &m);
    CHECK(got && m.type == DA_SAMPLE && m.sequence == 7u && m.length == DA_SAMPLE_SIZE,
          "Parser decodes valid COBS sample frame");

    da_sample s_out = {0};
    CHECK(da_sample_unpack(&s_out, m.payload, m.length), "Sample unpack succeeds");
    CHECK(s_out.device_id == s.device_id && s_out.aht_temp == 2543 && s_out.aht_rh == 6120u &&
          s_out.bme_temp == 2508 && s_out.bme_press_pa == 100653u && s_out.bme_rh == 5430u &&
          s_out.aht_status == DA_SENSOR_OK && s_out.bme_status == DA_SENSOR_OK &&
          s_out.bme_chip_id == DA_CHIP_ID_BME280,
          "AHT20 + BME280 sample round-trip exact");

    /* 4. Corrupted byte rejection + clean recovery on next frame */
    uint8_t corrupt[DA_MAX_FRAME];
    memcpy(corrupt, frame, flen);
    corrupt[flen / 2] ^= 0x01u;
    got = false;
    for (size_t i = 0; i < flen; ++i) got = da_parser_push(&p, corrupt[i], &m);
    CHECK(!got, "Corrupted CRC frame rejected");

    got = false;
    for (size_t i = 0; i < flen; ++i) got = da_parser_push(&p, frame[i], &m);
    CHECK(got && m.type == DA_SAMPLE, "Parser recovers cleanly after bad frame");
}

static void test_sensor_math(void) {
    /* 1. AHT20 7-byte frame decode */
    uint8_t aht_raw[7] = {0x18, 0x80, 0x00, 0x06, 0x00, 0x00, 0x00};
    aht_raw[6] = da_crc8_aht20(aht_raw, 6);
    int16_t t = 0;
    uint16_t rh = 0;
    uint32_t press_pa = 0;
    CHECK(da_aht20_decode(aht_raw, &t, &rh), "AHT20 decode succeeds");
    CHECK(t == 2500 && rh == 5000u, "AHT20 25.00 C / 50.00 %RH exact");
    aht_raw[6] ^= 1u;
    CHECK(!da_aht20_decode(aht_raw, &t, &rh), "AHT20 bad CRC rejected");

    /* 2. Bosch BME280/BMP280 compensation reference vector */
    da_bme280_calib cal = {
        .dig_t1 = 27504u, .dig_t2 = 26435, .dig_t3 = -1000,
        .dig_p1 = 36477u, .dig_p2 = -10685, .dig_p3 = 3024,
        .dig_p4 = 2855,   .dig_p5 = 140,    .dig_p6 = -7,
        .dig_p7 = 15500,  .dig_p8 = -14600, .dig_p9 = 6000,
        .dig_h1 = 75u,    .dig_h2 = 370,    .dig_h3 = 0u,
        .dig_h4 = 313,    .dig_h5 = 50,     .dig_h6 = 30
    };
    CHECK(da_bme280_compensate(&cal, 519888, 415148, 28000, true, &t, &press_pa, &rh),
          "BME280 compensation succeeds");
    CHECK(t == 2508 && press_pa == 100653u && rh > 0u && rh <= 10000u,
          "BME280 reference 25.08 C / 100653 Pa exact");
    CHECK(da_bme280_compensate(&cal, 519888, 415148, 0, false, &t, &press_pa, &rh) && rh == 0u,
          "BMP280 compensation sets RH=0");
    CHECK(strcmp(da_bme280_chip_name(DA_CHIP_ID_BME280), "BME280") == 0, "0x60 -> BME280");
    CHECK(strcmp(da_bme280_chip_name(DA_CHIP_ID_BMP280), "BMP280") == 0, "0x58 -> BMP280");
}

static void test_db_worker(void) {
    const wchar_t *db_path = L"build\\test_samples.db";
    DeleteFileW(db_path);
    DeleteFileW(L"build\\test_samples.db-wal");
    DeleteFileW(L"build\\test_samples.db-shm");

    da_db *db = da_db_open(db_path);
    CHECK(db != NULL, "da_db_open opens local winsqlite3.dll database");

    da_sample s1 = {
        .device_id = 0xAABBCCDDEEFF0011ULL, .session = 100, .sequence = 1, .uptime_ms = 5000,
        .aht_temp = 2500, .aht_rh = 6000u,
        .bme_temp = 2510, .bme_press_pa = 100500u, .bme_rh = 5900u,
        .aht_status = DA_SENSOR_OK, .bme_status = DA_SENSOR_OK,
        .bme_chip_id = DA_CHIP_ID_BME280, .flags = 0
    };
    da_sample s2 = s1;
    s2.sequence = 2; s2.uptime_ms = 6000; s2.aht_temp = 2700;
    s2.bme_press_pa = 100700u; s2.bme_chip_id = DA_CHIP_ID_BMP280; s2.bme_rh = 0u;

    CHECK(da_db_enqueue(db, &s1), "Enqueue sample 1");
    CHECK(da_db_enqueue(db, &s1), "Enqueue duplicate sample 1 (deduplicated)");
    CHECK(da_db_enqueue(db, &s2), "Enqueue sample 2");

    Sleep(300);

    char st[512] = {0};
    da_db_status(db, st, sizeof(st));
    printf("DB Status: %s\n", st);
    CHECK(strstr(st, "pending=2") != NULL, "Duplicate (device,session,seq) deduplicated -> pending=2");

    char out[8192] = {0};
    CHECK(!da_db_query(db, "2020-01-01T00:00:00Z", "2030-01-01T00:00:00Z", out, sizeof(out)),
          "da_db_query rejects non-millisecond UTC");
    CHECK(da_db_query(db, "2020-01-01T00:00:00.000Z", "2035-01-01T00:00:00.999Z", out, sizeof(out)),
          "da_db_query succeeds with canonical millisecond UTC bounds");
    printf("DB Query output:\n%s", out);
    CHECK(strstr(out, "total=2") != NULL && strstr(out, "AHT20 valid=2") != NULL,
          "Query includes AHT20 summary");
    CHECK(strstr(out, "BME/BMP280 valid=2") != NULL, "Query includes BME/BMP280 summary");
    CHECK(strstr(out, "25.00/26.00/27.00") != NULL && strstr(out, "BME280") != NULL &&
          strstr(out, "BMP280") != NULL,
          "Query includes exact AHT20 stats and BME280/BMP280 rows");

    da_db_close(db);
    DeleteFileW(db_path);
    DeleteFileW(L"build\\test_samples.db-wal");
    DeleteFileW(L"build\\test_samples.db-shm");
}

int main(void) {
    test_protocol();
    test_sensor_math();
    test_db_worker();
    printf("\nALL %d CHECKS PASSED!\n", g_pass);
    return 0;
}
