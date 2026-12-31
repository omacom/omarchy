"""The panel and the lock screen must agree on this account's unlock choice."""
import os
from pathlib import Path
import sys

PAM = Path("/etc/pam.d/omarchy-lock-fingerprint")
TOGGLES = Path.home() / ".local/state/omarchy/toggles"
ON = TOGGLES / "lock-fingerprint-on"
OFF = TOGGLES / "lock-fingerprint-off"


def enabled():
  if OFF.exists():
    return False
  try:
    # Keep existing setups working. A newly installed service is shared, but
    # unlike legacy services it requires a separate opt-in in each account.
    policy = PAM.read_bytes()
  except OSError:
    return False
  return bool(policy) and (ON.exists() or b"# omarchy: per-user opt-in" not in policy.splitlines())


def choose(action):
  if action == "initial" and OFF.exists():
    return
  TOGGLES.mkdir(parents=True, exist_ok=True)
  if action == "off":
    OFF.touch()
    ON.unlink(missing_ok=True)
  else:
    if not PAM.is_file() or not PAM.read_bytes():
      sys.exit(f"Missing or empty fingerprint policy: {PAM}")
    ON.touch()
    OFF.unlink(missing_ok=True)


if __name__ == "__main__":
  if sys.argv[1:] == ["probe"]:
    if enabled():
      os.environ["LC_ALL"] = "C"
      os.dup2(1, 2)
      try:
        os.execlp("fprintd-list", "fprintd-list", os.environ["USER"])
      except FileNotFoundError:
        pass
    print("no")
  elif len(sys.argv) == 2 and sys.argv[1] in ("on", "off", "initial"):
    choose(sys.argv[1])
  else:
    sys.exit(2)
