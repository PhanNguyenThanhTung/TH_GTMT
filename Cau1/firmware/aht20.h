#ifndef AHT20_H
#define AHT20_H

#include <stdbool.h>
#include <stdint.h>

#define AHT20_ADDRESS 0x38u

typedef struct {
  int16_t temp_x100;   /* Temperature in 0.01 deg C */
  uint16_t rh_x100;    /* Relative humidity in 0.01 %RH */
} aht20_data_t;

bool aht20_init(void);
uint8_t aht20_read(aht20_data_t *out);

#endif /* AHT20_H */
