#!/usr/bin/env python3
"""Automated verification tests for Cau 2 (C beacon protocol + IPS trilateration engine)."""

from __future__ import annotations

import math
import shutil
import struct
import subprocess
import sys
import tempfile
from pathlib import Path

CAU2_DIR = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(CAU2_DIR / "positioning"))

from ips_engine import (  # noqa: E402
    CAU2_COMPANY_ID,
    CAU2_SERVICE_UUID,
    IpsEngine,
    decode_beacon_payload,
    decode_custom_adv_payload,
    distance_to_rssi,
    rssi_to_distance,
    trilaterate_2d,
)


def test_c_beacon_protocol() -> None:
    if not shutil.which("gcc"):
        print("Skipping C beacon_protocol test (gcc not installed)")
        return
    c_src = r"""
#include <assert.h>
#include <stdio.h>
#include "beacon_protocol.h"

int main(void) {
    da_c2_beacon_payload in = {
        .node_id = 2,
        .sht_status = DA_C2_SENSOR_OK,
        .flags = 1,
        .sht_temp = 2645,
        .sht_rh = 5910,
        .rssi_1m = -56,
        .pos_x_dm = 80,
        .pos_y_dm = 80,
        .seq = 42
    };
    uint8_t adv[DA_C2_ADV_FRAME_SIZE];
    da_c2_build_adv_packet(&in, adv);
    assert(adv[0] == 2 && adv[1] == 1 && adv[2] == 6);
    assert(adv[3] == 27 && adv[4] == 0x21);

    da_c2_beacon_payload out = {0};
    assert(da_c2_payload_unpack(&out, adv + 21, DA_C2_SVC_PAYLOAD_SIZE));
    assert(out.node_id == 2 && out.sht_status == DA_C2_SENSOR_OK);
    assert(out.sht_temp == 2645 && out.sht_rh == 5910);
    assert(out.rssi_1m == -56 && out.pos_x_dm == 80 && out.pos_y_dm == 80 && out.seq == 42);

    uint8_t sht_t[3] = {0x68, 0x38, 0x00};
    sht_t[2] = da_c2_crc8_sht(sht_t, 2);
    int16_t t = 0; uint16_t rh = 0;
    assert(da_c2_sht_decode(sht_t, 0, &t, &rh));
    assert(t >= 2460 && t <= 2480);

    da_c2_beacon_payload mfg_in = {
        .node_id = 3,
        .sensor_type = DA_C2_SENSOR_TYPE_MPU6050,
        .sht_status = DA_C2_SENSOR_OK,
        .flags = DA_C2_SENSOR_TYPE_MPU6050,
        .sht_temp = -1245,
        .sht_rh_i16 = 630,
        .sht_rh = 0,
        .extra_x100 = 2915,
        .rssi_1m = -55,
        .pos_x_dm = 80,
        .pos_y_dm = 0,
        .seq = 99
    };
    uint8_t mfg_buf[DA_C2_MFG_PAYLOAD_SIZE];
    da_c2_mfg_payload_pack(&mfg_in, mfg_buf);
    da_c2_beacon_payload mfg_out = {0};
    assert(da_c2_mfg_payload_unpack(&mfg_out, mfg_buf, sizeof(mfg_buf)));
    assert(mfg_out.node_id == 3 && mfg_out.sensor_type == DA_C2_SENSOR_TYPE_MPU6050);
    assert(mfg_out.sht_temp == -1245 && mfg_out.sht_rh_i16 == 630 && mfg_out.extra_x100 == 2915);

    uint8_t dht_raw[5] = {58, 4, 26, 7, (uint8_t)(58 + 4 + 26 + 7)};
    assert(da_c2_dht11_decode(dht_raw, &t, &rh));
    assert(rh == 5840 && t == 2670);
    dht_raw[4] ^= 0xFF;
    assert(!da_c2_dht11_decode(dht_raw, &t, &rh));

    /* AHT20 frame: 50% RH (0x80000), 25.00 C (0x60000) -> status=0x1C */
    uint8_t aht_raw[7] = {0x1C, 0x80, 0x00, 0x06, 0x00, 0x00, 0x00};
    aht_raw[6] = da_c2_crc8_aht20(aht_raw, 6);
    assert(da_c2_aht20_decode(aht_raw, &t, &rh));
    assert(rh == 5000 && t == 2500);
    aht_raw[6] ^= 0x01;
    assert(!da_c2_aht20_decode(aht_raw, &t, &rh));

    printf("C BEACON_PROTOCOL TEST PASSED!\n");
    return 0;
}
"""
    with tempfile.TemporaryDirectory() as td:
        tdp = Path(td)
        test_c = tdp / "test_c2.c"
        bin_p = tdp / "test_c2"
        test_c.write_text(c_src, encoding="utf-8")
        subprocess.run(
            [
                "gcc", "-std=c11", "-Wall", "-Wextra", "-Werror",
                "-I", str(CAU2_DIR / "common"),
                str(test_c), str(CAU2_DIR / "common" / "beacon_protocol.c"),
                "-o", str(bin_p),
            ],
            check=True,
        )
        subprocess.run([str(bin_p)], check=True)


