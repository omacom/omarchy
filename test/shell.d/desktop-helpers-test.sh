#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT

mkdir -p "$tmp/bin" "$tmp/home/.config/alacritty" "$tmp/home/.config/ghostty" \
  "$tmp/home/.config/foot" "$tmp/home/.config/kitty" "$tmp/home/.config/omarchy" "$tmp/dots"

# Stub external commands for omarchy-font-set.
cat >"$tmp/bin/fc-list" <<'SH'
#!/bin/bash
printf '%s\n' 'B&H <Mono> "Pro" / 1'\''s'
SH
for cmd in pkill omarchy-restart-shell pgrep omarchy-hook omarchy-notification-send \
  omarchy-restart-hyprctl omarchy-theme-set-t3code; do
  printf '#!/bin/bash\nexit 0\n' >"$tmp/bin/$cmd"
done
cat >"$tmp/bin/omarchy-theme-set-rosec" <<'SH'
#!/bin/bash
echo sync >>"$TEST_ROSEC_SYNC_LOG"
SH
chmod +x "$tmp/bin/"*

printf 'family = "Old"\nsize = 9\n' >"$tmp/dots/alacritty.toml"
printf 'font-family = "Old"\nfont-size = 9\n' >"$tmp/dots/ghostty.conf"
printf 'font=Old:size=11\n' >"$tmp/dots/foot.ini"
printf '[font]\nbase-size = 12\n' >"$tmp/dots/shell.toml"
ln -s "$tmp/dots/alacritty.toml" "$tmp/home/.config/alacritty/alacritty.toml"
ln -s "$tmp/dots/ghostty.conf" "$tmp/home/.config/ghostty/config"
ln -s "$tmp/dots/foot.ini" "$tmp/home/.config/foot/foot.ini"
ln -s "$tmp/dots/shell.toml" "$tmp/home/.config/omarchy/shell.toml"

font_name='B&H <Mono> "Pro" / 1'\''s'
HOME="$tmp/home" TEST_ROSEC_SYNC_LOG="$tmp/rosec-sync.log" PATH="$tmp/bin:$ROOT/bin:$PATH" \
  "$ROOT/bin/omarchy-font-set" "$font_name"

[[ -L "$tmp/home/.config/alacritty/alacritty.toml" && -L "$tmp/home/.config/ghostty/config" && -L "$tmp/home/.config/foot/foot.ini" ]] ||
  fail "omarchy-font-set preserves symlinked terminal configs"
grep -Fxq 'family = "B&H <Mono> \"Pro\" / 1'\''s"' "$tmp/dots/alacritty.toml" ||
  fail "omarchy-font-set escapes sed and quote chars in alacritty.toml" "$(<"$tmp/dots/alacritty.toml")"
grep -Fxq 'font-family = "B&H <Mono> \"Pro\" / 1'\''s"' "$tmp/dots/ghostty.conf" ||
  fail "omarchy-font-set escapes sed and quote chars in ghostty config" "$(<"$tmp/dots/ghostty.conf")"
grep -Fxq 'font=B&H <Mono> "Pro" / 1'\''s:size=11' "$tmp/dots/foot.ini" ||
  fail "omarchy-font-set escapes sed chars in foot.ini" "$(<"$tmp/dots/foot.ini")"
grep -Fq '<string>B&amp;H &lt;Mono&gt; &quot;Pro&quot; / 1&apos;s</string>' "$tmp/home/.config/fontconfig/fonts.conf" ||
  fail "omarchy-font-set XML-escapes fontconfig family names" "$(<"$tmp/home/.config/fontconfig/fonts.conf")"
pass "omarchy-font-set escapes special characters and preserves symlinked configs"
[[ $(<"$tmp/rosec-sync.log") == "sync" ]] || fail "omarchy-font-set refreshes the RoSec prompt font"
pass "omarchy-font-set refreshes the RoSec prompt font"

