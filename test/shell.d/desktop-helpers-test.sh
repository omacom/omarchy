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

# omarchy-font-size sets only terminal sizes, leaves font families alone, and
# changes the primary Foot entry without touching fallback sizes.
printf 'family = "Test"\nsize = 9\n' >"$tmp/dots/alacritty.toml"
printf 'font-family = "Test"\nfont-size = 9\n' >"$tmp/dots/ghostty.conf"
printf 'font=Test:size=9\n' >"$tmp/dots/foot.ini"
printf 'font_family Test\nfont_size 9.0\n' >"$tmp/dots/kitty.conf"
rm -f "$tmp/home/.config/kitty/kitty.conf"
ln -s "$tmp/dots/kitty.conf" "$tmp/home/.config/kitty/kitty.conf"

font_sizes() {
  printf '%s|%s|%s|%s' \
    "$(sed -n 's/^size = //p' "$tmp/dots/alacritty.toml")" \
    "$(sed -n 's/^font-size = //p' "$tmp/dots/ghostty.conf")" \
    "$(sed -n 's/^font_size //p' "$tmp/dots/kitty.conf" | tail -1)" \
    "$(grep -oP '^font=[^,]*:size=\K[0-9.]+' "$tmp/dots/foot.ini")"
}

run_font_size() {
  HOME="$tmp/home" OMARCHY_PATH="$ROOT" XDG_RUNTIME_DIR="$tmp" \
    PATH="$tmp/bin:$ROOT/bin:$PATH" omarchy font size "$@"
}

[[ $(run_font_size) == "9" ]] || fail "omarchy font size reports the stock terminal size" "$(run_font_size)"
pass "omarchy font size reports the stock terminal size"

run_font_size 12
[[ $(font_sizes) == "12|12|12.0|12" ]] || fail "omarchy font size sets every terminal" "$(font_sizes)"
[[ $(run_font_size) == "12" ]] || fail "omarchy font size reads back the new size"
grep -Fxq 'font-family = "Test"' "$tmp/dots/ghostty.conf" || fail "omarchy font size leaves the Ghostty family alone"
grep -Fxq 'font=Test:size=12' "$tmp/dots/foot.ini" || fail "omarchy font size leaves the Foot family alone"
pass "omarchy font size sets only terminal sizes"

run_font_size 08
[[ $(font_sizes) == "8|8|8.0|8" ]] || fail "reads a leading zero as decimal" "$(font_sizes)"
pass "omarchy font size reads a leading zero as decimal"

for bad in 5 25 abc 1.5; do
  if run_font_size "$bad" 2>/dev/null; then
    fail "omarchy font size rejects $bad"
  fi
done
[[ $(font_sizes) == "8|8|8.0|8" ]] || fail "a rejected size changes nothing" "$(font_sizes)"
pass "omarchy font size rejects sizes outside 6–24 and non-integers"

run_font_size reset
[[ $(font_sizes) == "9|9|9.0|9" ]] || fail "reset returns to 9pt" "$(font_sizes)"
pass "omarchy font size reset returns to 9pt"

# The first comma ends Foot's primary entry; fallback sizes must survive.
printf 'font=Primary,Fallback:size=10\n' >"$tmp/dots/foot.ini"
run_font_size 12
grep -Fxq 'font=Primary:size=12,Fallback:size=10' "$tmp/dots/foot.ini" ||
  fail "adds a primary Foot size without changing the fallback" "$(<"$tmp/dots/foot.ini")"
printf 'font=Primary:size=9,Fallback:size=10\n' >"$tmp/dots/foot.ini"
run_font_size 13
grep -Fxq 'font=Primary:size=13,Fallback:size=10' "$tmp/dots/foot.ini" ||
  fail "changes only the primary Foot size" "$(<"$tmp/dots/foot.ini")"
pass "omarchy font size changes only the primary Foot entry"

# Spaced keys and the bold/italic entries are primary entries too: their
# existing sizes scale with the rest, but a missing size is only added to
# the plain font line, since bold/italic inherit it when unset.
printf 'font = JetBrainsMono Nerd Font:size=9\nfont-bold=JetBrainsMono Nerd Font:style=Bold:size=9\nfont-italic = JetBrainsMono Nerd Font:style=Italic:size=9\nfont-bold-italic=JetBrainsMono Nerd Font:style=Bold Italic\n' >"$tmp/dots/foot.ini"
run_font_size 12
grep -Fxq 'font = JetBrainsMono Nerd Font:size=12' "$tmp/dots/foot.ini" ||
  fail "scales a spaced Foot font line" "$(<"$tmp/dots/foot.ini")"
grep -Fxq 'font-bold=JetBrainsMono Nerd Font:style=Bold:size=12' "$tmp/dots/foot.ini" ||
  fail "scales the Foot bold entry" "$(<"$tmp/dots/foot.ini")"
grep -Fxq 'font-italic = JetBrainsMono Nerd Font:style=Italic:size=12' "$tmp/dots/foot.ini" ||
  fail "scales a spaced Foot italic entry" "$(<"$tmp/dots/foot.ini")"
