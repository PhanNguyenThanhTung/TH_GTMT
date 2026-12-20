"""Pure BLE advertisement payload decoders (including DoAn2026 sensor packet)."""

from __future__ import annotations

import struct
import time
from typing import Any

DOAN2026_SERVICE_UUID = "9716d472-766d-4dae-95e1-b6ac1d272026"
DOAN2026_COMPANY_ID = 0x02FF
DOAN2026_NAME_TOKENS = ("BONCHANGLINHNGULAM", "BACHANGLINHNGULAM", "DA2026", "AIM_RADIANT")

SENSOR_STATUS_NAMES = {
    1: "OK",
    2: "Timeout",
    3: "Checksum error",
    4: "Bus error",
    5: "Pending",
    6: "Disabled / Not wired",
    7: "No card",
}

# Common Bluetooth SIG Assigned Company Identifiers (16-bit LE)
COMPANY_IDS = {
    0x0006: "Microsoft",
    0x000A: "Qualcomm",
    0x000D: "Texas Instruments",
    0x000F: "Broadcom",
    0x004C: "Apple",
    0x0059: "Nordic Semiconductor",
    0x0075: "Samsung Electronics",
    0x0087: "Garmin",
    0x009E: "Bose",
    0x00D2: "Dialog Semiconductor",
    0x00E0: "Google",
    0x010F: "HiSilicon",
    0x012D: "Sony",
    0x0131: "Cypress / Infineon",
    0x0157: "Anhui Huami (Amazfit)",
    0x0171: "Amazon",
    0x01A8: "Tuya",
    0x022B: "Tesla",
    0x02E5: "Espressif",
    0x02FF: "Silicon Labs",
    0x038F: "Xiaomi",
    0x0590: "Pursuit / Anker",
    0x060F: "Signify (Philips Hue)",
    0x0822: "Shenzhen Goodix",
}

# Common 16-bit GATT / AD Service UUID names
KNOWN_UUIDS_16 = {
    "1800": "Generic Access",
    "1801": "Generic Attribute",
    "180a": "Device Information",
    "180d": "Heart Rate",
    "180f": "Battery Service",
    "1812": "Human Interface Device (HID)",
    "181a": "Environmental Sensing",
    "181c": "User Data",
    "fe9f": "Google Fast Pair",
    "feaa": "Eddystone",
    "febe": "Bose",
    "fd6f": "Exposure Notification",
    "fcf1": "Google Nearby",
}


def bytes_to_hex(data: bytes) -> str:
    return " ".join(f"{b:02X}" for b in data)


def bytes_to_ascii(data: bytes) -> str:
    return "".join(chr(b) if 32 <= b <= 126 else "." for b in data)


def company_name(company_id: int) -> str:
    return COMPANY_IDS.get(company_id, f"Company 0x{company_id:04X}")


def describe_uuid(uuid_str: str) -> str:
    u = uuid_str.lower().strip()
    if u == DOAN2026_SERVICE_UUID:
        return "DoAn2026 Sensor Service"
    if len(u) == 4:
        return KNOWN_UUIDS_16.get(u, "")
    if len(u) == 36 and u.startswith("0000") and u.endswith("-0000-1000-8000-00805f9b34fb"):
        short = u[4:8]
        return KNOWN_UUIDS_16.get(short, "")
    return ""


def is_doan2026_name(name: str | None) -> bool:
    upper = (name or "").upper()
    return any(tok in upper for tok in DOAN2026_NAME_TOKENS)


def _bcd_byte(b: int) -> int | None:
    hi, lo = (b >> 4) & 0x0F, b & 0x0F
    if hi > 9 or lo > 9:
        return None
    return hi * 10 + lo


def _bcd_signed_x100(hi_byte: int, lo_byte: int) -> float | None:
    neg = bool(hi_byte & 0x80)
    hi = _bcd_byte(hi_byte & 0x7F)
    lo = _bcd_byte(lo_byte)
    if hi is None or lo is None:
        return None
    val = round(hi + lo / 100.0, 2)
    return -val if neg else val