# Changing the Hyprland corner mode must refresh RoSec's window and control
# radii after Hyprland has reloaded them.
: >"$tmp/rosec-sync.log"
HOME="$tmp/home" XDG_STATE_HOME="$tmp/home/.local/state" OMARCHY_PATH="$ROOT" \
  TEST_ROSEC_SYNC_LOG="$tmp/rosec-sync.log" PATH="$tmp/bin:$ROOT/bin:$PATH" \
  "$ROOT/bin/omarchy-hyprland-corners" sharp
[[ -f $tmp/home/.local/state/omarchy/toggles/hypr/corners-sharp.lua ]] ||
  fail "omarchy-hyprland-corners saves the selected sharp mode"
[[ $(<"$tmp/rosec-sync.log") == "sync" ]] ||
  fail "omarchy-hyprland-corners refreshes RoSec after reloading Hyprland"
pass "omarchy-hyprland-corners refreshes RoSec prompt radii"

# RoSec's generated include must preserve comments and strings that contain a
# closing bracket, including a last value with no trailing comma.
mkdir -p "$tmp/home/.local/state/omarchy/current/theme" "$tmp/home/.config/rosec"
cp "$ROOT/themes/tokyo-night/colors.toml" "$tmp/home/.local/state/omarchy/current/theme/colors.toml"
cat >"$tmp/home/.config/rosec/config.toml" <<'TOML'
# Keep this user comment.
values = [
  ["nested]value"]
]
include = [
  "provider]settings.toml" # Keep this trailing comment.
]
user_value = "preserved"
[prompt]
backend = "user-prompt"
[prompt.theme]
background = "#00ffff"
accent_color = "#00ffff"
font_family = "Fixed Cyan Font"
TOML
cat >"$tmp/home/.config/rosec/omarchy-theme.toml" <<'TOML'
[prompt]
backend = "custom-prompt"
info_format = "i18n:prompt.requested_by:{name}"

[prompt.theme]
background = "#00ffff"
accent_color = "#00ffff"
TOML
cat >"$tmp/bin/omarchy" <<'SH'
#!/bin/bash
[[ $1 == "font" && $2 == "current" ]] || exit 1
printf 'Fixture Font\n'
SH
cat >"$tmp/bin/hyprctl" <<'SH'
#!/bin/bash
printf '{"int":%s,"set":true}\n' "${TEST_HYPR_ROUNDING:-12}"
SH
chmod +x "$tmp/bin/omarchy" "$tmp/bin/hyprctl"
HOME="$tmp/home" XDG_CONFIG_HOME="$tmp/home/.config" PATH="$tmp/bin:$ROOT/bin:$PATH" \
  "$ROOT/bin/omarchy-theme-set-rosec"
HOME="$tmp/home" XDG_CONFIG_HOME="$tmp/home/.config" PATH="$tmp/bin:$ROOT/bin:$PATH" \
  "$ROOT/bin/omarchy-theme-set-rosec"
python - "$tmp/home/.config/rosec/config.toml" "$tmp/home/.config/rosec/omarchy-theme.toml" <<'PY'
import sys
import tomllib
from pathlib import Path

config = tomllib.loads(Path(sys.argv[1]).read_text())
theme = tomllib.loads(Path(sys.argv[2]).read_text())
assert theme["prompt"]["backend"] == "custom-prompt"
assert theme["prompt"]["info_format"] == "i18n:prompt.requested_by:{name}"
assert config["include"] == ["omarchy-theme.toml", "provider]settings.toml"]
assert config["user_value"] == "preserved"
assert config["values"] == [["nested]value"]]
assert config["prompt"]["backend"] == "user-prompt"
assert "theme" not in config["prompt"]
assert theme["prompt"]["theme"]["font_family"] == "Fixture Font"
assert theme["prompt"]["theme"]["window_radius"] == 12
assert theme["prompt"]["theme"]["control_radius"] == 12
assert theme["prompt"]["theme"]["background"] == "#1a1b26"
assert theme["prompt"]["theme"]["foreground"] == "#a9b1d6"
assert theme["prompt"]["theme"]["accent_color"] == "#7aa2f7"
assert theme["prompt"]["theme"]["input_background"] == "#13141c"
assert theme["prompt"]["theme"]["input_text"] == "#a9b1d6"
assert theme["prompt"]["theme"]["confirm_background"] == "#7aa2f7"
assert theme["prompt"]["theme"]["cancel_background"] == "#292e42"
assert config["include"].count("omarchy-theme.toml") == 1
assert "# Keep this user comment." in Path(sys.argv[1]).read_text()
assert "# Keep this trailing comment." in Path(sys.argv[1]).read_text()
PY
pass "RoSec theme sync preserves valid TOML includes and current desktop settings"

