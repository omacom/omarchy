"""Files to the phone and photos from it, over adb alone: nothing has to run on the phone for them,
so they work without the server the other verbs start, and on a locked phone."""

import os
import re
import shlex
import socket
import stat
import subprocess
import time

from .device import adb, hold, pick, ready, shell
from .errors import NotFound, PhoneError, Usage

DOWNLOADS = "/sdcard/Download"
# What Android's shared storage refuses in a name. Its own downloads put _ there too.
REFUSED = re.compile(r'[\x00-\x1f"*/:<>?\\|\x7f]')
# A row of `content query`. The path comes last, since a name can hold a comma of its own.
ROW = re.compile(r"^Row: \d+ date_modified=(\d+), _size=(\d+), _data=(.+)$", re.M)


def free_name(name: str, taken) -> str:
  """`name`, or name-1, name-2 and so on when it is taken. The phone's shared storage holds
  Report.pdf and report.pdf to be one file, so `taken` is compared without regard to case."""
  base, ext = os.path.splitext(name)
  taken = {t.casefold() for t in taken}
  candidate, n = name, 0
  while candidate.casefold() in taken:
    n += 1
    candidate = f"{base}-{n}{ext}"
  return candidate


def ago(when: float) -> str:
  seconds = time.time() - when
  for size, unit in ((86400, "day"), (3600, "hour"), (60, "minute")):
    if seconds >= size:
      n = int(seconds // size)
      return f"{n} {unit}{'s' if n > 1 else ''} ago"
  return "just now"


def _copy(serial: str, *args):
  """adb push or pull, however long it takes. adb's own words for a lost connection help no one."""
  try:
    adb(serial, *args, timeout=None)
  except PhoneError:
    if serial not in ready():
      raise PhoneError("The phone was disconnected before the copy was done")
    raise


def send(a) -> dict:
  for path in a.files:
    if os.path.isdir(path):
      raise Usage(f"{path} is a folder. Send the files in it, or a zip of it.")
    if not os.path.isfile(path):
      raise Usage(f"There is no file {path}")
  with hold():
    serial = pick(a.device)
    # adb push replaces a file of the same name without a word, so every name is checked first.
    taken = shell(serial, "ls", "-A", DOWNLOADS).splitlines()
    sent = []
    try:
      for path in a.files:
        name = free_name(REFUSED.sub("_", os.path.basename(path)), taken)
        _copy(serial, "push", "--", path, f"{DOWNLOADS}/{name}")
        taken.append(name)
        sent.append({"file": path, "on_phone": f"{DOWNLOADS}/{name}"})
    except PhoneError as e:
      if sent:
        e.args = (f"Sent {len(sent)} of {len(a.files)} files, then stopped at {path}: {e}",)
      raise
    finally:
      if sent:
        _announce(serial, [s["on_phone"] for s in sent])
    return {"sent": sent}


def _announce(serial: str, paths: list):
  """Has the phone list what arrived, and say so. Downloads puts the newest first, so what arrived
  now is dated now, and until the phone looks through it, a file pushed by adb stays out of the
  gallery. The files are there either way, so a phone that cannot is fine."""
  def text(command: str, arg) -> str:
    return subprocess.run([*command.split(), str(arg)], capture_output=True, text=True).stdout.strip()

  count = len(paths)
  what = os.path.basename(paths[0]) if count == 1 else text(f"omarchy-i18n --count {count} tailscale.fileCount", count)
  source = text("omarchy-i18n phone.sentFrom", socket.gethostname())
  try:
    shell(serial, "touch", *paths)
    shell(serial, "am", "broadcast", "-a", "android.intent.action.MEDIA_SCANNER_SCAN_FILE", "-d", f"file://{DOWNLOADS}")
    shell(serial, "cmd", "notification", "post", "-t", what, "omarchy-send", source)
  except PhoneError:
    pass


def photo(a) -> dict:
  if a.out and not os.path.isdir(a.out):
    raise Usage(f"--out takes a folder, and {a.out} is not one")
  folder = a.out or os.environ.get("XDG_PICTURES_DIR") or os.path.expanduser("~/Pictures")
  with hold():
    serial = pick(a.device)
    found = _newest(serial, a.last)
    os.makedirs(folder, exist_ok=True)
    return {"photos": [{"path": _fetch(serial, folder, *p), "on_phone": p[2], "taken": p[0]} for p in found]}


def _newest(serial: str, count: int) -> list:
  """The newest camera photos and screenshots as (time, size, path), from the phone's own media
  index: it covers an SD card, and whichever folder this phone keeps its screenshots in."""
  # Raw files are left out: a camera that writes one writes the photo itself beside it.
  where = "(_data LIKE '%/DCIM/%' OR _data LIKE '%/Screenshots/%') AND mime_type NOT LIKE 'image/x-%'"
  query = shlex.join(["content", "query", "--uri", "content://media/external/images/media", "--projection",
                      "date_modified:_size:_data", "--where", where, "--sort", "date_modified DESC"])
  # Android 11 and later refuse a LIMIT here, so head ends the list, one line on for an error's reason.
  out = adb(serial, "shell", f"{query} 2>&1 | head -n {count + 1}")
  rows = [(int(when), int(size), path) for when, size, path in ROW.findall(out)][:count]
  if not rows and "No result found" in out:
    raise NotFound("There are no photos or screenshots on the phone")
  if not rows:
    raise PhoneError(f"The phone would not list its photos: {' '.join(out.split())}")
  return rows


def _existing(folder: str, name: str, when: int, size: int):
  """Returns an existing copy of `name` in `folder` (exact or numbered) matching size and mtime."""
  base, ext = os.path.splitext(name)
  prefix = f"{base}-".casefold()
  ext_cf = ext.casefold()
  name_cf = name.casefold()
  candidates = [name]
  numbered = []
  for entry in os.listdir(folder):
    cf = entry.casefold()
    if cf == name_cf:
      continue
    if cf.startswith(prefix) and (not ext_cf or cf.endswith(ext_cf)):
      stem = entry[len(base) + 1 : len(entry) - len(ext) if ext else None]
      if stem.isdigit() and int(stem) >= 1:
        numbered.append((int(stem), entry))
  candidates.extend(entry for _, entry in sorted(numbered))
  for entry in candidates:
    here = os.path.join(folder, entry)
    try:
      st = os.stat(here)
    except OSError:
      continue
    if stat.S_ISREG(st.st_mode) and (st.st_size, int(st.st_mtime)) == (size, when):
      return here
  return None


def _fetch(serial: str, folder: str, when: int, size: int, path: str) -> str:
  """Copies one photo into `folder` and returns where. It gets its name only once it is whole, and
  a photo fetched before is not copied again."""
  name = os.path.basename(path)
  here = _existing(folder, name, when, size)
  if here is not None:
    return here
  part = os.path.join(folder, f".{name}.{os.getpid()}.part")
  try:
    _copy(serial, "pull", "--", path, part)
    os.utime(part, (when, when))
    here = os.path.join(folder, free_name(name, os.listdir(folder)))
    os.replace(part, here)
  finally:
    if os.path.exists(part):
      os.remove(part)
  return here
