#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

tmpdir=$(mktemp -d)
trap 'rm -rf "$tmpdir"' EXIT

home="$tmpdir/home"
mkdir -p "$home/.local/share/applications"

install_webapp() {
  HOME="$home" PATH="$ROOT/bin:$PATH" "$ROOT/bin/omarchy-webapp-install" "$@"
}

desktop_for() {
  printf '%s' "$home/.local/share/applications/$1.desktop"
}

if install_webapp "Example" "https://example.com" "webapp" >"$tmpdir/out" 2>"$tmpdir/err"; then
  :
else
  fail "webapp install accepts an https URL" "$(cat "$tmpdir/err")"
fi

desktop=$(desktop_for Example)
[[ -f $desktop ]] || fail "webapp install writes a desktop file"
grep -Fxq 'Name=Example' "$desktop" || fail "webapp install writes the app name"
grep -Fxq 'Exec=omarchy-launch-webapp "https://example.com"' "$desktop" ||
  fail "webapp install launches the https URL" "$(cat "$desktop")"
pass "webapp install writes an https desktop entry"

grep -Fxq 'StartupWMClass=chrome-example.com__-Default' "$desktop" ||
  fail "webapp install names the window Chromium opens" "$(cat "$desktop")"
pass "webapp install names the window Chromium opens, so titlebars can show the app's name"

for case in \
  "https://web.whatsapp.com/|chrome-web.whatsapp.com__-Default" \
  "https://maps.google.com|chrome-maps.google.com__-Default" \
  "https://discord.com/channels/@me|chrome-discord.com__channels_@me-Default" \
  "https://Example.com:8443/a/b?x=1#y|chrome-example.com__a_b-Default"; do
  [[ $("$ROOT/bin/omarchy-webapp-window-class" "${case%%|*}") == "${case#*|}" ]] ||
    fail "the window class of ${case%%|*} is ${case#*|}" "$("$ROOT/bin/omarchy-webapp-window-class" "${case%%|*}")"
done
pass "web app window classes follow Chromium's host and path naming"

if install_webapp "Plain" "example.org/app" "webapp" >"$tmpdir/out" 2>"$tmpdir/err"; then
  :
else
  fail "webapp install prefixes a schemeless URL with https" "$(cat "$tmpdir/err")"
fi
grep -Fxq 'Exec=omarchy-launch-webapp "https://example.org/app"' "$(desktop_for Plain)" ||
  fail "webapp install stores the prefixed https URL" "$(cat "$(desktop_for Plain)")"
pass "webapp install prefixes a schemeless URL with https"

if install_webapp "Local" "https://localhost:47990" "webapp" "omarchy-launch-webapp https://localhost:47990 --ignore-certificate-errors" >"$tmpdir/out" 2>"$tmpdir/err"; then
  :
else
  fail "webapp install keeps a custom https exec" "$(cat "$tmpdir/err")"
fi
grep -Fxq 'Exec=omarchy-launch-webapp https://localhost:47990 --ignore-certificate-errors' "$(desktop_for Local)" ||
  fail "webapp install writes the custom exec" "$(cat "$(desktop_for Local)")"
grep -Fxq 'StartupWMClass=chrome-localhost__-Default' "$(desktop_for Local)" ||
  fail "a custom exec still names its window after the URL it opens" "$(cat "$(desktop_for Local)")"
pass "webapp install keeps a custom https exec"

for url in "javascript:alert(1)" "file:///etc/passwd" "data:text/html,hi" "ftp://example.com" "ext://x"; do
  if install_webapp "Bad" "$url" "webapp" >"$tmpdir/out" 2>"$tmpdir/err"; then
    fail "webapp install refuses '$url'"
  fi
  grep -Fq 'must be http or https' "$tmpdir/err" ||
    fail "webapp install names the scheme refusal for '$url'" "$(cat "$tmpdir/err")"
  [[ ! -e $(desktop_for Bad) ]] || fail "webapp install does not write a desktop file for '$url'"
done
pass "webapp install refuses non-http(s) URLs"

# Raw whitespace is not valid URL data, and before Exec argument quoting it
# split browser flags or additional URLs into separate arguments.
for url in \
  " javascript:alert(1)" \
  " file:///etc/passwd" \
  "https://example.com data:text/html,hi" \
  "https://example.com/ --user-agent=INJECTION_PROOF_MARKER_12345"; do
  if install_webapp "Sneak" "$url" "webapp" >"$tmpdir/out" 2>"$tmpdir/err"; then
    fail "webapp install refuses whitespace in '$url'" "$(cat "$(desktop_for Sneak)")"
  fi
  grep -Fq 'must not contain whitespace' "$tmpdir/err" ||
    fail "webapp install names the whitespace refusal for '$url'" "$(cat "$tmpdir/err")"
  [[ ! -e $(desktop_for Sneak) ]] || fail "webapp install writes no desktop file for '$url'"
