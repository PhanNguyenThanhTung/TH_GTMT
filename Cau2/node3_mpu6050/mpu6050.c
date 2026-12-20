/***************************************************************************//**
 * @file mpu6050.c
 * @brief MPU6050 I2C driver (AD0 = 0 -> 0x68) completed from Lab 2 / I2C sample.
 ******************************************************************************/
#include "mpu6050.h"
#include "beacon_protocol.h"
#include "i2c.h"
#include "sl_sleeptimer.h"
#include <math.h>
#include <stddef.h>

#define MPU6050_REG_SMPLRT_DIV      0x19u
#define MPU6050_REG_CONFIG          0x1Au
#define MPU6050_REG_GYRO_CONFIG     0x1Bu
#define MPU6050_REG_ACCEL_CONFIG    0x1Cu
#define MPU6050_REG_ACCEL_XOUT_H    0x3Bu
#define MPU6050_REG_TEMP_OUT_H      0x41u
#define MPU6050_REG_GYRO_XOUT_H     0x43u
#define MPU6050_REG_PWR_MGMT_1      0x6Bu
#define MPU6050_REG_WHO_AM_I        0x75u

#define MPU6050_WHO_AM_I_VALUE      0x68u
#define MPU6050_GYRO_SENSITIVITY    131.0f
#define MPU6050_ACCEL_SENSITIVITY   16384.0f
#define RAD_TO_DEG                  57.2957795f

static bool mpu_ready = false;

static int16_t combine_be_i16(uint8_t msb, uint8_t lsb)
{
  return (int16_t)(((uint16_t)msb << 8u) | (uint16_t)lsb);
}

static int16_t clamp_float_to_i16(float value)
{
  if (value > 32767.0f) {
    return 32767;
  }
  if (value < -32768.0f) {
    return -32768;
  }
  return (int16_t)(value >= 0.0f ? (value + 0.5f) : (value - 0.5f));
}

bool mpu6050_init(void)
{
  uint8_t who_am_i = 0u;

  sl_sleeptimer_delay_millisecond(50u);

  if (i2c_read_registers(MPU6050_I2C_ADDRESS, MPU6050_REG_WHO_AM_I, &who_am_i, 1u) != i2cTransferDone) {
    mpu_ready = false;
    return false;
  }
  if ((who_am_i & 0x7Eu) != MPU6050_WHO_AM_I_VALUE) {
    mpu_ready = false;
    return false;
  }

  /* Wake up device and select 8 MHz internal oscillator. */
  if (i2c_write_register(MPU6050_I2C_ADDRESS, MPU6050_REG_PWR_MGMT_1, 0x00u) != i2cTransferDone) {
    mpu_ready = false;
    return false;
  }
  /* Sample rate divider = 7 (1 kHz rate when DLPF = 0). */
  if (i2c_write_register(MPU6050_I2C_ADDRESS, MPU6050_REG_SMPLRT_DIV, 0x07u) != i2cTransferDone) {
    mpu_ready = false;
    return false;
  }
  /* DLPF disabled / default bandwidth. */
  if (i2c_write_register(MPU6050_I2C_ADDRESS, MPU6050_REG_CONFIG, 0x00u) != i2cTransferDone) {
    mpu_ready = false;
    return false;
  }
  /* Gyro full-scale range +-250 deg/s (131 LSB/deg/s). */
  if (i2c_write_register(MPU6050_I2C_ADDRESS, MPU6050_REG_GYRO_CONFIG, 0x00u) != i2cTransferDone) {
    mpu_ready = false;
    return false;
  }
  /* Accel full-scale range +-2 g (16384 LSB/g). */
  if (i2c_write_register(MPU6050_I2C_ADDRESS, MPU6050_REG_ACCEL_CONFIG, 0x00u) != i2cTransferDone) {
    mpu_ready = false;
    return false;
  }

  mpu_ready = true;
  return true;
}

bool mpu6050_read_gyro(mpu6050_gyro_t *gyro)
{
  uint8_t buffer[6];

  if (gyro == NULL) {
    return false;
  }
  if (i2c_read_registers(MPU6050_I2C_ADDRESS, MPU6050_REG_GYRO_XOUT_H, buffer, 6u) != i2cTransferDone) {
    return false;
  }

  gyro->x_gyro = (float)combine_be_i16(buffer[0], buffer[1]) / MPU6050_GYRO_SENSITIVITY;
  gyro->y_gyro = (float)combine_be_i16(buffer[2], buffer[3]) / MPU6050_GYRO_SENSITIVITY;
  gyro->z_gyro = (float)combine_be_i16(buffer[4], buffer[5]) / MPU6050_GYRO_SENSITIVITY;
  return true;
}

bool mpu6050_read_temperature(mpu6050_temperature_t *temp)
{
  uint8_t buffer[2];

  if (temp == NULL) {
    return false;
  }
  if (i2c_read_registers(MPU6050_I2C_ADDRESS, MPU6050_REG_TEMP_OUT_H, buffer, 2u) != i2cTransferDone) {
    return false;
  }

  temp->raw = combine_be_i16(buffer[0], buffer[1]);
  temp->celsius = ((float)temp->raw / 340.0f) + 36.53f;
  return true;
}

bool mpu6050_read_accel(mpu6050_accel_t *accel)
{
  uint8_t buffer[6];

  if (accel == NULL) {
    return false;
  }
  if (i2c_read_registers(MPU6050_I2C_ADDRESS, MPU6050_REG_ACCEL_XOUT_H, buffer, 6u) != i2cTransferDone) {
    return false;
  }

  accel->x_accel = (float)combine_be_i16(buffer[0], buffer[1]) / MPU6050_ACCEL_SENSITIVITY;
  accel->y_accel = (float)combine_be_i16(buffer[2], buffer[3]) / MPU6050_ACCEL_SENSITIVITY;
  accel->z_accel = (float)combine_be_i16(buffer[4], buffer[5]) / MPU6050_ACCEL_SENSITIVITY;
  return true;
}

uint8_t mpu6050_read_telemetry(int16_t *angle_x_cdeg,
                               int16_t *angle_y_cdeg,
                               int16_t *temp_cdeg)
{
  mpu6050_accel_t accel;
  mpu6050_temperature_t temp;
  float angle_x;
  float angle_y;

  if (!mpu_ready && !mpu6050_init()) {
    return DA_C2_SENSOR_BUS_ERROR;
  }
  if (!mpu6050_read_accel(&accel) || !mpu6050_read_temperature(&temp)) {
    mpu_ready = false;
    return DA_C2_SENSOR_BUS_ERROR;
  }

  /* Same tilt-angle formula as Lab_and_code/Source Code/I2C/main.c. */
  angle_x = atan2f(accel.y_accel,
                   sqrtf(accel.x_accel * accel.x_accel + accel.z_accel * accel.z_accel)) * RAD_TO_DEG;
  angle_y = atan2f(-accel.x_accel,
                   sqrtf(accel.y_accel * accel.y_accel + accel.z_accel * accel.z_accel)) * RAD_TO_DEG;

  if (angle_x_cdeg != NULL) {
    *angle_x_cdeg = clamp_float_to_i16(angle_x * 100.0f);
  }
  if (angle_y_cdeg != NULL) {
    *angle_y_cdeg = clamp_float_to_i16(angle_y * 100.0f);
  }
  if (temp_cdeg != NULL) {
    *temp_cdeg = clamp_float_to_i16(temp.celsius * 100.0f);
  }
  return DA_C2_SENSOR_OK;
}