# Headless, as install sets a language's font, it writes the configs and signals,
# restarts and notifies nothing.
mkdir -p "$tmp/headless-bin" "$tmp/headless-home/.config/ghostty" "$tmp/headless-home/.config/kitty"
printf '#!/bin/bash\necho "Maple Mono NF CN"\n' >"$tmp/headless-bin/fc-list"
for cmd in pkill omarchy-restart-shell omarchy-hook omarchy-notification-send; do
  printf '#!/bin/bash\necho "%s $*" >>"%s"\n' "$cmd" "$tmp/headless-session.log" >"$tmp/headless-bin/$cmd"
done
chmod +x "$tmp/headless-bin/"*
printf 'font-family = "Old"\n' >"$tmp/headless-home/.config/ghostty/config"
printf 'font_family Old\n' >"$tmp/headless-home/.config/kitty/kitty.conf"
HOME="$tmp/headless-home" OMARCHY_FONT_HEADLESS=1 PATH="$tmp/headless-bin:$tmp/bin:$ROOT/bin:$PATH" "$ROOT/bin/omarchy-font-set" "Maple Mono NF CN"
grep -Fxq 'font-family = "Maple Mono NF CN"' "$tmp/headless-home/.config/ghostty/config" &&
  grep -Fxq 'font_family Maple Mono NF CN' "$tmp/headless-home/.config/kitty/kitty.conf" &&
  grep -Fq '<string>Maple Mono NF CN</string>' "$tmp/headless-home/.config/fontconfig/fonts.conf" ||
  fail "a headless font set writes the terminal configs and the monospace default"
[[ ! -e $tmp/headless-session.log ]] || fail "a headless font set signals no session" "$(<"$tmp/headless-session.log")"
pass "omarchy-font-set headless writes the font and touches no session"

# The picker lists dual-width fonts (spacing 90), as Maple Mono NF CN reports,
# beside single-width ones, each once.
mkdir -p "$tmp/list-bin"
cat >"$tmp/list-bin/fc-list" <<'SH'
#!/bin/bash
[[ $2 == "-f" && $3 == '%{family[0]}\n' ]] || exit 1
case $1 in
:spacing=100) printf '%s\n' "JetBrainsMono Nerd Font" "Noto Color Emoji" "Omarchy" ;;
:spacing=90) printf '%s\n' "Maple Mono NF CN" "Maple Mono NF CN" ;;
esac
SH
chmod +x "$tmp/list-bin/fc-list"
[[ $(PATH="$tmp/list-bin:$PATH" "$ROOT/bin/omarchy-font-list") == $'JetBrainsMono Nerd Font\nMaple Mono NF CN' ]] ||
  fail "the font list offers single and dual width monospace fonts once each" "$(PATH="$tmp/list-bin:$PATH" "$ROOT/bin/omarchy-font-list")"
pass "the font list offers single and dual width monospace fonts once each"

HOME="$tmp/home" XDG_CONFIG_HOME="$tmp/home/.config" TEST_HYPR_ROUNDING=0 PATH="$tmp/bin:$ROOT/bin:$PATH" \
  "$ROOT/bin/omarchy-theme-set-rosec"
python - "$tmp/home/.config/rosec/omarchy-theme.toml" <<'PY'
import sys
import tomllib
from pathlib import Path

theme = tomllib.loads(Path(sys.argv[1]).read_text())["prompt"]["theme"]
assert theme["window_radius"] == 0
assert theme["control_radius"] == 0
PY
pass "square Hyprland rounding makes the RoSec window and its buttons square"

