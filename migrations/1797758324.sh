echo "Repair cloned docks that still reference the removed ScreenMoveRemap"

plugins_dir="${XDG_CONFIG_HOME:-$HOME/.config}/omarchy/plugins"
[[ -d $plugins_dir ]] || exit 0

python3 - "$plugins_dir" <<'PY'
import json
import re
import sys
from pathlib import Path

plugins_dir = Path(sys.argv[1])
remap_block = re.compile(
    r"\n[ \t]*ScreenMoveRemap[ \t]*\{[^{}]*\}\n",
    re.MULTILINE,
)

for manifest in plugins_dir.glob("*/manifest.json"):
    try:
        data = json.loads(manifest.read_text())
    except (OSError, ValueError):
        continue
    if data.get("omarchy", {}).get("clonedFrom") != "omarchy.dock":
        continue

    plugin_dir = manifest.parent
    window = plugin_dir / "DockWindow.qml"
    if not window.is_file():
        continue

    text = window.read_text()
    if "ScreenMoveRemap" not in text:
        continue

    repaired = text.replace("visible: !remapGuard.remapping", "visible: window.present")
    repaired = remap_block.sub("\n", repaired)
    if "ScreenMoveRemap" in repaired:
        print(f"Could not repair {window}", file=sys.stderr)
        sys.exit(1)
    window.write_text(repaired)

    remap_file = plugin_dir / "ScreenMoveRemap.qml"
    if remap_file.exists():
        remap_file.unlink()
PY
