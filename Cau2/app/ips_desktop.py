#!/usr/bin/env python3
"""Cau 2 Desktop IPS Monitor & Simulator (Linux GTK3+Cairo / Windows Tkinter).

- Connects to live BLE beacons (DA26_N1, DA26_N2, DA26_N3) via Cau1's cross-platform
  BLE backends (BlueZ D-Bus on Linux, Bleak/WinRT on Windows), OR runs in
  built-in Simulation mode (--sim) so you can test the 4-room indoor grid,
  trilateration, and sensor telemetry before flashing the 3 boards.
"""

from __future__ import annotations

import argparse
import math
import platform
import random
import struct
import sys
from pathlib import Path
from typing import Any

CAU2_DIR = Path(__file__).resolve().parents[1]
REPO_ROOT = CAU2_DIR.parent
sys.path.insert(0, str(CAU2_DIR / "positioning"))
sys.path.insert(0, str(REPO_ROOT / "Cau1" / "ble_scanner"))

from ips_engine import CAU2_COMPANY_ID, IpsEngine, distance_to_rssi  # noqa: E402


def format_node_card_text(n: dict[str, Any]) -> str:
    """Render per-node status card text identically for GTK3 and Tkinter."""
    d_s = f"{n['distance_m']:.2f} m" if n["distance_m"] is not None else "--"
    r_s = f"{n['filtered_rssi']} dBm" if n["filtered_rssi"] is not None else "--"
    state = "ONLINE" if n["fresh"] else "OFFLINE"
    return (
        f"Status: {state} ({n['packets']} pkts)\n"
        f"RSSI  : {r_s}   Est Dist: {d_s}\n"
        f"{n['sensor_summary']}"
    )


class IpsController:
    """Shared BLE/Simulation state controller for both GTK3 and Tkinter UIs."""

    def __init__(self, engine: IpsEngine, simulate: bool = False) -> None:
        self.engine = engine
        self.simulate = simulate
        self.backend: Any = None
        self.backend_status = ""
        self.sim_user_x = 3.0
        self.sim_user_y = 6.0
        self.sim_seq = 0

    def start(self) -> None:
        if self.backend is not None:
            try:
                self.backend.stop()
            except Exception:
                pass
            self.backend = None

        if self.simulate:
            self.backend_status = "Mode: Simulation (click map to move)"
            return

        try:
            from backends import create_backend

            self.backend = create_backend("auto")
            self.backend.start(self._on_ble_adv, self._on_ble_err)
            self.backend_status = f"Mode: Live BLE ({self.backend.name})"
        except Exception as exc:
            self.backend_status = f"BLE unavailable ({exc}) - Simulation active"
            self.simulate = True

    def stop(self) -> None:
        if self.backend is not None:
            try:
                self.backend.stop()
            except Exception:
                pass
            self.backend = None

    def _on_ble_adv(self, adv: dict[str, Any]) -> None:
        self.engine.ingest_advertisement(
            address=adv.get("address", ""),
            name=adv.get("name", ""),
            rssi=adv.get("rssi"),
            service_data=adv.get("service_data"),
            manufacturer_data=adv.get("manufacturer_data"),
        )

    def _on_ble_err(self, msg: str) -> None:
        self.backend_status = f"BLE Error: {msg}"

    def emit_sim_packets(self) -> None:
        if not self.simulate:
            return
        self.sim_seq = (self.sim_seq + 1) & 0xFF
        pl_n = float(self.engine.config["rssi_model"]["path_loss_n"])
        # (sensor_type, val1_x100, val2_x100, extra_x100) for Node 1 AHT20, Node 2 DHT11, Node 3 MPU6050
        sim_env = {
            1: (1, 2540, 6120, 0),
            2: (2, 2680, 5850, 0),
            3: (3, 1235, -418, 2860),
        }
        for nid, node in self.engine.nodes.items():
            dist = math.hypot(self.sim_user_x - node.x, self.sim_user_y - node.y)
            rssi = int(round(distance_to_rssi(dist, node.rssi_1m, pl_n) + random.uniform(-0.8, 0.8)))
            s_type, val1, val2, extra = sim_env.get(nid, (1, 2500, 6000, 0))
            payload = struct.pack(
                "<BBhhhbBBB",
                (1 | ((nid & 0x0F) << 4)),
                (1 | ((s_type & 0x0F) << 4)),
                val1,
                val2,
                extra,
                int(node.rssi_1m),
                int(round(node.x * 10)),
                int(round(node.y * 10)),
                self.sim_seq,
            )
            self.engine.ingest_advertisement(
                address=f"00:11:22:33:44:0{nid}",
                name=node.name,
                rssi=rssi,
                manufacturer_data={CAU2_COMPANY_ID: payload},
            )


