#!/usr/bin/env python3
"""Event-driven auto-rotation daemon for Xiaomi Pad 9 Pro Max (yingtian).

Locks display, touch, and stylus to landscape (DSI-1 transform 0, input transform 3)
when the Xiaomi pogo keyboard (0006:15D9:00A3) is attached, and auto-rotates
atomically from XRING O3 sensorhub events when detached.
"""
import argparse
import fcntl
import glob
import json
import math
import os
import selectors
import signal
import socket
import struct
import subprocess
import sys
import time

RUN_DIR = "/run/loa-autorotate"
STATE_PATH = os.path.join(RUN_DIR, "state.json")
CTL_SOCK_PATH = os.path.join(RUN_DIR, "ctl.sock")
BRIDGE_BIN = "/usr/lib/loa/autorotate-run.sh"
HYPR_RUNTIME_DIR = "/run/user/1000"
OUTPUT_NAME = "DSI-1"
POGO_KB_HID_GLOB = "/sys/bus/hid/devices/0006:15D9:00A3*"

# Linux input EV_SW / SW_TABLET_MODE constants
EV_SW = 0x05
SW_TABLET_MODE = 0x01
EVIOCGSW_8 = 0x8008451B
INPUT_EVENT_STRUCT = struct.Struct("llHHi")

# NETLINK_KOBJECT_UEVENT (15), group 1 (kernel uevents)
NETLINK_KOBJECT_UEVENT = 15

# Default landscape baseline: DSI-1 transform=0, touch/tablet transform=3.
# input_transform = (3 + display_transform) % 4 (verified against Hyprland).
LANDSCAPE_TRANSFORM = 0


def input_transform_for(display_transform: int) -> int:
    return (3 + (display_transform % 4)) % 4


def is_keyboard_attached() -> bool:
    return bool(glob.glob(POGO_KB_HID_GLOB))


def find_hall_event_path() -> str | None:
    for p in sorted(glob.glob("/sys/class/input/event*/device/name")):
        try:
            with open(p, "r", encoding="utf-8") as fh:
                if fh.read().strip() == "xiaomi-hall":
                    ev = p.split("/")[4]
                    return os.path.join("/dev/input", ev)
        except OSError:
            pass
    return None


def read_tablet_mode_fd(fd: int) -> bool:
    buf = bytearray(8)
    fcntl.ioctl(fd, EVIOCGSW_8, buf, True)
    bits = int.from_bytes(buf, "little")
    return bool(bits & (1 << SW_TABLET_MODE))


def find_hypr_sig() -> str:
    hypr_dir = os.path.join(HYPR_RUNTIME_DIR, "hypr")
    try:
        entries = sorted(
            (e for e in os.listdir(hypr_dir) if os.path.exists(os.path.join(hypr_dir, e, ".socket.sock"))),
            key=lambda e: os.path.getmtime(os.path.join(hypr_dir, e, ".socket.sock")),
            reverse=True,
        )
        return entries[0] if entries else ""
    except OSError:
        return ""


def hypr_env() -> dict | None:
    sig = find_hypr_sig()
    if not sig:
        return None
    env = os.environ.copy()
    env["XDG_RUNTIME_DIR"] = HYPR_RUNTIME_DIR
    env["HYPRLAND_INSTANCE_SIGNATURE"] = sig
    return env


def get_dsi1_monitor_params(env: dict) -> dict | None:
    try:
        out = subprocess.check_output(["hyprctl", "-j", "monitors"], env=env, text=True, timeout=3)
        mons = json.loads(out)
        for m in mons:
            if m.get("name") == OUTPUT_NAME:
                return m
    except Exception:
        pass
    return None


def apply_hypr_orientation(display_transform: int) -> bool:
    env = hypr_env()
    if not env:
        return False
    mon = get_dsi1_monitor_params(env)
    if mon:
        w = int(mon.get("width", 3408))
        h = int(mon.get("height", 2272))
        rr = int(round(float(mon.get("refreshRate", 120.0))))
        scale = mon.get("scale", 2)
        pos = f"{int(mon.get('x', 0))}x{int(mon.get('y', 0))}"
        mode = f"{w}x{h}@{rr}"
    else:
        mode = "3408x2272@120"
        pos = "0x0"
        scale = 2

    in_t = input_transform_for(display_transform)
    lua = (
        f'hl.monitor({{ output = "{OUTPUT_NAME}", mode = "{mode}", position = "{pos}", '
        f"scale = {scale}, transform = {display_transform} }}); "
        f"hl.config({{ input = {{ "
        f'touchdevice = {{ transform = {in_t}, output = "{OUTPUT_NAME}" }}, '
        f'tablet = {{ transform = {in_t}, output = "{OUTPUT_NAME}" }} '
        f"}} }})"
    )
    try:
        res = subprocess.run(
            ["hyprctl", "eval", lua],
            env=env,
            capture_output=True,
            text=True,
            timeout=5,
        )
        return res.returncode == 0
    except Exception:
        return False


