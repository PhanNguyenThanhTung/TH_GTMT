#define _POSIX_C_SOURCE 200809L
#include <assert.h>
#include <fcntl.h>
#include <poll.h>
#include <pty.h>
#include <stdatomic.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <termios.h>
#include <time.h>
#include <unistd.h>

static void sleep_ms(unsigned ms) {
    struct timespec ts = { .tv_sec = ms / 1000u, .tv_nsec = (long)(ms % 1000u) * 1000000L };
    nanosleep(&ts, NULL);
}

#include "../common/protocol.h"
#include "../common/sensor_math.h"
#include "../host/db_worker_linux.h"
#include "../host/serial_linux.h"

static int g_pass = 0;

#define CHECK(cond, msg) do { \
    if (!(cond)) { \
        fprintf(stderr, "[FAIL] %s (line %d)\n", msg, __LINE__); \
        exit(1); \
    } \
    g_pass++; \
} while (0)

static void test_protocol(void) {
    const uint8_t vec[] = "123456789";
    CHECK(da_crc16(vec, 9) == 0x29B1u, "CRC16 CCITT-FALSE standard vector");

    da_config cfg = {1000, 500, 1, 1}, out_cfg = {0};
    uint8_t cbuf[DA_CONFIG_SIZE];
    CHECK(da_config_valid(&cfg), "Valid config accepted");
    da_config_pack(&cfg, cbuf);
    CHECK(da_config_unpack(&out_cfg, cbuf, sizeof(cbuf)), "Config unpack succeeds");
    CHECK(out_cfg.sample_ms == 1000 && out_cfg.adv_ms == 500 && out_cfg.filter == 1 && out_cfg.display == 1,
          "Config round-trip exact");

    da_config bad = {200, 500, 0, 1};
    CHECK(!da_config_valid(&bad), "<500ms sample interval rejected");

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
    /* 1. AHT20 7-byte I2C decode */
    uint8_t aht_raw[7] = {0x18, 0x80, 0x00, 0x06, 0x00, 0x00, 0x00};
    aht_raw[6] = da_crc8_aht20(aht_raw, 6);
    int16_t t = 0;
    uint16_t rh = 0;
    uint32_t press_pa = 0;
    CHECK(da_aht20_decode(aht_raw, &t, &rh), "AHT20 decode succeeds");
    CHECK(t == 2500 && rh == 5000u, "AHT20 25.00 C / 50.00 %RH exact");
    aht_raw[6] ^= 1u;
    CHECK(!da_aht20_decode(aht_raw, &t, &rh), "AHT20 bad CRC rejected");

    /* 2. Bosch BME280/BMP280 unpack + integer compensation reference vector */
    uint8_t tp_buf[26] = {0};
    uint8_t h_buf[7] = {0};
    da_put_u16(tp_buf + 0, 27504u);
    da_put_u16(tp_buf + 2, (uint16_t)(int16_t)26435);
    da_put_u16(tp_buf + 4, (uint16_t)(int16_t)-1000);
    da_put_u16(tp_buf + 6, 36477u);
    da_put_u16(tp_buf + 8, (uint16_t)(int16_t)-10685);
    da_put_u16(tp_buf + 10, (uint16_t)(int16_t)3024);
    da_put_u16(tp_buf + 12, (uint16_t)(int16_t)2855);
    da_put_u16(tp_buf + 14, (uint16_t)(int16_t)140);
    da_put_u16(tp_buf + 16, (uint16_t)(int16_t)-7);
    da_put_u16(tp_buf + 18, (uint16_t)(int16_t)15500);
    da_put_u16(tp_buf + 20, (uint16_t)(int16_t)-14600);
    da_put_u16(tp_buf + 22, (uint16_t)(int16_t)6000);
    tp_buf[25] = 75u; /* dig_h1 */
    da_put_u16(h_buf + 0, (uint16_t)(int16_t)370); /* dig_h2 */
    h_buf[2] = 0u; /* dig_h3 */
    h_buf[3] = (uint8_t)(313 >> 4); /* dig_h4[11:4] */
    h_buf[4] = (uint8_t)((313 & 0x0Fu) | ((50 & 0x0Fu) << 4)); /* dig_h4[3:0] | dig_h5[3:0] */
    h_buf[5] = (uint8_t)(50 >> 4); /* dig_h5[11:4] */
    h_buf[6] = 30u; /* dig_h6 */

    da_bme280_calib cal = {0};
    da_bme280_unpack_calib(&cal, tp_buf, h_buf, true);
    CHECK(cal.dig_t1 == 27504u && cal.dig_t3 == -1000 && cal.dig_h4 == 313 && cal.dig_h5 == 50,
          "BME280 calibration register unpack exact");
    CHECK(da_bme280_compensate(&cal, 519888, 415148, 28000, true, &t, &press_pa, &rh),
          "BME280 compensation succeeds");
    CHECK(t == 2508 && press_pa == 100653u && rh > 0u && rh <= 10000u,
          "BME280 reference 25.08 C / 100653 Pa exact");
    CHECK(da_bme280_compensate(&cal, 519888, 415148, 0, false, &t, &press_pa, &rh) && rh == 0u,
          "BMP280 compensation sets RH=0");
    CHECK(!da_bme280_compensate(&cal, 0x80000, 415148, 0, false, &t, &press_pa, &rh),
          "Skipped BME/BMP280 reading rejected");
    CHECK(strcmp(da_bme280_chip_name(DA_CHIP_ID_BME280), "BME280") == 0, "0x60 -> BME280");
    CHECK(strcmp(da_bme280_chip_name(DA_CHIP_ID_BMP280), "BMP280") == 0, "0x58 -> BMP280");
}

