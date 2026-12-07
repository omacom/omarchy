#!/usr/bin/python3 -I
"""Switch the standard Omarchy sudo fingerprint rules as a single edit."""
import fcntl
import os
from pathlib import Path
import shutil
import stat
import sys
import tempfile

PAM = Path("/etc/pam.d/sudo")
GATE = b"auth      [success=1 default=ignore] pam_exec.so quiet /usr/bin/omarchy-hw-laptop-closed"
FINGERPRINT = b"auth      sufficient pam_fprintd.so"
PASSWORD = b"auth include system-auth".split()
REARM_MARKER = b"# omarchy-mac: a password here re-arms Touch ID; turning Touch ID off removes this"
REARM_MODULE = b"-auth      optional                    pam_aurora_touchid.so"
POSITION = b"# omarchy: restore fingerprint sudo here"
FIDO = b"auth sufficient pam_u2f.so cue authfile=/etc/fido2/fido2".split()


def rules(contents):
  """Locate the password fallback and the optional Omarchy fingerprint pair."""
  auth = []
  lines = contents.splitlines()
  for index, line in enumerate(lines):
    fields = line.split(b"#", 1)[0].split()
    if not fields:
      continue
    kind = fields[0].lower()
    # The Mac package re-arms Touch ID immediately after a successful password.
    if (line == REARM_MODULE and auth and auth[-1] == (index - 2, PASSWORD)
        and lines[index - 1] == REARM_MARKER):
      continue
    if kind.lstrip(b"-") not in (b"auth", b"password", b"account", b"session") or kind == b"-auth" or fields[-1].endswith(b"\\"):
      raise ValueError("Custom sudo PAM configuration")
    if kind == b"auth":
      auth.append((index, fields))
  # Omarchy can also put its independent security-key method before sudo's
  # password stack. A method between the gate and fingerprint breaks its jump.
  methods = [fields for _, fields in auth]
  fingerprint = [GATE.split(), FINGERPRINT.split()]
  if methods in ([PASSWORD], [FIDO, PASSWORD]):
    return auth[-1][0], (), False
  if methods in (fingerprint + [PASSWORD], fingerprint + [FIDO, PASSWORD], [FIDO] + fingerprint + [PASSWORD]):
    first = methods.index(fingerprint[0])
    return auth[-1][0], (auth[first][0], auth[first + 1][0]), methods[first + 2] == FIDO
  raise ValueError("Custom sudo PAM configuration")


def enabled(path=PAM):
  try:
    info = path.lstat()
    if not stat.S_ISREG(info.st_mode) or info.st_nlink != 1:
      return None
    _, pair, _ = rules(path.read_bytes())
    return bool(pair)
  except (OSError, ValueError):
    return None


def configure(path, enable):
  # Lock the directory, since this operation replaces the target inode.
  directory = os.open(path.parent, os.O_RDONLY | os.O_DIRECTORY)
  try:
    fcntl.flock(directory, fcntl.LOCK_EX)
    info = path.lstat()
    if not stat.S_ISREG(info.st_mode) or info.st_nlink != 1:
      raise ValueError("Custom sudo PAM configuration")
    original = path.read_bytes()
    password, pair, before_key = rules(original)
    if bool(pair) == enable:
      return
    lines = original.splitlines(keepends=True)
    position = password
    for index, line in enumerate(lines):
      if line.rstrip(b"\r\n") == POSITION:
        # Full setup may have reinstalled the pair since the last disable.
        position = min(position, index)
        lines[index] = b""
    if enable:
      lines[position:position] = [GATE + b"\n", FINGERPRINT + b"\n"]
    else:
      del lines[pair[1]]
      lines[pair[0]:pair[0] + 1] = [POSITION + b"\n"] if before_key else []
    fd, name = tempfile.mkstemp(dir=path.parent, prefix=".omarchy-sudo-")
    try:
      with os.fdopen(fd, "wb") as staged:
        staged.writelines(lines)
        staged.flush()
        os.fchown(fd, info.st_uid, info.st_gid)
        shutil.copystat(path, name)
        os.utime(name)
        os.fsync(fd)
      current = path.lstat()
      if (current.st_ino, current.st_ctime_ns) != (info.st_ino, info.st_ctime_ns):
        raise ValueError("The sudo PAM configuration changed. Try again.")
      os.replace(name, path)
    finally:
      Path(name).unlink(missing_ok=True)
  finally:
    os.close(directory)


if __name__ == "__main__":
  if sys.argv[1:] == ["status"]:
    print({True: "enabled", False: "disabled", None: "custom"}[enabled()])
    sys.exit(0)
  if len(sys.argv) != 2 or sys.argv[1] not in ("enable", "disable") or os.geteuid() != 0:
    sys.exit("Run as an administrator with enable or disable.")
  try:
    configure(PAM, sys.argv[1] == "enable")
  except (OSError, ValueError) as error:
    sys.exit(str(error))
