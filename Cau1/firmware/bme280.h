#ifndef BME280_H
#define BME280_H

#include <stdbool.h>
#include <stdint.h>

typedef struct {
  int16_t temp_x100;     /* Temperature in 0.01 deg C */
  uint32_t press_pa;     /* Pressure in Pascal (e.g. 101325 Pa = 1013.25 hPa) */
  uint16_t rh_x100;      /* Humidity in 0.01 %RH (BME280 only; 0 for BMP280) */
  uint8_t chip_id;       /* 0x60 = BME280, 0x58 = BMP280, 0x00 = unknown */
} bme280_data_t;

uint8_t bme280_init(void);
uint8_t bme280_read(bme280_data_t *out);
uint8_t bme280_get_chip_id(void);

#endif /* BME280_H */
