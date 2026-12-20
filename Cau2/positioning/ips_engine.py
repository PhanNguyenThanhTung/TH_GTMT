"""Cau 2 Indoor Positioning Engine: BLE Beacon decoder, RSSI filter, 2D Trilateration & Room mapping."""

from __future__ import annotations

import json
import math
import struct
import time
from dataclasses import dataclass, field
from pathlib import Path
from typing import Any

CAU2_SERVICE_UUID = "9716d472-766d-4dae-95e1-b6ac2026c202"
CAU2_COMPANY_ID = 0x02FF

SENSOR_TYPE_NAMES = {
    0: "SHT/Generic",
    1: "AHT20",
    2: "DHT11",
    3: "MPU6050",
}

SENSOR_STATUS_NAMES = {
    1: "OK",
    2: "Timeout",
    3: "Checksum error",
    4: "Bus error",
    5: "Pending",
    6: "Disabled / Not wired",
}


def decode_custom_adv_payload(payload: bytes) -> dict[str, Any] | None:
    """Decode the 12-byte CustomAdv_t Manufacturer Data payload (Company ID 0x02FF)."""
    if not isinstance(payload, (bytes, bytearray)) or len(payload) < 12:
        return None
    version = payload[0] & 0x0F
    node_id = (payload[0] >> 4) & 0x0F
    if version != 1 or node_id == 0:
        return None
    sht_status = payload[1] & 0x0F
    sensor_type = (payload[1] >> 4) & 0x0F
    val1_raw, val2_raw, extra_raw, rssi_1m_signed, pos_x_dm, pos_y_dm, seq = struct.unpack_from(
        "<hhhbBBB", payload, 2
    )
    sensor_name = SENSOR_TYPE_NAMES.get(sensor_type, f"Type {sensor_type}")
    status_text = SENSOR_STATUS_NAMES.get(sht_status, f"Code {sht_status}")
    ok = sht_status == 1

    sht_temp_c = None
    sht_rh_pct = None
    angle_x_deg = None
    angle_y_deg = None
    chip_temp_c = None
    if ok:
        if sensor_type == 3:
            angle_x_deg = round(val1_raw / 100.0, 2)
            angle_y_deg = round(val2_raw / 100.0, 2)
            chip_temp_c = round(extra_raw / 100.0, 2)
            sht_temp_c = chip_temp_c
            sensor_summary = (
                f"MPU6050: X {angle_x_deg:+.2f} deg | Y {angle_y_deg:+.2f} deg"
                f" | T {chip_temp_c:.2f} C ({status_text})"
            )
        else:
            sht_temp_c = round(val1_raw / 100.0, 2)
            sht_rh_pct = round(val2_raw / 100.0, 2)
            sensor_summary = f"{sensor_name}: {sht_temp_c:.2f} C | {sht_rh_pct:.2f} % ({status_text})"
    else:
        sensor_summary = f"{sensor_name}: -- ({status_text})"

    return {
        "version": version,
        "node_id": node_id,
        "sensor_type": sensor_type,
        "sensor_name": sensor_name,
        "sht_status": sht_status,
        "sht_status_text": status_text,
        "flags": sensor_type,
        "sht_temp_c": sht_temp_c,
        "sht_rh_pct": sht_rh_pct,
        "angle_x_deg": angle_x_deg,
        "angle_y_deg": angle_y_deg,
        "chip_temp_c": chip_temp_c,
        "sensor_summary": sensor_summary,
        "rssi_1m": int(rssi_1m_signed),
        "pos_x_m": round(pos_x_dm / 10.0, 1),
        "pos_y_m": round(pos_y_dm / 10.0, 1),
        "seq": seq,
    }


