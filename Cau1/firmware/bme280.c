/***************************************************************************//**
 * @file bme280.c
 * @brief GY-BME280 / GY-BMP280 SPI driver on USART2 (Lab 3 SPI style).
 *        Auto-detects BME280 (0x60: T + P + RH) and BMP280 (0x58: T + P).
 ******************************************************************************/
#include "bme280.h"

#include "sl_component_catalog.h"
#include "board_config.h"
#include "protocol.h"
#include "sensor_math.h"
#include <string.h>

#if DA_WIRING_VERIFIED
#include "em_gpio.h"
#include "em_usart.h"
#if defined(SL_CATALOG_CLOCK_MANAGER_PRESENT)
#include "sl_clock_manager.h"
#else
#include "em_cmu.h"
#endif
#include "sl_sleeptimer.h"
#include "sl_udelay.h"

/* BME280 / BMP280 Register Map */
#define BME280_REG_CALIB_TP_START  0x88u  /* 26 bytes: 0x88..0xA1 */
#define BME280_REG_CHIP_ID         0xD0u  /* 0x60 = BME280, 0x58 = BMP280 */
#define BME280_REG_SOFT_RESET      0xE0u  /* Write 0xB6 to reset */
#define BME280_REG_CALIB_H_START   0xE1u  /* 7 bytes: 0xE1..0xE7 (BME280 only) */
#define BME280_REG_CTRL_HUM        0xF2u  /* osrs_h[2:0] (BME280 only) */
#define BME280_REG_STATUS          0xF3u  /* bit 3: measuring, bit 0: im_update */
#define BME280_REG_CTRL_MEAS       0xF4u  /* osrs_t[7:5], osrs_p[4:2], mode[1:0] */
#define BME280_REG_CONFIG          0xF5u  /* t_sb[7:5], filter[4:2], spi3w_en[0] */
#define BME280_REG_DATA_START      0xF7u  /* 0xF7..0xFE (8B BME280 / 6B BMP280) */

#define BME280_SOFT_RESET_CMD      0xB6u

/* Local driver state */
static bool bme_ready = false;
static bool spi_initialized = false;
static uint8_t detected_chip_id = DA_CHIP_ID_NONE;
static da_bme280_calib calib;
static uint64_t next_retry_ms = 0u;

static uint64_t bme_now_ms(void)
{
  uint64_t ms = 0u;
  (void)sl_sleeptimer_tick64_to_ms(sl_sleeptimer_get_tick_count64(), &ms);
  return ms;
}

/* Flush RX FIFO before asserting CSB (Lab 3 lcd_spi.c pattern) */
static void bme_spi_rx_flush(void)
{
  while (DA_BME280_SPI_PERIPH->STATUS & USART_STATUS_RXDATAV) {
    (void)USART_Rx(DA_BME280_SPI_PERIPH);
  }
}

static inline void bme_cs_low(void)
{
  USART_TypeDef *usart = DA_BME280_SPI_PERIPH;
  int usart_index = USART_NUM(usart);

  while (!(usart->STATUS & USART_STATUS_TXC)) {
  }
  GPIO->USARTROUTE[usart_index].ROUTEEN = GPIO_USART_ROUTEEN_TXPEN
                                          | GPIO_USART_ROUTEEN_RXPEN
                                          | GPIO_USART_ROUTEEN_CLKPEN;
  usart->CMD = USART_CMD_CLEARRX;
  bme_spi_rx_flush();
  GPIO_PinOutClear(DA_BME280_CS_PORT, DA_BME280_CS_PIN);
  sl_udelay_wait(5u);
}

static inline void bme_cs_high(void)
{
  sl_udelay_wait(5u);
  GPIO_PinOutSet(DA_BME280_CS_PORT, DA_BME280_CS_PIN);
  sl_udelay_wait(5u);
}

static uint8_t bme_spi_xfer(uint8_t tx)
{
  return USART_SpiTransfer(DA_BME280_SPI_PERIPH, tx);
}