def run_gtk(ctrl: IpsController) -> int:
    import gi

    gi.require_version("Gdk", "3.0")
    gi.require_version("Gtk", "3.0")
    from gi.repository import Gdk, GLib, Gtk

    class Win(Gtk.Window):
        def __init__(self) -> None:
            super().__init__(title="DoAn2026 Cau 2 - BLE Indoor Positioning System")
            self.set_default_size(1120, 720)
            self.set_border_width(12)
            self.connect("delete-event", self._on_close)

            root = Gtk.Box(orientation=Gtk.Orientation.VERTICAL, spacing=10)
            self.add(root)

            top = Gtk.Box(orientation=Gtk.Orientation.HORIZONTAL, spacing=12)
            root.pack_start(top, False, False, 0)

            self.chk_sim = Gtk.CheckButton(label="Simulate 3 Beacons (click map to move)")
            self.chk_sim.set_active(ctrl.simulate)
            self.chk_sim.connect("toggled", self._on_toggle)
            top.pack_start(self.chk_sim, False, False, 0)

            self.lbl_pos = Gtk.Label()
            self.lbl_pos.set_xalign(0.0)
            top.pack_start(self.lbl_pos, True, True, 0)

            self.lbl_backend = Gtk.Label()
            self.lbl_backend.set_xalign(1.0)
            top.pack_end(self.lbl_backend, False, False, 0)

            paned = Gtk.Paned(orientation=Gtk.Orientation.HORIZONTAL)
            paned.set_position(680)
            root.pack_start(paned, True, True, 0)

            self.area = Gtk.DrawingArea()
            self.area.add_events(Gdk.EventMask.BUTTON_PRESS_MASK)
            self.area.connect("draw", self._on_draw)
            self.area.connect("button-press-event", self._on_click)
            frame_map = Gtk.Frame()
            frame_map.add(self.area)
            paned.pack1(frame_map, True, False)

            right = Gtk.Box(orientation=Gtk.Orientation.VERTICAL, spacing=8)
            right.set_margin_start(10)
            hdr = Gtk.Label()
            hdr.set_markup("<b>3 BLE Beacons &amp; Room Sensors</b>")
            hdr.set_xalign(0.0)
            right.pack_start(hdr, False, False, 0)

            self.node_lbls: dict[int, Gtk.Label] = {}
            for nid in sorted(ctrl.engine.nodes):
                n = ctrl.engine.nodes[nid]
                frm = Gtk.Frame(label=f"Node {nid} ({n.name}) @ ({n.x:.0f}, {n.y:.0f}) - {n.room}")
                lbl = Gtk.Label(label="Waiting for BLE packets...")
                lbl.set_xalign(0.0)
                lbl.set_margin_start(8)
                lbl.set_margin_end(8)
                lbl.set_margin_top(6)
                lbl.set_margin_bottom(6)
                frm.add(lbl)
                right.pack_start(frm, False, False, 0)
                self.node_lbls[nid] = lbl

            tip = Gtk.Label(
                label="Tip: In Simulation mode, click anywhere inside the 4-room grid "
                "to move the simulated phone and test Trilateration."
            )
            tip.set_line_wrap(True)
            tip.set_xalign(0.0)
            right.pack_start(tip, False, False, 6)
            paned.pack2(right, True, False)

            ctrl.start()
            self.chk_sim.set_active(ctrl.simulate)
            self._timer = GLib.timeout_add(100, self._on_tick)
            self._refresh_labels()

        def _on_toggle(self, btn: Gtk.CheckButton) -> None:
            ctrl.simulate = btn.get_active()
            ctrl.start()
            self._refresh_labels()
            self.area.queue_draw()

        def _on_click(self, widget: Gtk.Widget, ev: Gdk.EventButton) -> bool:
            if not ctrl.simulate:
                return False
            alloc = widget.get_allocation()
            pad = 42.0
            gw = float(ctrl.engine.config["grid"]["width_m"])
            gh = float(ctrl.engine.config["grid"]["height_m"])
            plot_w = max(1.0, alloc.width - 2.0 * pad)
            plot_h = max(1.0, alloc.height - 2.0 * pad)
            gx = (ev.x - pad) / plot_w * gw
            gy = (1.0 - (ev.y - pad) / plot_h) * gh
            ctrl.sim_user_x = max(0.0, min(gw, gx))
            ctrl.sim_user_y = max(0.0, min(gh, gy))
            ctrl.emit_sim_packets()
            self._refresh_labels()
            self.area.queue_draw()
            return True

        def _on_tick(self) -> bool:
            if ctrl.simulate:
                ctrl.emit_sim_packets()
            self._refresh_labels()
            self.area.queue_draw()
            return True

        def _refresh_labels(self) -> None:
            est = ctrl.engine.estimate_position()
            if est["valid"]:
                self.lbl_pos.set_markup(
                    f"<b>Estimated: ({est['x']:.2f}, {est['y']:.2f}) m  ->  {GLib.markup_escape_text(est['room'])}</b>"
                )
            else:
                self.lbl_pos.set_markup(
                    f"<b>Waiting for 3 beacons ({est['active_count']}/3 active)...</b>"
                )
            self.lbl_backend.set_text(ctrl.backend_status)
            for n in est["nodes"]:
                self.node_lbls[n["id"]].set_text(format_node_card_text(n))

        def _on_draw(self, widget: Gtk.Widget, cr: Any) -> bool:
            alloc = widget.get_allocation()
            w, h = alloc.width, alloc.height
            cr.set_source_rgb(0.07, 0.09, 0.15)
            cr.rectangle(0, 0, w, h)
            cr.fill()
            if w < 100 or h < 100:
                return False

            pad = 42.0
            gw = float(ctrl.engine.config["grid"]["width_m"])
            gh = float(ctrl.engine.config["grid"]["height_m"])
            plot_w = w - 2.0 * pad
            plot_h = h - 2.0 * pad

            def to_px(gx: float, gy: float) -> tuple[float, float]:
                return (pad + (gx / gw) * plot_w, pad + (1.0 - gy / gh) * plot_h)

            def hex_rgb(hx: str) -> tuple[float, float, float]:
                hx = hx.lstrip("#")
                return (int(hx[0:2], 16) / 255.0, int(hx[2:4], 16) / 255.0, int(hx[4:6], 16) / 255.0)

            est = ctrl.engine.estimate_position()
            for r in ctrl.engine.config["rooms"]:
                x0, y0 = to_px(r["x_min"], r["y_max"])
                x1, y1 = to_px(r["x_max"], r["y_min"])
                cr.set_source_rgb(*hex_rgb(r["color"]))
                cr.rectangle(x0, y0, x1 - x0, y1 - y0)
                cr.fill()
                is_cur = est["valid"] and est["room_id"] == r["id"]
                if is_cur:
                    cr.set_source_rgb(0.98, 0.75, 0.14)
                    cr.set_line_width(3.0)
                else:
                    cr.set_source_rgb(0.30, 0.34, 0.40)
                    cr.set_line_width(1.0)
                cr.rectangle(x0, y0, x1 - x0, y1 - y0)
                cr.stroke()
                cr.set_source_rgb(0.92, 0.94, 0.96)
                cr.set_font_size(14)
                cr.move_to((x0 + x1) / 2.0 - 28.0, (y0 + y1) / 2.0 + 5.0)
                cr.show_text(r["name"])

            # Grid lines + axis labels
            cr.set_font_size(11)
            for i in range(int(gw) + 1):
                px, py0 = to_px(float(i), 0.0)
                _, py1 = to_px(float(i), gh)
                cr.set_source_rgba(0.55, 0.62, 0.70, 0.25)
                cr.set_line_width(1.0)
                cr.move_to(px, py0)
                cr.line_to(px, py1)
                cr.stroke()
                cr.set_source_rgb(0.7, 0.75, 0.82)
                cr.move_to(px - 4.0, py0 + 16.0)
                cr.show_text(str(i))
            for j in range(int(gh) + 1):
                px0, py = to_px(0.0, float(j))
                px1, _ = to_px(gw, float(j))
                cr.set_source_rgba(0.55, 0.62, 0.70, 0.25)
                cr.move_to(px0, py)
                cr.line_to(px1, py)
                cr.stroke()
                cr.set_source_rgb(0.7, 0.75, 0.82)
                cr.move_to(px0 - 18.0, py + 4.0)
                cr.show_text(str(j))

            # Distance rings + Beacon dots
            for n in est["nodes"]:
                nx, ny = to_px(n["x"], n["y"])
                if n["fresh"] and n["distance_m"] is not None:
                    rx = (n["distance_m"] / gw) * plot_w
                    ry = (n["distance_m"] / gh) * plot_h
                    cr.save()
                    cr.translate(nx, ny)
                    cr.scale(max(1.0, rx), max(1.0, ry))
                    cr.arc(0.0, 0.0, 1.0, 0.0, 2.0 * math.pi)
                    cr.restore()
                    cr.set_source_rgba(0.22, 0.74, 0.97, 0.7)
                    cr.set_line_width(1.5)
                    cr.stroke()

                if n["fresh"]:
                    cr.set_source_rgb(0.13, 0.77, 0.37)
                else:
                    cr.set_source_rgb(0.45, 0.48, 0.52)
                cr.arc(nx, ny, 9.0, 0.0, 2.0 * math.pi)
                cr.fill()
                cr.set_source_rgb(1.0, 1.0, 1.0)
                cr.set_line_width(2.0)
                cr.arc(nx, ny, 9.0, 0.0, 2.0 * math.pi)
                cr.stroke()
                cr.set_source_rgb(0.53, 0.94, 0.67)
                cr.move_to(nx - 24.0, ny - 14.0)
                cr.show_text(n["name"])

            if ctrl.simulate:
                tx, ty = to_px(ctrl.sim_user_x, ctrl.sim_user_y)
                cr.set_source_rgb(0.13, 0.83, 0.93)
                cr.arc(tx, ty, 5.0, 0.0, 2.0 * math.pi)
                cr.fill()

            if est["valid"]:
                ux, uy = to_px(est["x"], est["y"])
                cr.set_source_rgb(0.94, 0.27, 0.27)
                cr.arc(ux, uy, 10.0, 0.0, 2.0 * math.pi)
                cr.fill()
                cr.set_source_rgb(1.0, 1.0, 1.0)
                cr.set_line_width(2.0)
                cr.arc(ux, uy, 10.0, 0.0, 2.0 * math.pi)
                cr.stroke()
                cr.set_source_rgb(0.99, 0.75, 0.75)
                cr.move_to(ux - 26.0, uy + 22.0)
                cr.show_text(f"({est['x']:.1f}, {est['y']:.1f})")
            return False

        def _on_close(self, *_: Any) -> bool:
            if self._timer:
                GLib.source_remove(self._timer)
                self._timer = 0
            ctrl.stop()
            Gtk.main_quit()
            return False

    win = Win()
    win.show_all()
    Gtk.main()
    return 0


