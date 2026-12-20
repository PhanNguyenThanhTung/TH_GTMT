/***************************************************************************//**
 * @file dht11.c
 * @brief DHT11 single-wire driver on EXP_6 (PC01) using Lab 4 TIMER0 timing.
 ******************************************************************************/
#include "dht11.h"
#include "beacon_protocol.h"
#include "board_config.h"
#include "em_cmu.h"
#include "em_core.h"
#include "em_gpio.h"
#include "em_timer.h"
#include "sl_sleeptimer.h"
#include "sl_udelay.h"
#include <stddef.h>

static uint32_t timer_clock_mhz = 1u;
static bool dht11_initialized = false;
static bool has_cached = false;
static int16_t cached_temp_x100 = 0;
static uint16_t cached_rh_x100 = 0u;
static uint64_t last_ok_ms = 0u;
static uint64_t cooldown_until_ms = 0u;

static uint64_t now_ms(void)
{
  uint64_t ms = 0u;
  (void)sl_sleeptimer_tick64_to_ms(sl_sleeptimer_get_tick_count64(), &ms);
  return ms;
}

static bool wait_for_level(unsigned int expected, uint32_t timeout_us, uint32_t *elapsed_us)
{
  uint32_t limit_ticks = timeout_us * timer_clock_mhz;
  uint32_t ticks = 0u;

  TIMER_CounterSet(TIMER0, 0u);
  while (GPIO_PinInGet(DHT11_PORT, DHT11_PIN) != expected) {
    ticks = TIMER_CounterGet(TIMER0);
    if (ticks >= limit_ticks) {
      if (elapsed_us != NULL) {
        *elapsed_us = timeout_us;
      }
      return false;
    }
  }
  if (elapsed_us != NULL) {
    *elapsed_us = ticks / timer_clock_mhz;
  }
  return true;
}

bool dht11_init(void)
{
  TIMER_Init_TypeDef timerInit = TIMER_INIT_DEFAULT;

  CMU_ClockEnable(cmuClock_GPIO, true);
  CMU_ClockEnable(cmuClock_TIMER0, true);

  TIMER_Init(TIMER0, &timerInit);
  timer_clock_mhz = CMU_ClockFreqGet(cmuClock_TIMER0) / 1000000u;
  if (timer_clock_mhz == 0u) {
    timer_clock_mhz = 1u;
  }

  GPIO_PinModeSet(DHT11_PORT, DHT11_PIN, gpioModeInputPull, 1u);
  dht11_initialized = true;
  return true;
}

uint8_t dht11_read(int16_t *temp_x100, uint16_t *rh_x100)
{
  uint8_t raw[5] = { 0 };
  uint32_t high_us = 0u;
  bool ok = true;
  CORE_DECLARE_IRQ_STATE;

  uint64_t t_now = now_ms();

  if (!dht11_initialized && !dht11_init()) {
    return DA_C2_SENSOR_BUS_ERROR;
  }

  /* Slow DHT11 clones ignore starts <1s apart; serve fresh cached sample during cooldown. */
  if (has_cached && (t_now < cooldown_until_ms)) {
    *temp_x100 = cached_temp_x100;
    *rh_x100 = cached_rh_x100;
    return DA_C2_SENSOR_OK;
  }

  /* Host start signal: >=18 ms LOW, then release HIGH 20-40 us. */
  GPIO_PinModeSet(DHT11_PORT, DHT11_PIN, gpioModePushPull, 0u);
  sl_sleeptimer_delay_millisecond(18u);
  GPIO_PinModeSet(DHT11_PORT, DHT11_PIN, gpioModeInputPull, 1u);
  sl_udelay_wait(30u);

  /* Protect the ~4 ms 40-bit pulse train from BLE/SysTick IRQ jitter. */
  CORE_ENTER_CRITICAL();
  TIMER_Enable(TIMER0, true);

  if (!wait_for_level(0u, 120u, NULL)
      || !wait_for_level(1u, 120u, NULL)
      || !wait_for_level(0u, 120u, NULL)) {
    ok = false;
  }

  for (unsigned int bit = 0u; ok && (bit < 40u); bit++) {
    if (!wait_for_level(1u, 100u, NULL) || !wait_for_level(0u, 120u, &high_us)) {
      ok = false;
      break;
    }
    raw[bit / 8u] <<= 1u;
    if (high_us > 45u) {
      raw[bit / 8u] |= 1u;
    }
  }

  TIMER_Enable(TIMER0, false);
  CORE_EXIT_CRITICAL();

  GPIO_PinModeSet(DHT11_PORT, DHT11_PIN, gpioModeInputPull, 1u);

  /* Always pace hardware polls >= 1500 ms so 100 ms BLE ticks never starve interrupts. */
  cooldown_until_ms = t_now + 1500u;

  if (!ok) {
    if (has_cached && ((t_now - last_ok_ms) < 5000u)) {
      *temp_x100 = cached_temp_x100;
      *rh_x100 = cached_rh_x100;
      return DA_C2_SENSOR_OK;
    }
    has_cached = false;
    return DA_C2_SENSOR_TIMEOUT;
  }
  if (!da_c2_dht11_decode(raw, temp_x100, rh_x100)) {
    return DA_C2_SENSOR_CHECKSUM;
  }
  cached_temp_x100 = *temp_x100;
  cached_rh_x100 = *rh_x100;
  last_ok_ms = t_now;
  has_cached = true;
  return DA_C2_SENSOR_OK;
}
