#!/usr/bin/python3 -I
"""Switch the standard Omarchy fingerprint PAM rules as a single edit."""
import fcntl
import os
from pathlib import Path
import shutil
import stat
import sys
import tempfile

PAM = Path("/etc/pam.d/sudo")
POLKIT = Path("/etc/pam.d/polkit-1")
VENDOR_POLKIT = Path("/usr/lib/pam.d/polkit-1")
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
      raise ValueError("Custom PAM configuration")
    if kind == b"auth":
      auth.append((index, fields))
  # Omarchy can also put its independent security-key method before sudo's
  # password stack. A method between the gate and fingerprint breaks its jump.
  methods = [fields for _, fields in auth]
  fingerprint = [GATE.split(), FINGERPRINT.split()]
  if methods in ([PASSWORD], [FIDO, PASSWORD]):
    return auth[-1][0], ()
  if methods in (fingerprint + [PASSWORD], fingerprint + [FIDO, PASSWORD], [FIDO] + fingerprint + [PASSWORD]):
    first = methods.index(fingerprint[0])
    return auth[-1][0], (auth[first][0], auth[first + 1][0])
  raise ValueError("Custom PAM configuration")


def read_stack(path, fallback):
  try:
    info = path.lstat()
  except FileNotFoundError:
    if fallback is None:
      raise
    path = fallback
    info = path.lstat()
  if not stat.S_ISREG(info.st_mode) or info.st_nlink != 1:
    raise ValueError("Custom PAM configuration")
  return path, info, path.read_bytes()


def enabled(path=PAM, fallback=None):
  try:
    _, _, original = read_stack(path, fallback)
    _, pair = rules(original)
    return bool(pair)
  except (OSError, ValueError):
    return None


def configure(path, enable, fallback=None, *, initial=False):
  # Lock the directory, since this operation replaces the target inode.
  directory = os.open(path.parent, os.O_RDONLY | os.O_DIRECTORY)
  try:
    fcntl.flock(directory, fcntl.LOCK_EX)
    try:
      source, info, original = read_stack(path, fallback)
      password, pair = rules(original)
    except ValueError:
      # An administrator-managed stack need not prevent screen unlock.
      if initial:
        return
      raise
    if bool(pair) == enable:
      return
    lines = original.splitlines(keepends=True)
    position = 0 if initial else password
    for index, line in enumerate(lines):
      if line.rstrip(b"\r\n") == POSITION:
        # An account's first enrollment must respect a machine-wide opt-out.
        if initial:
          return
        position = min(position, index)
        lines[index] = b""
    if enable:
      lines[position:position] = [GATE + b"\n", FINGERPRINT + b"\n"]
    else:
      del lines[pair[1]]
      lines[pair[0]:pair[0] + 1] = [POSITION + b"\n"]
    fd, name = tempfile.mkstemp(dir=path.parent, prefix=".omarchy-pam-")
    try:
      with os.fdopen(fd, "wb") as staged:
        staged.writelines(lines)
        staged.flush()
        os.fchown(fd, info.st_uid, info.st_gid)
        shutil.copystat(source, name)
        os.utime(name)
        os.fsync(fd)
      current = source.lstat()
      if (current.st_ino, current.st_ctime_ns) != (info.st_ino, info.st_ctime_ns):
        raise ValueError("The PAM configuration changed. Try again.")
      if source == path:
        os.replace(name, path)
      else:
        # The vendor stack stays intact. Do not overwrite a newly created local policy.
        os.link(name, path)
    finally:
      Path(name).unlink(missing_ok=True)
  finally:
    os.close(directory)


if __name__ == "__main__":
  if sys.argv[1:] == ["status"]:
    print({True: "enabled", False: "disabled", None: "custom"}[enabled()])
    sys.exit(0)
  if len(sys.argv) != 2 or sys.argv[1] not in ("initial", "enable", "disable", "enable-system-prompts") or os.geteuid() != 0:
    sys.exit("Run as an administrator with initial, enable, disable or enable-system-prompts.")
  try:
    action = sys.argv[1]
    if action != "enable-system-prompts":
      configure(PAM, action != "disable", initial=action == "initial")
    if action in ("initial", "enable-system-prompts"):
      configure(POLKIT, True, VENDOR_POLKIT, initial=action == "initial")
  except (OSError, ValueError) as error:
    sys.exit(str(error))