/* Initialize USART2 SPI Mode 0 at 1.1 MHz (shared cleanly with MemLCD bus) */
static void bme_spi_init(void)
{
  USART_InitSync_TypeDef init = USART_INITSYNC_DEFAULT;
  USART_TypeDef *usart = DA_BME280_SPI_PERIPH;
  int usart_index = USART_NUM(usart);

#if defined(SL_CATALOG_CLOCK_MANAGER_PRESENT)
  sl_clock_manager_enable_bus_clock(SL_BUS_CLOCK_GPIO);
  sl_clock_manager_enable_bus_clock(SL_BUS_CLOCK_USART2);
#else
  CMU_ClockEnable(cmuClock_GPIO, true);
  CMU_ClockEnable(cmuClock_USART2, true);
#endif

  GPIO_PinModeSet(DA_BME280_SCK_PORT, DA_BME280_SCK_PIN, gpioModePushPull, 0u);
  GPIO_PinModeSet(DA_BME280_MOSI_PORT, DA_BME280_MOSI_PIN, gpioModePushPull, 0u);
  GPIO_PinModeSet(DA_BME280_MISO_PORT, DA_BME280_MISO_PIN, gpioModeInput, 0u);
  GPIO_PinModeSet(DA_BME280_CS_PORT, DA_BME280_CS_PIN, gpioModePushPull, 1u);

  init.baudrate = DA_BME280_SPI_BAUDRATE;
  init.clockMode = usartClockMode0;
  init.msbf = true;
  USART_InitSync(usart, &init);

  GPIO->USARTROUTE[usart_index].TXROUTE = (DA_BME280_MOSI_PORT << _GPIO_USART_TXROUTE_PORT_SHIFT)
                                          | (DA_BME280_MOSI_PIN << _GPIO_USART_TXROUTE_PIN_SHIFT);
  GPIO->USARTROUTE[usart_index].RXROUTE = (DA_BME280_MISO_PORT << _GPIO_USART_RXROUTE_PORT_SHIFT)
                                          | (DA_BME280_MISO_PIN << _GPIO_USART_RXROUTE_PIN_SHIFT);
  GPIO->USARTROUTE[usart_index].CLKROUTE = (DA_BME280_SCK_PORT << _GPIO_USART_CLKROUTE_PORT_SHIFT)
                                           | (DA_BME280_SCK_PIN << _GPIO_USART_CLKROUTE_PIN_SHIFT);
  GPIO->USARTROUTE[usart_index].ROUTEEN = GPIO_USART_ROUTEEN_TXPEN
                                          | GPIO_USART_ROUTEEN_RXPEN
                                          | GPIO_USART_ROUTEEN_CLKPEN;

  spi_initialized = true;
}

/* SPI Write Register: bit 7 = 0 */
static void bme_write_reg(uint8_t reg, uint8_t value)
{
  bme_cs_low();
  (void)bme_spi_xfer((uint8_t)(reg & 0x7Fu));
  (void)bme_spi_xfer(value);
  bme_cs_high();
}

/* SPI Burst Read Registers: bit 7 = 1 */
static void bme_read_regs(uint8_t start_reg, uint8_t *buf, size_t len)
{
  bme_cs_low();
  (void)bme_spi_xfer((uint8_t)(start_reg | 0x80u));
  for (size_t i = 0u; i < len; i++) {
    buf[i] = bme_spi_xfer(0x00u);
  }
  bme_cs_high();
}

static bool bme_id_is_valid(uint8_t id)
{
  return (id == DA_CHIP_ID_BME280)
         || (id == DA_CHIP_ID_BMP280)
         || (id == 0x56u)
         || (id == 0x57u);
}

