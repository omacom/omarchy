#!/usr/bin/env python3
"""Event-driven tablet-mode on-screen keyboard supervisor.

Watches /run/loa-autorotate/state.json via Linux inotify (zero polling) and
switches between fcitx5 (docked with physical keyboard) and squeekboard
(detached or folded in tablet mode).
"""
import ctypes
import fcntl
import glob
import json
import os
import selectors
import signal
import struct
import subprocess
import sys

RUN_DIR = "/run/loa-autorotate"
STATE_FILENAME = "state.json"
STATE_PATH = os.path.join(RUN_DIR, STATE_FILENAME)
POGO_KB_HID_GLOB = "/sys/bus/hid/devices/0006:15D9:00A3*"

SW_TABLET_MODE = 0x01
EVIOCGSW_8 = 0x8008451B

IN_NONBLOCK = 0x800
IN_CLOEXEC = 0x80000
IN_CLOSE_WRITE = 0x00000008
IN_MOVED_TO = 0x00000080
IN_CREATE = 0x00000100
IN_DELETE_SELF = 0x00000400
IN_MOVE_SELF = 0x00000800
INOTIFY_EVENT_STRUCT = struct.Struct("iIII")

OSK_UNIT = "mobi.phosh.OSK.service"
FCITX_UNIT = "omarchy-fcitx5.service"
A11Y_SCHEMA = "org.gnome.desktop.a11y.applications"
A11Y_KEY = "screen-keyboard-enabled"

_libc = ctypes.CDLL("libc.so.6", use_errno=True)
_libc.inotify_init1.argtypes = [ctypes.c_int]
_libc.inotify_init1.restype = ctypes.c_int
_libc.inotify_add_watch.argtypes = [ctypes.c_int, ctypes.c_char_p, ctypes.c_uint32]
_libc.inotify_add_watch.restype = ctypes.c_int
_libc.inotify_rm_watch.argtypes = [ctypes.c_int, ctypes.c_int]
_libc.inotify_rm_watch.restype = ctypes.c_int


def run_cmd(args: list[str], timeout: float = 5.0) -> subprocess.CompletedProcess:
    try:
        return subprocess.run(
            args,
            stdout=subprocess.PIPE,
            stderr=subprocess.PIPE,
            text=True,
            timeout=timeout,
            check=False,
        )
    except (OSError, subprocess.SubprocessError) as exc:
        return subprocess.CompletedProcess(args, 1, "", str(exc))


def unit_is_active(unit: str) -> bool:
    return run_cmd(["systemctl", "--user", "is-active", "--quiet", unit]).returncode == 0


def read_tablet_mode_sysfs() -> bool:
    for p in sorted(glob.glob("/sys/class/input/event*/device/name")):
        try:
            with open(p, "r", encoding="utf-8") as fh:
                if fh.read().strip() != "xiaomi-hall":
                    continue
            ev_path = os.path.join("/dev/input", p.split("/")[4])
            fd = os.open(ev_path, os.O_RDONLY | os.O_NONBLOCK)
            try:
                buf = bytearray(8)
                fcntl.ioctl(fd, EVIOCGSW_8, buf, True)
                bits = int.from_bytes(buf, "little")
                return bool(bits & (1 << SW_TABLET_MODE))
            finally:
                os.close(fd)
        except OSError:
            pass
    return False


def want_osk() -> bool:
    try:
        with open(STATE_PATH, "r", encoding="utf-8") as fh:
            data = json.load(fh)
        if not isinstance(data, dict):
            raise TypeError("state.json is not a JSON object")
        kb = bool(data.get("keyboard_attached", False))
        tm = bool(data.get("tablet_mode", False))
        return (not kb) or tm
    except (OSError, json.JSONDecodeError, TypeError, AttributeError):
        kb = bool(glob.glob(POGO_KB_HID_GLOB))
        tm = read_tablet_mode_sysfs()
        return (not kb) or tm


def enter_tablet_osk() -> None:
    if unit_is_active(FCITX_UNIT):
        run_cmd(["systemctl", "--user", "stop", FCITX_UNIT])
    run_cmd(["gsettings", "set", A11Y_SCHEMA, A11Y_KEY, "true"])
    if not unit_is_active(OSK_UNIT):
        run_cmd(["systemctl", "--user", "start", OSK_UNIT])


