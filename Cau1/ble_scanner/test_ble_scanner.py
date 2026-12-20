#!/usr/bin/env python3
"""Automated tests for Native Desktop BLE Scanner (Linux GTK3 & Windows Tk)."""

from __future__ import annotations

import py_compile
import struct
import sys
from pathlib import Path

APP_DIR = Path(__file__).resolve().parent
sys.path.insert(0, str(APP_DIR))

from backends import BaseBleBackend
from ble_scanner import DeviceStore
from decoder import (
    DOAN2026_COMPANY_ID,
    DOAN2026_SERVICE_UUID,
    company_name,
    decode_doan2026_mfg_payload,
    decode_doan2026_payload,
    describe_uuid,
    is_doan2026_name,
)


class FakeBackend(BaseBleBackend):
    name = "MockBackend"

    def start(self, on_adv, on_error) -> None:
        pass

    def stop(self) -> None:
        pass

    def inspect_gatt(self, address: str, timeout: float = 12.0):
        return {
            "address": address,
            "connected": True,
            "services": [
                {
                    "uuid": "0000180f-0000-1000-8000-00805f9b34fb",
                    "description": "Battery Service",
                    "characteristics": [
                        {
                            "uuid": "00002a19-0000-1000-8000-00805f9b34fb",
                            "description": "",
                            "properties": ["read"],
                            "value_hex": "64",
                            "value_ascii": "d",
                            "read_error": None,
                        }
                    ],
                }
            ],
        }


def test_syntax_all_modules() -> None:
    for fname in ("decoder.py", "backends.py", "ble_scanner.py", "gui_gtk.py", "gui_tk.py"):
        py_compile.compile(str(APP_DIR / fname), doraise=True)


def test_decoder() -> None:
    payload = struct.pack("<BBhHBBBB", 0x11, 0x11, 2543, 6120, 4, 0xDE, 0xAD, 0xBE)
    d = decode_doan2026_payload(payload)
    assert d is not None
    assert d["version"] == 1 and d["filter"] is True
    assert d["sht_temp_c"] == 25.43 and d["sht_rh_pct"] == 61.2
    assert d["rfid_uid_prefix"] == "DE:AD:BE:..."

    payload_neg = struct.pack("<BBhHBBBB", 0x01, 0x71, -125, 4500, 0, 0, 0, 0)
    d2 = decode_doan2026_payload(payload_neg)
    assert d2 is not None and d2["sht_temp_c"] == -1.25 and d2["rfid_status"] == 7

    assert decode_doan2026_payload(b"\x01") is None
    assert company_name(0x004C) == "Apple"
    assert company_name(0x02FF) == "Silicon Labs"
    assert describe_uuid(DOAN2026_SERVICE_UUID) == "DoAn2026 Sensor Service"
    assert is_doan2026_name("Aim_Radiant_HCMUS") is True
    assert is_doan2026_name("DA2026") is True
    assert is_doan2026_name("BaChangLinhNguLam") is True
    assert is_doan2026_name("BonChangLinhNguLam") is True
    assert is_doan2026_name("OtherDevice") is False

    # CustomAdv_t 14-byte primary AD payload (Company ID 0x02FF, BCD Temp/RH + status + UID[7])
    cadv4 = bytes([0x25, 0x43, 0x61, 0x20, 1, 1, 4, 0xDE, 0xAD, 0xBE, 0xEF, 0, 0, 0])
    dc = decode_doan2026_mfg_payload(cadv4)
    assert dc is not None
    assert dc["format"] == "mfg_02ff_custom_adv"
    assert dc["sht_temp_c"] == 25.43 and dc["sht_rh_pct"] == 61.2
    assert dc["sht_status"] == 1 and dc["rfid_status"] == 1
    assert dc["rfid_uid_prefix"] == "DE:AD:BE:EF" and dc["rfid_uid_len"] == 4

    cadv_nocard = bytes([0x26, 0x10, 0x58, 0x40, 1, 7, 4, 0x12, 0x34, 0x56, 0x78, 0, 0, 0])
    dc2 = decode_doan2026_mfg_payload(cadv_nocard)
    assert dc2 is not None and "Latched" in dc2["rfid_status_text"] and dc2["rfid_uid_prefix"] == "12:34:56:78"

    cadv_err = bytes([0, 0, 0, 0, 4, 7, 0, 0, 0, 0, 0, 0, 0, 0])
    dc3 = decode_doan2026_mfg_payload(cadv_err)
    assert dc3 is not None and dc3["sht_temp_c"] is None and dc3["sht_status"] == 4 and dc3["rfid_uid_prefix"] == "--"

    # Legacy Scan Response (8B / 11B) compatibility
    mfg4 = bytes([0x32, 0x31, 0x31, 0x06, 0xDE, 0xAD, 0xBE, 0xEF])
    dm = decode_doan2026_mfg_payload(mfg4)
    assert dm is not None
    assert dm["format"] == "mfg_02ff_bcd"
    assert dm["sht_temp_c"] == 32.31 and dm["sht_rh_pct"] == 31.06
    assert dm["rfid_uid_prefix"] == "DE:AD:BE:EF" and dm["rfid_uid_len"] == 4

    mfg7_nocard = bytes([0x25, 0x40, 0x60, 0x05, 0, 0, 0, 0, 0, 0, 0])
    dm2 = decode_doan2026_mfg_payload(mfg7_nocard)
    assert dm2 is not None and dm2["sht_temp_c"] == 25.4 and dm2["rfid_status"] == 7 and dm2["rfid_uid_prefix"] == "--"
    assert decode_doan2026_mfg_payload(bytes([0xAF, 0x00, 0x50, 0x00, 1, 2, 3, 4])) is None


