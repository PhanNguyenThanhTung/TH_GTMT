#ifndef NODE1_AHT20_H
#define NODE1_AHT20_H

#include <stdbool.h>
#include <stdint.h>

#define AHT20_I2C_ADDRESS 0x38u

bool aht20_init(void);
uint8_t aht20_read(int16_t *temp_x100, uint16_t *rh_x100);

#endif /* NODE1_AHT20_H */