def run_tk(ctrl: IpsController) -> int:
    import tkinter as tk
    from tkinter import ttk

    root = tk.Tk()
    root.title("DoAn2026 Cau 2 - BLE Indoor Positioning System")
    root.geometry("1120x720")
    root.minsize(880, 560)

    style = ttk.Style(root)
    for theme in ("vista", "clam", "default"):
        if theme in style.theme_names():
            style.theme_use(theme)
            break

    container = ttk.Frame(root, padding=12)
    container.pack(fill=tk.BOTH, expand=True)

    top = ttk.Frame(container)
    top.pack(fill=tk.X, pady=(0, 8))

    var_mode = tk.BooleanVar(value=ctrl.simulate)
    var_pos = tk.StringVar(value="Estimated Position: waiting...")
    var_backend = tk.StringVar(value="")

    main = ttk.PanedWindow(container, orient=tk.HORIZONTAL)
    main.pack(fill=tk.BOTH, expand=True)

    left = ttk.Frame(main)
    canvas = tk.Canvas(left, bg="#111827", highlightthickness=1, highlightbackground="#374151")
    canvas.pack(fill=tk.BOTH, expand=True)
    main.add(left, weight=3)

    right = ttk.Frame(main, padding=(10, 0, 0, 0))
    ttk.Label(right, text="3 BLE Beacons & Room Sensors", font=("Segoe UI", 10, "bold")).pack(anchor=tk.W, pady=(0, 8))
    node_labels: dict[int, tk.StringVar] = {}
    for nid in sorted(ctrl.engine.nodes):
        n = ctrl.engine.nodes[nid]
        frm = ttk.LabelFrame(right, text=f"Node {nid} ({n.name}) @ ({n.x:.0f}, {n.y:.0f}) - {n.room}", padding=8)
        frm.pack(fill=tk.X, pady=(0, 8))
        var = tk.StringVar(value="Waiting for BLE packets...")
        node_labels[nid] = var
        ttk.Label(frm, textvariable=var, justify=tk.LEFT, font=("Consolas", 9)).pack(anchor=tk.W)
    main.add(right, weight=2)

    def redraw() -> None:
        est = ctrl.engine.estimate_position()
        var_backend.set(ctrl.backend_status)
        if est["valid"]:
            var_pos.set(f"Estimated: ({est['x']:.2f}, {est['y']:.2f}) m  ->  {est['room']}")
        else:
            var_pos.set(f"Waiting for 3 beacons ({est['active_count']}/3 active)...")
        for n in est["nodes"]:
            node_labels[n["id"]].set(format_node_card_text(n))

        canvas.delete("all")
        w, h = canvas.winfo_width(), canvas.winfo_height()
        if w < 100 or h < 100:
            return
        pad = 42.0
        gw = float(ctrl.engine.config["grid"]["width_m"])
        gh = float(ctrl.engine.config["grid"]["height_m"])
        plot_w = w - 2 * pad
        plot_h = h - 2 * pad

        def to_px(gx: float, gy: float) -> tuple[float, float]:
            return (pad + (gx / gw) * plot_w, pad + (1.0 - gy / gh) * plot_h)

        for r in ctrl.engine.config["rooms"]:
            x0, y0 = to_px(r["x_min"], r["y_max"])
            x1, y1 = to_px(r["x_max"], r["y_min"])
            is_cur = est["valid"] and est["room_id"] == r["id"]
            canvas.create_rectangle(
                x0, y0, x1, y1, fill=r["color"],
                outline="#fbbf24" if is_cur else "#4b5563", width=3 if is_cur else 1,
            )
            canvas.create_text((x0 + x1) / 2, (y0 + y1) / 2, text=r["name"], fill="#e5e7eb", font=("Segoe UI", 11, "bold"))

        for n in est["nodes"]:
            nx, ny = to_px(n["x"], n["y"])
            if n["fresh"] and n["distance_m"] is not None:
                rx = (n["distance_m"] / gw) * plot_w
                ry = (n["distance_m"] / gh) * plot_h
                canvas.create_oval(nx - rx, ny - ry, nx + rx, ny + ry, outline="#38bdf8", dash=(4, 4))
            canvas.create_oval(nx - 9, ny - 9, nx + 9, ny + 9, fill="#22c55e" if n["fresh"] else "#6b7280", outline="#ffffff", width=2)
            canvas.create_text(nx, ny - 16, text=n["name"], fill="#86efac", font=("Consolas", 9, "bold"))

        if ctrl.simulate:
            tx, ty = to_px(ctrl.sim_user_x, ctrl.sim_user_y)
            canvas.create_oval(tx - 5, ty - 5, tx + 5, ty + 5, fill="#22d3ee", outline="#ffffff")

        if est["valid"]:
            ux, uy = to_px(est["x"], est["y"])
            canvas.create_oval(ux - 10, uy - 10, ux + 10, uy + 10, fill="#ef4444", outline="#ffffff", width=2)
            canvas.create_text(ux, uy + 18, text=f"({est['x']:.1f}, {est['y']:.1f})", fill="#fca5a5", font=("Consolas", 9, "bold"))

    def on_toggle() -> None:
        ctrl.simulate = bool(var_mode.get())
        ctrl.start()
        var_mode.set(ctrl.simulate)
        redraw()

    def on_click(ev: tk.Event) -> None:
        if not ctrl.simulate:
            return
        w, h = max(1, canvas.winfo_width()), max(1, canvas.winfo_height())
        pad = 42.0
        gw = float(ctrl.engine.config["grid"]["width_m"])
        gh = float(ctrl.engine.config["grid"]["height_m"])
        gx = (ev.x - pad) / max(1.0, w - 2 * pad) * gw
        gy = (1.0 - (ev.y - pad) / max(1.0, h - 2 * pad)) * gh
        ctrl.sim_user_x = max(0.0, min(gw, gx))
        ctrl.sim_user_y = max(0.0, min(gh, gy))
        ctrl.emit_sim_packets()
        redraw()

    ttk.Checkbutton(top, text="Simulate 3 Beacons (click map to move)", variable=var_mode, command=on_toggle).pack(side=tk.LEFT, padx=(0, 12))
    ttk.Label(top, textvariable=var_pos, font=("Segoe UI", 11, "bold")).pack(side=tk.LEFT)
    ttk.Label(top, textvariable=var_backend).pack(side=tk.RIGHT)

    canvas.bind("<Button-1>", on_click)
    canvas.bind("<Configure>", lambda *_: redraw())

    after_id: list[str] = []

    def tick() -> None:
        if ctrl.simulate:
            ctrl.emit_sim_packets()
        redraw()
        after_id[:] = [root.after(100, tick)]

    def on_close() -> None:
        if after_id:
            try:
                root.after_cancel(after_id[0])
            except Exception:
                pass
        ctrl.stop()
        root.destroy()

    root.protocol("WM_DELETE_WINDOW", on_close)
    ctrl.start()
    var_mode.set(ctrl.simulate)
    tick()
    root.mainloop()
    return 0


def main() -> int:
    parser = argparse.ArgumentParser(description="DoAn2026 Cau 2 BLE Indoor Positioning Monitor")
    parser.add_argument("--sim", action="store_true", help="Start in 3-beacon simulation mode")
    parser.add_argument("--gui", choices=("auto", "gtk", "tk"), default="auto")
    args = parser.parse_args()

    engine = IpsEngine.from_config_file()
    ctrl = IpsController(engine, simulate=args.sim)

    if args.gui == "gtk" or (args.gui == "auto" and platform.system() == "Linux"):
        return run_gtk(ctrl)
    return run_tk(ctrl)


if __name__ == "__main__":
    raise SystemExit(main())