def _bcd_u16_x100(hi_byte: int, lo_byte: int) -> float | None:
    hi = _bcd_byte(hi_byte)
    lo = _bcd_byte(lo_byte)
    if hi is None or lo is None:
        return None
    return round(hi + lo / 100.0, 2)


def _build_aht20_bme280_dict(
    *,
    version: int,
    aht_status: int,
    bme_status: int,
    aht_temp_c: float | None,
    aht_rh_pct: float | None,
    bme_temp_c: float | None,
    bme_press_pa: int | None,
    bme_press_hpa: float | None,
    bme_rh_pct: float | None,
    chip_id: int,
    seq: int | None,
    raw: bytes,
) -> dict[str, Any]:
    chip_name = "BME280" if chip_id == 0x60 else ("BMP280" if chip_id in (0x58, 0x56, 0x57) else "BMP/BME280")
    return {
        "format": "mfg_02ff_aht20_bme280",
        "version": version,
        "filter": False,
        "aht_status": aht_status,
        "aht_status_text": SENSOR_STATUS_NAMES.get(aht_status, f"Code {aht_status}"),
        "aht_temp_c": aht_temp_c,
        "aht_rh_pct": aht_rh_pct,
        "sht_status": aht_status,
        "sht_status_text": SENSOR_STATUS_NAMES.get(aht_status, f"Code {aht_status}"),
        "sht_temp_c": aht_temp_c,
        "sht_rh_pct": aht_rh_pct,
        "bme_status": bme_status,
        "bme_status_text": SENSOR_STATUS_NAMES.get(bme_status, f"Code {bme_status}"),
        "bme_temp_c": bme_temp_c,
        "bme_press_pa": bme_press_pa,
        "bme_press_hpa": bme_press_hpa,
        "bme_rh_pct": bme_rh_pct,
        "bme_chip_id": int(chip_id),
        "bme_chip_name": chip_name,
        "seq": int(seq) if seq is not None else None,
        "raw_hex": bytes_to_hex(raw),
    }


