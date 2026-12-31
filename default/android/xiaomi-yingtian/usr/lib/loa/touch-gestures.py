#!/usr/bin/env python3
"""Orientation-aware multi-touch evdev gesture helper for Xiaomi Pad 9 Pro Max.

Listens passively (no grab) to Xiaomi_Touch_Input_0 ABS_MT_* events and
/run/loa-autorotate/state.json display_transform, dispatching Hyprland/Omarchy
actions on coherent 3-finger and 4-finger swipes while leaving 1/2-finger
touch scrolling, taps, long-press, and pinch-to-zoom completely untouched.
"""
import fcntl
import json
import os
import selectors
import signal
import socket
import struct
import subprocess
import sys
import time

import evdev
from evdev import ecodes

TARGET_DEVICE_NAME = "Xiaomi_Touch_Input_0"
AUTOROTATE_STATE_PATH = "/run/loa-autorotate/state.json"
DEFAULT_RES_UNITS_PER_MM = 1212.0

MIN_SWIPE_MM = 18.0
MIN_PER_FINGER_MM = 6.0
AXIS_RATIO = 1.6
SETTLE_SECONDS = 0.035
COOLDOWN_SECONDS = 0.25

NETLINK_KOBJECT_UEVENT = 15

active_children: list[subprocess.Popen] = []
last_dispatch_time = 0.0


def reap_children() -> None:
    global active_children
    if active_children:
        active_children = [p for p in active_children if p.poll() is None]


def spawn_async(args: list[str]) -> None:
    reap_children()
    try:
        proc = subprocess.Popen(
            args,
            stdout=subprocess.DEVNULL,
            stderr=subprocess.DEVNULL,
            start_new_session=True,
        )
        active_children.append(proc)
    except OSError:
        pass


def active_layer_namespaces() -> set[str]:
    try:
        out = subprocess.check_output(
            ["hyprctl", "-j", "layers"],
            stderr=subprocess.DEVNULL,
            text=True,
            timeout=1.0,
        )
        data = json.loads(out)
    except (OSError, subprocess.SubprocessError, json.JSONDecodeError):
        return set()

    if not isinstance(data, dict):
        return set()
    layers: set[str] = set()
    for mon in data.values():
        if not isinstance(mon, dict):
            continue
        levels = mon.get("levels", {})
        if not isinstance(levels, dict):
            continue
        for level_entries in levels.values():
            if not isinstance(level_entries, list):
                continue
            for entry in level_entries:
                if not isinstance(entry, dict):
                    continue
                ns = entry.get("namespace")
                if ns:
                    layers.add(ns)
    return layers


def read_display_transform() -> int:
    try:
        with open(AUTOROTATE_STATE_PATH, "r", encoding="utf-8") as fh:
            data = json.load(fh)
        if not isinstance(data, dict):
            return 0
        return int(data.get("display_transform", 0)) % 4
    except (OSError, ValueError, TypeError, AttributeError, json.JSONDecodeError):
        return 0


def raw_delta_to_screen_mm(
    dx_raw: float, dy_raw: float, display_transform: int, res_x: float, res_y: float
) -> tuple[float, float]:
    du = dx_raw / res_x
    dv = dy_raw / res_y
    t = display_transform % 4
    if t == 0:
        return (dv, -du)
    if t == 1:
        return (du, dv)
    if t == 2:
        return (-dv, du)
    return (-du, -dv)


def evaluate_swipe(
    starts: dict[int, tuple[int, int]],
    current: dict[int, tuple[int, int]],
    display_transform: int,
    res_x: float,
    res_y: float,
) -> str | None:
    if not starts or set(starts.keys()) != set(current.keys()):
        return None

    deltas = [
        raw_delta_to_screen_mm(
            current[s][0] - starts[s][0],
            current[s][1] - starts[s][1],
            display_transform,
            res_x,
            res_y,
        )
        for s in starts
    ]
    n = len(deltas)
    mean_x = sum(d[0] for d in deltas) / n
    mean_y = sum(d[1] for d in deltas) / n

    if abs(mean_x) >= MIN_SWIPE_MM and abs(mean_x) > AXIS_RATIO * abs(mean_y):
        if mean_x < 0:
            if all(d[0] <= -MIN_PER_FINGER_MM for d in deltas):
                return "left"
        else:
            if all(d[0] >= MIN_PER_FINGER_MM for d in deltas):
                return "right"
    elif abs(mean_y) >= MIN_SWIPE_MM and abs(mean_y) > AXIS_RATIO * abs(mean_x):
        if mean_y < 0:
            if all(d[1] <= -MIN_PER_FINGER_MM for d in deltas):
                return "up"
        else:
            if all(d[1] >= MIN_PER_FINGER_MM for d in deltas):
                return "down"
    return None


