#!/usr/bin/python3
"""Watches live coding-agent state files and inhibits system sleep while working.

Runs as a child of the Omarchy shell's `omarchy.agent-activity` service with
stdin held open: when the shell exits, stdin closes and this helper exits too,
automatically closing any held logind sleep-inhibit file descriptor.

Zero polling: directory changes arrive via inotify (`Gio.FileMonitor`), and
agent exits/crashes arrive via Linux `pidfd` (`os.pidfd_open`) registered on
the GLib main loop.
"""

from __future__ import annotations

import json
import os
import signal
import sys
from pathlib import Path
from typing import Any

import gi

gi.require_version("Gio", "2.0")
gi.require_version("GLib", "2.0")
gi.require_version("GLibUnix", "2.0")
from gi.repository import Gio, GLib, GLibUnix  # noqa: E402

STATE_ORDER = {"blocked": 0, "working": 1, "done": 2, "idle": 3}
LOGIND_BUS = "org.freedesktop.login1"
LOGIND_PATH = "/org/freedesktop/login1"
LOGIND_IFACE = "org.freedesktop.login1.Manager"


def resolve_state_dir() -> Path:
  override = os.environ.get("OMARCHY_AGENT_STATE_DIR", "").strip()
  if override:
    return Path(override)
  runtime = os.environ.get("XDG_RUNTIME_DIR", "").strip() or "/tmp"
  return Path(runtime) / "omarchy" / "agents"


def pid_is_zombie(pid: int) -> bool:
  try:
    stat = Path(f"/proc/{pid}/stat").read_text(encoding="utf-8", errors="ignore")
  except OSError:
    return True
  rparen = stat.rfind(")")
  if rparen == -1:
    return False
  fields = stat[rparen + 2 :].split()
  return bool(fields and fields[0] == "Z")


