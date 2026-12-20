#ifndef DA_SENSOR_MATH_H
#define DA_SENSOR_MATH_H

#include "protocol.h"

/* Calibration parameters read from GY-BME280 / BMP280 NVM registers */
typedef struct {
  uint16_t dig_t1;
  int16_t  dig_t2;
  int16_t  dig_t3;
  uint16_t dig_p1;
  int16_t  dig_p2;
  int16_t  dig_p3;
  int16_t  dig_p4;
  int16_t  dig_p5;
  int16_t  dig_p6;
  int16_t  dig_p7;
  int16_t  dig_p8;
  int16_t  dig_p9;
  uint8_t  dig_h1;
  int16_t  dig_h2;
  uint8_t  dig_h3;
  int16_t  dig_h4;
  int16_t  dig_h5;
  int8_t   dig_h6;
} da_bme280_calib;

/* Decode 7-byte AHT20 I2C frame (status + 20-bit RH + 20-bit T + CRC8 0x31) */
bool da_aht20_decode(const uint8_t raw[7], int16_t *temp_x100, uint16_t *rh_x100);

/* Unpack BME/BMP280 calibration registers (0x88..0xA1 and optional 0xE1..0xE7) */
void da_bme280_unpack_calib(da_bme280_calib *cal,
                            const uint8_t tp_buf[26],
                            const uint8_t h_buf[7],
                            bool has_hum);

/* Compensate raw 20-bit T/P and 16-bit H using official Bosch integer formulas */
bool da_bme280_compensate(const da_bme280_calib *cal,
                          int32_t adc_t,
                          int32_t adc_p,
                          int32_t adc_h,
                          bool has_hum,
                          int16_t *temp_x100,
                          uint32_t *press_pa,
                          uint16_t *rh_x100);

const char *da_bme280_chip_name(uint8_t chip_id);

#endif /* DA_SENSOR_MATH_H */
