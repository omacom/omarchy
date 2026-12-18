echo "Show desktop notifications when coding agents finish or need input"

omarchy-agent-integrate-notifications

# Preserve symlink-managed configs and explicit toast preferences.
config="$HOME/.config/herdr/config.toml"
[[ -f $config && -w $config && $(realpath "$config") == "$config" ]] || exit 0

changed=$(python3 - "$config" <<'PY'
from pathlib import Path
import sys
import tomllib

config = Path(sys.argv[1])
addition = '\n[ui.toast]\ndelivery = "system"\nsystem_command = "/usr/bin/omarchy-agent-notify"\n'
try:
  text = config.read_text()
  if "toast" in tomllib.loads(text).get("ui", {}):
    sys.exit(0)
  # An inline ui table cannot be extended.
  tomllib.loads(text + addition)
  with config.open("a") as target:
    target.write(addition)
except OSError as error:
  print(f"Could not enable Herdr desktop notifications: {error}", file=sys.stderr)
  sys.exit(0)
except (ValueError, TypeError):
  sys.exit(0)
print("yes")
PY
)

if [[ $changed == "yes" ]]; then
  omarchy-restart-herdr || true
fi