def dispatch_gesture(count: int, direction: str) -> None:
    global last_dispatch_time
    now = time.monotonic()
    if (now - last_dispatch_time) < COOLDOWN_SECONDS:
        return
    last_dispatch_time = now

    if count == 3:
        if direction == "left":
            spawn_async(["hyprctl", "dispatch", 'hl.dsp.focus({ workspace = "r+1" })'])
        elif direction == "right":
            spawn_async(["hyprctl", "dispatch", 'hl.dsp.focus({ workspace = "r-1" })'])
        elif direction == "up":
            layers = active_layer_namespaces()
            if "omarchy-menu" in layers:
                spawn_async(["omarchy-menu", "close"])
            spawn_async(["omarchy-shell", "omarchy.dock", "apps"])
        elif direction == "down":
            layers = active_layer_namespaces()
            if "omarchy-dock-apps" in layers:
                spawn_async(["omarchy-shell", "omarchy.dock", "apps"])
            elif "omarchy-menu" in layers:
                spawn_async(["omarchy-menu", "close"])
            else:
                spawn_async(["omarchy-menu", "toggle", "root"])
    elif count == 4:
        if direction == "left":
            spawn_async(
                ["hyprctl", "dispatch", 'hl.dsp.window.move({ workspace = "r+1" })']
            )
        elif direction == "right":
            spawn_async(
                ["hyprctl", "dispatch", 'hl.dsp.window.move({ workspace = "r-1" })']
            )


def _eviocgmtslots(num_slots: int) -> int:
    # _IOR('E', 0x0a, 4 * (num_slots + 1))
    size = 4 * (num_slots + 1)
    return (2 << 30) | (size << 16) | (ord("E") << 8) | 0x0A


