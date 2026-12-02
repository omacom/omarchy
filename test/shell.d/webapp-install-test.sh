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

# Reinstalling a web app clears stale user icons when switching to a bundled
# icon or another extension, keeps the newly installed icon, and preserves
# shared icons still referenced by another launcher.
icons_dir="$home/.local/share/icons/hicolor/256x256/apps"
svg_icon="$tmpdir/icon.svg"
png_icon="$tmpdir/icon.png"
printf '<svg xmlns="http://www.w3.org/2000/svg"/>\n' >"$svg_icon"
printf '%s' 'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAYAAAAfFcSJAAAADUlEQVR42mP8z8BQDwAEhQGAhKmMIQAAAABJRU5ErkJggg==' | base64 -d >"$png_icon"
export XDG_DATA_DIRS="$tmpdir/system"
system_icons="$XDG_DATA_DIRS/icons/hicolor/256x256/apps"
mkdir -p "$system_icons"
cp "$png_icon" "$system_icons/basecamp.png"

install_webapp "Icon App" "https://example.com" "$svg_icon" >"$tmpdir/out" 2>"$tmpdir/err" ||
  fail "webapp install copies a local non-PNG user icon" "$(cat "$tmpdir/err")"
[[ -f "$icons_dir/icon-app.svg" ]] ||
  fail "webapp install stores the local SVG user icon"

install_webapp "Icon App" "https://example.com" "$png_icon" >"$tmpdir/out" 2>"$tmpdir/err" ||
  fail "webapp reinstall copies a replacement local PNG icon" "$(cat "$tmpdir/err")"
[[ -f "$icons_dir/icon-app.png" && ! -e "$icons_dir/icon-app.svg" ]] ||
  fail "webapp reinstall keeps the newly installed icon and removes the stale extension"

invalid_icon="$tmpdir/not-an-image.svg"
printf '<html>Download failed</html>\n' >"$invalid_icon"
install_webapp "Icon App" "https://example.com" "$invalid_icon" || fail "webapp accepts the existing local file argument"
[[ -f "$icons_dir/icon-app.png" ]] || fail "webapp preserves the previous icon when a replacement is not an image"
rm -f "$icons_dir/icon-app.svg"

install_webapp "Icon App" "https://example.com" "$svg_icon" >"$tmpdir/out" 2>"$tmpdir/err" ||
  fail "webapp reinstall restores a local non-PNG icon" "$(cat "$tmpdir/err")"
install_webapp "Icon App" "https://example.com" "basecamp" >"$tmpdir/out" 2>"$tmpdir/err" ||
  fail "webapp reinstall accepts a bundled icon" "$(cat "$tmpdir/err")"
[[ ! -e "$icons_dir/icon-app.svg" && ! -e "$icons_dir/icon-app.png" ]] ||
  fail "webapp reinstall with a bundled icon removes stale local non-PNG icons"
grep -Fxq 'Icon=basecamp' "$(desktop_for "Icon App")" ||
  fail "webapp reinstall writes the bundled icon name" "$(cat "$(desktop_for "Icon App")")"

install_webapp "Icon App" "https://example.com" "$svg_icon" || fail "webapp installs a local icon"
install_webapp "Icon App" "https://example.com" "basecam*" || fail "webapp accepts a bare icon name"
[[ -f "$icons_dir/icon-app.svg" ]] || fail "webapp preserves the local icon when the new name does not resolve"
XDG_DATA_DIRS="$home/.local/share:$XDG_DATA_DIRS" install_webapp "Icon App" "https://example.com" "icon-app" ||
  fail "webapp reinstall accepts the existing icon by name"
[[ -f "$icons_dir/icon-app.svg" ]] || fail "webapp reinstall preserves the only icon that matches its selection"
cp "$png_icon" "$system_icons/icon-app.png"
install_webapp "Icon App" "https://example.com" "icon-app" ||
  fail "webapp reinstall accepts a bundled icon with the same name"
