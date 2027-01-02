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

theme_font="$tmp/home/.local/state/omarchy/current/theme/unpacked/fontconfig.conf"
mkdir -p "$(dirname "$theme_font")"
printf '<test name="prgname"><string>%s</string></test><edit name="family"><string>Hyprland</string></edit>\n' foot Hyprland >"$theme_font"
font_name='B&H <Mono> "Pro" / 1'\''s'
HOME="$tmp/home" PATH="$tmp/bin:$ROOT/bin:$PATH" "$ROOT/bin/omarchy-font-set" "$font_name"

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

# A font Omarchy offers but that isn't installed is downloaded first. One whose
# package is there but whose family isn't fails, rather than installing forever.
printf '#!/bin/bash\necho "$*" >>"%s"\n' "$tmp/font-install.log" >"$tmp/bin/omarchy-install-font"
printf '#!/bin/bash\n[[ ! -e "%s" ]]\n' "$tmp/font-package" >"$tmp/bin/omarchy-pkg-missing"
chmod +x "$tmp/bin/omarchy-install-font" "$tmp/bin/omarchy-pkg-missing"
font_set() { HOME="$tmp/home" OMARCHY_PATH="$ROOT" PATH="$tmp/bin:$ROOT/bin:$PATH" "$ROOT/bin/omarchy-font-set" "$1" >/dev/null; }
font_set "FiraCode Nerd Font" || fail "a font that isn't installed is downloaded"
[[ $(<"$tmp/font-install.log") == "FiraCode Nerd Font ttf-firacode-nerd FiraCode Nerd Font" ]] ||
  fail "a font that isn't installed is downloaded from its package" "$(<"$tmp/font-install.log")"
rm "$tmp/font-install.log"
! font_set "No Such Font" || fail "a font Omarchy doesn't offer fails"
touch "$tmp/font-package"
! font_set "FiraCode Nerd Font" || fail "a font its package doesn't bring fails"
[[ ! -e $tmp/font-install.log ]] || fail "only a missing font Omarchy offers is downloaded" "$(<"$tmp/font-install.log")"
pass "omarchy-font-set downloads a font that isn't installed yet"

# The picker lists dual-width fonts (spacing 90), as Maple Mono NF CN reports,
# beside single-width ones and the ones to download, each once.
mkdir -p "$tmp/list-bin"
cat >"$tmp/list-bin/fc-list" <<'SH'
#!/bin/bash
[[ $2 == "-f" && $3 == '%{family[0]}\n' ]] || exit 1
case $1 in
:spacing=100) printf '%s\n' "JetBrainsMono Nerd Font" "FiraCode Nerd Font" "Noto Color Emoji" "Omarchy" ;;
:spacing=90) printf '%s\n' "Dual Mono" "Dual Mono" ;;
esac
SH
chmod +x "$tmp/list-bin/fc-list"
font_list=$(OMARCHY_PATH="$ROOT" PATH="$tmp/list-bin:$PATH" "$ROOT/bin/omarchy-font-list")
expected=$({ printf '%s\n' "Dual Mono" "JetBrainsMono Nerd Font"; cut -f1 "$ROOT/default/omarchy/fonts.tsv"; } | sort)
[[ $font_list == "$expected" ]] || fail "the font list mixes installed monospace fonts with the ones to download, once each" "$font_list"
pass "the font list mixes installed monospace fonts with the ones to download, once each"

while IFS=$'\t' read -r _ package; do
  grep -qxF "$package" "$ROOT/default/omarchy/curated.packages" || fail "every font to download installs without a password" "$package"
done <"$ROOT/default/omarchy/fonts.tsv"
pass "every font to download installs without a password"

# Stub gsettings and treat foot as not running for omarchy-display-text-size
# (after omarchy-font-set has run with the original pgrep=0 stub above).
# Keep GTK at 1.0 so this test isolates symlink handling. Ghostty's
# scaling behavior with other GTK factors is covered by its own tests.
cat >"$tmp/bin/gsettings" <<'STUB'
#!/bin/bash
if [[ $1 == "get" && $3 == "text-scaling-factor" ]]; then
  printf '1.0\n'
fi
STUB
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

