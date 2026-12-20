#include "beacon_protocol.h"
#include <string.h>

void da_c2_put_u16(uint8_t *p, uint16_t n)
{
  p[0] = (uint8_t)n;
  p[1] = (uint8_t)(n >> 8);
}

uint16_t da_c2_get_u16(const uint8_t *p)
{
  return (uint16_t)(p[0] | ((uint16_t)p[1] << 8));
}

void da_c2_mfg_payload_pack(const da_c2_beacon_payload *in,
                            uint8_t out[DA_C2_MFG_PAYLOAD_SIZE])
{
  int16_t val2 = (in->sensor_type == DA_C2_SENSOR_TYPE_MPU6050)
                 ? in->sht_rh_i16
                 : (int16_t)in->sht_rh;

  out[0] = (uint8_t)((DA_C2_VERSION & 0x0Fu) | ((in->node_id & 0x0Fu) << 4));
  out[1] = (uint8_t)((in->sht_status & 0x0Fu) | ((in->sensor_type & 0x0Fu) << 4));
  da_c2_put_u16(out + 2, (uint16_t)in->sht_temp);
  da_c2_put_u16(out + 4, (uint16_t)val2);
  da_c2_put_u16(out + 6, (uint16_t)in->extra_x100);
  out[8] = (uint8_t)in->rssi_1m;
  out[9] = in->pos_x_dm;
  out[10] = in->pos_y_dm;
  out[11] = in->seq;
}

bool da_c2_mfg_payload_unpack(da_c2_beacon_payload *out,
                              const uint8_t *buf,
                              size_t len)
{
  if (!out || !buf || len < DA_C2_MFG_PAYLOAD_SIZE) {
    return false;
  }
  if ((buf[0] & 0x0Fu) != DA_C2_VERSION) {
    return false;
  }
  out->node_id = (uint8_t)((buf[0] >> 4) & 0x0Fu);
  if (out->node_id == 0u) {
    return false;
  }
  out->sht_status = (uint8_t)(buf[1] & 0x0Fu);
  out->sensor_type = (uint8_t)((buf[1] >> 4) & 0x0Fu);
  out->flags = 0u;
  out->sht_temp = (int16_t)da_c2_get_u16(buf + 2);
  out->sht_rh = da_c2_get_u16(buf + 4);
  out->sht_rh_i16 = (int16_t)out->sht_rh;
  out->extra_x100 = (int16_t)da_c2_get_u16(buf + 6);
  out->rssi_1m = (int8_t)buf[8];
  out->pos_x_dm = buf[9];
  out->pos_y_dm = buf[10];
  out->seq = buf[11];
  return true;
}

void da_c2_payload_pack(const da_c2_beacon_payload *in, uint8_t out[DA_C2_SVC_PAYLOAD_SIZE])
{
  out[0] = (uint8_t)((DA_C2_VERSION & 0x0Fu) | ((in->node_id & 0x0Fu) << 4));
  out[1] = (uint8_t)((in->sht_status & 0x0Fu) | ((in->flags & 0x0Fu) << 4));
  da_c2_put_u16(out + 2, (uint16_t)in->sht_temp);
  da_c2_put_u16(out + 4, in->sht_rh);
  out[6] = (uint8_t)in->rssi_1m;
  out[7] = in->pos_x_dm;
  out[8] = in->pos_y_dm;
  out[9] = in->seq;
}

bool da_c2_payload_unpack(da_c2_beacon_payload *out, const uint8_t *buf, size_t len)
{
  if (!out || !buf || len < DA_C2_SVC_PAYLOAD_SIZE) {
    return false;
  }
  if ((buf[0] & 0x0Fu) != DA_C2_VERSION) {
    return false;
  }
  out->node_id = (uint8_t)((buf[0] >> 4) & 0x0Fu);
  if (out->node_id == 0u) {
    return false;
  }
  out->sensor_type = DA_C2_SENSOR_TYPE_AHT20;
  out->sht_status = (uint8_t)(buf[1] & 0x0Fu);
  out->flags = (uint8_t)((buf[1] >> 4) & 0x0Fu);
  out->sht_temp = (int16_t)da_c2_get_u16(buf + 2);
  out->sht_rh = da_c2_get_u16(buf + 4);
  out->sht_rh_i16 = (int16_t)out->sht_rh;
  out->extra_x100 = 0;
  out->rssi_1m = (int8_t)buf[6];
  out->pos_x_dm = buf[7];
  out->pos_y_dm = buf[8];
  out->seq = buf[9];
  return true;
}