[[ ! -e "$icons_dir/icon-app.svg" ]] || fail "webapp reinstall removes the local icon shadowing the bundled icon"

mv "$home/.local/share/applications" "$tmpdir/linked-applications"
ln -s "$tmpdir/linked-applications" "$home/.local/share/applications"
install_webapp "Foo Bar" "https://example.com" "$png_icon" >"$tmpdir/out" 2>"$tmpdir/err" ||
  fail "webapp install stores a local icon for Foo Bar" "$(cat "$tmpdir/err")"
install_webapp "Foo-Bar" "https://example.org" "basecamp" >"$tmpdir/out" 2>"$tmpdir/err" ||
  fail "webapp install installs Foo-Bar with a bundled icon" "$(cat "$tmpdir/err")"
[[ -f "$icons_dir/foo-bar.png" ]] ||
  fail "webapp install preserves an icon still referenced by another launcher"
grep -Fxq 'Icon=foo-bar' "$(desktop_for "Foo Bar")" &&
  grep -Fxq 'Icon=basecamp' "$(desktop_for "Foo-Bar")" ||
  fail "webapp install keeps each launcher's own Icon entry"

# Extensionless icon files under a dot-containing directory default to .png
# instead of taking a slash-bearing substring from the directory name.
dot_dir="$tmpdir/v1.0"
mkdir -p "$dot_dir"
cp "$png_icon" "$dot_dir/myicon"
install_webapp "Dot Dir App" "https://example.com" "$dot_dir/myicon" >"$tmpdir/out" 2>"$tmpdir/err" ||
  fail "webapp install accepts an extensionless icon in a dot-containing directory" "$(cat "$tmpdir/err")"
[[ -f "$icons_dir/dot-dir-app.png" ]] ||
  fail "webapp install defaults extensionless icons in dot directories to png"
(cd "$dot_dir" && install_webapp "Dot Dir App" "https://example.com" "./myicon") >"$tmpdir/out" 2>"$tmpdir/err" ||
  fail "webapp install accepts a relative extensionless icon path (./myicon)" "$(cat "$tmpdir/err")"
[[ -f "$icons_dir/dot-dir-app.png" ]] ||
  fail "webapp install keeps png extension for relative ./myicon"

# Nested launchers under ~/.local/share/applications also protect shared icons.
mkdir -p "$home/.local/share/applications/nested"
cat >"$home/.local/share/applications/nested/Nested Ref.desktop" <<'DESKTOP'
[Desktop Entry]
Name=Nested Ref
Exec=true
Type=Application
Icon=nested-app
DESKTOP
install_webapp "Nested App" "https://example.com" "$svg_icon" >"$tmpdir/out" 2>"$tmpdir/err" ||
  fail "webapp install stores an SVG icon for Nested App" "$(cat "$tmpdir/err")"
install_webapp "Nested App" "https://example.com" "basecamp" >"$tmpdir/out" 2>"$tmpdir/err" ||
  fail "webapp reinstall switches Nested App to a bundled icon" "$(cat "$tmpdir/err")"
[[ -f "$icons_dir/nested-app.svg" ]] ||
  fail "webapp install preserves an icon referenced by a nested launcher"
pass "webapp install removes stale user icons without breaking other launchers"

# Uninstalling a web app removes unreferenced non-PNG user icons and preserves
# shared icon stems still referenced by another launcher.
HOME="$home" PATH="$ROOT/bin:$PATH" OMARCHY_REMOVE_NOTIFY=false \
  "$ROOT/bin/omarchy-webapp-remove" "Foo-Bar" >"$tmpdir/out" 2>"$tmpdir/err" ||
  fail "webapp remove succeeds for Foo-Bar" "$(cat "$tmpdir/err")"
[[ ! -e $(desktop_for "Foo-Bar") && -f "$icons_dir/foo-bar.png" ]] ||
  fail "webapp remove preserves a shared icon stem still referenced by Foo Bar"

