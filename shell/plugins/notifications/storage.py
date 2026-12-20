# One watcher for all displays. statvfs reads space available to the user
# without starting a new df process on every sample, and /proc/self/mountinfo
# deduplicates Btrfs subvolumes that share one backing pool.
import json
import os
import re
import select
import stat
import sys
import time

GIB = 1024 ** 3

PSEUDO_FSTYPES = frozenset({
  "autofs", "binfmt_misc", "bpf", "cgroup", "cgroup2", "configfs",
  "debugfs", "devpts", "devtmpfs", "efivarfs", "erofs", "fuse.gvfsd-fuse",
  "fuse.portal", "fusectl", "hugetlbfs", "iso9660", "mqueue", "proc",
  "pstore", "ramfs", "securityfs", "squashfs", "sysfs", "tmpfs", "tracefs",
})


def unescape_mount_path(raw):
  return re.sub(r"\\([0-7]{3})", lambda m: chr(int(m.group(1), 8)), raw)


def parse_mountinfo(path="/proc/self/mountinfo"):
  mounts = []
  try:
    with open(path, "r", encoding="utf-8", errors="replace") as handle:
      for line in handle:
        if " - " not in line:
          continue
        left, right = line.split(" - ", 1)
        left_parts = left.split()
        right_parts = right.split()
        if len(left_parts) < 6 or len(right_parts) < 2:
          continue
        super_opts = set(right_parts[2].split(",")) if len(right_parts) >= 3 else set()
        mounts.append((
          unescape_mount_path(left_parts[4]),
          left_parts[2],
          right_parts[0],
          unescape_mount_path(right_parts[1]),
          set(left_parts[5].split(",")) | super_opts,
        ))
  except OSError:
    return None
  return mounts


def mount_for_path(target, mounts):
  resolved = os.path.realpath(target)
  best = None
  best_len = -1
  for entry in mounts:
    mount_point = entry[0]
    if mount_point == "/" or resolved == mount_point or resolved.startswith(mount_point + "/"):
      # Later entries at the same mount point sit on top.
      if len(mount_point) >= best_len:
        best = entry
        best_len = len(mount_point)
  return best


def monitored_mounts(mountinfo_path="/proc/self/mountinfo", home=None):
  if home is None:
    home = os.environ.get("HOME", "")
  candidates = ["/", "/home"]
  if home and os.path.isabs(home) and home not in candidates:
    candidates.append(home)
  candidates = [p for p in candidates if os.path.isdir(p)]

  mounts = parse_mountinfo(mountinfo_path)
  if mounts is None:
    return None

  selected = []
  seen_keys = set()
  for path in candidates:
    entry = mount_for_path(path, mounts)
    if not entry:
      continue
    mount_point, dev_id, fstype, source, opts = entry
    if "ro" in opts or fstype in PSEUDO_FSTYPES:
      continue
    key = (dev_id, fstype, source)
    if key in seen_keys:
      continue
    seen_keys.add(key)
    selected.append(mount_point)
  return selected


def thresholds(total):
  low = min(5 * GIB, total // 10)
  critical = min(1 * GIB, total // 50)
  hysteresis = min(1 * GIB, total // 50)
  return low, critical, hysteresis


def level(free, total, previous):
  if total <= 0:
    return ""
  low, critical, hysteresis = thresholds(total)
  if free < critical or (previous == "critical" and free < critical + hysteresis):
    return "critical"
  if free < low or (previous and free < low + hysteresis):
    return "low"
  return ""


def emit(payload):
  try:
    print(json.dumps(payload), flush=True)
    return True
  except BrokenPipeError:
    return False


def wait_interval(seconds):
  # When stdout is a pipe to Quickshell, polling for POLLERR/POLLHUP wakes
  # immediately if the shell exits or crashes so no orphan watcher lingers.
  try:
    fd = sys.stdout.fileno()
    if stat.S_ISFIFO(os.fstat(fd).st_mode):
      poller = select.poll()
      poller.register(fd, select.POLLERR | select.POLLHUP)
      if poller.poll(seconds * 1000):
        return False
      return True
  except (OSError, ValueError, AttributeError):
    pass
  time.sleep(seconds)
  return True


def watch():
  states = {}
  last_mounts = []
  st_rdonly = getattr(os, "ST_RDONLY", 1)
  while True:
    mounts = monitored_mounts()
    if mounts is None:
      mounts = last_mounts if last_mounts else ["/"]
    else:
      last_mounts = mounts

    for stale in list(states):
      if stale not in mounts:
        if states.pop(stale):
          if not emit({"level": "", "mount": stale}):
            return

    for mount in mounts:
      try:
        info = os.statvfs(mount)
      except OSError:
        continue
      if info.f_flag & st_rdonly:
        if states.get(mount):
          states[mount] = ""
          if not emit({"level": "", "mount": mount}):
            return
        continue
      total = info.f_blocks * info.f_frsize
      free = info.f_bavail * info.f_frsize
      previous = states.get(mount, "")
      current = level(free, total, previous)
      if current != previous:
        if current and (not previous or current == "critical"):
          if not emit({"level": current, "mount": mount, "freeBytes": free}):
            return
        elif previous:
          # Silent dismissal on recovery or downgrade from critical.
          if not emit({"level": "", "mount": mount}):
            return
      states[mount] = current

    if not wait_interval(10 if any(states.values()) else 30):
      return


if __name__ == "__main__":
  try:
    watch()
  except KeyboardInterrupt:
    pass