def classify_accel(ax: float, ay: float, az: float, current: int) -> int | None:
    # Reject flat-on-surface readings so tilt jitter on a desk does not flip orientation.
    if abs(az) > 7.5 or math.hypot(ax, ay) < 4.5:
        return None
    abs_x, abs_y = abs(ax), abs(ay)
    # Hysteresis deadband: require clear dominant axis (> 5.5 m/s^2 and 1.5x other axis).
    if abs_x > 5.5 and abs_x > 1.5 * abs_y:
        # Landscape orientations: transform 0 vs 2
        return 0 if ax > 0 else 2
    if abs_y > 5.5 and abs_y > 1.5 * abs_x:
        # Portrait orientations: transform 1 vs 3
        return 1 if ay > 0 else 3
    return None


def map_device_orient(val: int) -> int | None:
    # Xiaomi Pad 9 Pro Max Android DEVICE_ORIENTATION mapping to Hyprland DSI-1 transform:
    #   0 (portrait, physical left up, ay > 0) -> DSI-1 transform 1
    #   1 (landscape, camera up, ax > 0)       -> DSI-1 transform 0
    #   2 (portrait, USB-C up, ay < 0)         -> DSI-1 transform 3
    #   3 (landscape, pogo up, ax < 0)         -> DSI-1 transform 2
    if 0 <= val <= 3:
        return val ^ 1
    return None