def test_store_and_gtk_window() -> None:
    backend = FakeBackend()
    store = DeviceStore(backend)
    payload = struct.pack("<BBhHBBBB", 0x01, 0x11, 2610, 5840, 4, 0x12, 0x34, 0x56)
    store.record_advertisement({
        "address": "AA:BB:CC:DD:EE:FF",
        "name": "DA2026",
        "rssi": -54,
        "tx_power": 0,
        "service_uuids": [DOAN2026_SERVICE_UUID],
        "manufacturer_data": {0x02FF: b"\x01\x02"},
        "service_data": {DOAN2026_SERVICE_UUID: payload},
    })
    store.record_advertisement({
        "address": "AA:BB:CC:DD:EE:FF",
        "name": "DA2026",
        "rssi": -60,
        "tx_power": 0,
        "service_uuids": [DOAN2026_SERVICE_UUID],
        "manufacturer_data": {0x02FF: b"\x01\x02"},
        "service_data": {DOAN2026_SERVICE_UUID: payload},
    })

    snap = store.snapshot()
    assert snap["count"] == 1
    dev = snap["devices"][0]
    assert dev["packets"] == 2 and dev["rssi_avg"] == -57.0
    csv_txt = store.export_csv()
    assert "AA:BB:CC:DD:EE:FF" in csv_txt and "26.1" in csv_txt

    # Verify DA2026 CustomAdv_t 0x02FF 14-byte Manufacturer Data decoding in DeviceStore
    store.record_advertisement({
        "address": "11:22:33:44:55:66",
        "name": "DA2026",
        "rssi": -48,
        "tx_power": None,
        "service_uuids": [],
        "manufacturer_data": {
            DOAN2026_COMPANY_ID: bytes([0x32, 0x31, 0x31, 0x06, 1, 1, 4, 0x12, 0x34, 0x56, 0x78, 0, 0, 0])
        },
        "service_data": {},
    })
    snap2 = store.snapshot()
    aim = [x for x in snap2["devices"] if x["address"] == "11:22:33:44:55:66"][0]
    assert aim["doan2026"] is not None
    assert aim["doan2026"]["sht_temp_c"] == 32.31
    assert aim["doan2026"]["rfid_uid_prefix"] == "12:34:56:78"

    from decoder import format_device_report

    rep_shared = format_device_report(aim, None, False)
    assert "32.31 C" in rep_shared and "12:34:56:78" in rep_shared and "0x02FF" in rep_shared
    assert "LIVE RECEIVED PACKETS" in rep_shared and len(aim["packet_log"]) == 1

    try:
        from gui_gtk import BleScannerGtkWindow
    except ImportError:
        return

    report = format_device_report(dev, backend.inspect_gatt(dev["address"]), False)
    assert "DoAn2026 DECODED SENSOR DATA" in report
    assert "26.10 C" in report and "12:34:56:..." in report and "Battery Service" in report

    # Verify DA2026 v4 16-byte AHT20 (I2C) + GY-BME280 (SPI) payload decoding
    v4_payload = struct.pack("<BBhHhIHBB", 4, 0x11, 2615, 5840, 2590, 101325, 5790, 0x60, 42)
    dv4 = decode_doan2026_mfg_payload(v4_payload)
    assert dv4 is not None and dv4["format"] == "mfg_02ff_aht20_bme280"
    assert dv4["aht_temp_c"] == 26.15 and dv4["aht_rh_pct"] == 58.40
    assert dv4["bme_temp_c"] == 25.90 and dv4["bme_press_hpa"] == 1013.25
    assert dv4["bme_rh_pct"] == 57.90 and dv4["bme_chip_name"] == "BME280" and dv4["seq"] == 42

    # Verify v5 BCD decimal payload decoding (Si Connect human-readable hex)
    v5_payload = bytes([
        0x05, 0x11, 0x28, 0x10, 0x43, 0x65, 0x28, 0x71,
        0x10, 0x12, 0x42, 0x00, 0x00, 0x88, 0x00, 0x86,
    ])
    dv5 = decode_doan2026_mfg_payload(v5_payload)
    assert dv5 is not None and dv5["version"] == 5 and dv5["format"] == "mfg_02ff_aht20_bme280"
    assert dv5["aht_temp_c"] == 28.10 and dv5["aht_rh_pct"] == 43.65
    assert dv5["bme_temp_c"] == 28.71 and dv5["bme_press_hpa"] == 1012.42
    assert dv5["bme_chip_name"] == "BMP280" and dv5["bme_rh_pct"] is None and dv5["seq"] == 86

    # Verify v6 minimal 9-byte BCD payload (only Sensor 1 + Sensor 2)
    v6_payload = bytes([0x27, 0x97, 0x43, 0x80, 0x28, 0x57, 0x10, 0x12, 0x26])
    dv6 = decode_doan2026_mfg_payload(v6_payload)
    assert dv6 is not None and dv6["version"] == 6 and dv6["seq"] is None
    assert dv6["aht_temp_c"] == 27.97 and dv6["aht_rh_pct"] == 43.80
    assert dv6["bme_temp_c"] == 28.57 and dv6["bme_press_hpa"] == 1012.26

    store.record_advertisement({
        "address": "CC:86:EC:7D:BD:99",
        "name": "BonChangLinhNguLam",
        "rssi": -42,
        "tx_power": None,
        "service_uuids": [],
        "manufacturer_data": {DOAN2026_COMPANY_ID: v6_payload},
        "service_data": {},
    })

    # Real GTK3 desktop window instantiation, auto-selection & row population check
    win = BleScannerGtkWindow(store, autostart=False)
    assert len(win.liststore) == 3
    addrs = {row[2] for row in win.liststore}
    assert "AA:BB:CC:DD:EE:FF" in addrs and "11:22:33:44:55:66" in addrs and "CC:86:EC:7D:BD:99" in addrs
    assert win.selected_addr is not None
    win.destroy()


if __name__ == "__main__":
    test_syntax_all_modules()
    test_decoder()
    test_store_and_gtk_window()
    print("ALL NATIVE DESKTOP BLE SCANNER TESTS PASSED!")