def decode_doan2026_mfg_payload(payload: bytes) -> dict[str, Any] | None:
    """Decode DoAn2026 Manufacturer Specific Data (Company ID 0x02FF).

    Supports:
      1. Minimal 9-byte BCD Sensor 1 (AHT20) + Sensor 2 (BMP/BME280) payload (version=6):
           [0..1] aht_temp BCD, [2..3] aht_rh BCD, [4..5] bme_temp BCD, [6..8] bme_press_hpa BCD
      2. 16-byte BCD AHT20 + GY-BME/BMP280 payload (version=5)
      3. 16-byte binary LE AHT20 + GY-BME/BMP280 payload (version=4)
      4. Legacy 14-byte CustomAdv_t BCD + RFID payload
      5. Legacy 8-byte (4B UID) or 11-byte (7B UID) BCD payload
    """
    if not isinstance(payload, (bytes, bytearray)):
        return None

    if len(payload) == 9:
        at = _bcd_signed_x100(payload[0], payload[1])
        arh = _bcd_u16_x100(payload[2], payload[3])
        bt = _bcd_signed_x100(payload[4], payload[5])
        p_hi = _bcd_byte(payload[6])
        p_lo = _bcd_byte(payload[7])
        p_frac = _bcd_byte(payload[8])
        if None in (at, arh, bt, p_hi, p_lo, p_frac):
            return None
        aht_ok = any(b != 0 for b in payload[0:4])
        bme_ok = any(b != 0 for b in payload[4:9])
        press_hpa = round(p_hi * 100 + p_lo + p_frac / 100.0, 2)
        return _build_aht20_bme280_dict(
            version=6,
            aht_status=1 if aht_ok else 6,
            bme_status=1 if bme_ok else 6,
            aht_temp_c=at if aht_ok else None,
            aht_rh_pct=arh if aht_ok else None,
            bme_temp_c=bt if bme_ok else None,
            bme_press_pa=int(round(press_hpa * 100)) if bme_ok else None,
            bme_press_hpa=press_hpa if bme_ok else None,
            bme_rh_pct=None,
            chip_id=0x58,
            seq=None,
            raw=bytes(payload),
        )

    if len(payload) == 16 and payload[0] == 5:
        b1 = payload[1]
        aht_status = int((b1 >> 4) & 0x0F)
        bme_status = int(b1 & 0x0F)
        at = _bcd_signed_x100(payload[2], payload[3])
        arh = _bcd_u16_x100(payload[4], payload[5])
        bt = _bcd_signed_x100(payload[6], payload[7])
        p_hi = _bcd_byte(payload[8])
        p_lo = _bcd_byte(payload[9])
        p_frac = _bcd_byte(payload[10])
        brh = _bcd_u16_x100(payload[11], payload[12])
        chip_dec = _bcd_byte(payload[13])
        seq_hi = _bcd_byte(payload[14])
        seq_lo = _bcd_byte(payload[15])
        if None in (at, arh, bt, p_hi, p_lo, p_frac, brh, chip_dec, seq_hi, seq_lo):
            return None
        press_hpa = round(p_hi * 100 + p_lo + p_frac / 100.0, 2)
        chip_id = int(chip_dec)
        return _build_aht20_bme280_dict(
            version=5,
            aht_status=aht_status,
            bme_status=bme_status,
            aht_temp_c=at if aht_status == 1 else None,
            aht_rh_pct=arh if aht_status == 1 else None,
            bme_temp_c=bt if bme_status == 1 else None,
            bme_press_pa=int(round(press_hpa * 100)) if bme_status == 1 else None,
            bme_press_hpa=press_hpa if bme_status == 1 else None,
            bme_rh_pct=brh if (bme_status == 1 and chip_id == 0x60) else None,
            chip_id=chip_id,
            seq=seq_hi * 100 + seq_lo,
            raw=bytes(payload),
        )

    if len(payload) == 16 and payload[0] == 4:
        b1 = payload[1]
        aht_status = int(b1 & 0x0F)
        bme_status = int((b1 >> 4) & 0x0F)
        aht_t_raw, aht_rh_raw, bme_t_raw, bme_p_pa, bme_rh_raw, chip_id, seq = struct.unpack_from(
            "<hHhIHBB", payload, 2
        )
        return _build_aht20_bme280_dict(
            version=4,
            aht_status=aht_status,
            bme_status=bme_status,
            aht_temp_c=round(aht_t_raw / 100.0, 2) if aht_status == 1 else None,
            aht_rh_pct=round(aht_rh_raw / 100.0, 2) if aht_status == 1 else None,
            bme_temp_c=round(bme_t_raw / 100.0, 2) if bme_status == 1 else None,
            bme_press_pa=int(bme_p_pa) if bme_status == 1 else None,
            bme_press_hpa=round(bme_p_pa / 100.0, 2) if bme_status == 1 else None,
            bme_rh_pct=round(bme_rh_raw / 100.0, 2) if (bme_status == 1 and chip_id == 0x60) else None,
            chip_id=int(chip_id),
            seq=int(seq),
            raw=bytes(payload),
        )

    if len(payload) == 14:
        t_int = _bcd_byte(payload[0])
        t_frac = _bcd_byte(payload[1])
        rh_int = _bcd_byte(payload[2])
        rh_frac = _bcd_byte(payload[3])
        sht_status = int(payload[4])
        rfid_status = int(payload[5])
        uid_len = int(payload[6])
        if sht_status not in SENSOR_STATUS_NAMES or rfid_status not in SENSOR_STATUS_NAMES:
            return None
        if uid_len > 7 or None in (t_int, t_frac, rh_int, rh_frac):
            return None

        temp_c = round(t_int + t_frac / 100.0, 2) if sht_status == 1 else None
        rh_pct = round(rh_int + rh_frac / 100.0, 2) if sht_status == 1 else None
        uid_bytes = bytes(payload[7 : 7 + uid_len])
        has_uid = uid_len > 0 and any(b != 0 for b in uid_bytes)
        uid_text = ":".join(f"{b:02X}" for b in uid_bytes) if has_uid else "--"
        rfid_text = SENSOR_STATUS_NAMES.get(rfid_status, f"Code {rfid_status}")
        if rfid_status != 1 and has_uid:
            rfid_text = f"{rfid_text} (Latched)"

        return {
            "format": "mfg_02ff_custom_adv",
            "version": 3,
            "filter": False,
            "sht_status": sht_status,
            "sht_status_text": SENSOR_STATUS_NAMES.get(sht_status, f"Code {sht_status}"),
            "sht_temp_c": temp_c,
            "sht_rh_pct": rh_pct,
            "rfid_status": rfid_status,
            "rfid_status_text": rfid_text,
            "rfid_uid_len": uid_len if has_uid else 0,
            "rfid_uid_prefix": uid_text,
            "raw_hex": bytes_to_hex(bytes(payload)),
        }

    if len(payload) not in (8, 11):
        return None
    t_int = _bcd_byte(payload[0])
    t_frac = _bcd_byte(payload[1])
    rh_int = _bcd_byte(payload[2])
    rh_frac = _bcd_byte(payload[3])
    if None in (t_int, t_frac, rh_int, rh_frac):
        return None

    temp_c = round(t_int + t_frac / 100.0, 2)
    rh_pct = round(rh_int + rh_frac / 100.0, 2)
    sht_ok = not (t_int == 0 and t_frac == 0 and rh_int == 0 and rh_frac == 0)

    uid_bytes = bytes(payload[4:])
    has_uid = any(b != 0 for b in uid_bytes)
    uid_text = ":".join(f"{b:02X}" for b in uid_bytes) if has_uid else "--"

    return {
        "format": "mfg_02ff_bcd",
        "version": 2,
        "filter": False,
        "sht_status": 1 if sht_ok else 5,
        "sht_status_text": "OK" if sht_ok else "Pending / Zero",
        "sht_temp_c": temp_c if sht_ok else None,
        "sht_rh_pct": rh_pct if sht_ok else None,
        "rfid_status": 1 if has_uid else 7,
        "rfid_status_text": "OK (Latched)" if has_uid else "No card",
        "rfid_uid_len": len(uid_bytes) if has_uid else 0,
        "rfid_uid_prefix": uid_text,
        "raw_hex": bytes_to_hex(bytes(payload)),
    }