HOME="$home" PATH="$ROOT/bin:$PATH" OMARCHY_REMOVE_NOTIFY=false \
  "$ROOT/bin/omarchy-webapp-remove" "Foo Bar" >"$tmpdir/out" 2>"$tmpdir/err" ||
  fail "webapp remove succeeds for Foo Bar" "$(cat "$tmpdir/err")"
[[ ! -e $(desktop_for "Foo Bar") && ! -e "$icons_dir/foo-bar.png" ]] ||
  fail "webapp remove deletes the user icon once no launcher references it"

install_webapp "Remove Svg" "https://example.com" "$svg_icon" >"$tmpdir/out" 2>"$tmpdir/err" ||
  fail "webapp install stores a local SVG icon before removal" "$(cat "$tmpdir/err")"
[[ -f "$icons_dir/remove-svg.svg" ]] ||
  fail "webapp install writes remove-svg.svg"
printf 'design notes\n' >"$icons_dir/remove-svg.txt"
printf 'failed download\n' >"$icons_dir/remove-svg.png"
HOME="$home" PATH="$ROOT/bin:$PATH" OMARCHY_REMOVE_NOTIFY=false \
  "$ROOT/bin/omarchy-webapp-remove" "Remove Svg" >"$tmpdir/out" 2>"$tmpdir/err" ||
  fail "webapp remove succeeds for Remove Svg" "$(cat "$tmpdir/err")"
[[ ! -e $(desktop_for "Remove Svg") && ! -e "$icons_dir/remove-svg.svg" ]] ||
  fail "webapp remove deletes unreferenced non-PNG user icons"
[[ -f "$icons_dir/remove-svg.txt" ]] || fail "webapp remove preserves same-named non-image files"
[[ ! -e "$icons_dir/remove-svg.png" ]] || fail "webapp remove cleans up a corrupt download at the expected PNG path"

mkdir -p "$XDG_DATA_DIRS/applications"
cat >"$XDG_DATA_DIRS/applications/system-app.desktop" <<'DESKTOP'
[Desktop Entry]
Name=System App
Exec=true
Type=Application
Icon=system-app
DESKTOP
install_webapp "System App" "https://example.com" "$svg_icon" || fail "webapp installs a local system-app icon"
HOME="$home" PATH="$ROOT/bin:$PATH" OMARCHY_REMOVE_NOTIFY=false \
  "$ROOT/bin/omarchy-webapp-remove" "System App" || fail "webapp removes the user launcher"
[[ ! -e $(desktop_for "System App") && -f "$icons_dir/system-app.svg" ]] ||
  fail "webapp remove preserves icons still referenced by a system launcher"
cp "$png_icon" "$system_icons/system-app.png"
install_webapp "System App" "https://example.com" "$svg_icon" || fail "webapp reinstalls the user launcher"
HOME="$home" PATH="$ROOT/bin:$PATH" OMARCHY_REMOVE_NOTIFY=false \
  "$ROOT/bin/omarchy-webapp-remove" "System App" || fail "webapp removes the user launcher with a bundled fallback"
[[ ! -e "$icons_dir/system-app.svg" ]] || fail "webapp removes a local icon when the system launcher has a bundled fallback"

bulk_home="$tmpdir/bulk-home"
bulk_apps="$bulk_home/.local/share/applications"
bulk_icons="$bulk_home/.local/share/icons/hicolor/256x256/apps"
mkdir -p "$bulk_apps"
HOME="$bulk_home" PATH="$ROOT/bin:$PATH" \
  "$ROOT/bin/omarchy-webapp-install" "Bulk Svg" "https://example.com" "$svg_icon" >"$tmpdir/out" 2>"$tmpdir/err" ||
  fail "webapp install stores Bulk Svg icon" "$(cat "$tmpdir/err")"
HOME="$bulk_home" PATH="$ROOT/bin:$PATH" \
  "$ROOT/bin/omarchy-webapp-install" "Shared Web" "https://example.org" "$svg_icon" >"$tmpdir/out" 2>"$tmpdir/err" ||
  fail "webapp install stores Shared Web icon" "$(cat "$tmpdir/err")"