class AgentActivityWatcher:
  def __init__(self, state_dir: Path) -> None:
    self.state_dir = state_dir
    self.state_dir.mkdir(parents=True, exist_ok=True)
    self.loop = GLib.MainLoop()
    self.monitor: Gio.FileMonitor | None = None
    self.rescan_source_id: int = 0
    # pid -> (pidfd, glib_source_id)
    self.pid_watches: dict[int, tuple[int, int]] = {}
    self.inhibit_fd: int | None = None
    self.system_bus: Gio.DBusConnection | None = None
    self.disable_dbus = os.environ.get("OMARCHY_AGENT_ACTIVITY_NO_DBUS") == "1"
    self.last_published: str | None = None

  def start(self) -> int:
    GLibUnix.signal_add_full(GLib.PRIORITY_DEFAULT, signal.SIGTERM, self._on_signal)
    GLibUnix.signal_add_full(GLib.PRIORITY_DEFAULT, signal.SIGINT, self._on_signal)

    if not sys.stdin.isatty():
      GLibUnix.fd_add_full(
        GLib.PRIORITY_DEFAULT,
        sys.stdin.fileno(),
        GLib.IOCondition.IN | GLib.IOCondition.HUP | GLib.IOCondition.ERR,
        self._on_stdin,
      )

    gfile = Gio.File.new_for_path(str(self.state_dir))
    self.monitor = gfile.monitor_directory(Gio.FileMonitorFlags.NONE, None)
    self.monitor.connect("changed", self._on_dir_changed)

    self.rescan_now()
    try:
      self.loop.run()
    finally:
      self.cleanup()
    return 0

  def _on_signal(self) -> bool:
    self.loop.quit()
    return GLib.SOURCE_REMOVE

  def _on_stdin(self, fd: int, condition: GLib.IOCondition) -> bool:
    if condition & GLib.IOCondition.IN and not (condition & (GLib.IOCondition.HUP | GLib.IOCondition.ERR)):
      try:
        if os.read(fd, 4096):
          return GLib.SOURCE_CONTINUE
      except OSError:
        pass
    self.loop.quit()
    return GLib.SOURCE_REMOVE

  def _on_dir_changed(self, _monitor, file_obj, _other_file, _event_type) -> None:
    if file_obj is not None:
      name = file_obj.get_basename() or ""
      if name.startswith(".") and name.endswith(".tmp"):
        return
    self.schedule_rescan()

  def schedule_rescan(self) -> None:
    if self.rescan_source_id:
      return
    self.rescan_source_id = GLib.timeout_add(30, self._run_scheduled_rescan)

  def _run_scheduled_rescan(self) -> bool:
    self.rescan_source_id = 0
    self.rescan_now()
    return GLib.SOURCE_REMOVE

  def _watch_pid(self, pid: int) -> bool:
    """Ensure pid is alive and watched via pidfd. Return False if already dead."""
    if pid <= 1:
      return False
    if pid in self.pid_watches:
      if pid_is_zombie(pid):
        self._unwatch_pid(pid)
        return False
      return True
    if pid_is_zombie(pid):
      return False
    try:
      pfd = os.pidfd_open(pid, getattr(os, "PIDFD_NONBLOCK", 0))
    except OSError:
      return False
    if pid_is_zombie(pid):
      os.close(pfd)
      return False
    source_id = GLibUnix.fd_add_full(
      GLib.PRIORITY_DEFAULT,
      pfd,
      GLib.IOCondition.IN | GLib.IOCondition.ERR | GLib.IOCondition.HUP,
      self._on_pid_exited,
      pid,
    )
    self.pid_watches[pid] = (pfd, source_id)
    return True

  def _unwatch_pid(self, pid: int) -> None:
    entry = self.pid_watches.pop(pid, None)
    if entry is None:
      return
    pfd, source_id = entry
    GLib.source_remove(source_id)
    try:
      os.close(pfd)
    except OSError:
      pass

  def _on_pid_exited(self, fd: int, _condition: GLib.IOCondition, pid: int) -> bool:
    entry = self.pid_watches.pop(pid, None)
    if entry is not None:
      try:
        os.close(entry[0])
      except OSError:
        pass
    else:
      try:
        os.close(fd)
      except OSError:
        pass
    self.schedule_rescan()
    return GLib.SOURCE_REMOVE

  def _sync_sleep_inhibit(self, should_inhibit: bool, working_count: int) -> bool:
    if self.disable_dbus:
      return should_inhibit

    if should_inhibit:
      if self.inhibit_fd is not None:
        return True
      try:
        if self.system_bus is None:
          self.system_bus = Gio.bus_get_sync(Gio.BusType.SYSTEM, None)
        reason = (
          "Coding agent working"
          if working_count == 1
          else f"{working_count} coding agents working"
        )
        result, fd_list = self.system_bus.call_with_unix_fd_list_sync(
          LOGIND_BUS,
          LOGIND_PATH,
          LOGIND_IFACE,
          "Inhibit",
          GLib.Variant("(ssss)", ("sleep", "Omarchy", reason, "block")),
          GLib.VariantType("(h)"),
          Gio.DBusCallFlags.NONE,
          2000,
          None,
          None,
        )
        if result is not None and fd_list is not None:
          handle_idx = result.unpack()[0]
          self.inhibit_fd = fd_list.get(handle_idx)
          return True
      except Exception:
        self.inhibit_fd = None
        return False
      return False

    if self.inhibit_fd is not None:
      try:
        os.close(self.inhibit_fd)
      except OSError:
        pass
      self.inhibit_fd = None
    return False

  def rescan_now(self) -> None:
    sessions: list[dict[str, Any]] = []
    live_pids: set[int] = set()

    try:
      entries = sorted(self.state_dir.glob("*.json"))
    except OSError:
      entries = []

    for path in entries:
      if path.name.startswith("."):
        continue
      try:
        rec = json.loads(path.read_text(encoding="utf-8"))
      except (OSError, json.JSONDecodeError):
        continue
      if not isinstance(rec, dict):
        continue

      pid = rec.get("pid")
      if isinstance(pid, int) and pid > 1:
        if not self._watch_pid(pid):
          try:
            path.unlink()
          except OSError:
            pass
          continue
        live_pids.add(pid)

      state = str(rec.get("state") or "idle")
      if state not in STATE_ORDER:
        state = "idle"
      target = rec.get("target") if isinstance(rec.get("target"), dict) else {}
      sessions.append(
        {
          "id": str(rec.get("id") or path.stem),
          "agent": str(rec.get("agent") or "agent"),
          "name": str(rec.get("name") or rec.get("agent") or "Agent"),
          "state": state,
          "pid": pid if isinstance(pid, int) else 0,
          "cwd": str(rec.get("cwd") or ""),
          "project": str(rec.get("project") or ""),
          "title": str(rec.get("title") or ""),
          "message": str(rec.get("message") or ""),
          "targetKind": str(target.get("kind") or ""),
          "window": str(target.get("window") or ""),
          "stateChangedAt": float(rec.get("stateChangedAt") or rec.get("updatedAt") or 0),
        }
      )

    for stale_pid in list(self.pid_watches.keys()):
      if stale_pid not in live_pids:
        self._unwatch_pid(stale_pid)

    sessions.sort(
      key=lambda item: (
        STATE_ORDER.get(item["state"], 3),
        -item["stateChangedAt"],
        item["id"],
      )
    )

    working_count = sum(1 for s in sessions if s["state"] == "working")
    blocked_count = sum(1 for s in sessions if s["state"] == "blocked")
    done_count = sum(1 for s in sessions if s["state"] == "done")
    inhibiting_sleep = self._sync_sleep_inhibit(working_count > 0, working_count)

    payload = {
      "sessions": sessions,
      "workingCount": working_count,
      "blockedCount": blocked_count,
      "doneCount": done_count,
      "activeCount": working_count + blocked_count,
      "inhibitingSleep": inhibiting_sleep,
    }
    encoded = json.dumps(payload, separators=(",", ":"), sort_keys=True)
    if encoded == self.last_published:
      return
    self.last_published = encoded
    try:
      print(encoded, flush=True)
    except BrokenPipeError:
      devnull = os.open(os.devnull, os.O_WRONLY)
      os.dup2(devnull, sys.stdout.fileno())
      os.close(devnull)
      self.loop.quit()

  def cleanup(self) -> None:
    if self.rescan_source_id:
      GLib.source_remove(self.rescan_source_id)
      self.rescan_source_id = 0
    for pid in list(self.pid_watches.keys()):
      self._unwatch_pid(pid)
    self._sync_sleep_inhibit(False, 0)
    if self.monitor is not None:
      self.monitor.cancel()
      self.monitor = None


def main() -> int:
  watcher = AgentActivityWatcher(resolve_state_dir())
  return watcher.start()


if __name__ == "__main__":
  sys.exit(main())