def exit_tablet_osk() -> None:
    if unit_is_active(OSK_UNIT):
        run_cmd(
            [
                "busctl",
                "--user",
                "call",
                "sm.puri.OSK0",
                "/sm/puri/OSK0",
                "sm.puri.OSK0",
                "SetVisible",
                "b",
                "false",
            ],
            timeout=2.0,
        )
    run_cmd(["gsettings", "set", A11Y_SCHEMA, A11Y_KEY, "false"])
    if unit_is_active(OSK_UNIT):
        run_cmd(["systemctl", "--user", "stop", OSK_UNIT])
    if not unit_is_active(FCITX_UNIT):
        run_cmd(["systemctl", "--user", "start", FCITX_UNIT])


class InotifyWatcher:
    def __init__(self) -> None:
        self.fd = _libc.inotify_init1(IN_NONBLOCK | IN_CLOEXEC)
        if self.fd < 0:
            err = ctypes.get_errno()
            raise OSError(err, os.strerror(err))
        self.wd_run = -1
        self.wd_parent = -1
        self.refresh_watches()

    def _add_watch(self, path: str, mask: int) -> int:
        wd = _libc.inotify_add_watch(self.fd, path.encode("utf-8"), mask)
        return wd

    def _rm_watch(self, wd: int) -> None:
        if wd >= 0:
            _libc.inotify_rm_watch(self.fd, wd)

    def refresh_watches(self) -> None:
        if os.path.isdir(RUN_DIR):
            if self.wd_run < 0:
                self.wd_run = self._add_watch(
                    RUN_DIR, IN_CLOSE_WRITE | IN_MOVED_TO | IN_CREATE | IN_DELETE_SELF | IN_MOVE_SELF
                )
            if self.wd_parent >= 0:
                self._rm_watch(self.wd_parent)
                self.wd_parent = -1
        else:
            if self.wd_run >= 0:
                self._rm_watch(self.wd_run)
                self.wd_run = -1
            if self.wd_parent < 0:
                self.wd_parent = self._add_watch("/run", IN_CREATE | IN_MOVED_TO)

    def drain_relevant(self) -> bool:
        relevant = False
        need_rewatch = False
        while True:
            try:
                buf = os.read(self.fd, 4096)
            except BlockingIOError:
                break
            if not buf:
                break
            off = 0
            while off + INOTIFY_EVENT_STRUCT.size <= len(buf):
                wd, mask, _cookie, length = INOTIFY_EVENT_STRUCT.unpack_from(buf, off)
                off += INOTIFY_EVENT_STRUCT.size
                name_bytes = buf[off : off + length]
                off += length
                name = name_bytes.split(b"\x00", 1)[0].decode("utf-8", errors="ignore")
                if wd == self.wd_parent and name == os.path.basename(RUN_DIR):
                    need_rewatch = True
                    relevant = True
                elif wd == self.wd_run:
                    if mask & (IN_DELETE_SELF | IN_MOVE_SELF):
                        self._rm_watch(self.wd_run)
                        self.wd_run = -1
                        need_rewatch = True
                        relevant = True
                    elif name == STATE_FILENAME:
                        relevant = True
        if need_rewatch:
            self.refresh_watches()
        return relevant

    def close(self) -> None:
        try:
            os.close(self.fd)
        except OSError:
            pass


def main() -> int:
    running = True

    def stop(_signum, _frame) -> None:
        nonlocal running
        running = False

    signal.signal(signal.SIGTERM, stop)
    signal.signal(signal.SIGINT, stop)

    watcher = InotifyWatcher()
    sel = selectors.DefaultSelector()
    sel.register(watcher.fd, selectors.EVENT_READ)
    wake_read, wake_write = os.pipe2(os.O_NONBLOCK | os.O_CLOEXEC)
    previous_wakeup = signal.set_wakeup_fd(wake_write)
    sel.register(wake_read, selectors.EVENT_READ)

    current_osk: bool | None = None

    def reconcile(force: bool = False) -> None:
        nonlocal current_osk
        desired = want_osk()
        if not force and desired == current_osk:
            return
        if desired:
            enter_tablet_osk()
        else:
            exit_tablet_osk()
        current_osk = desired

    try:
        reconcile(force=True)
        while running:
            sel.select()
            if not running:
                break
            if watcher.drain_relevant():
                reconcile()
    finally:
        signal.set_wakeup_fd(previous_wakeup)
        sel.close()
        os.close(wake_read)
        os.close(wake_write)
        watcher.close()

    return 0


if __name__ == "__main__":
    sys.exit(main())
