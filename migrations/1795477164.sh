echo "Restore Caps Lock in legacy personal keyboard options"

# #14939 changed the defaults, but a copied personal kb_options still wins.
# The alpha used both_capslock before both_capslock_cancel. Keep standalone remaps.
python3 - <<'PYTHON'
import contextlib
import os
import re
import shutil
import tempfile
from pathlib import Path

path = Path.home() / ".config/hypr/input.lua"
if not path.is_file():
  raise SystemExit(0)

# Lua accepts any bytes in comments, so an odd encoding must not stall the queue.
original_bytes = path.read_bytes()
original = original_bytes.decode(errors="surrogateescape")

def migrate(match):
  options = [option.strip() for option in match[3].split(",")]
  legacy_shifts = {"shift:both_capslock", "shift:both_capslock_cancel"}
  if "compose:caps" not in options or legacy_shifts.isdisjoint(options):
    return match[0]
  options = [option for option in options if option not in legacy_shifts]
  options = ["omarchy:shift_caps_compose" if option == "compose:caps" else option for option in options]
  return match[1] + match[2] + ",".join(options) + match[2]

patterns = (
  r"(?m)^([ \t]*(?:local[ \t]+)?kb_options[ \t]*=[ \t]*)([\"'])([^\"'\n]*)\2",
  r"(?m)^([ \t]*hl\.config\(\{[^\n]*?\bkb_options[ \t]*=[ \t]*)([\"'])([^\"'\n]*)\2",
)
updated = original
for pattern in patterns:
  updated = re.sub(pattern, migrate, updated)
if updated == original:
  raise SystemExit(0)

target = path.resolve()
if not os.access(path.parent, os.W_OK | os.X_OK) or not os.access(target.parent, os.W_OK | os.X_OK):
  print(f"Skipping {path}: the configuration or its symlink target is in a directory you can't write to")
  raise SystemExit(0)

if not Path("/etc/xkb/symbols/omarchy").is_file():
  print("Waiting for the omarchy-settings package that provides the Caps Lock XKB option")
  raise SystemExit(75)

backup = None
try:
  with tempfile.NamedTemporaryFile(dir=path.parent, prefix=path.name + ".before-caps-lock-", delete=False) as backup_file:
    backup = Path(backup_file.name)
    backup_file.write(original_bytes)

  with tempfile.NamedTemporaryFile(dir=target.parent, prefix=".omarchy-caps-lock-", delete=False) as updated_file:
    replacement = Path(updated_file.name)
    try:
      updated_file.write(updated.encode(errors="surrogateescape"))
      updated_file.flush()
      shutil.copymode(target, replacement)
      os.replace(replacement, target)
    finally:
      replacement.unlink(missing_ok=True)
except OSError as error:
  # A config that can't be written must not stall the migration queue, and a
  # failed run must not leave a backup behind for every retry to pile on.
  if backup is not None:
    with contextlib.suppress(OSError):
      backup.unlink(missing_ok=True)
  print(f"Skipping {path}: {error}")
  raise SystemExit(0)

print(f"Updated {path}; previous configuration saved to {backup}")
PYTHON