static void unlink_db(const char *base) {
    char p[256];
    unlink(base);
    snprintf(p, sizeof p, "%s-wal", base); unlink(p);
    snprintf(p, sizeof p, "%s-shm", base); unlink(p);
}

static void test_db_worker(void) {
    const char *db_path = "build/test_samples_linux.db";
    unlink_db(db_path);

    da_db *db = da_db_open(db_path);
    CHECK(db != NULL, "da_db_open opens local libsqlite3.so.0 database");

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

    sleep_ms(300);

    char st[512] = {0};
    da_db_status(db, st, sizeof st);
    printf("DB Status: %s\n", st);
    CHECK(strstr(st, "pending=2") != NULL, "Duplicate (device,session,seq) deduplicated -> pending=2");

    char out[8192] = {0};
    CHECK(!da_db_query(db, "2020-01-01T00:00:00Z", "2030-01-01T00:00:00Z", out, sizeof out),
          "da_db_query rejects non-millisecond UTC");
    CHECK(da_db_query(db, "2020-01-01T00:00:00.000Z", "2035-01-01T00:00:00.999Z", out, sizeof out),
          "da_db_query succeeds with canonical millisecond UTC bounds");
    printf("DB Query output:\n%s", out);
    CHECK(strstr(out, "total=2") != NULL && strstr(out, "AHT20 valid=2") != NULL,
          "Query includes AHT20 summary");
    CHECK(strstr(out, "BME/BMP280 valid=2") != NULL, "Query includes BME/BMP280 summary");
    CHECK(strstr(out, "25.00/26.00/27.00") != NULL && strstr(out, "BME280") != NULL &&
          strstr(out, "BMP280") != NULL,
          "Query includes exact AHT20 stats and BME280/BMP280 rows");

    /* Security boundary checks (no network traffic triggered on refused calls). */
    CHECK(!da_db_online(db, "http://example.supabase.co", "sb_publishable_abc123", "a@b.com", "pw"),
          "Rejects non-HTTPS origin");
    CHECK(!da_db_online(db, "https://example.supabase.co/extra", "sb_publishable_abc123", "a@b.com", "pw"),
          "Rejects URL with path");
    CHECK(!da_db_online(db, "https://example.supabase.co", "sb_secret_forbidden", "a@b.com", "pw"),
          "Rejects sb_secret key");
    CHECK(!da_db_online(db, "https://example.supabase.co", "eyJhbGciOiJIUzI1NiJ9.eyJyb2xlIjoic2VydmljZV9yb2xlIn0.sig", "a@b.com", "pw"),
          "Rejects legacy service_role JWT");

    da_db_close(db);
    unlink_db(db_path);
}

static atomic_int g_samples_seen = 0;
static atomic_int g_configs_seen = 0;

static void pty_event_cb(da_serial_event *ev, void *ud) {
    da_serial **sp = (da_serial **)ud;
    if (ev->kind == DA_SERIAL_SAMPLE) atomic_fetch_add(&g_samples_seen, 1);
    else if (ev->kind == DA_SERIAL_CONFIG) atomic_fetch_add(&g_configs_seen, 1);
    da_serial_event_free(*sp, ev);
}

