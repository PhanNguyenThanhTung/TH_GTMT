#include "sensor_math.h"

bool da_aht20_decode(const uint8_t raw[7], int16_t *temp_x100, uint16_t *rh_x100)
{
  uint32_t raw_rh;
  uint32_t raw_t;
  uint32_t rh;
  int32_t temp;

  if (raw == NULL || temp_x100 == NULL || rh_x100 == NULL) {
    return false;
  }
  /* Bit 7 = busy (must be 0), Bit 3 = calibrated (must be 1) */
  if ((raw[0] & 0x80u) != 0u || (raw[0] & 0x08u) == 0u) {
    return false;
  }
  if (da_crc8_aht20(raw, 6u) != raw[6]) {
    return false;
  }

  raw_rh = ((uint32_t)raw[1] << 12u)
           | ((uint32_t)raw[2] << 4u)
           | ((uint32_t)raw[3] >> 4u);
  raw_t = (((uint32_t)(raw[3] & 0x0Fu)) << 16u)
          | ((uint32_t)raw[4] << 8u)
          | (uint32_t)raw[5];

  rh = (uint32_t)(((uint64_t)raw_rh * 10000u) >> 20u);
  if (rh > 10000u) {
    rh = 10000u;
  }
  temp = (int32_t)((((int64_t)raw_t * 20000) >> 20) - 5000);
  if (temp < -4000) {
    temp = -4000;
  } else if (temp > 8500) {
    temp = 8500;
  }

  *rh_x100 = (uint16_t)rh;
  *temp_x100 = (int16_t)temp;
  return true;
}

void da_bme280_unpack_calib(da_bme280_calib *cal,
                            const uint8_t tp_buf[26],
                            const uint8_t h_buf[7],
                            bool has_hum)
{
  if (cal == NULL || tp_buf == NULL) {
    return;
  }

  cal->dig_t1 = da_get_u16(tp_buf + 0);
  cal->dig_t2 = (int16_t)da_get_u16(tp_buf + 2);
  cal->dig_t3 = (int16_t)da_get_u16(tp_buf + 4);
  cal->dig_p1 = da_get_u16(tp_buf + 6);
  cal->dig_p2 = (int16_t)da_get_u16(tp_buf + 8);
  cal->dig_p3 = (int16_t)da_get_u16(tp_buf + 10);
  cal->dig_p4 = (int16_t)da_get_u16(tp_buf + 12);
  cal->dig_p5 = (int16_t)da_get_u16(tp_buf + 14);
  cal->dig_p6 = (int16_t)da_get_u16(tp_buf + 16);
  cal->dig_p7 = (int16_t)da_get_u16(tp_buf + 18);
  cal->dig_p8 = (int16_t)da_get_u16(tp_buf + 20);
  cal->dig_p9 = (int16_t)da_get_u16(tp_buf + 22);
  cal->dig_h1 = tp_buf[25];

  if (has_hum && h_buf != NULL) {
    cal->dig_h2 = (int16_t)da_get_u16(h_buf + 0);
    cal->dig_h3 = h_buf[2];
    cal->dig_h4 = (int16_t)(((uint16_t)h_buf[3] << 4u) | (uint16_t)(h_buf[4] & 0x0Fu));
    cal->dig_h5 = (int16_t)(((uint16_t)h_buf[5] << 4u) | (uint16_t)((h_buf[4] >> 4u) & 0x0Fu));
    cal->dig_h6 = (int8_t)h_buf[6];
  } else {
    cal->dig_h1 = 0u;
    cal->dig_h2 = 0;
    cal->dig_h3 = 0u;
    cal->dig_h4 = 0;
    cal->dig_h5 = 0;
    cal->dig_h6 = 0;
  }
}