def test_python_decoder_and_distance() -> None:
    payload = struct.pack("<BBhHbBBB", (1 | (3 << 4)), 1, 2750, 6230, -55, 80, 0, 17)
    dec = decode_beacon_payload(payload)
    assert dec is not None
    assert dec["node_id"] == 3
    assert dec["sht_temp_c"] == 27.5
    assert dec["sht_rh_pct"] == 62.3
    assert dec["rssi_1m"] == -55
    assert dec["pos_x_m"] == 8.0 and dec["pos_y_m"] == 0.0
    assert dec["seq"] == 17

    d_1m = rssi_to_distance(-55.0, -55.0, 2.2)
    assert abs(d_1m - 1.0) < 1e-6

    # 12-byte CustomAdv_t Manufacturer Data decoding (AHT20 + MPU6050)
    aht_mfg = struct.pack("<BBhhhbBBB", (1 | (1 << 4)), (1 | (1 << 4)), 2540, 6120, 0, -55, 0, 80, 5)
    dec_aht = decode_custom_adv_payload(aht_mfg)
    assert dec_aht is not None and dec_aht["sensor_name"] == "AHT20"
    assert dec_aht["sht_temp_c"] == 25.40 and dec_aht["sht_rh_pct"] == 61.20

    mpu_mfg = struct.pack("<BBhhhbBBB", (1 | (3 << 4)), (1 | (3 << 4)), -1235, 418, 2860, -55, 80, 0, 9)
    dec_mpu = decode_custom_adv_payload(mpu_mfg)
    assert dec_mpu is not None and dec_mpu["sensor_name"] == "MPU6050"
    assert dec_mpu["angle_x_deg"] == -12.35 and dec_mpu["angle_y_deg"] == 4.18
    assert dec_mpu["chip_temp_c"] == 28.60