# Ghostty applies GTK text scaling to its configured font size.
scratch=$(mktemp -d)
trap 'rm -rf "$tmp" "$scratch"' EXIT
export HOME="$scratch/home" OMARCHY_PATH="$ROOT"
export PATH="$scratch/bin:$ROOT/bin:$PATH"
export FACTOR_FILE="$scratch/factor" READ_COUNT_FILE="$scratch/read-count"
mkdir -p "$scratch/bin" "$HOME/.config/"{ghostty,foot,kitty,alacritty,omarchy}
cat >"$scratch/bin/gsettings" <<'STUB'
#!/bin/bash
case "$1:$3" in
  get:font-name) echo "'Sans ${GTK_FONT_PT:-11}'" ;;
  get:text-scaling-factor)
    [[ ${FAIL_READ:-0} == "1" ]] && exit 1
    if [[ ${FAIL_SECOND_READ:-0} == "1" ]]; then
      count=$(cat "$READ_COUNT_FILE")
      ((count += 1))
      echo "$count" >"$READ_COUNT_FILE"
      ((count == 2)) && exit 1
    fi
    cat "$FACTOR_FILE"
    ;;
  set:text-scaling-factor)
    [[ ${FAIL_WRITE:-0} == "1" ]] && exit 1
    if [[ ${FAIL_ROLLBACK:-0} == "1" ]] && (( $(cat "$READ_COUNT_FILE") >= 2 )); then
      exit 1
    fi
    printf '%s\n' "$4" >"$FACTOR_FILE"
    ;;
  reset:text-scaling-factor)
    [[ ${FAIL_WRITE:-0} == "1" ]] && exit 1
    echo 1.0 >"$FACTOR_FILE"
    ;;
esac
STUB
for command in pkill omarchy-notification-send; do
  printf '#!/bin/bash\nexit 0\n' >"$scratch/bin/$command"
done
for command in pgrep omarchy-cmd-present; do
  printf '#!/bin/bash\nexit 1\n' >"$scratch/bin/$command"
done
chmod +x "$scratch/bin/"*
printf 'font-family = My Font\nfont-size = 9\nbackground = #123456\n' >"$HOME/.config/ghostty/config"
printf '[main]\nfont=My Font:size=9:weight=bold\n' >"$HOME/.config/foot/foot.ini"
printf 'font_size 9.0\n' >"$HOME/.config/kitty/kitty.conf"
printf '[font]\nsize = 9\n' >"$HOME/.config/alacritty/alacritty.toml"
printf '[font]\nfamily = "My Font"\n[bar]\nheight = 24\n' >"$HOME/.config/omarchy/shell.toml"
echo 1.0 >"$FACTOR_FILE"

run_size() {
  "$ROOT/bin/omarchy-display-text-size" "$@"
}

ghostty_size() {
  sed -n 's/^font-size = //p' "$HOME/.config/ghostty/config"
}

assert_apparent_size() {
  local expected=$1 actual factor
  actual=$(ghostty_size)
  factor=$(cat "$FACTOR_FILE")
  awk -v actual="$actual" -v factor="$factor" -v expected="$expected" \
    'BEGIN { error = actual * factor - expected; exit !(error > -0.001 && error < 0.001) }' ||
    fail "Ghostty renders the requested $expected pt" "configured=$actual GTK=$factor"
  local output
  output=$(run_size)
  [[ $output == *"terminal font: $expected pt"* ]] || fail "report shows Ghostty apparent size" "$output"
}

run_size 16
assert_apparent_size 12
grep -qx 'font=My Font:size=12:weight=bold' "$HOME/.config/foot/foot.ini" || fail "Foot retains its scaled size and font options"
grep -qx 'font_size 12.0' "$HOME/.config/kitty/kitty.conf" || fail "Kitty retains its scaled size"
grep -qx 'size = 12' "$HOME/.config/alacritty/alacritty.toml" || fail "Alacritty retains its scaled size"
grep -qx 'font-family = My Font' "$HOME/.config/ghostty/config" || fail "Ghostty family is preserved"
grep -qx 'background = #123456' "$HOME/.config/ghostty/config" || fail "Ghostty unrelated config is preserved"
grep -qx 'height = 24' "$HOME/.config/omarchy/shell.toml" || fail "shell unrelated config is preserved"
pass "16px scales Ghostty once and preserves other terminal behavior and customization"

for font in 9 11 12 10.5; do
  export GTK_FONT_PT="$font"
  for size in {9..20}; do
    run_size "$size"
    expected=$(awk -v s="$size" 'BEGIN { printf "%d", int(s * 9 / 12 + 0.5) }')
    assert_apparent_size "$expected"
    before=$(ghostty_size)
    run_size "$size"
    [[ $(ghostty_size) == "$before" ]] || fail "repeated size changes are idempotent"
  done
done
pass "all accepted sizes compensate for quantized GTK factors and are idempotent"

run_size reset
assert_apparent_size 9
[[ $(ghostty_size) == "9" ]] || fail "reset restores Ghostty's default config value"
! grep -q '^base-size' "$HOME/.config/omarchy/shell.toml" || fail "reset removes shell override"
pass "reset restores defaults"