def decode_beacon_payload(payload: bytes) -> dict[str, Any] | None:
    """Decode the 10-byte Cau 2 Service Data payload (common/beacon_protocol.h)."""
    if not isinstance(payload, (bytes, bytearray)) or len(payload) < 10:
        return None
    version = payload[0] & 0x0F
    node_id = (payload[0] >> 4) & 0x0F
    if version != 1 or node_id == 0:
        return None
    sht_status = payload[1] & 0x0F
    flags = (payload[1] >> 4) & 0x0F
    sht_temp_raw, sht_rh_raw, rssi_1m_signed, pos_x_dm, pos_y_dm, seq = struct.unpack_from(
        "<hHbBBB", payload, 2
    )
    return {
        "version": version,
        "node_id": node_id,
        "sht_status": sht_status,
        "sht_status_text": SENSOR_STATUS_NAMES.get(sht_status, f"Code {sht_status}"),
        "flags": flags,
        "sht_temp_c": round(sht_temp_raw / 100.0, 2) if sht_status == 1 else None,
        "sht_rh_pct": round(sht_rh_raw / 100.0, 2) if sht_status == 1 else None,
        "rssi_1m": int(rssi_1m_signed),
        "pos_x_m": round(pos_x_dm / 10.0, 1),
        "pos_y_m": round(pos_y_dm / 10.0, 1),
        "seq": seq,
    }


def rssi_to_distance(rssi: float, rssi_1m: float = -55.0, path_loss_n: float = 2.2) -> float:
    """Log-Distance Path Loss model: d = 10^((RSSI_1m - RSSI) / (10 * n))."""
    n = max(1.0, float(path_loss_n))
    exp = (float(rssi_1m) - float(rssi)) / (10.0 * n)
    return max(0.1, min(50.0, math.pow(10.0, exp)))


def distance_to_rssi(distance_m: float, rssi_1m: float = -55.0, path_loss_n: float = 2.2) -> float:
    """Inverse Log-Distance model for simulation/calibration."""
    d = max(0.1, float(distance_m))
    return float(rssi_1m) - 10.0 * float(path_loss_n) * math.log10(d)


def _calc_cost(
    anchors: list[tuple[float, float, float]],
    weights: list[float],
    px: float,
    py: float,
) -> float:
    return sum(wi * ((math.hypot(px - ax, py - ay) - di) ** 2) for (ax, ay, di), wi in zip(anchors, weights))


def _clamp_to_bounds(
    x: float,
    y: float,
    bounds: tuple[float, float, float, float] | None,
) -> tuple[float, float]:
    if bounds is None:
        return (x, y)
    xmin, xmax, ymin, ymax = bounds
    return (max(xmin, min(xmax, x)), max(ymin, min(ymax, y)))


def _run_weighted_gn(
    anchors: list[tuple[float, float, float]],
    weights: list[float],
    start_x: float,
    start_y: float,
    bounds: tuple[float, float, float, float] | None,
) -> tuple[float, float, float]:
    x, y = _clamp_to_bounds(start_x, start_y, bounds)
    cost = _calc_cost(anchors, weights, x, y)
    for _ in range(25):
        j00 = j01 = j11 = 0.0
        g0 = g1 = 0.0
        for (ax, ay, di), wi in zip(anchors, weights):
            dx = x - ax
            dy = y - ay
            dist = math.hypot(dx, dy)
            if dist < 1e-6:
                continue
            r = dist - di
            jx = dx / dist
            jy = dy / dist
            j00 += wi * jx * jx
            j01 += wi * jx * jy
            j11 += wi * jy * jy
            g0 += wi * jx * r
            g1 += wi * jy * r
        j00 += 1e-3
        j11 += 1e-3
        hdet = j00 * j11 - j01 * j01
        if abs(hdet) < 1e-9:
            break
        step_x = -(j11 * g0 - j01 * g1) / hdet
        step_y = -(j00 * g1 - j01 * g0) / hdet
        snorm = math.hypot(step_x, step_y)
        if snorm > 1.2:
            step_x *= 1.2 / snorm
            step_y *= 1.2 / snorm

        alpha = 1.0
        accepted = False
        for _bt in range(5):
            nx, ny = _clamp_to_bounds(x + alpha * step_x, y + alpha * step_y, bounds)
            nc = _calc_cost(anchors, weights, nx, ny)
            if nc <= cost:
                x, y, cost = nx, ny, nc
                accepted = True
                break
            alpha *= 0.5
        if not accepted or snorm * alpha < 1e-4:
            break

    return (cost, x, y)


