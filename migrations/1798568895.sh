echo "Move Fcitx Quick Phrase off the German notification shortcut"

# On German keyboards Super+semicolon is Super+Shift+comma, which dismisses notifications.
# Leave explicitly disabled and customized lists alone.
config="${XDG_CONFIG_HOME:-$HOME/.config}/fcitx5/conf/quickphrase.conf"
[[ -f $config ]] || exit 0

changed=$(/usr/bin/python3 -I - "$config" <<'PY'
import os
from pathlib import Path
import sys
import tempfile

# A config this script cannot read or update (say one with Latin-1 comments
# Fcitx itself reads fine) is the user's own to fix. Skip it rather than
# raise: a non-zero exit keeps the migration pending and holds back every
# later migration on the machine.
try:
  path = Path(sys.argv[1]).resolve()
  # A read-only dotfiles target is managed outside Omarchy. Retrying it would block later migrations.
  if not (os.access(path, os.W_OK) and os.access(path.parent, os.W_OK)):
    sys.exit(0)

  text = path.read_text(encoding="utf-8")
  lines = text.splitlines(keepends=True)
  section = ""
  has_trigger = False
  keys = {}
  for index, line in enumerate(lines):
    stripped = line.strip()
    if stripped.startswith("[") and stripped.endswith("]"):
      section = stripped[1:-1]
      if section.startswith("TriggerKey/"):
        sys.exit(0)
      if section == "TriggerKey":
        has_trigger = True
    elif not section and stripped.startswith(("TriggerKey=", "TriggerKey/")):
      # Fcitx also saves a cleared list as TriggerKey= and accepts explicit paths like TriggerKey/0.
      sys.exit(0)
    elif section == "TriggerKey" and "=" in stripped and not stripped.startswith("#"):
      keys[index] = stripped.partition("=")[2].strip()

  replacement = "0=Super+period\n"
  if has_trigger:
    if set(keys.values()) not in ({"Super+semicolon"}, {"Super+grave", "Super+semicolon"}):
      sys.exit(0)
    for index in keys:
      lines[index] = ""
    lines[next(iter(keys))] = replacement
    updated = "".join(lines)
  else:
    # Without an active section Fcitx falls back to Super+grave and Super+semicolon.
    updated = text.rstrip("\n") + "\n\n[TriggerKey]\n" + replacement

  # Follow a user's config symlink rather than replacing the link itself, and
  # write atomically so a crash cannot leave a truncated trigger list.
  mode = path.stat().st_mode & 0o777
  fd, temporary = tempfile.mkstemp(prefix=".omarchy-quickphrase-", dir=path.parent)
  try:
    with os.fdopen(fd, "w", encoding="utf-8") as file:
      file.write(updated)
    os.chmod(temporary, mode)
    os.replace(temporary, path)
  finally:
    if os.path.exists(temporary):
      os.unlink(temporary)
except (OSError, UnicodeError):
  sys.exit(0)

print("changed")
PY
)

if [[ $changed == "changed" ]]; then
  # The written file already persists the new trigger; a missed reload only
  # waits for the next fcitx5 start, so it must not keep the migration pending.
  busctl --user call org.fcitx.Fcitx5 /controller org.fcitx.Fcitx.Controller1 ReloadAddonConfig s quickphrase 2>/dev/null || true
fi