def extract_doan2026_from_mfg(mfg: dict[int, bytes]) -> dict[str, Any] | None:
    raw = mfg.get(DOAN2026_COMPANY_ID)
    if raw is None:
        return None
    return decode_doan2026_mfg_payload(bytes(raw))


def decode_doan2026_payload(payload: bytes) -> dict[str, Any] | None:
    """Decode the 10-byte DoAn2026 BLE Service Data payload (firmware/app.c:53-70).

    Layout (10 bytes):
      [0]    (version & 0x0F) | ((filter & 0x0F) << 4)
      [1]    (sht_status & 0x0F) | ((rfid_status & 0x0F) << 4)
      [2..3] int16 LE  sht_temp (Celsius x100)
      [4..5] uint16 LE sht_rh   (% RH x100)
      [6]    uint8     rfid_uid_len
      [7..9] uint8[3]  rfid_uid[0..2]
    """
    if not isinstance(payload, (bytes, bytearray)) or len(payload) < 10:
        return None

    b0, b1 = payload[0], payload[1]
    version = b0 & 0x0F
    filt = (b0 >> 4) & 0x0F
    sht_status = b1 & 0x0F
    rfid_status = (b1 >> 4) & 0x0F
    sht_temp_raw, sht_rh_raw = struct.unpack_from("<hH", payload, 2)
    uid_len = payload[6]
    uid_prefix_len = min(uid_len, 3)
    uid_prefix = ":".join(f"{b:02X}" for b in payload[7 : 7 + uid_prefix_len]) if uid_prefix_len else "--"
    if uid_len > 3 and uid_prefix_len == 3:
        uid_prefix += ":..."

    return {
        "format": "svc_10b",
        "version": version,
        "filter": bool(filt),
        "sht_status": sht_status,
        "sht_status_text": SENSOR_STATUS_NAMES.get(sht_status, f"Code {sht_status}"),
        "sht_temp_c": round(sht_temp_raw / 100.0, 2) if sht_status == 1 else None,
        "sht_rh_pct": round(sht_rh_raw / 100.0, 2) if sht_status == 1 else None,
        "rfid_status": rfid_status,
        "rfid_status_text": SENSOR_STATUS_NAMES.get(rfid_status, f"Code {rfid_status}"),
        "rfid_uid_len": uid_len,
        "rfid_uid_prefix": uid_prefix,
        "raw_hex": bytes_to_hex(bytes(payload)),
    }


