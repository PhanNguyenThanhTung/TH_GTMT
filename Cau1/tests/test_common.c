/* Deterministic synthetic vectors, NOT evidence of real sensor measurements. */
#include "protocol.h"
#include "sensor_math.h"
#include <assert.h>
#include <stdio.h>
#include <string.h>

static unsigned checks;
#define CHECK(x) do { checks++; assert(x); } while (0)

static unsigned rng = 0x164752;
static unsigned next_random(void) {
  rng = rng * 1664525u + 1013904223u;
  return rng;
}

static void frames(void) {
  uint8_t data[DA_MAX_PAYLOAD], frame[DA_MAX_FRAME];
  size_t n, k, len;
  da_parser p = {0};
  da_message m;
  CHECK(da_crc16((const uint8_t *)"123456789", 9) == 0x29b1);
  for (n = 0; n <= DA_MAX_PAYLOAD; n++) {
    for (k = 0; k < n; k++) data[k] = (uint8_t)next_random();
    len = da_encode(2, 65535, data, n, frame, sizeof(frame));
    CHECK(len > 0 && len <= DA_MAX_FRAME);
    for (k = 0; k < len; k++) CHECK(da_parser_push(&p, frame[k], &m) == (k == len - 1));
    CHECK(m.type == 2 && m.sequence == 65535 && m.length == n && !memcmp(m.payload, data, n));
  }
  memset(data, 0, sizeof(data));
  len = da_encode(1, 0, data, sizeof(data), frame, sizeof(frame));
  for (k = 0; k < len; k++) da_parser_push(&p, frame[k], &m);
  CHECK(m.length == DA_MAX_PAYLOAD && !memcmp(m.payload, data, sizeof(data)));
  frame[2] ^= 32;
  for (k = 0; k < len; k++) CHECK(!da_parser_push(&p, frame[k], &m));
  for (k = 0; k < DA_MAX_FRAME + 10; k++) CHECK(!da_parser_push(&p, 1, &m));
  CHECK(!da_parser_push(&p, 0, &m));
  len = da_encode(DA_PING, 5, NULL, 0, frame, sizeof(frame));
  for (k = 0; k < len; k++) CHECK(da_parser_push(&p, frame[k], &m) == (k == len - 1));
  CHECK(m.type == DA_PING && m.sequence == 5);
  CHECK(!da_encode(1, 0, data, DA_MAX_PAYLOAD + 1, frame, sizeof(frame)));
  CHECK(!da_encode(1, 0, data, 1, frame, 1));
  for (k = 0; k < 100000; k++) (void)da_parser_push(&p, (uint8_t)next_random(), &m);
}

static void payloads(void) {
  da_config a = {1000, 500, 0, 1}, b;
  uint8_t raw[DA_MAX_PAYLOAD];
  da_sample x = {0}, y = {0};

  CHECK(da_config_valid(&a));
  da_config_pack(&a, raw);
  CHECK(da_config_unpack(&b, raw, DA_CONFIG_SIZE));
  CHECK(b.sample_ms == 1000 && b.adv_ms == 500 && b.display == 1);
  a.sample_ms = 499;
  CHECK(!da_config_valid(&a));
  a.sample_ms = 60001;
  CHECK(!da_config_valid(&a));
  a.sample_ms = 500;
  CHECK(da_config_valid(&a));
  a.adv_ms = 99;
  CHECK(!da_config_valid(&a));
  a.adv_ms = 10001;
  CHECK(!da_config_valid(&a));
  a.adv_ms = 500;
  a.filter = 2;
  CHECK(!da_config_valid(&a));

  x.device_id = UINT64_C(0xfedcba9876543210);
  x.session = 0xffffffffu;
  x.sequence = 65536u;
  x.uptime_ms = 0x89abcdefu;
  x.aht_temp = -1245;
  x.aht_rh = 10000;
  x.bme_temp = 2508;
  x.bme_press_pa = 100653u;
  x.bme_rh = 5432u;
  x.aht_status = DA_SENSOR_OK;
  x.bme_status = DA_SENSOR_TIMEOUT;
  x.bme_chip_id = DA_CHIP_ID_BME280;
  x.flags = 1u;

  da_sample_pack(&x, raw);
  CHECK(da_sample_unpack(&y, raw, DA_SAMPLE_SIZE));
  CHECK(y.device_id == x.device_id && y.session == x.session && y.sequence == x.sequence &&
        y.uptime_ms == x.uptime_ms);
  CHECK(y.aht_temp == x.aht_temp && y.aht_rh == x.aht_rh &&
        y.bme_temp == x.bme_temp && y.bme_press_pa == x.bme_press_pa && y.bme_rh == x.bme_rh);
  CHECK(y.aht_status == DA_SENSOR_OK && y.bme_status == DA_SENSOR_TIMEOUT &&
        y.bme_chip_id == DA_CHIP_ID_BME280 && y.flags == 1u);
  CHECK(!da_sample_unpack(&y, raw, DA_SAMPLE_SIZE - 1));
}

