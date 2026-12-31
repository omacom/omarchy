#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT

mkdir -p "$tmp/bin" "$tmp/home/.config/alacritty" "$tmp/home/.config/ghostty" \
  "$tmp/home/.config/foot" "$tmp/home/.config/kitty" "$tmp/home/.config/omarchy" "$tmp/dots"

# Decode the lookup with fontconfig and return only the installed test family.
cat >"$tmp/bin/fc-list" <<'SH'
#!/bin/bash
format='%{=fclist}\n'
[[ ${1-} == -f ]] && format=$2 && shift 2
(( $# == 1 )) && [[ $1 == :family=* ]] || exit 1
[[ $(fc-pattern -f '%{family}' "$1") == "$TEST_FONT_FAMILY" ]] || exit 1
fc-pattern -f "$format" "$1"
SH
for cmd in pkill omarchy-restart-shell pgrep omarchy-hook omarchy-notification-send; do
  printf '#!/bin/bash\nexit 0\n' >"$tmp/bin/$cmd"
done
chmod +x "$tmp/bin/"*

printf 'family = "Old"\nsize = 9\n' >"$tmp/dots/alacritty.toml"
printf 'font-family = "Old"\nfont-size = 9\n' >"$tmp/dots/ghostty.conf"
printf 'font=Old:size=11\n' >"$tmp/dots/foot.ini"
printf '[font]\nbase-size = 12\n' >"$tmp/dots/shell.toml"
ln -s "$tmp/dots/alacritty.toml" "$tmp/home/.config/alacritty/alacritty.toml"
ln -s "$tmp/dots/ghostty.conf" "$tmp/home/.config/ghostty/config"
ln -s "$tmp/dots/foot.ini" "$tmp/home/.config/foot/foot.ini"
ln -s "$tmp/dots/shell.toml" "$tmp/home/.config/omarchy/shell.toml"

run_font_set() {
  HOME="$tmp/home" PATH="$tmp/bin:$ROOT/bin:$PATH" TEST_FONT_FAMILY="${2:-$1}" \
    "$ROOT/bin/omarchy-font-set" "$1"
}

printf 'font_family Old\n' >"$tmp/home/.config/kitty/kitty.conf"
for family in "Test Mono" "Test-Mono" "Test, Mono" "Test: Mono" "Test, Mono: Style"; do
  run_font_set "$family"
  grep -Fq "<string>$family</string>" "$tmp/home/.config/fontconfig/fonts.conf" ||
    fail "font-set writes the literal family after its filtered lookup" "$family"
  foot_font=$(sed -n 's/^font=//p' "$tmp/dots/foot.ini")
  [[ $(fc-pattern -f '%{family}' "$foot_font") == "$family" && $foot_font == *:size=11 ]] ||
    fail "font-set preserves the family and size in foot" "$foot_font"
  pass "font-set looks up the exact family: $family"
done
if run_font_set "Missing Mono" "Test Mono"; then
  fail "font-set rejects an uninstalled family"
fi
pass "font-set rejects an uninstalled family"

for family in 'Fake/Font & <Friends>' 'CaskaydiaMono Nerd Font'; do
  run_font_set "$family"
  grep -Fxq "family = \"$family\"" "$tmp/dots/alacritty.toml" &&
    grep -Fxq "font-family = \"$family\"" "$tmp/dots/ghostty.conf" &&
    grep -Fxq "font=$family:size=11" "$tmp/dots/foot.ini" &&
    grep -Fxq "font_family $family" "$tmp/home/.config/kitty/kitty.conf" ||
    fail "font-set writes the literal family to all four terminals" "$family"
  if [[ $family == "Fake/Font & <Friends>" ]]; then
    grep -Fq '<string>Fake/Font &amp; &lt;Friends&gt;</string>' "$tmp/home/.config/fontconfig/fonts.conf" ||
      fail "font-set escapes XML metacharacters"
  else
    grep -Fq "<string>$family</string>" "$tmp/home/.config/fontconfig/fonts.conf" ||
      fail "font-set writes the family into fonts.conf"
  fi
  pass "font-set writes $family into terminal configs and fonts.conf"
done

for family in 'Evil"; command = "id' $'Two\nFamily' 'Foo$HOME'; do
  if run_font_set "$family" 2>"$tmp/err"; then
    fail "font-set rejects names containing a semicolon, newline or dollar sign" "$family"
  fi
  grep -Fq 'cannot be written into terminal configs' "$tmp/err" ||
    fail "font-set explains the refusal" "$(<"$tmp/err")"
  grep -Fxq 'family = "CaskaydiaMono Nerd Font"' "$tmp/dots/alacritty.toml" ||
    fail "font-set leaves terminal configs unchanged after a refused name"
done
pass "font-set refuses semicolons, newlines and dollar signs before rewriting configs"

theme_font="$tmp/home/.local/state/omarchy/current/theme/unpacked/fontconfig.conf"
mkdir -p "$(dirname "$theme_font")"
printf '<test name="prgname"><string>%s</string></test><edit name="family"><string>Hyprland</string></edit>\n' foot Hyprland >"$theme_font"
run_font_set 'B&H <Mono> "Pro" / 1'\''s'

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
grep -q Hyprland "$theme_font" && ! grep -q foot "$theme_font" || fail "a font the user picks takes the place of the theme's in terminals"
pass "omarchy-font-set takes the place of a theme's terminal font"

# Headless, as install sets a language's font, it writes the configs and signals,
# restarts and notifies nothing.
mkdir -p "$tmp/headless-bin" "$tmp/headless-home/.config/ghostty" "$tmp/headless-home/.config/kitty"
# Give the bundled font the install family so real fc-list can distinguish it from a prefix.
cat >"$tmp/fonts.conf" <<XML
<fontconfig>
  <dir>$ROOT/default/fonts/omarchy</dir>
  <cachedir>$tmp</cachedir>
  <match target="scan">
    <edit name="family" mode="assign_replace"><string>Maple Mono NF CN</string></edit>
  </match>
</fontconfig>
XML
for cmd in pkill omarchy-restart-shell omarchy-hook omarchy-notification-send; do
  printf '#!/bin/bash\necho "%s $*" >>"%s"\n' "$cmd" "$tmp/headless-session.log" >"$tmp/headless-bin/$cmd"
done
chmod +x "$tmp/headless-bin/"*
printf 'font-family = "Old"\n' >"$tmp/headless-home/.config/ghostty/config"
printf 'font_family Old\n' >"$tmp/headless-home/.config/kitty/kitty.conf"
set_headless_font() {
  HOME="$tmp/headless-home" OMARCHY_FONT_HEADLESS=1 FONTCONFIG_FILE="$tmp/fonts.conf" \
    PATH="$tmp/headless-bin:$ROOT/bin:$PATH" "$ROOT/bin/omarchy-font-set" "$1"
}

set_headless_font "Maple Mono NF CN"
grep -Fxq 'font-family = "Maple Mono NF CN"' "$tmp/headless-home/.config/ghostty/config" &&
  grep -Fxq 'font_family Maple Mono NF CN' "$tmp/headless-home/.config/kitty/kitty.conf" &&
  grep -Fq '<string>Maple Mono NF CN</string>' "$tmp/headless-home/.config/fontconfig/fonts.conf" ||
  fail "a headless font set writes the terminal configs and the monospace default"
[[ ! -e $tmp/headless-session.log ]] || fail "a headless font set signals no session" "$(<"$tmp/headless-session.log")"
pass "omarchy-font-set headless writes the font and touches no session"

if set_headless_font "Maple Mon" >/dev/null; then
  fail "a partial family name must not select a font"
fi
grep -Fq '<string>Maple Mono NF CN</string>' "$tmp/headless-home/.config/fontconfig/fonts.conf" ||
  fail "a partial match changed the current font"
pass "font selection rejects partial family names before writing configs"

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

# A clipboard of one type and content, in two files.
mkdir "$tmp/clip-bin"
cat >"$tmp/clip-bin/wl-copy" <<SH
#!/bin/bash
type=text/plain
echo "\$*" >>"$tmp/clip-copies"
if [[ \$1 == "--type" && -e $tmp/failed-restore ]]; then exit 1; fi
while (( \$# > 0 )); do [[ \$1 == "--type" ]] && type=\$2; shift; done
cat >"$tmp/clip"; echo "\$type" >"$tmp/clip-types"
SH
cat >"$tmp/clip-bin/wl-paste" <<SH
#!/bin/bash
if [[ \$1 == "--list-types" ]]; then
  cat "$tmp/clip-types"
else
  cat "$tmp/clip"
  if (( \$# == 1 )) && [[ -e $tmp/failed-read ]]; then exit 1; fi
fi
SH
cat >"$tmp/clip-bin/hyprctl" <<SH
#!/bin/bash
cat "$tmp/clip" >"$tmp/pasted"
[[ ! -e $tmp/copy-meanwhile ]] || printf 'Dictated. \n' >"$tmp/clip"
SH
chmod +x "$tmp/clip-bin/wl-copy" "$tmp/clip-bin/wl-paste" "$tmp/clip-bin/hyprctl"

paste_dictation() { XDG_RUNTIME_DIR="$tmp" PATH="$tmp/clip-bin:$PATH" "$ROOT/bin/omarchy-clipboard-paste-text" --universal "Dictated. "; }
printf 'image bytes' >"$tmp/clip"; echo image/png >"$tmp/clip-types"
paste_dictation
[[ $(<"$tmp/pasted") == "Dictated. " && $(<"$tmp/clip") == "image bytes" && $(<"$tmp/clip-types") == "image/png" ]] ||
  fail "pasted dictation gives back what was copied before" "$(<"$tmp/clip")"
[[ $(<"$tmp/clip-copies") == $'--sensitive\n--type image/png' ]] ||
  fail "pasted dictation stays out of the clipboard history" "$(<"$tmp/clip-copies")"
touch "$tmp/failed-restore"
paste_dictation || fail "a failed restore does not report a failed paste"
rm "$tmp/failed-restore"
printf 'original' >"$tmp/clip"
touch "$tmp/failed-read"
paste_dictation
[[ $(<"$tmp/clip") == "Dictated. " ]] || fail "a failed clipboard read cannot authorize a restore"
rm "$tmp/failed-read"
printf 'original' >"$tmp/clip"
touch "$tmp/copy-meanwhile"
paste_dictation
cmp -s "$tmp/clip" <(printf 'Dictated. \n') || fail "pasted dictation leaves a newer copy alone" "$(<"$tmp/clip")"
pass "pasted dictation gives back what was copied before, unless something newer was"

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
  grep -Fq 'hl.dsp.window.float({ window = "address:0x1234", action = "on" })' "$tmp/hyprctl-pop-calls" &&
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
