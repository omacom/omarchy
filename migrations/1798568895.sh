echo "Move Fcitx Quick Phrase off the German notification shortcut"

# On German and other layouts where ";" is a shifted key, the stock
# Super+semicolon Quick Phrase trigger is the same physical chord as
# Super+Shift+comma, which Hyprland binds to "Dismiss all notifications", so
# the notification bind wins and Quick Phrase never opens (#20265). Move the
# two historical stock trigger lists to Super+period; a customized, empty, or
# mixed list is a user choice and stays. Only quickphrase.conf is touched, so
# an unrelated read-only Fcitx setting cannot block the migration queue, and a
# genuine write failure exits non-zero so the migration stays pending and is
# retried on the next update or login.
config="${XDG_CONFIG_HOME:-$HOME/.config}/fcitx5/conf/quickphrase.conf"
[[ -f $config ]] || exit 0

changed=$(/usr/bin/python3 -I - "$config" <<'PY'
import os
from pathlib import Path
import sys
import tempfile

path = Path(sys.argv[1]).resolve()
text = path.read_text(encoding="utf-8")
lines = text.splitlines(keepends=True)


def is_key_line(stripped):
  return "=" in stripped and not stripped.startswith("#")


in_trigger = False
trigger_keys = []
for line in lines:
  stripped = line.strip()
  if stripped.startswith("[") and stripped.endswith("]"):
    in_trigger = stripped == "[TriggerKey]"
    continue
  if in_trigger and is_key_line(stripped):
    trigger_keys.append(stripped.partition("=")[2].strip())

stock_sets = [
  {"Super+semicolon"},
  {"Super+grave", "Super+semicolon"},
]

if set(trigger_keys) not in stock_sets:
  print("unchanged")
  sys.exit(0)

rewritten = []
in_trigger = False
written = False
for line in lines:
  stripped = line.strip()
  if stripped.startswith("[") and stripped.endswith("]"):
    if in_trigger and not written:
      rewritten.append("0=Super+period\n")
      written = True
    in_trigger = stripped == "[TriggerKey]"
    rewritten.append(line)
    continue
  if in_trigger and is_key_line(stripped):
    if not written:
      rewritten.append("0=Super+period\n")
      written = True
    continue
  rewritten.append(line)
if in_trigger and not written:
  rewritten.append("0=Super+period\n")

updated = "".join(rewritten)
if updated == text:
  print("unchanged")
  sys.exit(0)

# Follow a user's config symlink rather than replacing the link itself, and
# write atomically so a crash cannot leave a truncated trigger list.
mode = path.stat().st_mode & 0o777
fd, temporary = tempfile.mkstemp(prefix=".omarchy-quickphrase-", dir=path.parent)
try:
  with os.fdopen(fd, "w") as file:
    file.write(updated)
  os.chmod(temporary, mode)
  os.replace(temporary, path)
finally:
  if os.path.exists(temporary):
    os.unlink(temporary)
print("changed")
PY
)

if [[ $changed == "changed" ]]; then
  # The written file already persists the new trigger; a missed reload only
  # waits for the next fcitx5 start, so it must not keep the migration pending.
  busctl --user call org.fcitx.Fcitx5 /controller org.fcitx.Fcitx.Controller1 ReloadAddonConfig s quickphrase 2>/dev/null || true
fi
