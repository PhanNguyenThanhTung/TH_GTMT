#ifndef DOAN_PROTOCOL_H
#define DOAN_PROTOCOL_H
#include <stdbool.h>
#include <stddef.h>
#include <stdint.h>
/* Wire: COBS(version,type,sequenceLE,lengthLE,payload,CRC16LE), then 0.
 * CRC16 CCITT-FALSE: poly 0x1021, init 0xffff, no reflection/xorout.
 * All multibyte payload fields are little-endian. No native structs on wire. */
#define DA_VERSION 1u
#define DA_MAX_PAYLOAD 96u
#define DA_MAX_FRAME 112u
#define DA_CONFIG_SIZE 10u
#define DA_SAMPLE_SIZE 36u
#define DA_MIN_SAMPLE_MS 500u
#define DA_MAX_SAMPLE_MS 60000u
#define DA_MIN_ADV_MS 100u
#define DA_MAX_ADV_MS 10000u
#define DA_GET_CONFIG 1u
#define DA_SET_CONFIG 2u
#define DA_CONFIG 3u
#define DA_NACK 4u
#define DA_SAMPLE 5u
#define DA_PING 6u
#define DA_PONG 7u
#define DA_ERROR_LENGTH 1u
#define DA_ERROR_RANGE 2u
#define DA_ERROR_COMMAND 3u
#define DA_ERROR_HARDWARE 4u

/* Sensor status codes (AHT20 I2C & GY-BME/BMP280 SPI) */
#define DA_SENSOR_OK 1u
#define DA_SENSOR_TIMEOUT 2u
#define DA_SENSOR_CHECKSUM 3u
#define DA_SENSOR_BUS_ERROR 4u
#define DA_SENSOR_PENDING 5u
#define DA_SENSOR_DISABLED 6u

/* BME280 / BMP280 chip IDs read from register 0xD0 */
#define DA_CHIP_ID_NONE   0x00u
#define DA_CHIP_ID_BMP280 0x58u
#define DA_CHIP_ID_BME280 0x60u

typedef struct { uint32_t sample_ms, adv_ms; uint8_t filter, display; } da_config;
typedef struct {
  uint64_t device_id;
  uint32_t session, sequence, uptime_ms;
  int16_t aht_temp;              /* AHT20 Temperature: Celsius x100 */
  uint16_t aht_rh;               /* AHT20 Relative Humidity: percent x100 */
  int16_t bme_temp;              /* BME/BMP280 Temperature: Celsius x100 */
  uint32_t bme_press_pa;         /* BME/BMP280 Pressure: Pascal (e.g. 101325) */
  uint16_t bme_rh;               /* BME280 Humidity: percent x100 (0 for BMP280) */
  uint8_t aht_status;
  uint8_t bme_status;
  uint8_t bme_chip_id;           /* 0x60 = BME280, 0x58 = BMP280, 0x00 = none */
  uint8_t flags;
} da_sample;

typedef struct {
  uint8_t type; uint16_t sequence, length; uint8_t payload[DA_MAX_PAYLOAD];
} da_message;
typedef struct { uint8_t bytes[DA_MAX_FRAME]; size_t length; bool discard; } da_parser;
uint16_t da_crc16(const uint8_t *data, size_t n);
uint8_t da_crc8_aht20(const uint8_t *data, size_t n);
uint16_t da_get_u16(const uint8_t *p);
uint32_t da_get_u32(const uint8_t *p);
void da_put_u16(uint8_t *p, uint16_t n);
void da_put_u32(uint8_t *p, uint32_t n);
size_t da_encode(uint8_t type, uint16_t sequence, const uint8_t *payload,
                 size_t n, uint8_t *out, size_t capacity);
/* Returns true only when a complete valid message arrives. Invalid/oversized
 * frames are discarded through the next delimiter. Parser starts zeroed. */
bool da_parser_push(da_parser *p, uint8_t byte, da_message *message);
bool da_config_valid(const da_config *c);
void da_config_pack(const da_config *c, uint8_t out[DA_CONFIG_SIZE]);
bool da_config_unpack(da_config *c, const uint8_t *p, size_t n);
void da_sample_pack(const da_sample *s, uint8_t out[DA_SAMPLE_SIZE]);
bool da_sample_unpack(da_sample *s, const uint8_t *p, size_t n);
#endif