class TouchTracker:
    def __init__(self, dev: evdev.InputDevice) -> None:
        self.dev = dev
        self.slots: dict[int, dict[str, int | None]] = {}
        self.current_slot = 0
        self.dropping_events = False
        self.seq_triggered = False
        self.btn_touch_released = False
        self.gesture: dict | None = None

        self.num_slots = 10
        self.res_x = DEFAULT_RES_UNITS_PER_MM
        self.res_y = DEFAULT_RES_UNITS_PER_MM
        try:
            abs_slot = dev.absinfo(ecodes.ABS_MT_SLOT)
            if abs_slot and abs_slot.max >= 0:
                self.num_slots = min(32, abs_slot.max + 1)
                self.current_slot = abs_slot.value
            abs_x = dev.absinfo(ecodes.ABS_MT_POSITION_X)
            abs_y = dev.absinfo(ecodes.ABS_MT_POSITION_Y)
            if abs_x and abs_x.resolution > 0:
                self.res_x = float(abs_x.resolution)
            if abs_y and abs_y.resolution > 0:
                self.res_y = float(abs_y.resolution)
        except OSError:
            pass

        self._sync_slots_from_kernel()

    def _sync_slots_from_kernel(self) -> None:
        try:
            req = _eviocgmtslots(self.num_slots)
            fmt = "I" + ("i" * self.num_slots)
            results: dict[int, list[int]] = {}
            for code in (
                ecodes.ABS_MT_TRACKING_ID,
                ecodes.ABS_MT_POSITION_X,
                ecodes.ABS_MT_POSITION_Y,
            ):
                buf = bytearray(struct.pack(fmt, code, *([0] * self.num_slots)))
                fcntl.ioctl(self.dev.fd, req, buf, True)
                results[code] = list(struct.unpack(fmt, buf)[1:])

            for s in range(self.num_slots):
                self.slots[s] = {
                    "tid": results[ecodes.ABS_MT_TRACKING_ID][s],
                    "x": results[ecodes.ABS_MT_POSITION_X][s],
                    "y": results[ecodes.ABS_MT_POSITION_Y][s],
                }
        except OSError:
            pass

    def reset(self) -> None:
        abs_slot = self.dev.absinfo(ecodes.ABS_MT_SLOT)
        if abs_slot is not None:
            self.current_slot = abs_slot.value
        for entry in self.slots.values():
            entry["tid"] = -1
        self._sync_slots_from_kernel()
        self.seq_triggered = False
        self.btn_touch_released = False
        self.gesture = None

    def process_events(self) -> None:
        while True:
            try:
                events = list(self.dev.read())
            except BlockingIOError:
                return
            if not events:
                return

            for ev in events:
                if self.dropping_events:
                    if ev.type == ecodes.EV_SYN and ev.code == ecodes.SYN_REPORT:
                        self.reset()
                        self.dropping_events = False
                    continue

                if ev.type == ecodes.EV_ABS:
                    if ev.code == ecodes.ABS_MT_SLOT:
                        self.current_slot = ev.value
                    elif ev.code == ecodes.ABS_MT_TRACKING_ID:
                        entry = self.slots.setdefault(
                            self.current_slot, {"tid": -1, "x": None, "y": None}
                        )
                        entry["tid"] = ev.value
                    elif ev.code == ecodes.ABS_MT_POSITION_X:
                        entry = self.slots.setdefault(
                            self.current_slot, {"tid": -1, "x": None, "y": None}
                        )
                        entry["x"] = ev.value
                    elif ev.code == ecodes.ABS_MT_POSITION_Y:
                        entry = self.slots.setdefault(
                            self.current_slot, {"tid": -1, "x": None, "y": None}
                        )
                        entry["y"] = ev.value
                elif ev.type == ecodes.EV_KEY and ev.code == ecodes.BTN_TOUCH:
                    if ev.value == 0:
                        self.btn_touch_released = True
                elif ev.type == ecodes.EV_SYN:
                    if ev.code == ecodes.SYN_DROPPED:
                        self.dropping_events = True
                    elif ev.code == ecodes.SYN_REPORT:
                        self._handle_syn_report()

    def _handle_syn_report(self) -> None:
        now = time.monotonic()
        active = {
            s: (d["x"], d["y"])
            for s, d in self.slots.items()
            if d.get("tid", -1) >= 0 and d["x"] is not None and d["y"] is not None
        }
        n = len(active)

        if n == 0:
            if (
                self.gesture is not None
                and not self.seq_triggered
                and self.gesture["last_eval"] is not None
            ):
                dispatch_gesture(self.gesture["count"], self.gesture["last_eval"])
            self.gesture = None
            self.seq_triggered = False
        elif not self.seq_triggered:
            if n in (3, 4):
                if self.gesture is None:
                    self.gesture = {
                        "count": n,
                        "t0": now,
                        "transform": read_display_transform(),
                        "starts": dict(active),
                        "last_eval": None,
                    }
                elif n != self.gesture["count"]:
                    if n > self.gesture["count"]:
                        new_starts = {
                            s: self.gesture["starts"].get(s, pos)
                            for s, pos in active.items()
                        }
                        self.gesture = {
                            "count": n,
                            "t0": now,
                            "transform": self.gesture["transform"],
                            "starts": new_starts,
                            "last_eval": None,
                        }
                    else:
                        if self.gesture["last_eval"] is not None:
                            dispatch_gesture(
                                self.gesture["count"], self.gesture["last_eval"]
                            )
                            self.seq_triggered = True
                        self.gesture = None

                if self.gesture is not None and not self.seq_triggered:
                    direction = evaluate_swipe(
                        self.gesture["starts"],
                        active,
                        self.gesture["transform"],
                        self.res_x,
                        self.res_y,
                    )
                    self.gesture["last_eval"] = direction
                    if (
                        direction is not None
                        and (now - self.gesture["t0"]) >= SETTLE_SECONDS
                    ):
                        dispatch_gesture(self.gesture["count"], direction)
                        self.seq_triggered = True
                        self.gesture = None
            else:
                if self.gesture is not None and self.gesture["last_eval"] is not None:
                    dispatch_gesture(self.gesture["count"], self.gesture["last_eval"])
                    self.seq_triggered = True
                self.gesture = None

        if self.btn_touch_released:
            for entry in self.slots.values():
                entry["tid"] = -1
            self.btn_touch_released = False
            self.gesture = None
            self.seq_triggered = False