def format_manufacturer_data(mfg: dict[int, bytes]) -> list[dict[str, Any]]:
    out = []
    for cid, raw in sorted(mfg.items()):
        raw_b = bytes(raw)
        out.append({
            "company_id": f"0x{cid:04X}",
            "company_id_int": int(cid),
            "company_name": company_name(int(cid)),
            "length": len(raw_b),
            "hex": bytes_to_hex(raw_b),
            "ascii": bytes_to_ascii(raw_b),
        })
    return out


def format_service_data(svc: dict[str, bytes]) -> tuple[list[dict[str, Any]], dict[str, Any] | None]:
    out = []
    doan = None
    for uuid_str, raw in sorted(svc.items(), key=lambda kv: kv[0].lower()):
        u_low = uuid_str.lower()
        raw_b = bytes(raw)
        if u_low == DOAN2026_SERVICE_UUID:
            doan = decode_doan2026_payload(raw_b)
        out.append({
            "uuid": u_low,
            "label": describe_uuid(u_low),
            "length": len(raw_b),
            "hex": bytes_to_hex(raw_b),
            "ascii": bytes_to_ascii(raw_b),
        })
    return out, doan


def age_text(epoch: float | None) -> str:
    if not epoch:
        return "--"
    sec = max(0, int(round(time.time() - epoch)))
    if sec < 2:
        return "now"
    if sec < 60:
        return f"{sec}s"
    return f"{sec // 60}m {sec % 60}s"


def summarize_doan2026_packet(x: dict[str, Any]) -> str:
    if x.get("format") == "mfg_02ff_aht20_bme280":
        t = f"{x['aht_temp_c']:.2f}C" if x["aht_temp_c"] is not None else x["aht_status_text"]
        rh = f"{x['aht_rh_pct']:.2f}%" if x["aht_rh_pct"] is not None else "--"
        bt = f"{x['bme_temp_c']:.2f}C" if x["bme_temp_c"] is not None else "--"
        p = f"{x['bme_press_hpa']:.2f}hPa" if x["bme_press_hpa"] is not None else x["bme_status_text"]
        extra = f"/{x['bme_rh_pct']:.2f}%" if x.get("bme_rh_pct") is not None else ""
        seq_p = f"Seq #{x['seq']} | " if x.get("seq") is not None else ""
        return f"{seq_p}AHT {t} {rh} | {x['bme_chip_name']} {bt} {p}{extra}"
    t = f"{x['sht_temp_c']:.2f}C" if x["sht_temp_c"] is not None else x["sht_status_text"]
    rh = f"{x['sht_rh_pct']:.2f}%" if x["sht_rh_pct"] is not None else "--"
    return f"HTU {t} {rh} | RFID {x['rfid_uid_prefix']} ({x['rfid_status_text']})"


