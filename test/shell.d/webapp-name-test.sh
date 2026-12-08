#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

tmp_dir=$(mktemp -d)
trap 'rm -rf "$tmp_dir"' EXIT
mkdir -p "$tmp_dir/bin" "$tmp_dir/home"

for stub in gtk-update-icon-cache update-desktop-database omarchy-notification-send; do
  printf '#!/bin/bash\n:\n' >"$tmp_dir/bin/$stub"
  chmod +x "$tmp_dir/bin/$stub"
done

run_install() {
  HOME="$tmp_dir/home" PATH="$tmp_dir/bin:$PATH" \
    "$ROOT/bin/omarchy-webapp-install" "$@"
}

run_remove() {
  HOME="$tmp_dir/home" PATH="$tmp_dir/bin:$PATH" OMARCHY_REMOVE_NOTIFY=false \
    "$ROOT/bin/omarchy-webapp-remove" "$@"
}

apps_dir="$tmp_dir/home/.local/share/applications"
icons_dir="$tmp_dir/home/.local/share/icons/hicolor/256x256/apps"

# A URL typed into the name field is the reported way in. Every slash used to
# become a directory level, leaving a launcher nothing could address. Assert on
# the message: creating the launcher directly in the applications directory
# already makes the redirect fail on its own, so a bare non-zero exit would pass
# just as well with no validation at all.
output=$(run_install "http://example.test/oops" "https://example.com" hey 2>&1) &&
  fail "webapp install rejects a name containing a slash"
[[ $output == *"App name cannot contain '/'"* ]] ||
  fail "webapp install says why it refused a slashed name" "$output"
[[ -e "$apps_dir/http:" ]] &&
  fail "webapp install does not create a directory from a slashed name"
pass "webapp install rejects a name that would nest the launcher"

# The name was a path fragment until something said otherwise, so ../ climbed
# out of the applications directory entirely and wrote wherever it landed.
if run_install "../../../../escaped" "https://example.com" hey >/dev/null 2>&1; then
  fail "webapp install rejects a name that climbs out of the applications directory"
fi
[[ -e "$tmp_dir/escaped.desktop" ]] &&
  fail "webapp install writes no launcher outside the applications directory"
pass "webapp install refuses a name that would escape the applications directory"