def test_trilateration_and_rooms() -> None:
    engine = IpsEngine.from_config_file()
    cases = [
        (1.5, 1.5, "Phòng 1"),
        (6.5, 2.0, "Phòng 2"),
        (6.2, 6.4, "Phòng 3"),
        (2.0, 6.5, "Phòng 4"),
    ]
    for tx, ty, expected_room in cases:
        # Reset engine per test point; send 12-byte 0x02FF CustomAdv Manufacturer Data
        eng = IpsEngine.from_config_file()
        r1m = float(eng.config["rssi_model"]["default_rssi_1m"])
        pl_n = float(eng.config["rssi_model"]["path_loss_n"])
        sensor_samples = {
            1: (1, 2540, 6120, 0),
            2: (2, 2680, 5850, 0),
            3: (3, 1235, -418, 2860),
        }
        for nid, node in eng.nodes.items():
            d = math.hypot(tx - node.x, ty - node.y)
            rssi = int(round(distance_to_rssi(d, r1m, pl_n)))
            stype, v1, v2, extra = sensor_samples[nid]
            mfg_payload = struct.pack(
                "<BBhhhbBBB",
                (1 | (nid << 4)),
                (1 | (stype << 4)),
                v1,
                v2,
                extra,
                int(r1m),
                int(node.x * 10),
                int(node.y * 10),
                1,
            )
            eng.ingest_advertisement(
                address=f"AA:BB:CC:00:00:0{nid}",
                name=node.name,
                rssi=rssi,
                manufacturer_data={CAU2_COMPANY_ID: mfg_payload},
                now=100.0,
            )
        est = eng.estimate_position(now=100.5)
        assert est["nodes"][0]["sensor_name"] == "AHT20"
        assert est["nodes"][1]["sensor_name"] == "DHT11"
        assert est["nodes"][2]["sensor_name"] == "MPU6050"
        assert "MPU6050:" in est["nodes"][2]["sensor_summary"]
        assert est["valid"] is True
        err = math.hypot(est["x"] - tx, est["y"] - ty)
        assert err < 0.6, f"Position error too large at ({tx},{ty}): got ({est['x']},{est['y']})"
        assert est["room"] == expected_room, f"Expected {expected_room}, got {est['room']}"

    # Verify legacy 10-byte Service Data path remains backward compatible
    eng_legacy = IpsEngine.from_config_file()
    r1m = float(eng_legacy.config["rssi_model"]["default_rssi_1m"])
    pl_n = float(eng_legacy.config["rssi_model"]["path_loss_n"])
    for nid, node in eng_legacy.nodes.items():
        d = math.hypot(2.0 - node.x, 6.5 - node.y)
        rssi = int(round(distance_to_rssi(d, r1m, pl_n)))
        legacy_payload = struct.pack(
            "<BBhHbBBB", (1 | (nid << 4)), 1, 2500, 6000, int(r1m),
            int(node.x * 10), int(node.y * 10), 1,
        )
        eng_legacy.ingest_advertisement(
            address=f"AA:BB:CC:00:00:0{nid}",
            name=node.name,
            rssi=rssi,
            service_data={CAU2_SERVICE_UUID: legacy_payload},
            now=200.0,
        )
    assert eng_legacy.estimate_position(now=200.5)["room"] == "Phòng 4"

    # Regression: standing near Node 1 or Node 3 in a smaller space must not collapse onto Node 2 (8, 8)
    for rssis, exp_room, check_fn in [
        ({1: -40, 2: -60, 3: -64}, "Phòng 4", lambda x, y: x < 4.0 and y > 4.0),
        ({1: -64, 2: -60, 3: -40}, "Phòng 2", lambda x, y: x > 4.0 and y < 4.0),
        ({1: -45, 2: -58, 3: -45}, None, lambda x, y: x < 5.0 and y < 5.0),
    ]:
        e_small = IpsEngine.from_config_file()
        for nid, node in e_small.nodes.items():
            e_small.ingest_advertisement(
                address=f"AA:BB:CC:00:00:0{nid}",
                name=node.name,
                rssi=rssis[nid],
                now=300.0,
            )
        res = e_small.estimate_position(now=300.1)
        assert res["valid"] is True
        assert check_fn(res["x"], res["y"]), f"Collapsed incorrectly for {rssis}: got {res}"
        if exp_room is not None:
            assert res["room"] == exp_room, f"Expected {exp_room}, got {res['room']}"

    # Direct trilateration check at exact (3.0, 6.0)
    anchors = [
        (0.0, 8.0, math.hypot(3.0 - 0.0, 6.0 - 8.0)),
        (8.0, 8.0, math.hypot(3.0 - 8.0, 6.0 - 8.0)),
        (8.0, 0.0, math.hypot(3.0 - 8.0, 6.0 - 0.0)),
    ]
    p = trilaterate_2d(anchors)
    assert p is not None and math.hypot(p[0] - 3.0, p[1] - 6.0) < 0.05

    # Room 1 (no-board corner) stability across smaller spaces and weak equalized RSSIs
    for r1, r2, r3 in [(-58, -64, -58), (-55, -63, -56), (-62, -63, -62)]:
        e_r1 = IpsEngine.from_config_file()
        for nid, rssi_val in [(1, r1), (2, r2), (3, r3)]:
            e_r1.ingest_advertisement(address=f"AA:00:0{nid}", name=f"DA26_N{nid}", rssi=rssi_val, now=400.0)
        res_r1 = e_r1.estimate_position(now=400.1)
        assert res_r1["room"] == "Phòng 1", f"Expected Phòng 1 for {(r1, r2, r3)}, got {res_r1}"

    # Noisy 10Hz jitter inside Room 1 must stay stable, then transition when walking to Node 1 (Phong 4)
    e_walk = IpsEngine.from_config_file()
    for step, (r1, r2, r3) in enumerate([(-61, -66, -63), (-64, -67, -61), (-62, -65, -63), (-61, -64, -62)]):
        t = 500.0 + step * 0.1
        for nid, rssi_val in [(1, r1), (2, r2), (3, r3)]:
            e_walk.ingest_advertisement(address=f"AA:00:0{nid}", name=f"DA26_N{nid}", rssi=rssi_val, now=t)
        assert e_walk.estimate_position(now=t + 0.05)["room"] == "Phòng 1"
    for step in range(20):
        t = 501.0 + step * 0.1
        for nid, rssi_val in [(1, -43), (2, -61), (3, -68)]:
            e_walk.ingest_advertisement(address=f"AA:00:0{nid}", name=f"DA26_N{nid}", rssi=rssi_val, now=t)
    assert e_walk.estimate_position(now=503.0)["room"] == "Phòng 4"


if __name__ == "__main__":
    test_c_beacon_protocol()
    test_python_decoder_and_distance()
    test_trilateration_and_rooms()
    print("ALL CAU 2 TESTS PASSED!")
