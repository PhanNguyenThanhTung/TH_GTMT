#ifndef DA_CAU2_BEACON_PROTOCOL_H
#define DA_CAU2_BEACON_PROTOCOL_H

#include <stdbool.h>
#include <stddef.h>
#include <stdint.h>

/* BLE Legacy 128-bit Service Data UUID (legacy compatibility):
 *   9716d472-766d-4dae-95e1-b6ac2026c202
 */
#define DA_C2_VERSION           1u
#define DA_C2_SVC_PAYLOAD_SIZE  10u
#define DA_C2_MFG_PAYLOAD_SIZE  12u
#define DA_C2_ADV_FRAME_SIZE    31u

/* Sensor types reported in Manufacturer Specific Data (0x02FF) */
#define DA_C2_SENSOR_TYPE_AHT20   1u
#define DA_C2_SENSOR_TYPE_DHT11   2u
#define DA_C2_SENSOR_TYPE_MPU6050 3u

/* Sensor status codes */
#define DA_C2_SENSOR_OK         1u
#define DA_C2_SENSOR_TIMEOUT    2u
#define DA_C2_SENSOR_CHECKSUM   3u
#define DA_C2_SENSOR_BUS_ERROR  4u
#define DA_C2_SENSOR_PENDING    5u
#define DA_C2_SENSOR_DISABLED   6u

typedef struct {
  uint8_t node_id;      /* 1..15 */
  uint8_t sensor_type;  /* DA_C2_SENSOR_TYPE_* */
  uint8_t sht_status;   /* DA_C2_SENSOR_* */
  uint8_t flags;        /* 0..15 (legacy Service Data) */
  int16_t sht_temp;     /* AHT20/DHT11: Temp C x100 | MPU6050: AngleX deg x100 */
  int16_t sht_rh_i16;   /* AHT20/DHT11: RH % x100   | MPU6050: AngleY deg x100 */
  uint16_t sht_rh;      /* Legacy unsigned alias for RH % x100 */
  int16_t extra_x100;   /* MPU6050: Chip Temp C x100 | others: 0 */
  int8_t rssi_1m;       /* Calibrated RSSI at 1m (dBm, e.g. -55) */
  uint8_t pos_x_dm;     /* Node fixed X coordinate in decimeters (e.g. 80 = 8.0m) */
  uint8_t pos_y_dm;     /* Node fixed Y coordinate in decimeters */
  uint8_t seq;          /* Rolling sequence counter (0..255) */
} da_c2_beacon_payload;

void da_c2_put_u16(uint8_t *p, uint16_t n);
uint16_t da_c2_get_u16(const uint8_t *p);

/* Pack/Unpack 12-byte CustomAdv_t Manufacturer Data payload (Company ID 0x02FF). */
void da_c2_mfg_payload_pack(const da_c2_beacon_payload *in,
                            uint8_t out[DA_C2_MFG_PAYLOAD_SIZE]);
bool da_c2_mfg_payload_unpack(da_c2_beacon_payload *out,
                              const uint8_t *buf,
                              size_t len);

/* Legacy 10-byte Service Data pack/unpack & 31-byte frame builder. */
void da_c2_payload_pack(const da_c2_beacon_payload *in, uint8_t out[DA_C2_SVC_PAYLOAD_SIZE]);
bool da_c2_payload_unpack(da_c2_beacon_payload *out, const uint8_t *buf, size_t len);
void da_c2_build_adv_packet(const da_c2_beacon_payload *in, uint8_t out[DA_C2_ADV_FRAME_SIZE]);

/* Pure sensor frame decoders & CRCs (testable on host & MCU). */
uint8_t da_c2_crc8_sht(const uint8_t *data, size_t n);
bool da_c2_sht_decode(const uint8_t raw[3], bool humidity, int16_t *temp, uint16_t *rh);

uint8_t da_c2_crc8_aht20(const uint8_t *data, size_t n);
bool da_c2_aht20_decode(const uint8_t raw[7], int16_t *temp_x100, uint16_t *rh_x100);

bool da_c2_dht11_decode(const uint8_t raw[5], int16_t *temp_x100, uint16_t *rh_x100);

#endif /* DA_CAU2_BEACON_PROTOCOL_H */