echo 1.5 >"$FACTOR_FILE"
export FAIL_WRITE=1
run_size 16
assert_apparent_size 12
run_size reset
assert_apparent_size 9
unset FAIL_WRITE
pass "failed GTK set and reset compensate for the factor actually in use"

# A failed read must not be mistaken for factor 1 while 1.5 is active.
echo 1.5 >"$FACTOR_FILE"
FAIL_WRITE=1 run_size 16
for terminal in ghostty foot kitty alacritty; do
  cp -r "$HOME/.config/$terminal" "$scratch/$terminal-before"
done
assert_terminal_configs_unchanged() {
  local terminal
  for terminal in ghostty foot kitty alacritty; do
    diff -r "$scratch/$terminal-before" "$HOME/.config/$terminal" >/dev/null ||
      fail "unreadable GTK factor leaves $terminal config unchanged"
  done
}
cp "$HOME/.config/omarchy/shell.toml" "$scratch/shell-before"
for action in 18 reset; do
  if FAIL_READ=1 run_size "$action" >"$scratch/out" 2>"$scratch/err"; then
    fail "unreadable GTK factor returns a failure for $action"
  fi
  grep -q 'text size was left unchanged' "$scratch/err" || fail "failure explains untouched terminal sizes"
  assert_terminal_configs_unchanged
  cmp -s "$scratch/shell-before" "$HOME/.config/omarchy/shell.toml" || fail "unreadable GTK factor preserves shell config"
  [[ $(cat "$FACTOR_FILE") == "1.5" ]] || fail "unreadable GTK factor preserves GTK setting"
done
output=$(FAIL_READ=1 run_size)
[[ $output == *"terminal font: n/a pt"* ]] || fail "failed read does not falsely report an apparent size"
pass "failed GTK reads preserve every terminal config, fail set/reset, and report unknown size"

for action in 18 reset; do
  echo 0 >"$READ_COUNT_FILE"
  if FAIL_SECOND_READ=1 run_size "$action" >"$scratch/out" 2>"$scratch/err"; then
    fail "failed GTK readback returns a failure for $action"
  fi
  grep -q 'restored previous scaling' "$scratch/err" || fail "readback failure reports GTK rollback"
  [[ $(cat "$FACTOR_FILE") == "1.5" ]] || fail "failed readback restores previous GTK factor"
  cmp -s "$scratch/shell-before" "$HOME/.config/omarchy/shell.toml" || fail "failed readback preserves shell config"
  assert_terminal_configs_unchanged
done
pass "failed GTK readback rolls back scaling before shell or terminal config updates"

echo 0 >"$READ_COUNT_FILE"
if FAIL_SECOND_READ=1 FAIL_ROLLBACK=1 run_size 18 >"$scratch/out" 2>"$scratch/err"; then
  fail "failed GTK rollback returns a failure"
fi
grep -q 'Cannot read or restore GTK text scaling' "$scratch/err" || fail "failed rollback reports unrestored GTK scaling"
assert_terminal_configs_unchanged
cmp -s "$scratch/shell-before" "$HOME/.config/omarchy/shell.toml" || fail "failed rollback still preserves shell config"
echo 1.5 >"$FACTOR_FILE"
pass "a failed rollback is diagnosed and still leaves shell and terminal configs untouched"

for factor in 0 invalid; do
  echo "$factor" >"$FACTOR_FILE"
  if FAIL_WRITE=1 run_size 16 >"$scratch/out" 2>"$scratch/err"; then
    fail "invalid GTK factor returns a failure"
  fi
  assert_terminal_configs_unchanged
done
pass "invalid GTK factors leave terminal config untouched"

sed -i '/^font-size = /d' "$HOME/.config/ghostty/config"
output=$(run_size)
[[ $output == *"terminal font: n/a pt"* ]] || fail "missing Ghostty size does not become zero"
rm "$HOME/.config/ghostty/config"
run_size 16
[[ ! -e $HOME/.config/ghostty/config ]] || fail "absent Ghostty config remains absent"
output=$(run_size)
[[ $output == *"terminal font: 12 pt"* ]] || fail "other terminal reporting remains unchanged"
pass "missing Ghostty config and size retain existing behavior"

printf 'font-size = 9\n' >"$scratch/ghostty-shared"
ln -s "$scratch/ghostty-shared" "$HOME/.config/ghostty/config"
run_size 16
[[ -L $HOME/.config/ghostty/config ]] || fail "Ghostty config remains a symlink"
assert_apparent_size 12
pass "Ghostty scales the font in the symlink target"