done
pass "webapp install refuses a URL carrying whitespace"

# Schemes are case-insensitive, and HTTPS://example.com installed before the
# scheme test existed.
if install_webapp "Upper" "HTTPS://example.com" "webapp" >"$tmpdir/out" 2>"$tmpdir/err"; then
  :
else
  fail "webapp install accepts an uppercase scheme" "$(cat "$tmpdir/err")"
fi
grep -Fxq 'Exec=omarchy-launch-webapp "HTTPS://example.com"' "$(desktop_for Upper)" ||
  fail "webapp install keeps the uppercase scheme" "$(cat "$(desktop_for Upper)")"
pass "webapp install accepts an uppercase http scheme"

# The interactive prompt fetches the site's icon, so a refused URL must be
# refused before anything dereferences it.
stubs="$tmpdir/stubs"
mkdir -p "$stubs"

cat >"$stubs/gum" <<'GUM'
#!/bin/bash
count=$(cat "$GUM_COUNT" 2>/dev/null || echo 0)
count=$((count + 1))
printf '%s\n' "$count" >"$GUM_COUNT"
sed -n "${count}p" "$GUM_ANSWERS"
GUM

cat >"$stubs/curl" <<'CURL'
#!/bin/bash
printf '%s\n' "$*" >>"$CURL_LOG"
exit 1
CURL

chmod +x "$stubs/gum" "$stubs/curl"

printf 'Evil\nfile:///etc/passwd\n' >"$tmpdir/answers"
: >"$tmpdir/gum-count"
: >"$tmpdir/curl-log"

if GUM_ANSWERS="$tmpdir/answers" GUM_COUNT="$tmpdir/gum-count" CURL_LOG="$tmpdir/curl-log" \
  PATH="$stubs:$PATH" HOME="$home" "$ROOT/bin/omarchy-webapp-install" \
  >"$tmpdir/out" 2>"$tmpdir/err"; then
  fail "interactive webapp install refuses a file: URL" "$(cat "$tmpdir/out")"
fi
grep -Fq 'must be http or https' "$tmpdir/err" ||
  fail "interactive webapp install names the scheme refusal" "$(cat "$tmpdir/err")"
[[ ! -s $tmpdir/curl-log ]] ||
  fail "interactive webapp install refuses before fetching the URL" "$(cat "$tmpdir/curl-log")"
[[ ! -e $(desktop_for Evil) ]] || fail "interactive webapp install writes no desktop file"
pass "interactive webapp install refuses a bad URL before fetching it"

# -h and --help print usage and exit cleanly across the webapp and TUI install
# and remove commands without invoking interactive wizards, removing files, or
# sending notifications.
help_home="$tmpdir/help-home"
help_stubs="$tmpdir/help-stubs"
mkdir -p "$help_home/.local/share/applications" "$help_stubs"

for stub in gum omarchy-menu-select omarchy-notification-send update-desktop-database; do
  cat >"$help_stubs/$stub" <<'STUB'
#!/bin/bash
printf '%s %s\n' "${0##*/}" "$*" >>"$SIDE_EFFECT_LOG"
exit 1
STUB
  chmod +x "$help_stubs/$stub"
done

check_install_help() {
  local cmd="$1"
  local label="$2"
  shift 2
  : >"$tmpdir/help-side-effect-log"
  if SIDE_EFFECT_LOG="$tmpdir/help-side-effect-log" PATH="$help_stubs:$ROOT/bin:$PATH" HOME="$help_home" \
    "$ROOT/bin/$cmd" "$@" >"$tmpdir/out" 2>"$tmpdir/err"; then
    :
  else
    fail "$cmd $label exits 0" "$(cat "$tmpdir/err")"
  fi
  grep -Fq "Usage: $cmd" "$tmpdir/out" ||
    fail "$cmd $label prints usage on stdout" "$(cat "$tmpdir/out")"
  [[ ! -s $tmpdir/help-side-effect-log ]] ||
    fail "$cmd $label triggers no interactive or system side effects" "$(cat "$tmpdir/help-side-effect-log")"
  if compgen -G "$help_home/.local/share/applications/*.desktop" >/dev/null; then
    fail "$cmd $label does not create a desktop launcher" \
      "$(ls -A "$help_home/.local/share/applications")"
  fi
}

check_install_help omarchy-webapp-install "with -h" -h
check_install_help omarchy-webapp-install "with --help" --help
check_install_help omarchy-webapp-install "with -h and extra arguments" -h "https://example.com" "webapp"
check_install_help omarchy-webapp-install "with --help and extra arguments" --help "https://example.com" "webapp"