static void test_serial_pty(void) {
    const char *db_path = "build/test_pty_linux.db";
    int master_fd = -1, slave_fd = -1;
    char slave_name[128] = {0};
    struct termios tio;
    da_db *db;
    da_serial *ser = NULL;

    unlink_db(db_path);
    CHECK(openpty(&master_fd, &slave_fd, slave_name, NULL, NULL) == 0, "openpty creates virtual serial link");
    if (tcgetattr(master_fd, &tio) == 0) {
        tio.c_iflag &= (tcflag_t)~(ICRNL | IXON);
        tio.c_oflag &= (tcflag_t)~OPOST;
        tio.c_lflag &= (tcflag_t)~(ECHO | ICANON | ISIG | IEXTEN);
        tcsetattr(master_fd, TCSANOW, &tio);
    }

    db = da_db_open(db_path);
    CHECK(db != NULL, "PTY test opens local DB");
    ser = da_serial_create(pty_event_cb, &ser, db);
    CHECK(ser != NULL, "da_serial_create succeeds");
    CHECK(!da_serial_connect(ser, "COM3"), "da_serial_connect rejects Windows COM name on Linux");
    CHECK(!da_serial_connect(ser, "/dev/../etc/passwd"), "da_serial_connect rejects path traversal");
    CHECK(da_serial_connect(ser, slave_name), "da_serial_connect accepts PTY /dev/pts/* path");

    /* Wait for host to send DA_GET_CONFIG over PTY and answer with DA_CONFIG + DA_SAMPLE */
    da_parser dev_parser = {0};
    da_message req = {0};
    bool got_get_cfg = false;
    for (int attempt = 0; attempt < 40 && !got_get_cfg; ++attempt) {
        struct pollfd pfd = { .fd = master_fd, .events = POLLIN };
        if (poll(&pfd, 1, 50) > 0 && (pfd.revents & POLLIN)) {
            uint8_t buf[128];
            ssize_t n = read(master_fd, buf, sizeof buf);
            for (ssize_t i = 0; i < n; ++i) {
                if (da_parser_push(&dev_parser, buf[i], &req) && req.type == DA_GET_CONFIG) {
                    got_get_cfg = true;
                    break;
                }
            }
        }
    }
    CHECK(got_get_cfg, "Host sent DA_GET_CONFIG on connect");

    da_config dev_cfg = { 1500, 750, 1, 1 };
    uint8_t cfg_payload[DA_CONFIG_SIZE], tx[DA_MAX_FRAME];
    da_config_pack(&dev_cfg, cfg_payload);
    size_t txlen = da_encode(DA_CONFIG, req.sequence, cfg_payload, sizeof cfg_payload, tx, sizeof tx);
    CHECK(write(master_fd, tx, txlen) == (ssize_t)txlen, "Mock device sends DA_CONFIG reply");

    da_sample dev_sample = {
        .device_id = 0xCAFEBABE12345678ULL, .session = 9, .sequence = 1, .uptime_ms = 2500,
        .aht_temp = 2650, .aht_rh = 5510u,
        .bme_temp = 2640, .bme_press_pa = 100920u, .bme_rh = 5480u,
        .aht_status = DA_SENSOR_OK, .bme_status = DA_SENSOR_OK,
        .bme_chip_id = DA_CHIP_ID_BME280, .flags = 1u
    };
    uint8_t s_payload[DA_SAMPLE_SIZE];
    da_sample_pack(&dev_sample, s_payload);
    txlen = da_encode(DA_SAMPLE, 1, s_payload, sizeof s_payload, tx, sizeof tx);
    CHECK(write(master_fd, tx, txlen) == (ssize_t)txlen, "Mock device sends DA_SAMPLE frame");

    for (int i = 0; i < 40 && (atomic_load(&g_configs_seen) < 1 || atomic_load(&g_samples_seen) < 1); ++i) {
        sleep_ms(25);
    }
    CHECK(atomic_load(&g_configs_seen) == 1, "Host received DA_CONFIG event");
    CHECK(atomic_load(&g_samples_seen) == 1, "Host received DA_SAMPLE event");

    da_serial_state st = {0};
    CHECK(da_serial_state_get(ser, &st) && st.connected && st.config.sample_ms == 1500 && st.config.adv_ms == 750,
          "Host serial state updated with confirmed device config");

    /* Wait for DB worker to persist the received PTY sample */
    sleep_ms(250);
    char out[4096] = {0};
    CHECK(da_db_query(db, "2020-01-01T00:00:00.000Z", "2035-01-01T00:00:00.000Z", out, sizeof out),
          "Query DB after PTY sample reception");
    CHECK(strstr(out, "cafebabe12345678") != NULL && strstr(out, "1009.20") != NULL &&
          strstr(out, "BME280") != NULL,
          "PTY sample persisted to SQLite with exact device ID, pressure hPa, and chip name");

    da_serial_destroy(ser);
    da_db_close(db);
    close(slave_fd);
    close(master_fd);
    unlink_db(db_path);
}

int main(void) {
    test_protocol();
    test_sensor_math();
    test_db_worker();
    test_serial_pty();
    printf("\nALL %d LINUX CHECKS PASSED!\n", g_pass);
    return 0;
}
