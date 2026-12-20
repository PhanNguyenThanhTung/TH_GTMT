# Đồ án Môn học 2026 — Thực hành Giao tiếp Máy tính & Thu nhận Dữ liệu

Thư mục dự án được chia thành 2 phần theo đề `Đồ án 2026.pdf`:

- **[Cau1/](Cau1/README.md)**: Hệ thống thu nhận 2 cảm biến (`HTU21D` I2C + `RC522` SPI) trên `EFR32xG21` (`BRD4180B` + `BRD4001A`), Memory LCD, UART COBS/CRC16, ứng dụng PC viết bằng C (Windows & Linux) lưu SQLite + Supabase F4, và ứng dụng Desktop quét/giải mã BLE (`ble_scanner/` + `BleScanner.exe`).
- **[Cau2/](Cau2/README.md)**: Phát triển thành hệ thống **định vị trong nhà sử dụng quảng bá BLE** với 3 Beacon `EFR32xG21`, thuật toán lọc RSSI + Trilateration 2D, bản đồ 4 phòng và app kiểm thử/mô phỏng đa nền tảng.