# Every built-in Omarchy theme must supply RoSec's complete prompt palette.
for palette in "$ROOT"/themes/*/colors.toml; do
  theme_name=${palette%/colors.toml}
  theme_name=${theme_name##*/}
  palette_home="$tmp/palettes/$theme_name"
  mkdir -p "$palette_home/.local/state/omarchy/current/theme"
  cp "$palette" "$palette_home/.local/state/omarchy/current/theme/colors.toml"
  HOME="$palette_home" XDG_CONFIG_HOME="$palette_home/.config" PATH="$tmp/bin:$ROOT/bin:$PATH" \
    "$ROOT/bin/omarchy-theme-set-rosec"
  python - "$ROOT" "$palette" "$palette_home/.config/rosec/omarchy-theme.toml" <<'PY'
import subprocess
import sys
import tomllib
from pathlib import Path

root, palette_path, theme_path = map(Path, sys.argv[1:])
resolved = subprocess.check_output(
  [str(root / "bin/omarchy-theme-color"), "--file", str(palette_path), "--all"],
  text=True,
)
colors = dict(line.split("\t", 1) for line in resolved.splitlines())
theme = tomllib.loads(theme_path.read_text())["prompt"]["theme"]
mode = colors["mode"]
expected = {
  "background": colors["background"],
  "foreground": colors["foreground"],
  "label_color": colors["light_foreground"],
  "accent_color": colors["accent"],
  "input_background": colors["lighter_background"] if mode == "light" else colors["dark_background"],
  "input_text": colors["foreground"],
  "border_color": colors["accent"],
  "confirm_background": colors["accent"],
  "confirm_text": colors["background"] if mode == "light" else colors["dark_background"],
  "cancel_background": colors["selection"],
  "cancel_text": colors["selection_foreground"],
}
for key, value in expected.items():
  assert theme[key] == value, (palette_path.parent.name, key, theme[key], value)
PY
done
pass "RoSec prompt colors follow every bundled Omarchy theme"

# Stub gsettings and treat foot as not running for omarchy-display-text-size
# (after omarchy-font-set has run with the original pgrep=0 stub above).
printf '#!/bin/bash\nexit 0\n' >"$tmp/bin/gsettings"
printf '#!/bin/bash\nexit 1\n' >"$tmp/bin/pgrep"
chmod +x "$tmp/bin/gsettings" "$tmp/bin/pgrep"

HOME="$tmp/home" XDG_RUNTIME_DIR="$tmp" PATH="$tmp/bin:$ROOT/bin:$PATH" "$ROOT/bin/omarchy-display-text-size" 16 >/dev/null
[[ -L "$tmp/home/.config/omarchy/shell.toml" && -L "$tmp/home/.config/alacritty/alacritty.toml" && -L "$tmp/home/.config/ghostty/config" && -L "$tmp/home/.config/foot/foot.ini" ]] ||
  fail "omarchy-display-text-size preserves symlinked configs"
grep -Fxq 'base-size = 16' "$tmp/dots/shell.toml" ||
  fail "omarchy-display-text-size writes through symlinked shell.toml" "$(<"$tmp/dots/shell.toml")"
grep -Fxq 'size = 12' "$tmp/dots/alacritty.toml" ||
  fail "omarchy-display-text-size writes through symlinked alacritty.toml" "$(<"$tmp/dots/alacritty.toml")"
grep -Fxq 'font-size = 12' "$tmp/dots/ghostty.conf" ||
  fail "omarchy-display-text-size writes through symlinked ghostty config" "$(<"$tmp/dots/ghostty.conf")"
grep -Fxq 'font=B&H <Mono> "Pro" / 1'\''s:size=12' "$tmp/dots/foot.ini" ||
  fail "omarchy-display-text-size writes through symlinked foot.ini" "$(<"$tmp/dots/foot.ini")"
HOME="$tmp/home" XDG_RUNTIME_DIR="$tmp" PATH="$tmp/bin:$ROOT/bin:$PATH" "$ROOT/bin/omarchy-display-text-size" reset >/dev/null
[[ -L "$tmp/home/.config/omarchy/shell.toml" ]] ||
  fail "omarchy-display-text-size reset preserves symlinked shell.toml"
