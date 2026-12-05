echo "Move Fcitx Quick Phrase shortcut from Super+; to Super+."

# On German and other layouts where ';' requires Shift, Super+semicolon clashes
# with Hyprland's Super+Shift+comma binding ("Dismiss all notifications").
# Move stock Quick Phrase trigger configurations to Super+period while preserving
# custom trigger choices.
config="${XDG_CONFIG_HOME:-$HOME/.config}/fcitx5/conf/quickphrase.conf"
[[ -f $config ]] || exit 0

/usr/bin/python3 -I - "$config" <<'PY'
import sys
from pathlib import Path

path = Path(sys.argv[1]).resolve()
text = path.read_text(encoding="utf-8")

lines = text.splitlines(keepends=True)
in_trigger = False
trigger_keys = []

for line in lines:
  stripped = line.strip()
  if stripped.startswith("[") and stripped.endswith("]"):
    in_trigger = (stripped == "[TriggerKey]")
    continue
  if in_trigger and "=" in stripped:
    _, _, v = stripped.partition("=")
    trigger_keys.append(v.strip())

stock_sets = [
  {"Super+semicolon"},
  {"Super+grave", "Super+semicolon"},
]

if set(trigger_keys) in stock_sets:
  new_lines = []
  in_trigger = False
  trigger_written = False
  for line in lines:
    stripped = line.strip()
    if stripped.startswith("[") and stripped.endswith("]"):
      if in_trigger and not trigger_written:
        new_lines.append("0=Super+period\n")
        trigger_written = True
      in_trigger = (stripped == "[TriggerKey]")
      new_lines.append(line)
      continue
    if in_trigger:
      if "=" in stripped and not trigger_written:
        new_lines.append("0=Super+period\n")
        trigger_written = True
      elif "=" not in stripped:
        new_lines.append(line)
    else:
      new_lines.append(line)
  if in_trigger and not trigger_written:
    new_lines.append("0=Super+period\n")

  updated = "".join(new_lines)
  if updated != text:
    path.write_text(updated, encoding="utf-8")
PY

busctl --user call org.fcitx.Fcitx5 /controller org.fcitx.Fcitx.Controller1 ReloadAddonConfig s quickphrase 2>/dev/null || true
