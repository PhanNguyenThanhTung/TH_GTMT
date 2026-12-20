#ifndef MPU6050_H
#define MPU6050_H

#include <stdbool.h>
#include <stdint.h>

typedef struct {
  float x_gyro;
  float y_gyro;
  float z_gyro;
} mpu6050_gyro_t;

typedef struct {
  int16_t raw;
  float celsius;
} mpu6050_temperature_t;

typedef struct {
  float x_accel;
  float y_accel;
  float z_accel;
} mpu6050_accel_t;

/* AD0 tied to GND (0) -> 7-bit I2C address 0x68. */
#define MPU6050_I2C_ADDRESS 0x68u

bool mpu6050_init(void);
bool mpu6050_read_gyro(mpu6050_gyro_t *gyro);
bool mpu6050_read_temperature(mpu6050_temperature_t *temp);
bool mpu6050_read_accel(mpu6050_accel_t *accel);

/** Read tilt angles AngleX/AngleY (0.01 deg) and chip temperature (0.01 C); returns DA_C2_SENSOR_*. */
uint8_t mpu6050_read_telemetry(int16_t *angle_x_cdeg,
                               int16_t *angle_y_cdeg,
                               int16_t *temp_cdeg);

#endif /* MPU6050_H */
