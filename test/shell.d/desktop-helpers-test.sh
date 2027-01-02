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
grep -Fxq 'font-size = 9' "$tmp/dots/ghostty.conf" ||
  fail "omarchy-display-text-size preserves the base size in a symlinked Ghostty config" "$(<"$tmp/dots/ghostty.conf")"
grep -Fxq 'font=B&H <Mono> "Pro" / 1'\''s:size=12' "$tmp/dots/foot.ini" ||
  fail "omarchy-display-text-size writes through symlinked foot.ini" "$(<"$tmp/dots/foot.ini")"
HOME="$tmp/home" XDG_RUNTIME_DIR="$tmp" PATH="$tmp/bin:$ROOT/bin:$PATH" "$ROOT/bin/omarchy-display-text-size" reset >/dev/null
[[ -L "$tmp/home/.config/omarchy/shell.toml" ]] ||
  fail "omarchy-display-text-size reset preserves symlinked shell.toml"
! grep -q 'base-size' "$tmp/dots/shell.toml" ||
  fail "omarchy-display-text-size reset clears base-size in symlinked shell.toml" "$(<"$tmp/dots/shell.toml")"
pass "omarchy-display-text-size preserves symlinked shell and terminal configs"

# Isolate the Ghostty fixtures from the other desktop helper checks.
(
  test_dir=$(mktemp -d)
  trap 'rm -rf "$test_dir"' EXIT
  test_home="$test_dir/home"
  ghostty_config="$test_home/.config/ghostty/config"
  alacritty_config="$test_home/.config/alacritty/alacritty.toml"
  shell_config="$test_home/.config/omarchy/shell.toml"
  mkdir -p "$test_dir/bin"

  # Ghostty applies GTK's text-scaling-factor to its own font-size, so the command
  # must change the factor and leave Ghostty's config alone.
  cat >"$test_dir/bin/gsettings" <<'SH'
#!/bin/bash
if [[ $1 == "get" && $3 == "font-name" ]]; then
  echo "'Cantarell 11'"
elif [[ $1 == "get" ]]; then
  cat "$FACTOR_FILE" 2>/dev/null || echo 1.0
elif [[ ${FAIL_GSETTINGS:-} == "1" ]]; then
  exit 55
elif [[ $1 == "set" ]]; then
  printf '%s\n' "$4" >"$FACTOR_FILE"
else
  rm -f "$FACTOR_FILE"
fi
SH
  printf '#!/bin/bash\nprintf "%%s\\n" "$*" >>"$SIGNAL_LOG"\n' >"$test_dir/bin/pkill"
  printf '#!/bin/bash\nexit 1\n' >"$test_dir/bin/omarchy-cmd-present"
  cat >"$test_dir/bin/pgrep" <<'SH'
#!/bin/bash
[[ ${FOOT_RUNNING:-0} == "1" && $1 == "-x" && $2 == "foot" ]]
SH
  cat >"$test_dir/bin/omarchy-i18n" <<'SH'
#!/bin/bash
[[ $1 == "display.restartFootForFontSize" ]] || exit 64
printf '%s\n' "$1" >>"$I18N_LOG"
printf '%s\n' "Localized Foot restart notice"
SH
  cat >"$test_dir/bin/omarchy-notification-send" <<'SH'
#!/bin/bash
{
  printf '%s\n' "call"
  printf 'arg=%s\n' "$@"
} >>"$NOTIFICATION_LOG"
printf '%s\n' 417
SH
  chmod +x "$test_dir/bin/"*

  run_command() {
    env HOME="$test_home" OMARCHY_PATH="$ROOT" PATH="$test_dir/bin:$ROOT/bin:$PATH" \
      FACTOR_FILE="$test_dir/factor" SIGNAL_LOG="$test_dir/signals" \
      I18N_LOG="$test_dir/i18n" NOTIFICATION_LOG="$test_dir/notifications" \
      XDG_RUNTIME_DIR="$test_dir/runtime" FOOT_RUNNING="${FOOT_RUNNING:-0}" \
      "$ROOT/bin/omarchy-display-text-size" "$@"
  }

  reset_fixture() {
    rm -rf "$test_home" "$test_dir/factor" "$test_dir/signals" "$test_dir/dotfiles-ghostty" \
      "$test_dir/runtime" "$test_dir/i18n" "$test_dir/notifications"
    mkdir -p "$test_dir/runtime" "$(dirname "$ghostty_config")" "$(dirname "$alacritty_config")"
    printf 'size = 9\n' >"$alacritty_config"
  }

  for base in 9 13 15; do
    reset_fixture
    printf 'font-family = "JetBrainsMono Nerd Font"\nfont-size = %s\n' "$base" >"$ghostty_config"
    cp "$ghostty_config" "$test_dir/ghostty-before"

    run_command 20 || fail "size 20 succeeds with Ghostty at ${base}pt"
    [[ $(<"$test_dir/factor") == "1.6364" ]] || fail "size 20 sets the GTK factor"
    grep -qx 'size = 15' "$alacritty_config" || fail "size 20 sizes the other terminals"
    grep -qx 'base-size = 20' "$shell_config" || fail "size 20 sets the shell base size"
    cmp -s "$test_dir/ghostty-before" "$ghostty_config" || fail "size 20 leaves Ghostty's ${base}pt base font alone"
    [[ $(run_command) == *"terminal font: 15 pt"* ]] || fail "size report names the size the command set"

    run_command reset || fail "reset succeeds with Ghostty at ${base}pt"
    [[ ! -e $test_dir/factor ]] || fail "reset restores the GTK factor"
    grep -qx 'size = 9' "$alacritty_config" || fail "reset restores the other terminals"
    ! grep -q 'base-size' "$shell_config" || fail "reset restores the shell base size"
    cmp -s "$test_dir/ghostty-before" "$ghostty_config" || fail "reset leaves Ghostty's ${base}pt base font alone"
    ! grep -q ghostty "$test_dir/signals" 2>/dev/null || fail "Ghostty is never signalled to reload"
  done
  pass "size and reset scale Ghostty through GTK and leave its base font alone"

  reset_fixture
  printf 'font-size = 12\n' >"$test_dir/dotfiles-ghostty"
  ln -s "$test_dir/dotfiles-ghostty" "$ghostty_config"
  run_command 20
  run_command reset
  [[ -L $ghostty_config ]] || fail "a dotfile symlink survives"
  grep -qx 'font-size = 12' "$test_dir/dotfiles-ghostty" || fail "the symlink target is untouched"
  pass "a symlinked Ghostty config is left alone"

  reset_fixture
  run_command 20 || fail "size succeeds without a Ghostty config"
  run_command reset || fail "reset succeeds without a Ghostty config"
  [[ ! -e $ghostty_config ]] || fail "an absent Ghostty config stays absent"
  pass "an absent Ghostty config is not created"

  reset_fixture
  printf 'font-size = 13\n' >"$ghostty_config"
  for args in 20 reset; do
    if FAIL_GSETTINGS=1 run_command "$args" 2>/dev/null; then
      fail "$args fails when GSettings refuses the write"
    fi
    grep -qx 'size = 9' "$alacritty_config" || fail "$args changes no terminal when GSettings fails"
    [[ ! -e $shell_config ]] || fail "$args changes no shell size when GSettings fails"
    grep -qx 'font-size = 13' "$ghostty_config" || fail "$args leaves Ghostty alone when GSettings fails"
  done
  pass "a refused GSettings write changes nothing else"

  reset_fixture
  mkdir -p "$test_home/.config/foot"
  printf 'font=monospace:size=9\n' >"$test_home/.config/foot/foot.ini"
  FOOT_RUNNING=1 run_command 20 || fail "size succeeds with Foot running"
  grep -qx 'font=monospace:size=15' "$test_home/.config/foot/foot.ini" || fail "size updates Foot's config"
  grep -qx 'display.restartFootForFontSize' "$test_dir/i18n" || fail "the Foot notice uses its localization key"
  grep -qx 'arg=Localized Foot restart notice' "$test_dir/notifications" || fail "the translated Foot notice is sent"
  [[ $(<"$test_dir/runtime/omarchy-display-text-size.foot-notif-id") == "417" ]] || fail "the Foot notification id is retained"

  FOOT_RUNNING=1 run_command reset || fail "reset succeeds with Foot running"
  grep -qx 'font=monospace:size=9' "$test_home/.config/foot/foot.ini" || fail "reset restores Foot's config"
  [[ $(grep -c '^call$' "$test_dir/notifications") == "2" ]] || fail "size and reset each notify running Foot"
  [[ $(grep -c '^display.restartFootForFontSize$' "$test_dir/i18n") == "2" ]] || fail "both Foot notices use localization"
  grep -qx 'arg=-r' "$test_dir/notifications" || fail "the Foot notice replaces the previous notification"
  grep -qx 'arg=417' "$test_dir/notifications" || fail "the previous Foot notification id is reused"
  pass "Foot sizing and reset retain localized replacement notices"
)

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
