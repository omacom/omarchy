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

# A reinstall keeps only the icon it installs, and removal takes every
# extension, so an earlier .svg never shadows a later icon.
icons_dir="$home/.local/share/icons/hicolor/256x256/apps"
printf '<svg xmlns="http://www.w3.org/2000/svg"/>\n' >"$tmpdir/icon.svg"
printf 'png\n' >"$tmpdir/icon.png"
install_webapp "Icon App" "https://example.com" "$tmpdir/icon.svg" >/dev/null 2>&1 ||
  fail "webapp install copies a local SVG icon"
install_webapp "Icon App" "https://example.com" "$tmpdir/icon.png" >/dev/null 2>&1 ||
  fail "webapp reinstall copies a local PNG icon"
[[ -f $icons_dir/icon-app.png && ! -e $icons_dir/icon-app.svg ]] ||
  fail "webapp reinstall keeps the new icon and drops the stale one" "$(ls "$icons_dir")"
install_webapp "Icon App" "https://example.com" "basecamp" >/dev/null 2>&1 ||
  fail "webapp reinstall accepts a bundled icon"
! compgen -G "$icons_dir/icon-app.*" >/dev/null ||
  fail "webapp reinstall with a bundled icon drops the user icon" "$(ls "$icons_dir")"
install_webapp "Icon App" "https://example.com" "$tmpdir/icon.svg" >/dev/null 2>&1 ||
  fail "webapp reinstall copies a local SVG icon again"
HOME="$home" PATH="$ROOT/bin:$PATH" OMARCHY_REMOVE_NOTIFY=false "$ROOT/bin/omarchy-webapp-remove" "Icon App" >/dev/null 2>&1 ||
  fail "webapp remove succeeds"
! compgen -G "$icons_dir/icon-app.*" >/dev/null ||
  fail "webapp remove deletes the icon whatever its extension" "$(ls "$icons_dir")"
pass "webapp reinstall and remove leave no stale user icon"

# A reinstall that picks the app's own icon by name keeps that icon, and only
# one extension after the name counts as the app's, so icon-app.bar.png stays.
install_webapp "Icon App" "https://example.com" "$tmpdir/icon.svg" >/dev/null 2>&1 ||
  fail "webapp install copies a local SVG icon for the name test"
printf 'png\n' >"$icons_dir/icon-app.bar.png"
install_webapp "Icon App" "https://example.com" "icon-app" >/dev/null 2>&1 ||
  fail "webapp reinstall accepts the existing icon by name"
[[ -f $icons_dir/icon-app.svg ]] ||
  fail "webapp reinstall by icon name keeps the existing user icon" "$(ls "$icons_dir")"
install_webapp "Icon App" "https://example.com" "$tmpdir/icon.png" >/dev/null 2>&1 ||
  fail "webapp reinstall copies a local PNG icon over the SVG"
[[ -f $icons_dir/icon-app.png && ! -e $icons_dir/icon-app.svg && -f $icons_dir/icon-app.bar.png ]] ||
  fail "webapp reinstall drops only single-extension icons of the app" "$(ls "$icons_dir")"
HOME="$home" PATH="$ROOT/bin:$PATH" OMARCHY_REMOVE_NOTIFY=false "$ROOT/bin/omarchy-webapp-remove" "Icon App" >/dev/null 2>&1 ||
  fail "webapp remove succeeds for the name test"
[[ ! -e $icons_dir/icon-app.png && -f $icons_dir/icon-app.bar.png ]] ||
  fail "webapp remove leaves a dotted icon name alone" "$(ls "$icons_dir")"
pass "webapp reinstall by icon name keeps it, and dotted icon names are never cleaned up"
