/***************************************************************************//**
 * @file sensors.c
 * @brief Sensor manager for Cau 1: AHT20 (I2C0) + GY-BME/BMP280 (SPI USART2).
 ******************************************************************************/
#include "sensors.h"
#include "aht20.h"
#include "bme280.h"
#include "board_config.h"
#include <string.h>

static aht20_data_t aht_data;
static bme280_data_t bme_data;
static uint8_t aht_status = DA_SENSOR_DISABLED;
static uint8_t bme_status = DA_SENSOR_DISABLED;

void sensors_init(void)
{
#if DA_WIRING_VERIFIED
  aht_status = aht20_init() ? DA_SENSOR_PENDING : DA_SENSOR_BUS_ERROR;
  bme_status = bme280_init();
  bme_data.chip_id = bme280_get_chip_id();
#else
  aht_status = DA_SENSOR_DISABLED;
  bme_status = DA_SENSOR_DISABLED;
#endif
}

void sensors_begin(uint32_t now)
{
  (void)now;
#if DA_WIRING_VERIFIED
  aht_status = aht20_read(&aht_data);
  bme_status = bme280_read(&bme_data);
#endif
}

void sensors_process(uint32_t now)
{
  (void)now;
}

bool sensors_busy(void)
{
  return false;
}

void sensors_result(da_sample *s)
{
  if (s == NULL) {
    return;
  }
  s->aht_temp = aht_data.temp_x100;
  s->aht_rh = aht_data.rh_x100;
  s->aht_status = aht_status;
  s->bme_temp = bme_data.temp_x100;
  s->bme_press_pa = bme_data.press_pa;
  s->bme_rh = bme_data.rh_x100;
  s->bme_status = bme_status;
  s->bme_chip_id = bme_data.chip_id;
}
