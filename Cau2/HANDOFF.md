# HANDOFF - Câu 2 (3 Node BLE Beacon + IPS)

## Trạng thái hiện tại
Đã tách và hoàn thiện **3 thư mục project Simplicity Studio 5** tương ứng 3 thiết bị vật lý, dùng chung lớp giao thức/driver trong `Cau2/common/`:
1. `Cau2/node1_aht20/` (`DoAn2026_Cau2_Node1.slcp`): `DA26_N1`, vị trí `(0.0, 8.0) m`, **AHT20** qua **I2C0** (`PB00`/`PB01`, addr `0x38`).
2. `Cau2/node2_dht11/` (`DoAn2026_Cau2_Node2.slcp`): `DA26_N2`, vị trí `(8.0, 8.0) m`, **DHT11** qua **`EXP_6` (`PC01`)**, dùng `TIMER0` theo Lab 4.
3. `Cau2/node3_mpu6050/` (`DoAn2026_Cau2_Node3.slcp`): `DA26_N3`, vị trí `(8.0, 0.0) m`, **MPU6050** qua **I2C0** (`PB00`/`PB01`), **`AD0 = 0` (`0x68`)**, đọc `AngleX`, `AngleY` và nhiệt độ chip.

## Quy trình Build & Nạp trong Simplicity Studio 5 (SDK 2024.6.2)
1. Mở từng file `.slcp` trong SS5 (**File -> Open Project File**):
   - `Cau2/node1_aht20/DoAn2026_Cau2_Node1.slcp`
   - `Cau2/node2_dht11/DoAn2026_Cau2_Node2.slcp`
   - `Cau2/node3_mpu6050/DoAn2026_Cau2_Node3.slcp`
2. Với mỗi project: **Force Generation** -> **Build** -> **Flash** vào kit `BRD4180B + BRD4001A` tương ứng.
3. Mở **VCOM Serial (115200 bps)** hoặc quan sát **WSTK LCD** để kiểm tra log khởi tạo và giá trị cảm biến phát qua quảng bá `CustomAdv_t` (Company ID `0x02FF`).
4. Hiệu chuẩn `DA_BEACON_RSSI_1M` tại khoảng cách `1.0 m` trong `board_config.h` và `positioning/map_config.json` nếu môi trường phòng có suy hao khác `-55 dBm` / `n = 2.2`.