grep -Fxq 'font-bold-italic=JetBrainsMono Nerd Font:style=Bold Italic' "$tmp/dots/foot.ini" ||
  fail "does not invent a size for the Foot bold-italic entry" "$(<"$tmp/dots/foot.ini")"
pass "omarchy font size scales spaced and bold/italic Foot entries"

# Reading back reports the plain font entry's own size, never a fallback
# size carried on a bold line above it. This needs a Foot-only home: the
# reader prefers Ghostty/Alacritty/Kitty configs when they exist.
foot_home="$tmp/foot-home"
mkdir -p "$foot_home/.config/foot" "$tmp/foot-bin"
printf '#!/bin/bash\nexit 1\n' >"$tmp/foot-bin/omarchy-cmd-present"
chmod +x "$tmp/foot-bin/omarchy-cmd-present"
printf '[main]\nfont-bold=Bold,Fallback:size=10\nfont=Regular:size=9\n' >"$foot_home/.config/foot/foot.ini"
run_foot_size() {
  HOME="$foot_home" OMARCHY_PATH="$ROOT" XDG_RUNTIME_DIR="$tmp" \
    PATH="$tmp/foot-bin:$tmp/bin:$ROOT/bin:$PATH" omarchy font size "$@"
}
run_foot_size 18
[[ $(run_foot_size) == "18" ]] || fail "omarchy font size reads the plain Foot entry, not a fallback above it" "$(run_foot_size)"
grep -Fxq 'font-bold=Bold,Fallback:size=10' "$foot_home/.config/foot/foot.ini" ||
  fail "setting the size leaves the bold fallback size alone" "$(<"$foot_home/.config/foot/foot.ini")"
pass "omarchy font size reads the plain Foot entry size"

# Only [main] holds Foot font entries: a text binding spelled like one keeps
# its key name, in both the implicit preamble and an explicit [main] section.
printf 'font=Test:size=9\n[text-bindings]\nfont=Mod4+F9\n' >"$tmp/dots/foot.ini"
run_font_size 12
grep -Fxq 'font=Test:size=12' "$tmp/dots/foot.ini" ||
  fail "scales the implicit-main Foot entry" "$(<"$tmp/dots/foot.ini")"
grep -Fxq 'font=Mod4+F9' "$tmp/dots/foot.ini" ||
  fail "leaves Foot text bindings alone in the implicit main section" "$(<"$tmp/dots/foot.ini")"
printf '[colors]\nbackground=000000\n[main]\nfont=Test:size=9\n[text-bindings]\nfont=Mod4+F9\n' >"$tmp/dots/foot.ini"
run_font_size 13
grep -Fxq 'font=Test:size=13' "$tmp/dots/foot.ini" ||
  fail "scales the explicit-main Foot entry" "$(<"$tmp/dots/foot.ini")"
grep -Fxq 'font=Mod4+F9' "$tmp/dots/foot.ini" ||
  fail "leaves Foot text bindings alone outside [main]" "$(<"$tmp/dots/foot.ini")"
pass "omarchy font size leaves Foot text bindings alone"

# Reading the size likewise ignores sizes outside [main].
rm -f "$tmp/home/.config/alacritty/alacritty.toml" "$tmp/home/.config/ghostty/config" "$tmp/home/.config/kitty/kitty.conf"
printf '[text-bindings]\nfont=Mod4+F9:size=99\n[main]\nfont=Test:size=14\n' >"$tmp/dots/foot.ini"
[[ $(run_font_size) == "14" ]] || fail "reads the Foot size from [main] only" "$(run_font_size)"
ln -s "$tmp/dots/alacritty.toml" "$tmp/home/.config/alacritty/alacritty.toml"
ln -s "$tmp/dots/ghostty.conf" "$tmp/home/.config/ghostty/config"
ln -s "$tmp/dots/kitty.conf" "$tmp/home/.config/kitty/kitty.conf"
pass "omarchy font size reads the Foot size from [main] only"

printf 'font=Test:size=14\n' >"$tmp/dots/foot.ini"
HOME="$tmp/home" OMARCHY_PATH="$ROOT" XDG_RUNTIME_DIR="$tmp" \
  PATH="$tmp/bin:$ROOT/bin:$PATH" "$ROOT/bin/omarchy-font-set" "$font_name" >/dev/null
grep -Fxq "font=$font_name:size=14" "$tmp/dots/foot.ini" ||
  fail "omarchy font set keeps Foot's size" "$(<"$tmp/dots/foot.ini")"
pass "omarchy font set keeps the Foot size set by omarchy font size"

run_font_size 13
[[ $(font_sizes) == "13|13|13.0|13" ]] || fail "writes the size through symlinked configs" "$(font_sizes)"
for link in alacritty/alacritty.toml ghostty/config kitty/kitty.conf foot/foot.ini; do
  [[ -L "$tmp/home/.config/$link" ]] || fail "keeps $link a symlink"
done
pass "omarchy font size writes through symlinked terminal configs"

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
