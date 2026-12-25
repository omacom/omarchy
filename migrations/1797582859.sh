echo "Restore Herdr’s swap-pane-up shortcut in existing configs"

config="$HOME/.config/herdr/config.toml"
[[ -f $config && ! -L $config && ! -L $HOME/.config/herdr && ! -L $HOME/.config ]] || exit 0

changed=$(python3 - "$config" <<'PY'
from pathlib import Path
import re
import stat
import sys
import tempfile
import tomllib

config = Path(sys.argv[1])
original = config.read_bytes()
try:
    parsed = tomllib.loads(original.decode())
except (UnicodeDecodeError, tomllib.TOMLDecodeError):
    sys.exit()

keys = parsed.get("keys")
if not isinstance(keys, dict) or keys.get("close_workspace") != "prefix+shift+k":
    sys.exit()
if keys.get("prefix") != "ctrl+space" or "swap_pane_up" in keys or "command" in keys:
    sys.exit()

for binding in keys.values():
    for chord in binding if isinstance(binding, list) else [binding]:
        if isinstance(chord, str) and {"prefix", "shift", "up"} <= set(chord.lower().replace(" ", "").split("+")):
            sys.exit()

updated = re.sub(
    rb"(?m)^(\[keys\][ \t]*(?:#[^\r\n]*)?)(\r?\n)",
    rb'\1\2swap_pane_up = "prefix+shift+up"\2',
    original,
    count=1,
)
keys["swap_pane_up"] = "prefix+shift+up"
# An apparent header can be inside a multiline TOML string.
if tomllib.loads(updated.decode()) != parsed:
    sys.exit()

with tempfile.NamedTemporaryFile(dir=config.parent, delete=False) as tmp:
    replacement = Path(tmp.name)
    try:
        tmp.write(updated)
        tmp.close()
        replacement.chmod(stat.S_IMODE(config.stat().st_mode))
        if config.read_bytes() == original:
            replacement.replace(config)
            print("yes")
    finally:
        replacement.unlink(missing_ok=True)
PY
)

if [[ $changed == "yes" ]]; then
  omarchy-restart-herdr || true
fi