def open_uevent_socket() -> socket.socket:
    sock = socket.socket(socket.AF_NETLINK, socket.SOCK_RAW, NETLINK_KOBJECT_UEVENT)
    sock.bind((os.getpid(), 1))
    sock.setblocking(False)
    return sock


def sync_touch_devices(
    sel: selectors.DefaultSelector, trackers: dict[int, TouchTracker]
) -> None:
    open_paths = {t.dev.path for t in trackers.values()}
    for path in sorted(evdev.list_devices(writable=False)):
        if path in open_paths:
            continue
        try:
            dev = evdev.InputDevice(path, readonly=True)
        except OSError:
            continue
        if dev.name != TARGET_DEVICE_NAME:
            dev.close()
            continue
        os.set_blocking(dev.fd, False)
        tracker = TouchTracker(dev)
        trackers[dev.fd] = tracker
        sel.register(dev.fd, selectors.EVENT_READ, tracker)


def close_tracker(
    sel: selectors.DefaultSelector, trackers: dict[int, TouchTracker], fd: int
) -> None:
    tracker = trackers.pop(fd, None)
    if tracker is None:
        return
    try:
        sel.unregister(fd)
    except (KeyError, ValueError):
        pass
    try:
        tracker.dev.close()
    except OSError:
        pass


def main() -> int:
    running = True

    def stop(_signum, _frame) -> None:
        nonlocal running
        running = False

    signal.signal(signal.SIGTERM, stop)
    signal.signal(signal.SIGINT, stop)

    sel = selectors.DefaultSelector()
    uevent_sock = open_uevent_socket()
    sel.register(uevent_sock.fileno(), selectors.EVENT_READ, "uevent")
    wake_read, wake_write = os.pipe2(os.O_NONBLOCK | os.O_CLOEXEC)
    previous_wakeup = signal.set_wakeup_fd(wake_write)
    sel.register(wake_read, selectors.EVENT_READ, "signal")

    trackers: dict[int, TouchTracker] = {}

    try:
        sync_touch_devices(sel, trackers)
        rescan_at: float | None = None if trackers else time.monotonic() + 1.0
        while running:
            reap_children()
            timeout = None
            if rescan_at is not None:
                timeout = max(0.05, rescan_at - time.monotonic())
            events = sel.select(timeout=timeout)
            if not running:
                break

            now = time.monotonic()
            need_rescan = False

            for key, _mask in events:
                if key.data == "uevent":
                    while True:
                        try:
                            raw = uevent_sock.recv(8192)
                        except BlockingIOError:
                            break
                        if b"SUBSYSTEM=input" in raw:
                            need_rescan = True
                else:
                    tracker: TouchTracker = key.data
                    try:
                        tracker.process_events()
                    except OSError:
                        close_tracker(sel, trackers, key.fd)
                        need_rescan = True

            if need_rescan or (rescan_at is not None and now >= rescan_at):
                sync_touch_devices(sel, trackers)
                if need_rescan:
                    # Device node permissions (udev input group) can settle moments after kernel add
                    rescan_at = time.monotonic() + 0.25 if not trackers else time.monotonic() + 0.5
                elif not trackers:
                    rescan_at = time.monotonic() + 2.0
                else:
                    rescan_at = None
    finally:
        signal.set_wakeup_fd(previous_wakeup)
        for fd in list(trackers.keys()):
            close_tracker(sel, trackers, fd)
        sel.close()
        os.close(wake_read)
        os.close(wake_write)
        uevent_sock.close()

    return 0


if __name__ == "__main__":
    sys.exit(main())
