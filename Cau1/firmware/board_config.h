#ifndef DA_BOARD_CONFIG_H
#define DA_BOARD_CONFIG_H

/* Pinout verified for BRD4180B (EFR32MG21A020F1024IM32) + BRD4001A WSTK:
 *   Power / Ground : 3V3 = EXP_20, GND = EXP_1 (3.3 V logic only)
 *   USART0 (VCOM)  : PA05 (TX / EXP_12), PA06 (RX / EXP_14)
 *   MemLCD (USART2): PC00 (SI / EXP_4), PC02 (SCLK / EXP_8),
 *                    PC03 (SCS / EXP_10, active HIGH), PA00 (EXTCOMIN)
 *
 * Sensor 1 - AHT20 (I2C0, Lab 2 pinout, address 0x38):
 *   - VCC -> EXP_20 (3V3)
 *   - GND -> EXP_1  (GND)
 *   - SCL -> EXP_7  (PB00)
 *   - SDA -> EXP_9  (PB01)
 *
 * Sensor 2 - GY-BME/BMP280 (SPI USART2 Mode 0, Lab 3 bus + own CSB):
 *   - VCC -> EXP_20 (3V3)
 *   - GND -> EXP_1  (GND)
 *   - SCL -> EXP_8  (PC02 / SPI_CLK)
 *   - SDA -> EXP_4  (PC00 / SPI_MOSI)
 *   - SDO -> EXP_6  (PC01 / SPI_MISO)
 *   - CSB -> EXP_11 (PD02 / active LOW; MemLCD uses PC03 active HIGH)
 */
#ifndef DA_WIRING_VERIFIED
#define DA_WIRING_VERIFIED 1
#endif

/* Sensor 1: AHT20 I2C 7-bit address */
#define AHT20_I2C_ADDRESS      0x38u

/* Sensor 2: GY-BME/BMP280 SPI (USART2 Mode 0, 1.1 MHz compatible with MemLCD) */
#define DA_BME280_SPI_PERIPH   USART2
#define DA_BME280_SPI_NO       2u
#define DA_BME280_SPI_BAUDRATE 1100000u
#define DA_BME280_MOSI_PORT    gpioPortC
#define DA_BME280_MOSI_PIN     0u
#define DA_BME280_MISO_PORT    gpioPortC
#define DA_BME280_MISO_PIN     1u
#define DA_BME280_SCK_PORT     gpioPortC
#define DA_BME280_SCK_PIN      2u
#define DA_BME280_CS_PORT      gpioPortD
#define DA_BME280_CS_PIN       2u

#endif /* DA_BOARD_CONFIG_H */
