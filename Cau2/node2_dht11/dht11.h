#ifndef DHT11_H
#define DHT11_H

#include <stdbool.h>
#include <stdint.h>

/** Initialize GPIO (EXP_6) and TIMER0 microsecond counter per Lab 4. */
bool dht11_init(void);

/** Read DHT11 temperature (0.01 C) and relative humidity (0.01 %RH); returns DA_C2_SENSOR_*. */
uint8_t dht11_read(int16_t *temp_x100, uint16_t *rh_x100);

#endif /* DHT11_H */