! grep -q 'base-size' "$tmp/dots/shell.toml" ||
  fail "omarchy-display-text-size reset clears base-size in symlinked shell.toml" "$(<"$tmp/dots/shell.toml")"
pass "omarchy-display-text-size preserves symlinked shell and terminal configs"

# Clipboard helpers fail cleanly on missing --history-index value instead of looping.
for helper in omarchy-clipboard-open omarchy-clipboard-paste-text; do
  if timeout 2s "$ROOT/bin/$helper" --history-index >/dev/null 2>&1; then
    fail "$helper rejects --history-index without a value"
  else
    status=$?
    (( status != 124 )) || fail "$helper hangs when --history-index has no value"
  fi
done
pass "clipboard helpers fail cleanly when --history-index lacks a value"

cat >"$tmp/bin/wl-copy" <<SH
#!/bin/bash
cat >"$tmp/wl-copy-out"
SH
cat >"$tmp/bin/wtype" <<SH
#!/bin/bash
printf '%s\n' "\$*" >"$tmp/wtype-out"
SH
chmod +x "$tmp/bin/wl-copy" "$tmp/bin/wtype"

HOME="$tmp/home" PATH="$tmp/bin:$PATH" "$ROOT/bin/omarchy-clipboard-paste-text" "-leading-dash"
[[ $(<"$tmp/wtype-out") == "-- -leading-dash" ]] ||
  fail "omarchy-clipboard-paste-text separates leading-dash text from wtype options" "$(<"$tmp/wtype-out")"
pass "omarchy-clipboard-paste-text passes -- before typed text"

# omarchy-transcode percent-encodes file:// clipboard URIs for paths with spaces and special chars.
cat >"$tmp/bin/file" <<'SH'
#!/bin/bash
echo "image/png"
SH
cat >"$tmp/bin/magick" <<'SH'
#!/bin/bash
printf 'out' >"${@: -1}"
SH
chmod +x "$tmp/bin/file" "$tmp/bin/magick"

mkdir -p "$tmp/pics"
printf 'in' >"$tmp/pics/My Photo 100% #1.png"
HOME="$tmp/home" PATH="$tmp/bin:$ROOT/bin:$PATH" \
  "$ROOT/bin/omarchy-transcode" "$tmp/pics/My Photo 100% #1.png" jpg low >/dev/null
[[ $(<"$tmp/wl-copy-out") == "file://$tmp/pics/My%20Photo%20100%25%20%231-low.jpg" ]] ||
  fail "omarchy-transcode percent-encodes special characters in clipboard file URIs" "$(<"$tmp/wl-copy-out")"
pass "omarchy-transcode percent-encodes clipboard file URIs"

# omarchy-hyprland-window-pop exits cleanly without dispatching on an empty workspace,
# batches focused window operations, falls back when Lua dispatchers are rejected,
# and avoids replaying toggles after a partial batch failure.
cat >"$tmp/bin/hyprctl" <<SH
#!/bin/bash
if [[ \$1 == "activewindow" ]]; then
  if [[ -n \${POP_ACTIVE_JSON:-} ]]; then
    printf '%s\n' "\$POP_ACTIVE_JSON"
  else
    echo '{}'
  fi
  exit 0
fi
printf '%s\n' "\$*" >>"$tmp/hyprctl-pop-calls"
if [[ \$1 == "--batch" ]]; then
  case "\${POP_BATCH_MODE:-ok}" in
    ok)
      IFS=';' read -ra cmds <<<"\$2"
      for _ in "\${cmds[@]}"; do printf 'ok\n\n\n'; done
      ;;
    reject)
      IFS=';' read -ra cmds <<<"\$2"
      for _ in "\${cmds[@]}"; do printf 'Invalid dispatcher\n\n\n'; done
      ;;
    partial)
      printf 'ok\n\n\nInvalid dispatcher\n\n\nok\n'
      ;;
    fail)
      exit 1
      ;;
  esac