bool da_bme280_compensate(const da_bme280_calib *cal,
                          int32_t adc_t,
                          int32_t adc_p,
                          int32_t adc_h,
                          bool has_hum,
                          int16_t *temp_x100,
                          uint32_t *press_pa,
                          uint16_t *rh_x100)
{
  int32_t var1;
  int32_t var2;
  int32_t t_fine;
  int32_t t_cdeg;
  int64_t p_var1;
  int64_t p_var2;
  int64_t p;

  if (cal == NULL || temp_x100 == NULL || press_pa == NULL || rh_x100 == NULL) {
    return false;
  }
  if (cal->dig_t1 == 0u || cal->dig_p1 == 0u) {
    return false;
  }
  /* 0x80000 indicates measurement was skipped / sensor unconfigured */
  if (adc_t == 0x80000 || adc_p == 0x80000) {
    return false;
  }

  /* 1. Temperature compensation (0.01 deg C) */
  var1 = ((((adc_t >> 3) - ((int32_t)cal->dig_t1 << 1))) * ((int32_t)cal->dig_t2)) >> 11;
  var2 = (((((adc_t >> 4) - ((int32_t)cal->dig_t1))
            * ((adc_t >> 4) - ((int32_t)cal->dig_t1))) >> 12)
          * ((int32_t)cal->dig_t3)) >> 14;
  t_fine = var1 + var2;
  t_cdeg = (t_fine * 5 + 128) >> 8;
  if (t_cdeg < -4000) {
    t_cdeg = -4000;
  } else if (t_cdeg > 8500) {
    t_cdeg = 8500;
  }
  *temp_x100 = (int16_t)t_cdeg;

  /* 2. Pressure compensation (Pascal, 64-bit Bosch integer formula) */
  p_var1 = (int64_t)t_fine - 128000;
  p_var2 = p_var1 * p_var1 * (int64_t)cal->dig_p6;
  p_var2 = p_var2 + ((p_var1 * (int64_t)cal->dig_p5) << 17);
  p_var2 = p_var2 + (((int64_t)cal->dig_p4) << 35);
  p_var1 = ((p_var1 * p_var1 * (int64_t)cal->dig_p3) >> 8)
           + ((p_var1 * (int64_t)cal->dig_p2) << 12);
  p_var1 = (((((int64_t)1) << 47) + p_var1)) * ((int64_t)cal->dig_p1) >> 33;
  if (p_var1 == 0) {
    return false;
  }
  p = 1048576 - adc_p;
  p = (((p << 31) - p_var2) * 3125) / p_var1;
  p_var1 = (((int64_t)cal->dig_p9) * (p >> 13) * (p >> 13)) >> 25;
  p_var2 = (((int64_t)cal->dig_p8) * p) >> 19;
  p = ((p + p_var1 + p_var2) >> 8) + (((int64_t)cal->dig_p7) << 4);
  if (p < 0) {
    return false;
  }
  *press_pa = (uint32_t)(p >> 8);

  /* 3. Humidity compensation (BME280 only, 0.01 %RH) */
  if (has_hum && adc_h != 0x8000) {
    int32_t v = t_fine - 76800;
    v = (((((adc_h << 14) - (((int32_t)cal->dig_h4) << 20)
            - (((int32_t)cal->dig_h5) * v)) + 16384) >> 15)
         * (((((((v * ((int32_t)cal->dig_h6)) >> 10)
                * (((v * ((int32_t)cal->dig_h3)) >> 11) + 32768)) >> 10)
              + 2097152) * ((int32_t)cal->dig_h2) + 8192) >> 14));
    v = v - (((((v >> 15) * (v >> 15)) >> 7) * ((int32_t)cal->dig_h1)) >> 4);
    if (v < 0) {
      v = 0;
    } else if (v > 419430400) {
      v = 419430400;
    }
    uint32_t rh_q22 = (uint32_t)(v >> 12);
    uint32_t rh = (rh_q22 * 100u + 512u) >> 10u;
    if (rh > 10000u) {
      rh = 10000u;
    }
    *rh_x100 = (uint16_t)rh;
  } else {
    *rh_x100 = 0u;
  }

  return true;
}

const char *da_bme280_chip_name(uint8_t chip_id)
{
  if (chip_id == DA_CHIP_ID_BME280) {
    return "BME280";
  }
  if (chip_id == DA_CHIP_ID_BMP280 || chip_id == 0x56u || chip_id == 0x57u) {
    return "BMP280";
  }
  return "Unknown";
}