def trilaterate_2d(
    anchors: list[tuple[float, float, float]],
    bounds: tuple[float, float, float, float] | None = (0.0, 8.0, 0.0, 8.0),
) -> tuple[float, float] | None:
    """Compute (x, y) using adaptive inverse-distance weighted multi-start Gauss-Newton."""
    if len(anchors) < 3:
        return None

    dmin = min(max(0.1, di) for _, _, di in anchors)
    power = 2.8 if dmin < 2.2 else 1.5
    offset = 0.4 if dmin < 2.2 else 1.0
    weights = [1.0 / ((max(0.1, di) + offset) ** power) for _, _, di in anchors]
    wsum = sum(weights)
    wcx = sum(ax * wi for (ax, _, _), wi in zip(anchors, weights)) / wsum
    wcy = sum(ay * wi for (_, ay, _), wi in zip(anchors, weights)) / wsum

    x1, y1, d1 = anchors[0]
    ata00 = ata01 = ata11 = 0.0
    atb0 = atb1 = 0.0
    for (xi, yi, di), wi in zip(anchors[1:], weights[1:]):
        a0 = 2.0 * (xi - x1)
        a1 = 2.0 * (yi - y1)
        bi = (d1 * d1 - di * di) - (x1 * x1 - xi * xi) - (y1 * y1 - yi * yi)
        ata00 += wi * a0 * a0
        ata01 += wi * a0 * a1
        ata11 += wi * a1 * a1
        atb0 += wi * a0 * bi
        atb1 += wi * a1 * bi

    det = ata00 * ata11 - ata01 * ata01
    if abs(det) < 1e-9:
        lx, ly = wcx, wcy
    else:
        lx = (ata11 * atb0 - ata01 * atb1) / det
        ly = (ata00 * atb1 - ata01 * atb0) / det

    starts: list[tuple[float, float]] = [(wcx, wcy), (2.0, 2.0)]
    if bounds is None or (
        bounds[0] - 2.0 <= lx <= bounds[1] + 2.0 and bounds[2] - 2.0 <= ly <= bounds[3] + 2.0
    ):
        starts.append((lx, ly))
    best_a = min(anchors, key=lambda a: a[2])
    starts.append((best_a[0] * 0.9 + wcx * 0.1, best_a[1] * 0.9 + wcy * 0.1))
    candidates = [_run_weighted_gn(anchors, weights, sx, sy, bounds) for sx, sy in starts]
    _, bx, by = min(candidates, key=lambda c: c[0])
    return (round(bx, 2), round(by, 2))


@dataclass
class NodeReading:
    node_id: int
    name: str
    x: float
    y: float
    room: str
    address: str = ""
    raw_rssi: int | None = None
    filtered_rssi: float | None = None
    rssi_1m: float = -55.0
    distance_m: float | None = None
    sht_temp_c: float | None = None
    sht_rh_pct: float | None = None
    sensor_name: str = ""
    angle_x_deg: float | None = None
    angle_y_deg: float | None = None
    chip_temp_c: float | None = None
    sensor_summary: str = "No data"
    sht_status: int | None = None
    sht_status_text: str = "No data"
    seq: int | None = None
    packets: int = 0
    last_seen: float = 0.0


