#ifndef NODE2_BOARD_CONFIG_H
#define NODE2_BOARD_CONFIG_H

#include "em_gpio.h"

/* Node 2: DHT11 single-wire signal connected to EXP_6 (PC01 on BRD4180B / WSTK). */
#define DA_BEACON_NODE_ID     2u
#define DA_NODE_POS_X_DM      80u
#define DA_NODE_POS_Y_DM      80u
#define DA_NODE_ADV_NAME      "DA26_N2"
#define DA_BEACON_RSSI_1M     (-48)

#define DHT11_PORT            gpioPortC
#define DHT11_PIN             1u

#define DA_SAMPLE_INTERVAL_MS 100u
#define DA_ADV_INTERVAL_MS    100u

#endif /* NODE2_BOARD_CONFIG_H */
