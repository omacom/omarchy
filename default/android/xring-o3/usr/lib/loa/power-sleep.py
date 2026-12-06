#!/usr/bin/env python3
"""Ensure card0-DSI-1 DPMS goes Off before user.slice freeze on PrepareForSleep
and returns On upon resume so xring_drm dpu_pm_suspend never aborts with -EBUSY.
"""

import glob
import os
import subprocess
import sys
import time

import gi

gi.require_version("Gio", "2.0")
from gi.repository import Gio, GLib

DPMS_PATH = "/sys/class/drm/card0-DSI-1/dpms"
USER_SLICE_FREEZE_PATH = "/sys/fs/cgroup/user.slice/cgroup.freeze"


def read_dpms() -> str:
    try:
        with open(DPMS_PATH, "r", encoding="utf-8") as fh:
            return fh.read().strip()
    except OSError:
        return ""


def is_user_slice_frozen() -> bool:
    try:
        with open(USER_SLICE_FREEZE_PATH, "r", encoding="utf-8") as fh:
            return fh.read().strip() == "1"
    except OSError:
        return False


def set_hypr_dpms(action: str) -> None:
    if is_user_slice_frozen():
        return
    payload = f'hl.dsp.dpms({{ action = "{action}" }})'
    for sig_dir in sorted(glob.glob("/run/user/*/hypr/*")):
        if not os.path.isdir(sig_dir):
            continue
        sock = os.path.join(sig_dir, ".socket.sock")
        if not os.path.exists(sock):
            continue
        sig = os.path.basename(sig_dir)
        xdg_dir = os.path.dirname(os.path.dirname(sig_dir))
        env = os.environ.copy()
        env["XDG_RUNTIME_DIR"] = xdg_dir
        env["HYPRLAND_INSTANCE_SIGNATURE"] = sig
        try:
            subprocess.run(
                ["hyprctl", "dispatch", payload],
                env=env,
                stdout=subprocess.DEVNULL,
                stderr=subprocess.DEVNULL,
                timeout=0.5,
                check=False,
            )
        except Exception:
            pass


class SleepDpmsInhibitor:
    def __init__(self, bus: Gio.DBusConnection) -> None:
        self.bus = bus
        self.inhibit_fd: int | None = None
        self.preparing = False
        self.enforce_timer_id: int | None = None

    def acquire(self) -> None:
        if self.inhibit_fd is not None:
            return
        try:
            res, out_fd_list = self.bus.call_with_unix_fd_list_sync(
                "org.freedesktop.login1",
                "/org/freedesktop/login1",
                "org.freedesktop.login1.Manager",
                "Inhibit",
                GLib.Variant(
                    "(ssss)",
                    (
                        "sleep",
                        "LoA Power",
                        "Disable DSI-1 DPMS before s2idle",
                        "delay",
                    ),
                ),
                GLib.VariantType("(h)"),
                Gio.DBusCallFlags.NONE,
                5000,
                None,
                None,
            )
            fd_idx = res.unpack()[0]
            if out_fd_list is not None:
                self.inhibit_fd = out_fd_list.steal_fds()[fd_idx]
        except Exception as exc:
            print(
                f"loa-power-sleep: failed to acquire sleep delay lock: {exc}",
                file=sys.stderr,
                flush=True,
            )

    def release(self) -> None:
        if self.inhibit_fd is not None:
            try:
                os.close(self.inhibit_fd)
            except OSError:
                pass
            self.inhibit_fd = None

    def _stop_enforce_timer(self) -> None:
        if self.enforce_timer_id is not None:
            GLib.source_remove(self.enforce_timer_id)
            self.enforce_timer_id = None

    def _enforce_dpms_off(self) -> bool:
        if not self.preparing:
            self.enforce_timer_id = None
            return False
        if not is_user_slice_frozen() and read_dpms() == "On":
            set_hypr_dpms("off")
        return True

    def on_prepare_for_sleep(
        self,
        _conn: Gio.DBusConnection,
        _sender: str,
        _path: str,
        _iface: str,
        _signal: str,
        params: GLib.Variant,
    ) -> None:
        going_to_sleep = bool(params.unpack()[0])
        if going_to_sleep:
            self.preparing = True
            if read_dpms() == "On":
                set_hypr_dpms("off")
                deadline = time.monotonic() + 2.0
                while time.monotonic() < deadline:
                    if read_dpms() == "Off":
                        break
                    time.sleep(0.05)
            self.release()
            self._stop_enforce_timer()
            self.enforce_timer_id = GLib.timeout_add(250, self._enforce_dpms_off)
        else:
            self.preparing = False
            self._stop_enforce_timer()
            if read_dpms() != "On":
                set_hypr_dpms("on")
            self.acquire()


def main() -> int:
    bus = Gio.bus_get_sync(Gio.BusType.SYSTEM, None)
    watcher = SleepDpmsInhibitor(bus)
    watcher.acquire()
    bus.signal_subscribe(
        "org.freedesktop.login1",
        "org.freedesktop.login1.Manager",
        "PrepareForSleep",
        "/org/freedesktop/login1",
        None,
        Gio.DBusSignalFlags.NONE,
        watcher.on_prepare_for_sleep,
    )
    GLib.MainLoop().run()
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
