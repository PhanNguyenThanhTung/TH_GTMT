# Đồ án 2026 - Câu 2: Hệ thống Định vị Trong nhà sử dụng Quảng bá BLE

Triển khai **Câu 2 (`Đồ án 2026.pdf`, trang 3-4)** với 3 bộ phát BLE Beacon cố định (`BRD4180B` + `BRD4001A`), tuân theo cú pháp SDK 2024.6.2 và tài liệu/code mẫu trong `Lab_and_code/` (`CustomAdv_t`, `I2CSPM`, `TIMER0` Lab 4, `GLIB/DMD` LCD SPI).

## 1. Cấu trúc thư mục `Cau2/`
- `common/`: Thư viện dùng chung cho cả 3 project:
  - `beacon_protocol.h/.c`: Đóng gói/giải mã payload 12-byte trong Manufacturer Specific Data (`0x02FF`) cho AHT20, DHT11 và MPU6050 (giữ tương thích ngược 10-byte Service Data).
  - `custom_adv.h/.c`: Cấu trúc `CustomAdv_t`, `fill_adv_packet`, `start_adv`, `update_adv_data` theo `Lab_and_code/Source Code/ADV/`.
  - `i2c.h/.c`: Hàm `i2c_write`, `i2c_read`, `i2c_write_read`, `i2c_write_register`, `i2c_read_registers` theo `Lab_and_code/Source Code/I2C/`.
  - `beacon_lcd.h/.c`: Hiển thị WSTK LCD (`DMD_init`, `GLIB_drawStringOnLine`, `DMD_updateDisplay`) theo `Lab_and_code/Source Code/SPI/app_lcd.c`.
- `node1_aht20/` (`DoAn2026_Cau2_Node1.slcp`, `DA26_N1`, `(0.0, 8.0) m`):
  - Kết nối cảm biến **AHT20** qua **I2C0** (`PB00` = SCL / `EXP_7`, `PB01` = SDA / `EXP_9`, addr `0x38`), đo nhiệt độ & độ ẩm.
- `node2_dht11/` (`DoAn2026_Cau2_Node2.slcp`, `DA26_N2`, `(8.0, 8.0) m`):
  - Kết nối cảm biến **DHT11** qua chân **`EXP_6` (`PC01`)**, đo xung micro-giây bằng `TIMER0` (Lab 4), trả về nhiệt độ & độ ẩm.
- `node3_mpu6050/` (`DoAn2026_Cau2_Node3.slcp`, `DA26_N3`, `(8.0, 0.0) m`):
  - Kết nối cảm biến **MPU6050** qua **I2C0** (`PB00` = SCL, `PB01` = SDA) với **`AD0 = 0` (`0x68`)**, hoàn thiện đầy đủ driver từ `Lab_and_code/Source Code/I2C/mpu6050.c` và công thức góc nghiêng `AngleX`, `AngleY`.
- `positioning/`:
  - `map_config.json`: Bản đồ `8 x 8 m` gồm 4 phòng (`Phòng 1..4`) và tọa độ 3 Node.
  - `ips_engine.py`: Giải mã `CustomAdv_t` (`0x02FF`), lọc EMA RSSI, Log-Distance, Trilateration 2D (Least-Squares + Gauss-Newton) và ánh xạ phòng.
- `app/`: `ips_desktop.py`, `run_linux.sh`, `run_windows.bat` (chế độ `--sim` và BLE thật) + `mobile_android/README.md`.
- `tests/`: `test_cau2.py` (C/Python protocol + IPS) và `check_cau2_firmware.py` (compile-check cả 3 firmware với `arm-none-eabi-gcc` + SDK `simplicity_sdk_5`).

## 2. Chạy thử giao diện định vị và kiểm thử
```bash
./Cau2/app/run_linux.sh --sim
python3 -B Cau2/tests/check_cau2_firmware.py
python3 -B Cau2/tests/test_cau2.py
```
