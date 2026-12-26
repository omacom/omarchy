#!/usr/bin/env python3
"""Wake the stranded-lock probe on Hyprland unlock, never decide policy here."""

import os
import socket
import struct

NOTIFIER = b"hyprland_lock_notifier_v1\0"


def watch(display):
  # Quickshell's WlSessionLock only tracks our own lock. Subscribe on a
  # separate Wayland connection, using just the v1 requests with no fds.
  def request(target, opcode, payload):
    display.sendall(struct.pack("II", target, (8 + len(payload)) << 16 | opcode) + payload)

  request(1, 1, struct.pack("I", 2))  # wl_display.get_registry
  request(1, 0, struct.pack("I", 3))  # wl_display.sync
  subscribed = False
  with display.makefile("rb") as events:
    while len(header := events.read(8)) == 8:
      target, word = struct.unpack("II", header)
      opcode, size = word & 0xffff, word >> 16
      if size < 8:
        return
      data = events.read(size - 8)
      if len(data) != size - 8:
        return
      if target == 2 and opcode == 0:  # wl_registry.global(name, interface, version)
        if data[8:8 + len(NOTIFIER)] != NOTIFIER:
          continue
        # Reuse the registry's name and padded interface, bind version 1.
        request(2, 0, data[:-4] + struct.pack("II", 1, 4))
        request(4, 1, struct.pack("I", 5))  # get_lock_notification
        request(1, 0, struct.pack("I", 6))
        subscribed = True
      elif target == 3 and not subscribed:
        return  # Older compositor: workspace/focus recovery still applies.
      elif target == 6 or (target == 5 and opcode == 1):
        # The sync after binding closes the gap between the last probe and
        # subscription. Further wakeups require an actual unlocked event.
        print("recheck", flush=True)


if __name__ == "__main__":
  with socket.socket(socket.AF_UNIX) as display:
    try:
      display.connect(os.path.join(os.environ["XDG_RUNTIME_DIR"], os.environ["WAYLAND_DISPLAY"]))
      watch(display)
    except (ConnectionError, FileNotFoundError):
      pass  # Compositor shutdown is not an unlock.