void da_c2_build_adv_packet(const da_c2_beacon_payload *in, uint8_t out[DA_C2_ADV_FRAME_SIZE])
{
  static const uint8_t header[21] = {
    2u, 1u, 6u,
    27u, 0x21u,
    0x02u, 0xC2u, 0x26u, 0x20u, 0xACu, 0xB6u, 0xE1u, 0x95u,
    0xAEu, 0x4Du, 0x6Du, 0x76u, 0x72u, 0xD4u, 0x16u, 0x97u
  };
  memcpy(out, header, sizeof(header));
  da_c2_payload_pack(in, out + sizeof(header));
}

static uint8_t crc8_poly31(const uint8_t *p, size_t n, uint8_t init)
{
  uint8_t c = init;
  for (size_t i = 0; i < n; i++) {
    c ^= p[i];
    for (unsigned k = 0; k < 8u; k++) {
      c = (uint8_t)((c << 1) ^ ((c & 0x80u) ? 0x31u : 0u));
    }
  }
  return c;
}

uint8_t da_c2_crc8_sht(const uint8_t *p, size_t n)
{
  return crc8_poly31(p, n, 0x00u);
}

bool da_c2_sht_decode(const uint8_t b[3], bool humidity, int16_t *temp, uint16_t *rh)
{
  uint32_t raw;
  int32_t v;
  if (da_c2_crc8_sht(b, 2) != b[2] || (((b[1] & 2u) != 0) != humidity)) {
    return false;
  }
  raw = ((uint32_t)b[0] << 8 | b[1]) & 0xfffcu;
  if (humidity) {
    v = -600 + (int32_t)((12500ul * raw + 32768ul) / 65536ul);
    if (v < 0) v = 0;
    if (v > 10000) v = 10000;
    *rh = (uint16_t)v;
  } else {
    v = -4685 + (int32_t)((17572ul * raw + 32768ul) / 65536ul);
    *temp = (int16_t)v;
  }
  return true;
}

uint8_t da_c2_crc8_aht20(const uint8_t *data, size_t n)
{
  return crc8_poly31(data, n, 0xFFu);
}

bool da_c2_aht20_decode(const uint8_t raw[7], int16_t *temp_x100, uint16_t *rh_x100)
{
  uint32_t raw_rh;
  uint32_t raw_temp;
  int32_t rh_calc;
  int32_t t_calc;

  if (!raw || !temp_x100 || !rh_x100) {
    return false;
  }
  if ((raw[0] & 0x80u) != 0u) {
    return false; /* Busy bit still set */
  }
  if (da_c2_crc8_aht20(raw, 6u) != raw[6]) {
    return false;
  }

  raw_rh = ((uint32_t)raw[1] << 12) | ((uint32_t)raw[2] << 4) | ((uint32_t)raw[3] >> 4);
  raw_temp = (((uint32_t)raw[3] & 0x0Fu) << 16) | ((uint32_t)raw[4] << 8) | (uint32_t)raw[5];

  rh_calc = (int32_t)(((uint64_t)raw_rh * 10000ULL + 524288ULL) >> 20);
  if (rh_calc < 0) rh_calc = 0;
  if (rh_calc > 10000) rh_calc = 10000;

  t_calc = (int32_t)(((uint64_t)raw_temp * 20000ULL + 524288ULL) >> 20) - 5000;

  *rh_x100 = (uint16_t)rh_calc;
  *temp_x100 = (int16_t)t_calc;
  return true;
}

bool da_c2_dht11_decode(const uint8_t raw[5], int16_t *temp_x100, uint16_t *rh_x100)
{
  uint8_t sum;
  int32_t rh_dec;
  int32_t t_dec;
  int32_t temp;

  if (!raw || !temp_x100 || !rh_x100) {
    return false;
  }
  sum = (uint8_t)(raw[0] + raw[1] + raw[2] + raw[3]);
  if (sum != raw[4]) {
    return false;
  }

  rh_dec = (raw[1] < 10u) ? (int32_t)raw[1] : 0;
  t_dec = ((raw[3] & 0x7Fu) < 10u) ? (int32_t)(raw[3] & 0x7Fu) : 0;

  *rh_x100 = (uint16_t)(raw[0] * 100 + rh_dec * 10);
  temp = (int32_t)raw[2] * 100 + t_dec * 10;
  if ((raw[3] & 0x80u) != 0u) {
    temp = -temp;
  }
  *temp_x100 = (int16_t)temp;
  return true;
}