elif [[ \$1 == "dispatch" && \$2 == hl.dsp.* && \${POP_BATCH_MODE:-ok} == "reject" ]]; then
  exit 1
fi
SH
chmod +x "$tmp/bin/hyprctl"

rm -f "$tmp/hyprctl-pop-calls"
PATH="$tmp/bin:$PATH" "$ROOT/bin/omarchy-hyprland-window-pop"
[[ ! -e "$tmp/hyprctl-pop-calls" ]] ||
  fail "omarchy-hyprland-window-pop does not dispatch when no window is focused" "$(<"$tmp/hyprctl-pop-calls")"
pass "omarchy-hyprland-window-pop exits cleanly on an empty workspace"

rm -f "$tmp/hyprctl-pop-calls"
POP_ACTIVE_JSON='{"address":"0x1234","pinned":false}' POP_BATCH_MODE=ok \
  PATH="$tmp/bin:$PATH" "$ROOT/bin/omarchy-hyprland-window-pop" 1200 800
(( $(wc -l <"$tmp/hyprctl-pop-calls") == 1 )) &&
  grep -Fq 'hl.dsp.window.float({ window = "address:0x1234", action = "toggle" })' "$tmp/hyprctl-pop-calls" &&
  grep -Fq 'hl.dsp.window.center({ window = "address:0x1234" })' "$tmp/hyprctl-pop-calls" &&
  grep -Fq 'hl.dsp.window.tag({ window = "address:0x1234", tag = "+pop" })' "$tmp/hyprctl-pop-calls" ||
  fail "omarchy-hyprland-window-pop batches unpinned window pop in one IPC call" "$(<"$tmp/hyprctl-pop-calls")"

rm -f "$tmp/hyprctl-pop-calls"
POP_ACTIVE_JSON='{"address":"0x1234","pinned":true}' POP_BATCH_MODE=ok \
  PATH="$tmp/bin:$PATH" "$ROOT/bin/omarchy-hyprland-window-pop"
(( $(wc -l <"$tmp/hyprctl-pop-calls") == 1 )) &&
  grep -Fq 'hl.dsp.window.pin({ window = "address:0x1234" })' "$tmp/hyprctl-pop-calls" &&
  grep -Fq 'hl.dsp.window.tag({ window = "address:0x1234", tag = "-pop" })' "$tmp/hyprctl-pop-calls" ||
  fail "omarchy-hyprland-window-pop batches pinned window unpop in one IPC call" "$(<"$tmp/hyprctl-pop-calls")"

rm -f "$tmp/hyprctl-pop-calls"
POP_ACTIVE_JSON='{"address":"0x1234","pinned":true}' POP_BATCH_MODE=reject \
  PATH="$tmp/bin:$PATH" "$ROOT/bin/omarchy-hyprland-window-pop"
grep -Fq 'dispatch pin address:0x1234' "$tmp/hyprctl-pop-calls" &&
  grep -Fq 'dispatch togglefloating address:0x1234' "$tmp/hyprctl-pop-calls" &&
  grep -Fq 'dispatch tagwindow -pop address:0x1234' "$tmp/hyprctl-pop-calls" ||
  fail "omarchy-hyprland-window-pop falls back to legacy dispatchers when batch replies reject Lua" "$(<"$tmp/hyprctl-pop-calls")"

rm -f "$tmp/hyprctl-pop-calls"
if POP_ACTIVE_JSON='{"address":"0x1234","pinned":true}' POP_BATCH_MODE=partial \
  PATH="$tmp/bin:$PATH" "$ROOT/bin/omarchy-hyprland-window-pop"; then
  fail "omarchy-hyprland-window-pop fails cleanly on partial batch failure"
fi
(( $(wc -l <"$tmp/hyprctl-pop-calls") == 1 )) ||
  fail "omarchy-hyprland-window-pop does not replay toggles after a partial batch failure" "$(<"$tmp/hyprctl-pop-calls")"
pass "omarchy-hyprland-window-pop batches dispatches and handles fallback safely"
