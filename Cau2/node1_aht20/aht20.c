#include "aht20.h"

#include "beacon_protocol.h"
#include "i2c.h"
#include "sl_i2cspm_instances.h"
#include "sl_sleeptimer.h"

#define AHT20_CMD_STATUS     0x71u
#define AHT20_CMD_CALIBRATE  0xBEu
#define AHT20_CMD_MEASURE    0xACu

static bool aht20_calibrated = false;
static bool aht20_measure_pending = false;
static bool has_cached = false;
static int16_t cached_temp_x100 = 0;
static uint16_t cached_rh_x100 = 0u;
static uint64_t trigger_ms = 0u;

static uint64_t aht20_now_ms(void)
{
  uint64_t ms = 0u;
  (void)sl_sleeptimer_tick64_to_ms(sl_sleeptimer_get_tick_count64(), &ms);
  return ms;
}

static void reset_i2c_bus(void)
{
  I2C_Enable(sl_i2cspm_inst, false);
  I2C_Enable(sl_i2cspm_inst, true);
}

static bool aht20_trigger_measure(void)
{
  uint8_t trigger_cmd[3] = { AHT20_CMD_MEASURE, 0x33u, 0x00u };
  if (i2c_write(AHT20_I2C_ADDRESS, trigger_cmd, sizeof(trigger_cmd)) != i2cTransferDone) {
    reset_i2c_bus();
    aht20_calibrated = false;
    aht20_measure_pending = false;
    return false;
  }
  trigger_ms = aht20_now_ms();
  aht20_measure_pending = true;
  return true;
}

bool aht20_init(void)
{
  uint8_t status = 0u;
  uint8_t init_cmd[3] = { AHT20_CMD_CALIBRATE, 0x08u, 0x00u };

  sl_sleeptimer_delay_millisecond(40u);

  if (i2c_read_registers(AHT20_I2C_ADDRESS, AHT20_CMD_STATUS, &status, 1u) != i2cTransferDone) {
    reset_i2c_bus();
    aht20_calibrated = false;
    aht20_measure_pending = false;
    return false;
  }

  if ((status & 0x08u) == 0u) {
    if (i2c_write(AHT20_I2C_ADDRESS, init_cmd, sizeof(init_cmd)) != i2cTransferDone) {
      reset_i2c_bus();
      aht20_calibrated = false;
      aht20_measure_pending = false;
      return false;
    }
    sl_sleeptimer_delay_millisecond(10u);
  }

  aht20_calibrated = true;
  /* Pipeline first conversion so subsequent 100 ms (10 Hz) ticks read without blocking BLE. */
  (void)aht20_trigger_measure();
  return true;
}

uint8_t aht20_read(int16_t *temp_x100, uint16_t *rh_x100)
{
  uint8_t raw[7] = { 0 };
  uint64_t t_now = aht20_now_ms();

  if (temp_x100 == NULL || rh_x100 == NULL) {
    return DA_C2_SENSOR_BUS_ERROR;
  }

  if (!aht20_calibrated && !aht20_init()) {
    has_cached = false;
    return DA_C2_SENSOR_BUS_ERROR;
  }

  if (!aht20_measure_pending) {
    if (!aht20_trigger_measure()) {
      has_cached = false;
      return DA_C2_SENSOR_BUS_ERROR;
    }
    if (has_cached) {
      *temp_x100 = cached_temp_x100;
      *rh_x100 = cached_rh_x100;
      return DA_C2_SENSOR_OK;
    }
    return DA_C2_SENSOR_PENDING;
  }

  /* Non-blocking wait until ~85 ms conversion completes so BLE radio slots are never starved. */
  if ((t_now - trigger_ms) < 85u) {
    if (has_cached) {
      *temp_x100 = cached_temp_x100;
      *rh_x100 = cached_rh_x100;
      return DA_C2_SENSOR_OK;
    }
    return DA_C2_SENSOR_PENDING;
  }

  if (i2c_read(AHT20_I2C_ADDRESS, raw, sizeof(raw)) != i2cTransferDone) {
    reset_i2c_bus();
    aht20_measure_pending = false;
    has_cached = false;
    return DA_C2_SENSOR_BUS_ERROR;
  }

  if ((raw[0] & 0x80u) != 0u) {
    if ((t_now - trigger_ms) >= 500u) {
      aht20_measure_pending = false;
      has_cached = false;
      return DA_C2_SENSOR_TIMEOUT;
    }
    if (has_cached) {
      *temp_x100 = cached_temp_x100;
      *rh_x100 = cached_rh_x100;
      return DA_C2_SENSOR_OK;
    }
    return DA_C2_SENSOR_PENDING;
  }

  bool ok = da_c2_aht20_decode(raw, temp_x100, rh_x100);
  if (ok) {
    cached_temp_x100 = *temp_x100;
    cached_rh_x100 = *rh_x100;
    has_cached = true;
  }
  /* Start next conversion immediately for the next 100 ms sample period. */
  (void)aht20_trigger_measure();
  return ok ? DA_C2_SENSOR_OK : DA_C2_SENSOR_CHECKSUM;
}
