# App Điện thoại Android (APK) cho Câu 2 - Định vị trong nhà BLE

Ứng dụng Android (`com.doan2026.ips`, hỗ trợ Android 8.0 đến Android 14+, API 26-34) triển khai đầy đủ giao diện và thuật toán theo **Đồ án 2026 - Câu 2**:

- **Quét 3 BLE Beacon cố định:** `DA26_N1` (AHT20, `(0, 8)`), `DA26_N2` (DHT11, `(8, 8)`), `DA26_N3` (MPU6050, `(8, 0)`), giải mã Manufacturer Data `0x02FF` (12 byte khớp `Cau2/common/beacon_protocol.c`) và hỗ trợ dự phòng Service Data 10 byte (`9716d472-766d-4dae-95e1-b6ac2026c202`).
- **Định vị & bản đồ 4 phòng trực quan:** Lưới tọa độ `8 x 8 m` (Phòng 1..4), 3 thiết bị BLE (chấm xanh lá + sóng BLE + vòng tròn RSSI), vị trí người dùng (chấm đỏ + tọa độ `(x, y)`), chú thích và tự động tô nổi phòng hiện tại.
- **Theo dõi 3 cảm biến trực tiếp:** Nhiệt độ/độ ẩm (AHT20, DHT11), góc nghiêng `AngleX`/`AngleY` và nhiệt độ chip (MPU6050), kèm chế độ **Mô phỏng** (chạm/kéo trên bản đồ) và hộp thoại **Hiệu chuẩn** (`RSSI @ 1m`, `n`, `EMA alpha`).

## File APK đã build sẵn
- `Cau2/app/mobile_android/dist/DoAn2026_Cau2_IPS.apk`

## Build lại APK và chạy kiểm thử trên Linux
```bash
chmod +x Cau2/app/mobile_android/build_apk.sh Cau2/app/mobile_android/test_java.sh
./Cau2/app/mobile_android/test_java.sh
./Cau2/app/mobile_android/build_apk.sh
```

## Cài đặt lên điện thoại Android
- Cách 1 (qua cáp USB bật USB Debugging):
  ```bash
  adb install -r Cau2/app/mobile_android/dist/DoAn2026_Cau2_IPS.apk
  ```
- Cách 2: Copy file `DoAn2026_Cau2_IPS.apk` vào điện thoại rồi mở cài đặt trực tiếp (cho phép "Cài đặt ứng dụng không rõ nguồn gốc").