def device_preview(d: dict[str, Any]) -> str:
    if d.get("doan2026"):
        x = d["doan2026"]
        if x.get("format") == "mfg_02ff_aht20_bme280":
            t = f"{x['aht_temp_c']:.2f}C" if x["aht_temp_c"] is not None else x["aht_status_text"]
            rh = f"{x['aht_rh_pct']:.1f}%" if x["aht_rh_pct"] is not None else "--"
            p = f"{x['bme_press_hpa']:.1f}hPa" if x["bme_press_hpa"] is not None else x["bme_status_text"]
            seq_s = f" #{x['seq']}" if x.get("seq") is not None else ""
            return f"AHT:{t} {rh} | {x['bme_chip_name']}:{p}{seq_s}"
        t = f"{x['sht_temp_c']:.2f}C" if x["sht_temp_c"] is not None else x["sht_status_text"]
        rh = f"{x['sht_rh_pct']:.1f}%" if x["sht_rh_pct"] is not None else "--"
        return f"HTU:{t} {rh} | RFID:{x['rfid_uid_prefix']}"
    if d.get("service_data"):
        s = d["service_data"][0]
        return f"SVC {s['uuid'][:8]}: {s['hex']}"
    if d.get("manufacturer_data"):
        m = d["manufacturer_data"][0]
        return f"MFG {m['company_id']}: {m['hex']}"
    if d.get("service_uuids"):
        return f"UUID: {d['service_uuids'][0]['uuid']}"
    return "--"