/* GY-BME280 / GY-BMP280 Initialization */
uint8_t bme280_init(void)
{
  uint8_t id = 0u;
  uint8_t status = 0u;
  uint8_t tp_buf[26] = { 0 };
  uint8_t h_buf[7] = { 0 };
  bool has_hum = false;

  // STEP 1: Initialize SPI interface (USART2, Mode 0, 1.1 MHz)
  if (!spi_initialized) {
    bme_spi_init();
    sl_udelay_wait(50u);
  }

  // STEP 2: Read Chip ID register (0xD0) twice:
  //         1st CSB falling edge switches sensor from power-on I2C to SPI mode.
  bme_read_regs(BME280_REG_CHIP_ID, &id, 1u);
  if (!bme_id_is_valid(id)) {
    sl_udelay_wait(50u);
    bme_read_regs(BME280_REG_CHIP_ID, &id, 1u);
  }
  detected_chip_id = id;
  if (!bme_id_is_valid(id)) {
    bme_ready = false;
    next_retry_ms = bme_now_ms() + 2000u;
    return DA_SENSOR_BUS_ERROR;
  }
  has_hum = (id == DA_CHIP_ID_BME280);

  // STEP 3: Soft reset sensor (0xE0 <- 0xB6) and wait for NVM copy
  bme_write_reg(BME280_REG_SOFT_RESET, BME280_SOFT_RESET_CMD);
  sl_sleeptimer_delay_millisecond(5u);
  for (uint8_t wait = 0u; wait < 20u; wait++) {
    bme_read_regs(BME280_REG_STATUS, &status, 1u);
    if ((status & 0x01u) == 0u) {
      break;
    }
    sl_sleeptimer_delay_millisecond(2u);
  }

  // STEP 4: Read factory calibration coefficients from NVM
  bme_read_regs(BME280_REG_CALIB_TP_START, tp_buf, sizeof(tp_buf));
  if (has_hum) {
    bme_read_regs(BME280_REG_CALIB_H_START, h_buf, sizeof(h_buf));
  }
  da_bme280_unpack_calib(&calib, tp_buf, h_buf, has_hum);

  // STEP 5: Configure oversampling, IIR filter x4, Normal mode
  if (has_hum) {
    bme_write_reg(BME280_REG_CTRL_HUM, 0x01u);  /* osrs_h = x1 */
  }
  bme_write_reg(BME280_REG_CONFIG, 0x10u);      /* t_sb = 0.5 ms, IIR filter = x4, 4-wire SPI */
  bme_write_reg(BME280_REG_CTRL_MEAS, 0x27u);   /* osrs_t = x1, osrs_p = x1, Normal mode */

  bme_ready = true;
  next_retry_ms = 0u;
  return DA_SENSOR_OK;
}

/* Read compensated Temperature (0.01 C), Pressure (Pa), and Humidity (0.01 %) */
uint8_t bme280_read(bme280_data_t *out)
{
  uint8_t raw[8] = { 0 };
  uint8_t id = 0u;
  bool has_hum;
  int32_t adc_p;
  int32_t adc_t;
  int32_t adc_h = 0x8000;

  if (out == NULL) {
    return DA_SENSOR_BUS_ERROR;
  }

  memset(out, 0, sizeof(*out));
  out->chip_id = detected_chip_id;

  if (!bme_ready) {
    if (bme_now_ms() < next_retry_ms) {
      out->chip_id = detected_chip_id;
      return DA_SENSOR_BUS_ERROR;
    }
    if (bme280_init() != DA_SENSOR_OK) {
      out->chip_id = detected_chip_id;
      return DA_SENSOR_BUS_ERROR;
    }
  }

  /* Verify chip still responds on SPI before trusting burst read */
  bme_read_regs(BME280_REG_CHIP_ID, &id, 1u);
  if (id != detected_chip_id || !bme_id_is_valid(id)) {
    bme_ready = false;
    detected_chip_id = id;
    out->chip_id = id;
    next_retry_ms = bme_now_ms() + 2000u;
    return DA_SENSOR_BUS_ERROR;
  }

  has_hum = (detected_chip_id == DA_CHIP_ID_BME280);
  bme_read_regs(BME280_REG_DATA_START, raw, has_hum ? 8u : 6u);

  adc_p = ((int32_t)raw[0] << 12) | ((int32_t)raw[1] << 4) | ((int32_t)raw[2] >> 4);
  adc_t = ((int32_t)raw[3] << 12) | ((int32_t)raw[4] << 4) | ((int32_t)raw[5] >> 4);
  if (has_hum) {
    adc_h = ((int32_t)raw[6] << 8) | (int32_t)raw[7];
  }

  if (!da_bme280_compensate(&calib,
                            adc_t,
                            adc_p,
                            adc_h,
                            has_hum,
                            &out->temp_x100,
                            &out->press_pa,
                            &out->rh_x100)) {
    return DA_SENSOR_PENDING;
  }

  out->chip_id = detected_chip_id;
  return DA_SENSOR_OK;
}

uint8_t bme280_get_chip_id(void)
{
  return detected_chip_id;
}
#else
uint8_t bme280_init(void) { return DA_SENSOR_DISABLED; }
uint8_t bme280_read(bme280_data_t *out)
{
  if (out != NULL) {
    memset(out, 0, sizeof(*out));
  }
  return DA_SENSOR_DISABLED;
}
uint8_t bme280_get_chip_id(void) { return DA_CHIP_ID_NONE; }
#endif