static void sensors(void) {
  /* 1. AHT20 I2C 7-byte decode (RH = 50.00%, T = 25.00 C) */
  uint8_t aht[7] = {0x18, 0x80, 0x00, 0x06, 0x00, 0x00, 0x00};
  int16_t t = 0;
  uint16_t h = 0;
  uint32_t p = 0;

  aht[6] = da_crc8_aht20(aht, 6);
  CHECK(da_aht20_decode(aht, &t, &h) && t == 2500 && h == 5000);
  aht[6] ^= 0x01u;
  CHECK(!da_aht20_decode(aht, &t, &h));
  aht[6] ^= 0x01u;
  aht[0] = 0x98; /* busy bit set */
  aht[6] = da_crc8_aht20(aht, 6);
  CHECK(!da_aht20_decode(aht, &t, &h));
  aht[0] = 0x00; /* uncalibrated */
  aht[6] = da_crc8_aht20(aht, 6);
  CHECK(!da_aht20_decode(aht, &t, &h));

  /* 2. Bosch BME280/BMP280 datasheet reference compensation vector */
  da_bme280_calib cal = {
    .dig_t1 = 27504u, .dig_t2 = 26435, .dig_t3 = -1000,
    .dig_p1 = 36477u, .dig_p2 = -10685, .dig_p3 = 3024,
    .dig_p4 = 2855,   .dig_p5 = 140,    .dig_p6 = -7,
    .dig_p7 = 15500,  .dig_p8 = -14600, .dig_p9 = 6000,
    .dig_h1 = 75u,    .dig_h2 = 370,    .dig_h3 = 0u,
    .dig_h4 = 313,    .dig_h5 = 50,     .dig_h6 = 30
  };
  CHECK(da_bme280_compensate(&cal, 519888, 415148, 28000, true, &t, &p, &h));
  CHECK(t == 2508);
  CHECK(p == 100653u);
  CHECK(h > 0u && h <= 10000u);

  /* BMP280 mode (has_hum = false -> rh = 0) */
  CHECK(da_bme280_compensate(&cal, 519888, 415148, 0, false, &t, &p, &h));
  CHECK(t == 2508 && p == 100653u && h == 0u);

  /* Unconfigured / skipped measurement rejected */
  CHECK(!da_bme280_compensate(&cal, 0x80000, 415148, 0, false, &t, &p, &h));
  CHECK(strcmp(da_bme280_chip_name(DA_CHIP_ID_BME280), "BME280") == 0);
  CHECK(strcmp(da_bme280_chip_name(DA_CHIP_ID_BMP280), "BMP280") == 0);
  CHECK(strcmp(da_bme280_chip_name(DA_CHIP_ID_NONE), "Unknown") == 0);
}

int main(void) {
  frames();
  payloads();
  sensors();
  printf("PASS: %u checks (synthetic protocol/sensor vectors only)\n", checks);
  return 0;
}