def format_device_report(
    d: dict[str, Any], gatt: dict[str, Any] | None, gatt_loading: bool
) -> str:
    lines: list[str] = []
    lines.append(f"Name      : {d.get('name') or '(Unnamed)'}")
    lines.append(f"Address   : {d['address']}")
    lines.append(
        f"RSSI      : {d['rssi']} dBm  (min {d['rssi_min']} / avg {d['rssi_avg']} / max {d['rssi_max']})"
    )
    tx = f"{d['tx_power']} dBm" if d.get("tx_power") is not None else "--"
    lines.append(f"TX Power  : {tx}    Packets: {d['packets']}    Seen: {age_text(d['last_seen'])}")

    if d.get("doan2026"):
        s = d["doan2026"]
        lines.append("")
        lines.append("=== DoAn2026 DECODED SENSOR DATA ===")
        if s.get("format") == "mfg_02ff_aht20_bme280":
            at = f"{s['aht_temp_c']:.2f} C" if s["aht_temp_c"] is not None else "--"
            arh = f"{s['aht_rh_pct']:.2f} %" if s["aht_rh_pct"] is not None else "--"
            bt = f"{s['bme_temp_c']:.2f} C" if s["bme_temp_c"] is not None else "--"
            bp = f"{s['bme_press_hpa']:.2f} hPa" if s["bme_press_hpa"] is not None else "--"
            brh = f"{s['bme_rh_pct']:.2f} %" if s["bme_rh_pct"] is not None else "--"
            mode = "BCD decimal" if s.get("version") in (5, 6) else "LE binary"
            seq_txt = f" | Seq #{s['seq']}" if s.get("seq") is not None else ""
            lines.append(f"  Device Name      : {d.get('name') or '(Unnamed)'}")
            lines.append(f"  Packet Format    : Silicon Labs 0x02FF v{s['version']} ({mode}){seq_txt}")
            lines.append(f"  [1-2] AHT20 (I2C): Temp = {at}   |   RH = {arh}   ({s['aht_status_text']})")
            lines.append(f"  [3-5] {s['bme_chip_name']:<6}(SPI): Temp = {bt}   |   Press = {bp}   |   RH = {brh}   ({s['bme_status_text']})")
            lines.append(f"  Raw Payload      : {s['raw_hex']}")
        else:
            t_str = f"{s['sht_temp_c']:.2f} C" if s["sht_temp_c"] is not None else "--"
            rh_str = f"{s['sht_rh_pct']:.2f} %" if s["sht_rh_pct"] is not None else "--"
            if s.get("format") in ("mfg_02ff_custom_adv", "mfg_02ff_bcd"):
                lines.append("  Packet Format    : Silicon Labs 0x02FF Manufacturer Data (CustomAdv BCD + RFID UID)")
            else:
                lines.append(f"  Version / Filter : v{s['version']} / {'ON' if s['filter'] else 'OFF'}")
            lines.append(f"  HTU21D Temp / RH : {t_str}   |   {rh_str}")
            lines.append(f"  HTU21D Status    : {s['sht_status_text']} ({s['sht_status']})")
            lines.append(
                f"  RC522 RFID       : UID {s['rfid_uid_prefix']} (len {s['rfid_uid_len']}) | {s['rfid_status_text']} ({s['rfid_status']})"
            )
            lines.append(f"  Raw Payload      : {s['raw_hex']}")

    pkt_log = d.get("packet_log") or []
    if pkt_log:
        lines.append("")
        lines.append(f"=== LIVE RECEIVED PACKETS (latest {len(pkt_log)}) ===")
        for pkt in pkt_log[:12]:
            r_str = f"{pkt['rssi']}dBm" if pkt.get("rssi") is not None else "--"
            lines.append(f"  [{pkt['time']}] {r_str:>6} | {pkt['summary']}")

    lines.append("")
    mfg = d.get("manufacturer_data") or []
    lines.append(f"=== MANUFACTURER DATA ({len(mfg)}) ===")
    if mfg:
        for m in mfg:
            lines.append(f"  {m['company_name']} ({m['company_id']}) [{m['length']} B]")
            lines.append(f"    HEX  : {m['hex'] or '(empty)'}")
            lines.append(f"    ASCII: {m['ascii']}")
    else:
        lines.append("  (none)")

    lines.append("")
    svc = d.get("service_data") or []
    lines.append(f"=== SERVICE DATA ({len(svc)}) ===")
    if svc:
        for s in svc:
            lbl = f" ({s['label']})" if s.get("label") else ""
            lines.append(f"  {s['uuid']}{lbl} [{s['length']} B]")
            lines.append(f"    HEX  : {s['hex'] or '(empty)'}")
            lines.append(f"    ASCII: {s['ascii']}")
    else:
        lines.append("  (none)")

    lines.append("")
    uuids = d.get("service_uuids") or []
    lines.append(f"=== ADVERTISED SERVICE UUIDs ({len(uuids)}) ===")
    if uuids:
        for u in uuids:
            lbl = f"  [{u['label']}]" if u.get("label") else ""
            lines.append(f"  - {u['uuid']}{lbl}")
    else:
        lines.append("  (none)")

    lines.append("")
    lines.append("=== GATT SERVICES & CHARACTERISTICS ===")
    if gatt_loading:
        lines.append(f"  Connecting to {d['address']} and reading GATT services (up to 12s)...")
    elif gatt is None:
        lines.append("  Click 'Connect & Read GATT' above to connect and read device services.")
    elif gatt.get("error"):
        lines.append(f"  ERROR: {gatt['error']}")
    else:
        svcs = gatt.get("services") or []
        if not svcs:
            lines.append("  Connected, but no GATT services were exposed.")
        for svc_item in svcs:
            desc = f" ({svc_item['description']})" if svc_item.get("description") else ""
            lines.append(f"  Service {svc_item['uuid']}{desc}")
            for ch in svc_item.get("characteristics") or []:
                props = ", ".join(ch.get("properties") or [])
                ch_desc = f" ({ch['description']})" if ch.get("description") else ""
                lines.append(f"    Char {ch['uuid']}{ch_desc} [{props}]")
                if ch.get("value_hex") is not None:
                    lines.append(f"      HEX  : {ch['value_hex'] or '(empty)'}")
                    lines.append(f"      ASCII: {ch['value_ascii']}")
                if ch.get("read_error"):
                    lines.append(f"      Read blocked: {ch['read_error']}")

    return "\n".join(lines)