@dataclass
class IpsEngine:
    config: dict[str, Any] = field(default_factory=dict)
    nodes: dict[int, NodeReading] = field(default_factory=dict)
    last_room_id: int = 0

    @classmethod
    def from_config_file(cls, path: Path | str | None = None) -> "IpsEngine":
        cfg_path = Path(path) if path else (Path(__file__).resolve().parent / "map_config.json")
        cfg = json.loads(cfg_path.read_text(encoding="utf-8"))
        return cls.from_config(cfg)

    @classmethod
    def from_config(cls, cfg: dict[str, Any]) -> "IpsEngine":
        default_rssi_1m = float(cfg["rssi_model"]["default_rssi_1m"])
        nodes: dict[int, NodeReading] = {}
        for n in cfg["nodes"]:
            nid = int(n["id"])
            nodes[nid] = NodeReading(
                node_id=nid,
                name=str(n["name"]),
                x=float(n["x"]),
                y=float(n["y"]),
                room=str(n.get("room", f"Node {nid}")),
                sensor_name=str(n.get("sensor", "")),
                rssi_1m=default_rssi_1m,
            )
        return cls(config=cfg, nodes=nodes)

    def _match_node_id(self, name: str, decoded: dict[str, Any] | None) -> int | None:
        if decoded and decoded["node_id"] in self.nodes:
            return int(decoded["node_id"])
        upper = name.strip().upper()
        for nid, node in self.nodes.items():
            if upper == node.name.upper():
                return nid
        return None

    def ingest_advertisement(
        self,
        *,
        address: str,
        name: str,
        rssi: int | None,
        service_data: dict[str, bytes] | None = None,
        manufacturer_data: dict[int, bytes] | None = None,
        now: float | None = None,
    ) -> int | None:
        mfg = manufacturer_data or {}
        decoded = decode_custom_adv_payload(mfg[CAU2_COMPANY_ID]) if CAU2_COMPANY_ID in mfg else None
        if decoded is None:
            svc = {k.lower(): v for k, v in (service_data or {}).items()}
            decoded = decode_beacon_payload(svc[CAU2_SERVICE_UUID]) if CAU2_SERVICE_UUID in svc else None
        nid = self._match_node_id(name, decoded)
        if nid is None:
            return None

        ts = time.monotonic() if now is None else now
        node = self.nodes[nid]
        node.address = address
        node.last_seen = ts
        node.packets += 1

        model = self.config["rssi_model"]
        alpha = float(model["ema_alpha"])
        path_loss_n = float(model["path_loss_n"])

        if decoded:
            node.sht_temp_c = decoded["sht_temp_c"]
            node.sht_rh_pct = decoded["sht_rh_pct"]
            node.sht_status = decoded["sht_status"]
            node.sht_status_text = decoded["sht_status_text"]
            node.seq = decoded["seq"]
            if "sensor_name" in decoded:
                node.sensor_name = decoded["sensor_name"]
                node.angle_x_deg = decoded["angle_x_deg"]
                node.angle_y_deg = decoded["angle_y_deg"]
                node.chip_temp_c = decoded["chip_temp_c"]
                node.sensor_summary = decoded["sensor_summary"]
            else:
                label = node.sensor_name or "Sensor"
                if node.sht_status == 1 and node.sht_temp_c is not None and node.sht_rh_pct is not None:
                    node.sensor_summary = f"{label}: {node.sht_temp_c:.2f} C | {node.sht_rh_pct:.2f} % ({node.sht_status_text})"
                else:
                    node.sensor_summary = f"{label}: -- ({node.sht_status_text})"

        if rssi is not None:
            node.raw_rssi = int(rssi)
            if node.filtered_rssi is None:
                node.filtered_rssi = float(rssi)
            else:
                node.filtered_rssi = alpha * float(rssi) + (1.0 - alpha) * node.filtered_rssi
            node.distance_m = rssi_to_distance(node.filtered_rssi, node.rssi_1m, path_loss_n)

        return nid

    def resolve_room(self, x: float, y: float) -> dict[str, Any] | None:
        for r in self.config["rooms"]:
            if r["x_min"] <= x <= r["x_max"] and r["y_min"] <= y <= r["y_max"]:
                return r
        return None

    def _stabilize_room1(
        self,
        bx: float,
        by: float,
        active_by_id: dict[int, NodeReading],
    ) -> tuple[float, float, dict[str, Any] | None]:
        rssis = [
            n.filtered_rssi - n.rssi_1m
            for n in active_by_id.values()
            if n.filtered_rssi is not None
        ]
        if len(rssis) >= 3:
            rssis.sort(reverse=True)
            if rssis[0] <= -10.0 and (rssis[0] - rssis[1]) < 4.5 and bx < 4.8 and by < 4.8:
                bx = round(min(bx, 3.85), 2)
                by = round(min(by, 3.85), 2)
                r1 = next((r for r in self.config["rooms"] if int(r["id"]) == 1), None)
                return (bx, by, r1)

        margin = 0.55
        kept_id = 0
        if self.last_room_id == 1 and bx < 4.0 + margin and by < 4.0 + margin:
            kept_id = 1
            bx = round(min(bx, 3.95), 2)
            by = round(min(by, 3.95), 2)
        elif self.last_room_id == 2 and bx > 4.0 - margin and by < 4.0 + margin:
            kept_id = 2
            bx = round(max(bx, 4.05), 2)
            by = round(min(by, 3.95), 2)
        elif self.last_room_id == 3 and bx > 4.0 - margin and by > 4.0 - margin:
            kept_id = 3
            bx = round(max(bx, 4.05), 2)
            by = round(max(by, 4.05), 2)
        elif self.last_room_id == 4 and bx < 4.0 + margin and by > 4.0 - margin:
            kept_id = 4
            bx = round(min(bx, 3.95), 2)
            by = round(max(by, 4.05), 2)

        if kept_id:
            room = next((r for r in self.config["rooms"] if int(r["id"]) == kept_id), None)
            if room is not None:
                return (bx, by, room)
        return (bx, by, self.resolve_room(bx, by))

    def estimate_position(self, now: float | None = None) -> dict[str, Any]:
        ts = time.monotonic() if now is None else now
        stale = float(self.config["rssi_model"]["stale_timeout_s"])
        grid = self.config["grid"]
        map_span_m = max(1.0, float(self.config["rssi_model"].get("map_span_m", grid["width_m"])))
        scale = float(grid["width_m"]) / map_span_m
        anchors: list[tuple[float, float, float]] = []
        active_nodes: list[NodeReading] = []
        active_by_id: dict[int, NodeReading] = {}
        for nid in sorted(self.nodes):
            n = self.nodes[nid]
            is_fresh = n.last_seen > 0.0 and (ts - n.last_seen) <= stale
            if is_fresh and n.distance_m is not None:
                anchors.append((n.x, n.y, n.distance_m * scale))
                active_nodes.append(n)
                active_by_id[nid] = n

        if len(anchors) >= 3 and {1, 2, 3}.issubset(active_by_id):
            d1 = active_by_id[1].distance_m * scale  # type: ignore[operator]
            d2 = active_by_id[2].distance_m * scale  # type: ignore[operator]
            d3 = active_by_id[3].distance_m * scale  # type: ignore[operator]
            if d2 > d1 * 1.08 and d2 > d3 * 1.08 and min(d1, d3) >= 1.2 and (d1 + d3) < 11.31:
                scale_up = min(6.0, 11.8 / max(0.5, d1 + d3))
                anchors = [(ax, ay, di * scale_up) for ax, ay, di in anchors]

        pos = trilaterate_2d(anchors, (0.0, float(grid["width_m"]), 0.0, float(grid["height_m"])))
        room = None
        if pos is not None:
            px, py, room = self._stabilize_room1(pos[0], pos[1], active_by_id)
            pos = (px, py)
            self.last_room_id = int(room["id"]) if room else 0
        else:
            self.last_room_id = 0
        return {
            "valid": pos is not None,
            "x": pos[0] if pos else None,
            "y": pos[1] if pos else None,
            "room": room["name"] if room else None,
            "room_id": room["id"] if room else None,
            "active_count": len(active_nodes),
            "nodes": [
                {
                    "id": n.node_id,
                    "name": n.name,
                    "x": n.x,
                    "y": n.y,
                    "room": n.room,
                    "raw_rssi": n.raw_rssi,
                    "filtered_rssi": round(n.filtered_rssi, 1) if n.filtered_rssi is not None else None,
                    "distance_m": round(n.distance_m, 2) if n.distance_m is not None else None,
                    "sht_temp_c": n.sht_temp_c,
                    "sht_rh_pct": n.sht_rh_pct,
                    "sensor_name": n.sensor_name,
                    "angle_x_deg": n.angle_x_deg,
                    "angle_y_deg": n.angle_y_deg,
                    "chip_temp_c": n.chip_temp_c,
                    "sensor_summary": n.sensor_summary,
                    "sht_status_text": n.sht_status_text,
                    "packets": n.packets,
                    "fresh": n.last_seen > 0.0 and (ts - n.last_seen) <= stale,
                }
                for n in (self.nodes[k] for k in sorted(self.nodes))
            ],
        }