# The interactive prompt reads the name long before it is used as a path, and
# fetches the site icon in between. Rejecting only at the write leaves that icon
# behind in the user's icon theme, once per attempt.
mkdir -p "$tmp_dir/ibin"
cp "$tmp_dir/bin"/* "$tmp_dir/ibin/"
cat >"$tmp_dir/ibin/gum" <<'STUB'
#!/bin/bash
count_file="${GUM_STUB_COUNT:?}"
count=$(cat "$count_file" 2>/dev/null || echo 0)
count=$((count + 1))
echo "$count" >"$count_file"
if (( count == 1 )); then
  echo "http://example.test/oops"
else
  echo "https://example.com"
fi
STUB
cat >"$tmp_dir/ibin/curl" <<'STUB'
#!/bin/bash
# Answer any download with a real PNG so the icon fetch reports success.
out=""
prev=""
for arg in "$@"; do
  [[ $prev == "-o" ]] && out="$arg"
  prev="$arg"
done
if [[ -n $out ]]; then
  printf '%s' 'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAYAAAAfFcSJAAAADUlEQVR42mP8z8BQDwAEhQGAhKmMIQAAAABJRU5ErkJggg==' | base64 -d >"$out"
fi
STUB
chmod +x "$tmp_dir/ibin/gum" "$tmp_dir/ibin/curl"

if HOME="$tmp_dir/home" PATH="$tmp_dir/ibin:$PATH" \
  GUM_STUB_COUNT="$tmp_dir/gum-count" \
  "$ROOT/bin/omarchy-webapp-install" >/dev/null 2>&1; then
  fail "interactive webapp install rejects a name containing a slash"
fi
if compgen -G "$icons_dir/*.png" >/dev/null; then
  fail "interactive webapp install downloads no icon for a name it refuses" \
    "$(ls "$icons_dir")"
fi
pass "webapp install refuses a slashed name before fetching its icon"

# A normal name still installs and removes.
run_install "Example App" "https://example.com" hey >/dev/null
[[ -f "$apps_dir/Example App.desktop" ]] ||
  fail "webapp install writes the launcher for an ordinary name"
run_remove "Example App" >/dev/null
[[ -f "$apps_dir/Example App.desktop" ]] &&
  fail "webapp remove deletes the launcher it installed"
pass "webapp install and remove round-trip an ordinary name"

# Anything installed by an older version can still be nested. Removal has to
# reach it, which a path rebuilt from the displayed name never could.
mkdir -p "$apps_dir/http:/127.0.0.1:4000"
cat >"$apps_dir/http:/127.0.0.1:4000/.desktop" <<'DESKTOP'
[Desktop Entry]
Name=http://127.0.0.1:4000
Exec=omarchy-launch-webapp https://127.0.0.1:4000
Type=Application
DESKTOP

# This is the name the picker shows for that file: the script strips .desktop
# from the path and then takes the basename, which lands on the directory.
run_remove "127.0.0.1:4000" >/dev/null
[[ -f "$apps_dir/http:/127.0.0.1:4000/.desktop" ]] &&
  fail "webapp remove deletes a launcher left nested by an older install"
pass "webapp remove reaches a nested legacy launcher"

# Removing Xbox Cloud Gaming on a machine where it is not installed (or with no
# applications directory yet) must stay quiet and exit 0.
xbox_log="$tmp_dir/xbox-notify.log"
cat >"$tmp_dir/bin/omarchy-notification-send" <<'STUB'
#!/bin/bash
printf '%s\n' "$*" >>"${NOTIFY_LOG:-/dev/null}"
STUB
chmod +x "$tmp_dir/bin/omarchy-notification-send"
noise=$(HOME="$tmp_dir/empty" PATH="$tmp_dir/bin:$ROOT/bin:$PATH" NOTIFY_LOG="$xbox_log" \
  "$ROOT/bin/omarchy-remove-gaming-xbox-cloud" 2>&1 >/dev/null)
[[ -z $noise ]] ||
  fail "xbox cloud remover stays quiet with no applications directory" "$noise"
[[ ! -s $xbox_log ]] ||
  fail "xbox cloud remover does not send a removed notification when absent" "$(cat "$xbox_log")"
pass "xbox cloud remover stays quiet when Xbox Cloud Gaming is absent"

# Path traversal names must not delete files outside the applications directory.
touch "$tmp_dir/home/.local/share/victim.desktop"
if run_remove "../victim" >/dev/null 2>&1; then
  fail "webapp remove rejects a traversal name"
fi
[[ -f "$tmp_dir/home/.local/share/victim.desktop" ]] ||
  fail "webapp remove does not delete files outside the applications directory"
pass "webapp remove rejects path traversal names"

# TUI install/remove enforce the same name validation and desktop escaping.
if HOME="$tmp_dir/home" PATH="$tmp_dir/bin:$PATH" \
  "$ROOT/bin/omarchy-tui-install" "../escape" "btop" tile icon >/dev/null 2>&1; then
  fail "tui install rejects a name containing a slash"
fi
[[ ! -e "$tmp_dir/home/.local/share/escape.desktop" ]] ||
  fail "tui install writes nothing outside the applications directory"

tui_inject_name=$(printf 'Inject\nExec=evil')
HOME="$tmp_dir/home" PATH="$tmp_dir/bin:$PATH" \
  "$ROOT/bin/omarchy-tui-install" "$tui_inject_name" "btop" tile icon >/dev/null
tui_inject_file="$apps_dir/$tui_inject_name.desktop"
(( $(grep -c '^Exec=' "$tui_inject_file") == 1 )) ||
  fail "tui install escapes newlines so they cannot inject a second Exec" "$(cat "$tui_inject_file")"
rm -f "$tui_inject_file"

if HOME="$tmp_dir/home" PATH="$tmp_dir/bin:$PATH" OMARCHY_REMOVE_NOTIFY=false \
  "$ROOT/bin/omarchy-tui-remove" "../victim" >/dev/null 2>&1; then
  fail "tui remove rejects a traversal name"
fi
[[ -f "$tmp_dir/home/.local/share/victim.desktop" ]] ||
  fail "tui remove does not delete files outside the applications directory"

# Punctuation-only TUI names share a deterministic fallback icon name across
# install and remove, and a failed icon download leaves any existing icon intact.
HOME="$tmp_dir/home" PATH="$tmp_dir/ibin:$PATH" \
  "$ROOT/bin/omarchy-tui-install" "!!!" "btop" tile "https://example.test/icon.png" >/dev/null
punct_icon=$(sed -n 's/^Icon=//p' "$apps_dir/!!!.desktop")
[[ $punct_icon == tui-* && -f "$icons_dir/$punct_icon.png" ]] ||
  fail "tui install stores a deterministic fallback icon for punctuation-only names" "$punct_icon"
mkdir -p "$tmp_dir/failbin"
cp "$tmp_dir/bin"/* "$tmp_dir/failbin/"
printf '#!/bin/bash\nexit 22\n' >"$tmp_dir/failbin/curl"
chmod +x "$tmp_dir/failbin/curl"
if HOME="$tmp_dir/home" PATH="$tmp_dir/failbin:$PATH" \
  "$ROOT/bin/omarchy-tui-install" "!!!" "btop" tile "https://example.test/fail.png" >/dev/null 2>&1; then
  fail "tui install fails when icon download fails"
fi
[[ -f "$icons_dir/$punct_icon.png" ]] ||
  fail "failed tui icon download preserves the existing installed icon"
HOME="$tmp_dir/home" PATH="$tmp_dir/bin:$PATH" OMARCHY_REMOVE_NOTIFY=false \
  "$ROOT/bin/omarchy-tui-remove" "!!!" >/dev/null
[[ ! -e "$apps_dir/!!!.desktop" && ! -e "$icons_dir/$punct_icon.png" ]] ||
  fail "tui remove deletes both launcher and fallback icon for punctuation-only names"
pass "tui install and remove guard against path traversal, key injection, and icon clobbering"

# Neither remover may delete non-webapp / non-TUI launchers, their icons, or notify
# when the requested name is missing or belongs to another desktop application.
old_icons_dir="$tmp_dir/home/.local/share/applications/icons"
notify_log="$tmp_dir/remove-notify.log"
: >"$notify_log"
mkdir -p "$apps_dir" "$icons_dir" "$old_icons_dir"

printf '[Desktop Entry]\nName=Foot\nExec=foot\nType=Application\n' >"$apps_dir/foot.desktop"
printf '[Desktop Entry]\nName=Btop\nExec=btop\nType=Application\n' >"$apps_dir/btop.desktop"
: >"$icons_dir/foot.png"
: >"$old_icons_dir/foot.png"
: >"$icons_dir/btop.png"
: >"$old_icons_dir/btop.png"
: >"$icons_dir/missingapp.png"
: >"$old_icons_dir/MissingApp.png"

webapp_refusal=$(HOME="$tmp_dir/home" PATH="$tmp_dir/bin:$PATH" NOTIFY_LOG="$notify_log" \
  "$ROOT/bin/omarchy-webapp-remove" foot 2>&1) &&
  fail "webapp remove must refuse a non-webapp launcher"
[[ $webapp_refusal == *"No web app named foot"* &&
  -f "$apps_dir/foot.desktop" &&
  -f "$icons_dir/foot.png" &&
  -f "$old_icons_dir/foot.png" &&
  ! -s $notify_log ]] ||
  fail "webapp remove preserves non-webapp launchers, icons, and sends no toast" "$webapp_refusal"

tui_refusal=$(HOME="$tmp_dir/home" PATH="$tmp_dir/bin:$PATH" NOTIFY_LOG="$notify_log" \
  "$ROOT/bin/omarchy-tui-remove" btop 2>&1) &&
  fail "tui remove must refuse a non-TUI launcher"
[[ $tui_refusal == *"No TUI named btop"* &&
  -f "$apps_dir/btop.desktop" &&
  -f "$icons_dir/btop.png" &&
  -f "$old_icons_dir/btop.png" &&
  ! -s $notify_log ]] ||
  fail "tui remove preserves non-TUI launchers, icons, and sends no toast" "$tui_refusal"

missing_web=$(HOME="$tmp_dir/home" PATH="$tmp_dir/bin:$PATH" NOTIFY_LOG="$notify_log" \
  "$ROOT/bin/omarchy-webapp-remove" MissingApp 2>&1) &&
  fail "webapp remove must refuse a missing web app name"
[[ $missing_web == *"No web app named MissingApp"* &&
  -f "$icons_dir/missingapp.png" &&
  -f "$old_icons_dir/MissingApp.png" &&
  ! -s $notify_log ]] ||
  fail "webapp remove preserves icons and sends no toast for missing names" "$missing_web"

missing_tui=$(HOME="$tmp_dir/home" PATH="$tmp_dir/bin:$PATH" NOTIFY_LOG="$notify_log" \
  "$ROOT/bin/omarchy-tui-remove" MissingApp 2>&1) &&
  fail "tui remove must refuse a missing TUI name"
[[ $missing_tui == *"No TUI named MissingApp"* &&
  -f "$icons_dir/missingapp.png" &&
  -f "$old_icons_dir/MissingApp.png" &&
  ! -s $notify_log ]] ||
  fail "tui remove preserves icons and sends no toast for missing names" "$missing_tui"
pass "webapp and tui remove refuse non-matching and missing launchers without deleting files or notifying"

printf '[Desktop Entry]\nName=Microsoft Outlook\nExec=outlook\nType=Application\n' >"$apps_dir/Microsoft Outlook.desktop"
printf '[Desktop Entry]\nName=Microsoft Word\nExec=omarchy-launch-webapp https://word.cloud.microsoft/\nType=Application\n' >"$apps_dir/Microsoft Word.desktop"
HOME="$tmp_dir/home" PATH="$tmp_dir/bin:$ROOT/bin:$PATH" OMARCHY_REMOVE_NOTIFY=false \
  "$ROOT/bin/omarchy-remove-service-microsoft" >/dev/null ||
  fail "Microsoft removal continues past a non-webapp launcher"
[[ -f "$apps_dir/Microsoft Outlook.desktop" && ! -e "$apps_dir/Microsoft Word.desktop" ]] ||
  fail "Microsoft removal preserves the non-webapp and removes the web app"
pass "Microsoft removal skips non-webapp launchers"

# Symlinked ~/.local/share/applications directories must still be indexed by both removers.
sym_home="$tmp_dir/sym-home"
sym_target="$tmp_dir/sym-apps"
mkdir -p "$sym_home/.local/share" "$sym_target"
if ln -s "$sym_target" "$sym_home/.local/share/applications" 2>/dev/null &&
  [[ -L "$sym_home/.local/share/applications" ]]; then
  printf '[Desktop Entry]\nName=SymWeb\nExec=omarchy-launch-webapp https://example.com\nType=Application\n' >"$sym_target/SymWeb.desktop"
  printf '[Desktop Entry]\nName=SymTui\nExec=xdg-terminal-exec --app-id=TUI.tile -e btop\nType=Application\n' >"$sym_target/SymTui.desktop"
  HOME="$sym_home" PATH="$tmp_dir/bin:$PATH" OMARCHY_REMOVE_NOTIFY=false \
    "$ROOT/bin/omarchy-webapp-remove" SymWeb >/dev/null
  HOME="$sym_home" PATH="$tmp_dir/bin:$PATH" OMARCHY_REMOVE_NOTIFY=false \
    "$ROOT/bin/omarchy-tui-remove" SymTui >/dev/null
  [[ ! -e "$sym_target/SymWeb.desktop" && ! -e "$sym_target/SymTui.desktop" ]] ||
    fail "webapp and tui remove follow symlinked applications directories"
  pass "webapp and tui remove follow symlinked applications directories"
else
  skip "webapp and tui remove follow symlinked applications directories: filesystem lacks directory symlinks"
fi

# RetroArch launcher escapes special characters in ROM paths and resolves relative paths.
rom_dir="$tmp_dir/roms"
mkdir -p "$rom_dir"
touch "$rom_dir/core.so" "$rom_dir/Super \"100%\" \$Game.sfc"
(cd "$rom_dir" && HOME="$tmp_dir/home" PATH="$tmp_dir/bin:$PATH" \
  "$ROOT/bin/omarchy-games-retro-install" "./core.so" './Super "100%" $Game.sfc' >/dev/null)
retro_desktop="$apps_dir/super-100-game.desktop"
[[ -f $retro_desktop ]] || fail "retro install creates a desktop entry for a ROM with special characters"
grep -Fq "$rom_dir/core.so" "$retro_desktop" ||
  fail "retro install resolves relative paths to absolute paths" "$(cat "$retro_desktop")"
grep -Fq 'Super \\"100%%\\" \\$Game.sfc' "$retro_desktop" ||
  fail "retro install escapes quotes, percent, and dollar signs in Exec" "$(cat "$retro_desktop")"
pass "retro install canonicalizes and escapes Exec paths"

# Protocol handlers reject path traversal and encode query parameters.
cat >"$tmp_dir/bin/omarchy-launch-webapp" <<'STUB'
#!/bin/bash
printf '%s\n' "$1"
STUB
chmod +x "$tmp_dir/bin/omarchy-launch-webapp"

zoom_bad=$(PATH="$tmp_dir/bin:$PATH" "$ROOT/bin/omarchy-webapp-handler-zoom" "zoommtg://zoom.us/join?confno=../../evil&pwd=abc")
[[ $zoom_bad == "https://app.zoom.us/wc/home" ]] ||
  fail "zoom handler refuses path traversal in confno" "$zoom_bad"
zoom_ok=$(PATH="$tmp_dir/bin:$PATH" "$ROOT/bin/omarchy-webapp-handler-zoom" "zoommtg://zoom.us/join?confno=123456789&pwd=ab/c%3D#frag")
[[ $zoom_ok == "https://app.zoom.us/wc/join/123456789?pwd=ab%2Fc%3D" ]] ||
  fail "zoom handler joins valid meeting and preserves percent escapes in pwd" "$zoom_ok"

hey_ok=$(PATH="$tmp_dir/bin:$PATH" "$ROOT/bin/omarchy-webapp-handler-hey" "MAILTO:user+tag%40example.com?subject=hi&x=1")
[[ $hey_ok == "https://app.hey.com/messages/new?to=user%2Btag%40example.com" ]] ||
  fail "hey handler strips mailto case-insensitively and preserves percent escapes without query injection" "$hey_ok"
pass "zoom and hey protocol handlers validate and encode URL parameters"
