# One watcher for all displays. statvfs reads space available to the user
# without starting a new df process on every sample.
import os
import time

GIB = 1024 ** 3


def level(free, previous):
  # Require an extra GiB of recovery before rearming each warning.
  if free < GIB or (previous == "critical" and free < 2 * GIB):
    return "critical"
  if free < 5 * GIB or (previous and free < 6 * GIB):
    return "low"
  return ""


def watch():
  previous = ""
  while True:
    try:
      info = os.statvfs("/")
    except OSError:
      time.sleep(30)
      continue
    free = info.f_bavail * info.f_frsize
    current = level(free, previous)
    if current and current != previous and (not previous or current == "critical"):
      print(current, flush=True)
    previous = current
    time.sleep(10 if current else 30)


if __name__ == "__main__":
  watch()
