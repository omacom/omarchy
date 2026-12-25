echo "Repair cloned docks that still reference the removed ScreenMoveRemap"

plugins_dir="$HOME/.config/omarchy/plugins"
[[ -d $plugins_dir ]] || exit 0

python3 - "$plugins_dir" <<'PY'
import json
import re
import stat
import sys
from pathlib import Path
from tempfile import TemporaryDirectory

# Match the two constructs removed from the built-in dock in 4.6.
remap_block = re.compile(
  rb"^[ \t]*ScreenMoveRemap[ \t]*\{[ \t]*\r?\n"
  rb"[ \t]*id:[ \t]*remapGuard[ \t]*\r?\n"
  rb"[ \t]*window:[ \t]*window[ \t]*\r?\n"
  rb"[ \t]*\}[ \t]*\r?\n",
  re.MULTILINE,
)
visibility = re.compile(
  rb"^[ \t]*visible:[ \t]*!remapGuard\.remapping[ \t]*\r?\n",
  re.MULTILINE,
)

for manifest in Path(sys.argv[1]).glob("*/manifest.json"):
  if manifest.parent.name.startswith("."):
    continue
  try:
    data = json.loads(manifest.read_bytes())
  except (OSError, ValueError):
    continue
  metadata = data.get("omarchy") if isinstance(data, dict) else None
  if not isinstance(metadata, dict) or metadata.get("clonedFrom") != "omarchy.dock":
    continue

  window = manifest.with_name("DockWindow.qml")
  if not window.is_file() or window.with_name("ScreenMoveRemap.qml").exists():
    continue

  try:
    source = window.read_bytes()
    if not re.search(rb"^[ \t]*ScreenMoveRemap\b", source, re.MULTILINE):
      continue
    repaired, blocks = remap_block.subn(b"", source)
    repaired, bindings = visibility.subn(b"", repaired)
    if (blocks != 1 or bindings != 1 or b"remapGuard" in repaired
        or window.is_symlink()):
      print(f"Could not safely repair {window}; leaving it unchanged", file=sys.stderr)
      continue

    with TemporaryDirectory(dir=window.parent) as temp:
      replacement = Path(temp) / window.name
      replacement.write_bytes(repaired)
      replacement.chmod(stat.S_IMODE(window.stat().st_mode))
      replacement.replace(window)
  except OSError as error:
    print(f"Could not repair {window}: {error}", file=sys.stderr)
PY