check_install_help omarchy-tui-install "with -h" -h
check_install_help omarchy-tui-install "with --help" --help
check_install_help omarchy-tui-install "with -h and extra arguments" -h "btop" "tile" "icon"
check_install_help omarchy-tui-install "with --help and extra arguments" --help "btop" "tile" "icon"
pass "webapp and tui install commands print usage for -h and --help without running gum or creating a launcher"

remove_help_home="$tmpdir/remove-help-home"
remove_apps="$remove_help_home/.local/share/applications"
remove_icons="$remove_help_home/.local/share/icons/hicolor/256x256/apps"
remove_old_icons="$remove_apps/icons"
mkdir -p "$remove_apps" "$remove_icons" "$remove_old_icons"

cat >"$remove_apps/ExampleWeb.desktop" <<'DESKTOP'
[Desktop Entry]
Name=ExampleWeb
Exec=omarchy-launch-webapp "https://example.com"
Type=Application
DESKTOP

cat >"$remove_apps/ExampleTui.desktop" <<'DESKTOP'
[Desktop Entry]
Name=ExampleTui
Exec=xdg-terminal-exec --app-id=TUI.tile -e btop
Type=Application
DESKTOP

cp "$remove_apps/ExampleWeb.desktop" "$remove_apps/--help.desktop"
cp "$remove_apps/ExampleTui.desktop" "$remove_apps/-h.desktop"
touch \
  "$remove_icons/help.png" \
  "$remove_icons/--help.png" \
  "$remove_icons/-h.png" \
  "$remove_icons/exampleweb.png" \
  "$remove_icons/exampletui.png" \
  "$remove_old_icons/--help.png" \
  "$remove_old_icons/-h.png"

remove_seeded_files=(
  "$remove_apps/ExampleWeb.desktop"
  "$remove_apps/ExampleTui.desktop"
  "$remove_apps/--help.desktop"
  "$remove_apps/-h.desktop"
  "$remove_icons/help.png"
  "$remove_icons/--help.png"
  "$remove_icons/-h.png"
  "$remove_icons/exampleweb.png"
  "$remove_icons/exampletui.png"
  "$remove_old_icons/--help.png"
  "$remove_old_icons/-h.png"
)

check_remove_help() {
  local cmd="$1"
  local label="$2"
  shift 2
  local seeded
  : >"$tmpdir/help-side-effect-log"
  if SIDE_EFFECT_LOG="$tmpdir/help-side-effect-log" PATH="$help_stubs:$ROOT/bin:$PATH" HOME="$remove_help_home" \
    "$ROOT/bin/$cmd" "$@" >"$tmpdir/out" 2>"$tmpdir/err"; then
    :
  else
    fail "$cmd $label exits 0" "$(cat "$tmpdir/err")"
  fi
  grep -Fq "Usage: $cmd" "$tmpdir/out" ||
    fail "$cmd $label prints usage on stdout" "$(cat "$tmpdir/out")"
  [[ ! -s $tmpdir/help-side-effect-log ]] ||
    fail "$cmd $label triggers no menu, notification, or database side effects" "$(cat "$tmpdir/help-side-effect-log")"
  for seeded in "${remove_seeded_files[@]}"; do
    [[ -f $seeded ]] ||
      fail "$cmd $label preserves existing files" "missing: $seeded"
  done
}

check_remove_help omarchy-webapp-remove "with -h" -h
check_remove_help omarchy-webapp-remove "with --help" --help
check_remove_help omarchy-webapp-remove "with -h and extra arguments" -h "ExampleWeb"
check_remove_help omarchy-webapp-remove "with --help and extra arguments" --help "ExampleWeb"

check_remove_help omarchy-tui-remove "with -h" -h
check_remove_help omarchy-tui-remove "with --help" --help
check_remove_help omarchy-tui-remove "with -h and extra arguments" -h "ExampleTui"
check_remove_help omarchy-tui-remove "with --help and extra arguments" --help "ExampleTui"

check_remove_help omarchy-webapp-remove-all "with -h" -h
check_remove_help omarchy-webapp-remove-all "with --help" --help
check_remove_help omarchy-webapp-remove-all "with -h and directory argument" -h "$remove_apps"
check_remove_help omarchy-webapp-remove-all "with --help and directory argument" --help "$remove_apps"

check_remove_help omarchy-tui-remove-all "with -h" -h
check_remove_help omarchy-tui-remove-all "with --help" --help
check_remove_help omarchy-tui-remove-all "with -h and directory argument" -h "$remove_apps"
check_remove_help omarchy-tui-remove-all "with --help and directory argument" --help "$remove_apps"
pass "webapp and tui remove commands print usage for -h and --help without removing files or notifying"
