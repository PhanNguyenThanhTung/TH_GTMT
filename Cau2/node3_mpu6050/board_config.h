#ifndef NODE3_BOARD_CONFIG_H
#define NODE3_BOARD_CONFIG_H

/* Node 3: MPU6050 via I2C0 (SCL = PB00 / EXP_7, SDA = PB01 / EXP_9, AD0 = GND -> 0x68). */
#define DA_BEACON_NODE_ID     3u
#define DA_NODE_POS_X_DM      80u
#define DA_NODE_POS_Y_DM      0u
#define DA_NODE_ADV_NAME      "DA26_N3"
#define DA_BEACON_RSSI_1M     (-48)

#define DA_SAMPLE_INTERVAL_MS 100u
#define DA_ADV_INTERVAL_MS    100u

#endif /* NODE3_BOARD_CONFIG_H */
