/***************************************************************************//**
 * @file aht20.c
 * @brief AHT20 temperature & humidity driver over I2C0 (Lab 2 I2CSPM style).
 ******************************************************************************/
#include "aht20.h"

#include "board_config.h"
#include "i2c.h"
#include "protocol.h"
#include "sensor_math.h"
#include "sl_i2cspm_instances.h"
#include "sl_sleeptimer.h"
#include <stddef.h>

/* AHT20 Command Registers */
#define AHT20_CMD_STATUS     0x71u
#define AHT20_CMD_CALIBRATE  0xBEu
#define AHT20_CMD_MEASURE    0xACu
#define AHT20_CMD_SOFT_RESET 0xBAu

/* Local driver state */
static bool aht20_calibrated = false;
static bool aht20_measure_pending = false;
static bool aht20_has_cached = false;
static aht20_data_t aht20_cached = { 0, 0u };
static uint64_t aht20_trigger_ms = 0u;

static uint64_t aht20_now_ms(void)
{
  uint64_t ms = 0u;
  (void)sl_sleeptimer_tick64_to_ms(sl_sleeptimer_get_tick_count64(), &ms);
  return ms;
}

static void aht20_reset_bus(void)
{
  I2C_Enable(sl_i2cspm_inst, false);
  I2C_Enable(sl_i2cspm_inst, true);
}

/* Trigger one AHT20 measurement (non-blocking 80 ms conversion) */
static bool aht20_trigger_measure(void)
{
  uint8_t trigger_cmd[3] = { AHT20_CMD_MEASURE, 0x33u, 0x00u };

  if (i2c_write(AHT20_I2C_ADDRESS, trigger_cmd, sizeof(trigger_cmd)) != i2cTransferDone) {
    aht20_reset_bus();
    aht20_calibrated = false;
    aht20_measure_pending = false;
    return false;
  }
  aht20_trigger_ms = aht20_now_ms();
  aht20_measure_pending = true;
  return true;
}

/* AHT20 Initialization */
bool aht20_init(void)
{
  uint8_t status = 0u;
  uint8_t init_cmd[3] = { AHT20_CMD_CALIBRATE, 0x08u, 0x00u };

  // STEP 1: Wait for power-on stabilization (40 ms)
  sl_sleeptimer_delay_millisecond(40u);

  // STEP 2: Read AHT20 status register (0x71)
  if (i2c_read_registers(AHT20_I2C_ADDRESS, AHT20_CMD_STATUS, &status, 1u) != i2cTransferDone) {
    aht20_reset_bus();
    aht20_calibrated = false;
    aht20_measure_pending = false;
    return false;
  }

  // STEP 3: Send calibration command (0xBE, 0x08, 0x00) if bit 3 is not set
  if ((status & 0x08u) == 0u) {
    if (i2c_write(AHT20_I2C_ADDRESS, init_cmd, sizeof(init_cmd)) != i2cTransferDone) {
      aht20_reset_bus();
      aht20_calibrated = false;
      aht20_measure_pending = false;
      return false;
    }
    sl_sleeptimer_delay_millisecond(10u);
  }

  // STEP 4: Pipeline first measurement so periodic timer reads stay non-blocking
  aht20_calibrated = true;
  (void)aht20_trigger_measure();
  return true;
}

/* Read AHT20 Temperature (0.01 C) and Relative Humidity (0.01 %) */
uint8_t aht20_read(aht20_data_t *out)
{
  uint8_t raw[7] = { 0 };
  uint64_t t_now = aht20_now_ms();

  if (out == NULL) {
    return DA_SENSOR_BUS_ERROR;
  }

#if !DA_WIRING_VERIFIED
  return DA_SENSOR_DISABLED;
#else
  if (!aht20_calibrated && !aht20_init()) {
    aht20_has_cached = false;
    return DA_SENSOR_BUS_ERROR;
  }

  if (!aht20_measure_pending) {
    if (!aht20_trigger_measure()) {
      aht20_has_cached = false;
      return DA_SENSOR_BUS_ERROR;
    }
    if (aht20_has_cached) {
      *out = aht20_cached;
      return DA_SENSOR_OK;
    }
    return DA_SENSOR_PENDING;
  }

  /* Wait at least 85 ms for AHT20 conversion without blocking BLE/UART loop */
  if ((t_now - aht20_trigger_ms) < 85u) {
    if (aht20_has_cached) {
      *out = aht20_cached;
      return DA_SENSOR_OK;
    }
    return DA_SENSOR_PENDING;
  }

  // Read 7 bytes: [Status, RH[19:12], RH[11:4], RH[3:0]|T[19:16], T[15:8], T[7:0], CRC8]
  if (i2c_read(AHT20_I2C_ADDRESS, raw, sizeof(raw)) != i2cTransferDone) {
    aht20_reset_bus();
    aht20_measure_pending = false;
    aht20_has_cached = false;
    return DA_SENSOR_BUS_ERROR;
  }

  if ((raw[0] & 0x80u) != 0u) {
    if ((t_now - aht20_trigger_ms) >= 500u) {
      aht20_measure_pending = false;
      aht20_has_cached = false;
      return DA_SENSOR_TIMEOUT;
    }
    if (aht20_has_cached) {
      *out = aht20_cached;
      return DA_SENSOR_OK;
    }
    return DA_SENSOR_PENDING;
  }

  if (!da_aht20_decode(raw, &out->temp_x100, &out->rh_x100)) {
    (void)aht20_trigger_measure();
    return DA_SENSOR_CHECKSUM;
  }

  aht20_cached = *out;
  aht20_has_cached = true;
  (void)aht20_trigger_measure();
  return DA_SENSOR_OK;
#endif
}