cat >"$bulk_apps/Other Launcher.desktop" <<'DESKTOP'
[Desktop Entry]
Name=Other Launcher
Exec=true
Type=Application
Icon=shared-web
DESKTOP
alternate_apps="$tmpdir/alternate-applications"
mkdir -p "$alternate_apps"
mv "$bulk_apps/Bulk Svg.desktop" "$bulk_apps/Shared Web.desktop" "$alternate_apps/"
HOME="$bulk_home" PATH="$ROOT/bin:$PATH" \
  "$ROOT/bin/omarchy-webapp-remove-all" "$alternate_apps" >"$tmpdir/out" 2>"$tmpdir/err" ||
  fail "webapp remove-all succeeds" "$(cat "$tmpdir/err")"
[[ ! -e "$alternate_apps/Bulk Svg.desktop" && ! -e "$bulk_icons/bulk-svg.svg" ]] ||
  fail "webapp remove-all deletes unreferenced non-PNG user icons"
[[ ! -e "$alternate_apps/Shared Web.desktop" && -f "$bulk_icons/shared-web.svg" ]] ||
  fail "webapp remove-all preserves icons referenced by a launcher in the usual applications directory"
pass "webapp remove and remove-all clean up unreferenced user icons safely"

# Dotted icon stems (e.g. foo.bar.svg) must not be deleted when sweeping foo
# during reinstall or removal, whether referenced by another launcher or not.
old_icons_dir="$home/.local/share/applications/icons"
mkdir -p "$icons_dir" "$old_icons_dir"
cp "$svg_icon" "$icons_dir/foo.bar.svg"
cp "$svg_icon" "$icons_dir/foo.baz.svg"
cp "$png_icon" "$old_icons_dir/foo.bar.png"
cat >"$home/.local/share/applications/Dotted Ref.desktop" <<'DESKTOP'
[Desktop Entry]
Name=Dotted Ref
Exec=true
Type=Application
Icon=foo.bar
DESKTOP

install_webapp "foo" "https://example.com" "$svg_icon" >"$tmpdir/out" 2>"$tmpdir/err" ||
  fail "webapp install stores a local SVG icon for foo" "$(cat "$tmpdir/err")"
[[ -f "$icons_dir/foo.svg" ]] ||
  fail "webapp install writes foo.svg"

install_webapp "foo" "https://example.com" "basecamp" >"$tmpdir/out" 2>"$tmpdir/err" ||
  fail "webapp reinstall switches foo to a bundled icon" "$(cat "$tmpdir/err")"
[[ ! -e "$icons_dir/foo.svg" && -f "$icons_dir/foo.bar.svg" && -f "$icons_dir/foo.baz.svg" ]] ||
  fail "webapp reinstall removes only foo's icon and preserves dotted-stem icons"

install_webapp "foo" "https://example.com" "$svg_icon" >"$tmpdir/out" 2>"$tmpdir/err" ||
  fail "webapp reinstall restores foo.svg before removal" "$(cat "$tmpdir/err")"
HOME="$home" PATH="$ROOT/bin:$PATH" OMARCHY_REMOVE_NOTIFY=false \
  "$ROOT/bin/omarchy-webapp-remove" "foo" >"$tmpdir/out" 2>"$tmpdir/err" ||
  fail "webapp remove succeeds for foo" "$(cat "$tmpdir/err")"
[[ ! -e $(desktop_for "foo") && ! -e "$icons_dir/foo.svg" ]] ||
  fail "webapp remove deletes foo's launcher and foo.svg"
[[ -f "$icons_dir/foo.bar.svg" && -f "$icons_dir/foo.baz.svg" && -f "$old_icons_dir/foo.bar.png" ]] ||
  fail "webapp remove preserves dotted-stem icons in current and legacy icon dirs"
pass "webapp reinstall and remove preserve dotted-stem user icons"