class AutoRotateDaemon:
    def __init__(self):
        self.sel = selectors.DefaultSelector()
        self.running = True
        self.keyboard_attached = is_keyboard_attached()
        self.tablet_mode = False
        self.hall_fd = None
        self.override_mode = "auto"  # "auto" or "manual"
        self.manual_transform = LANDSCAPE_TRANSFORM
        self.sensor_transform = LANDSCAPE_TRANSFORM
        self.applied_transform = None
        self.pending_candidate = None
        self.pending_since = 0.0
        self.last_accel = None
        self.sensor_source = None
        self.bridge_proc = None
        self.bridge_buf = b""
        self.next_bridge_retry = 0.0
        self.hypr_sock = None
        self.hypr_sig = ""
        self.uevent_sock = None
        self.ctl_sock = None

    def is_landscape_locked(self) -> bool:
        return self.keyboard_attached and not self.tablet_mode

    def target_transform(self) -> int:
        if self.override_mode == "manual":
            return self.manual_transform
        if self.is_landscape_locked():
            return LANDSCAPE_TRANSFORM
        return self.sensor_transform

    def write_state(self):
        os.makedirs(RUN_DIR, exist_ok=True)
        cur = self.target_transform()
        if self.override_mode == "manual":
            mode = "manual"
        elif self.is_landscape_locked():
            mode = "keyboard-locked"
        else:
            mode = "auto"
        payload = {
            "keyboard_attached": self.keyboard_attached,
            "tablet_mode": self.tablet_mode,
            "mode": mode,
            "display_transform": self.applied_transform if self.applied_transform is not None else cur,
            "input_transform": input_transform_for(
                self.applied_transform if self.applied_transform is not None else cur
            ),
            "sensor_source": self.sensor_source,
            "last_accel": self.last_accel,
            "bridge_running": self.bridge_proc is not None and self.bridge_proc.poll() is None,
        }
        tmp = STATE_PATH + ".tmp"
        with open(tmp, "w") as f:
            json.dump(payload, f, indent=2)
            f.write("\n")
        os.replace(tmp, STATE_PATH)

    def sync_orientation(self, force: bool = False):
        target = self.target_transform()
        if not force and self.applied_transform == target:
            self.write_state()
            return
        if apply_hypr_orientation(target):
            self.applied_transform = target
        self.write_state()

    def start_bridge(self):
        if self.bridge_proc is not None:
            if self.bridge_proc.poll() is None:
                return
            self.stop_bridge()
            if self.next_bridge_retry == 0.0:
                self.next_bridge_retry = time.monotonic() + 2.0
        now = time.monotonic()
        if now < self.next_bridge_retry:
            return
        try:
            self.bridge_proc = subprocess.Popen(
                [BRIDGE_BIN, "--run", "auto"],
                stdout=subprocess.PIPE,
                stderr=subprocess.DEVNULL,
                bufsize=0,
            )
            os.set_blocking(self.bridge_proc.stdout.fileno(), False)
            self.sel.register(self.bridge_proc.stdout, selectors.EVENT_READ, self.on_bridge_read)
            self.bridge_buf = b""
            self.next_bridge_retry = 0.0
        except Exception as e:
            print(f"autorotate: failed to start sensorhub bridge: {e}", file=sys.stderr)
            self.bridge_proc = None
            self.next_bridge_retry = time.monotonic() + 2.0

    def stop_bridge(self):
        if self.bridge_proc is None:
            return
        try:
            if self.bridge_proc.stdout:
                try:
                    self.sel.unregister(self.bridge_proc.stdout)
                except Exception:
                    pass
                self.bridge_proc.stdout.close()
            self.bridge_proc.terminate()
            try:
                self.bridge_proc.wait(timeout=2)
            except subprocess.TimeoutExpired:
                self.bridge_proc.kill()
                self.bridge_proc.wait(timeout=1)
        except Exception:
            pass
        self.bridge_proc = None
        self.bridge_buf = b""

    def update_bridge_for_mode(self):
        if self.override_mode == "manual" or self.is_landscape_locked():
            self.stop_bridge()
        else:
            self.start_bridge()
        self.write_state()

    def on_bridge_read(self, fileobj):
        if self.bridge_proc is None or fileobj is not self.bridge_proc.stdout:
            return
        saw_eof = False
        while True:
            try:
                chunk = os.read(fileobj.fileno(), 4096)
            except BlockingIOError:
                break
            except OSError:
                saw_eof = True
                break
            if not chunk:
                saw_eof = True
                break
            self.bridge_buf += chunk
        while b"\n" in self.bridge_buf:
            line_b, self.bridge_buf = self.bridge_buf.split(b"\n", 1)
            line = line_b.decode("utf-8", errors="replace").strip()
            if not line:
                continue
            self.handle_bridge_line(line)
        if saw_eof:
            self.stop_bridge()
            self.next_bridge_retry = time.monotonic() + 2.0

    def handle_bridge_line(self, line: str):
        parts = line.split()
        if not parts:
            return
        tag = parts[0]
        if tag == "READY":
            self.sensor_source = " ".join(parts[1:])
            self.write_state()
            return
        candidate = None
        if tag == "ORIENT" and len(parts) >= 2:
            try:
                val = int(float(parts[1]))
                candidate = map_device_orient(val)
            except ValueError:
                return
        elif tag == "ACCEL" and len(parts) >= 4:
            try:
                ax, ay, az = float(parts[1]), float(parts[2]), float(parts[3])
                self.last_accel = [round(ax, 3), round(ay, 3), round(az, 3)]
                candidate = classify_accel(ax, ay, az, self.sensor_transform)
            except ValueError:
                return

        if candidate is None:
            return
        if candidate == self.sensor_transform:
            self.pending_candidate = None
            return

        now = time.monotonic()
        if tag == "ORIENT":
            # DEVICE_ORIENTATION is already hardware-debounced by sensorhub.
            self.sensor_transform = candidate
            self.pending_candidate = None
            self.sync_orientation()
            return

        if self.pending_candidate != candidate:
            self.pending_candidate = candidate
            self.pending_since = now
        elif now - self.pending_since >= 0.25:
            self.sensor_transform = candidate
            self.pending_candidate = None
            self.sync_orientation()

    def setup_uevent(self):
        s = socket.socket(socket.AF_NETLINK, socket.SOCK_DGRAM, NETLINK_KOBJECT_UEVENT)
        s.bind((os.getpid(), 1))
        s.setblocking(False)
        self.uevent_sock = s
        self.sel.register(s, selectors.EVENT_READ, self.on_uevent)

    def on_uevent(self, sock):
        try:
            data = sock.recv(8192)
        except OSError:
            return
        text = data.decode("utf-8", errors="replace")
        if "15D9" in text.upper() or "HID" in text.upper() or "INPUT" in text.upper():
            previous = self.keyboard_attached, self.tablet_mode
            self.keyboard_attached = is_keyboard_attached()
            if self.hall_fd is None:
                self.setup_hall()
            if previous != (self.keyboard_attached, self.tablet_mode):
                self.sync_input_mode()

    def sync_input_mode(self):
        self.pending_candidate = None
        self.next_bridge_retry = 0.0
        self.update_bridge_for_mode()
        self.sync_orientation()

    def setup_hall(self):
        path = find_hall_event_path()
        if not path:
            return
        try:
            fd = os.open(path, os.O_RDONLY | os.O_NONBLOCK)
        except OSError:
            return
        try:
            tablet_mode = read_tablet_mode_fd(fd)
            self.sel.register(fd, selectors.EVENT_READ, self.on_hall_read)
        except OSError:
            os.close(fd)
            return
        self.hall_fd = fd
        self.tablet_mode = tablet_mode

    def on_hall_read(self, fd):
        try:
            data = os.read(fd, INPUT_EVENT_STRUCT.size * 32)
        except BlockingIOError:
            return
        except OSError:
            data = b""
        if not data:
            self.sel.unregister(fd)
            os.close(fd)
            self.hall_fd = None
            # The replacement device's uevent can arrive before this read fails.
            previous = self.tablet_mode
            self.setup_hall()
            if previous != self.tablet_mode:
                self.sync_input_mode()
            return
        changed = False
        sz = INPUT_EVENT_STRUCT.size
        for off in range(0, len(data) - (len(data) % sz), sz):
            _, _, ev_type, ev_code, ev_val = INPUT_EVENT_STRUCT.unpack_from(data, off)
            if ev_type == EV_SW and ev_code == SW_TABLET_MODE:
                new_mode = bool(ev_val)
                if new_mode != self.tablet_mode:
                    self.tablet_mode = new_mode
                    changed = True
        if changed:
            self.sync_input_mode()

    def try_connect_hypr_events(self):
        if self.hypr_sock is not None:
            return
        sig = find_hypr_sig()
        if not sig:
            return
        sock_path = os.path.join(HYPR_RUNTIME_DIR, "hypr", sig, ".socket2.sock")
        if not os.path.exists(sock_path):
            return
        try:
            s = socket.socket(socket.AF_UNIX, socket.SOCK_STREAM)
            s.connect(sock_path)
            s.setblocking(False)
            self.hypr_sock = s
            self.hypr_sig = sig
            self.sel.register(s, selectors.EVENT_READ, self.on_hypr_event)
            self.sync_orientation(force=True)
        except OSError:
            try:
                s.close()
            except Exception:
                pass

    def close_hypr_events(self):
        if self.hypr_sock is None:
            return
        try:
            self.sel.unregister(self.hypr_sock)
        except Exception:
            pass
        try:
            self.hypr_sock.close()
        except Exception:
            pass
        self.hypr_sock = None
        self.hypr_sig = ""

    def on_hypr_event(self, sock):
        try:
            data = sock.recv(4096)
        except OSError:
            data = b""
        if not data:
            self.close_hypr_events()
            self.applied_transform = None
            return
        if b"configreloaded>>" in data:
            self.sync_orientation(force=True)

    def setup_ctl_sock(self):
        os.makedirs(RUN_DIR, exist_ok=True)
        if os.path.exists(CTL_SOCK_PATH):
            os.unlink(CTL_SOCK_PATH)
        s = socket.socket(socket.AF_UNIX, socket.SOCK_STREAM)
        s.bind(CTL_SOCK_PATH)
        os.chmod(CTL_SOCK_PATH, 0o600)
        s.listen(8)
        s.setblocking(False)
        self.ctl_sock = s
        self.sel.register(s, selectors.EVENT_READ, self.on_ctl_accept)

    def on_ctl_accept(self, sock):
        try:
            conn, _ = sock.accept()
        except OSError:
            return
        try:
            conn.settimeout(1.0)
            req = conn.recv(1024).decode("utf-8", errors="replace").strip()
            resp = self.handle_ctl_cmd(req)
            conn.sendall((json.dumps(resp) + "\n").encode("utf-8"))
        except Exception as e:
            try:
                conn.sendall((json.dumps({"ok": False, "error": str(e)}) + "\n").encode("utf-8"))
            except Exception:
                pass
        finally:
            conn.close()

    def handle_ctl_cmd(self, req: str) -> dict:
        parts = req.split()
        cmd = parts[0] if parts else "status"
        if cmd == "status":
            self.write_state()
            with open(STATE_PATH) as f:
                return {"ok": True, **json.load(f)}
        if cmd == "auto":
            self.override_mode = "auto"
            self.next_bridge_retry = 0.0
            self.update_bridge_for_mode()
            self.sync_orientation(force=True)
            return {"ok": True, "mode": self.override_mode, "display_transform": self.applied_transform}
        if cmd == "set" and len(parts) == 2:
            t = int(parts[1])
            if t < 0 or t > 3:
                return {"ok": False, "error": "transform must be 0..3"}
            self.override_mode = "manual"
            self.manual_transform = t
            self.update_bridge_for_mode()
            self.sync_orientation(force=True)
            return {"ok": True, "mode": "manual", "display_transform": self.applied_transform}
        return {"ok": False, "error": f"unknown command: {req}"}

    def run(self):
        wake_r, wake_w = os.pipe()
        os.set_blocking(wake_r, False)
        os.set_blocking(wake_w, False)
        prev_wakeup = signal.set_wakeup_fd(wake_w, warn_on_full_buffer=False)
        self.sel.register(wake_r, selectors.EVENT_READ, lambda fd: os.read(fd, 64))
        signal.signal(signal.SIGTERM, lambda *_: setattr(self, "running", False))
        signal.signal(signal.SIGINT, lambda *_: setattr(self, "running", False))

        self.setup_uevent()
        self.setup_hall()
        self.setup_ctl_sock()
        self.try_connect_hypr_events()
        self.update_bridge_for_mode()
        self.sync_orientation(force=True)

        while self.running:
            need_bridge = (
                not self.is_landscape_locked()
                and self.override_mode == "auto"
                and (self.bridge_proc is None or self.bridge_proc.poll() is not None)
            )
            timeout = None
            if self.hypr_sock is None:
                timeout = 2.0
            if need_bridge:
                delay = max(0.1, self.next_bridge_retry - time.monotonic())
                timeout = delay if timeout is None else min(timeout, delay)

            events = self.sel.select(timeout=timeout)
            if not self.running:
                break
            for key, _ in events:
                key.data(key.fileobj)
            if not self.running:
                break

            if self.hypr_sock is None:
                self.try_connect_hypr_events()
            if (
                not self.is_landscape_locked()
                and self.override_mode == "auto"
                and (self.bridge_proc is None or self.bridge_proc.poll() is not None)
            ):
                self.start_bridge()

        signal.set_wakeup_fd(prev_wakeup)
        try:
            self.sel.unregister(wake_r)
        except Exception:
            pass
        os.close(wake_r)
        os.close(wake_w)

        self.stop_bridge()
        self.close_hypr_events()
        if self.hall_fd is not None:
            try:
                self.sel.unregister(self.hall_fd)
            except Exception:
                pass
            os.close(self.hall_fd)
            self.hall_fd = None
        if self.uevent_sock:
            self.uevent_sock.close()
        if self.ctl_sock:
            self.ctl_sock.close()
        if os.path.exists(CTL_SOCK_PATH):
            os.unlink(CTL_SOCK_PATH)


def send_ctl(cmd: str) -> int:
    s = socket.socket(socket.AF_UNIX, socket.SOCK_STREAM)
    s.settimeout(3.0)
    s.connect(CTL_SOCK_PATH)
    s.sendall((cmd + "\n").encode("utf-8"))
    data = s.recv(4096).decode("utf-8", errors="replace").strip()
    s.close()
    print(data)
    return 0


def main():
    ap = argparse.ArgumentParser(description="LOA yingtian auto-rotation daemon")
    ap.add_argument("--status", action="store_true", help="Query running daemon status")
    ap.add_argument("--set", metavar="0..3|auto", help="Set orientation transform or restore auto")
    args = ap.parse_args()

    if args.status:
        return send_ctl("status")
    if args.set is not None:
        if args.set == "auto":
            return send_ctl("auto")
        return send_ctl(f"set {args.set}")

    AutoRotateDaemon().run()
    return 0


if __name__ == "__main__":
    sys.exit(main())
