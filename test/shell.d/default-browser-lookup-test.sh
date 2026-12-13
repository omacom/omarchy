#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

mock_bin="$test_tmp/bin"
mkdir -p "$mock_bin" "$test_tmp/config" "$test_tmp/data/applications" "$test_tmp/system/applications"

export HOME="$test_tmp/home"
export XDG_CONFIG_HOME="$test_tmp/config"
export XDG_CONFIG_DIRS="$test_tmp/etc"
export XDG_DATA_HOME="$test_tmp/data"
export XDG_DATA_DIRS="$test_tmp/system"
export XDG_CURRENT_DESKTOP=Hyprland
export BROWSER=omarchy-launch-browser
export OMARCHY_TEST_XDG_SETTINGS_LOG="$test_tmp/xdg-settings"

cat >"$mock_bin/xdg-settings" <<'SH'
#!/bin/bash
printf '%s\n' "${BROWSER:-unset}" >"$OMARCHY_TEST_XDG_SETTINGS_LOG"
echo fallback.desktop
SH
export PATH="$mock_bin:$ROOT/bin:$PATH"

for browser in chromium firefox brave; do
  printf '#!/bin/bash\n' >"$mock_bin/$browser"
done
chmod +x "$mock_bin"/*

echo "Exec=chromium %U" >"$XDG_DATA_HOME/applications/chromium.desktop"
echo "Exec=firefox %u" >"$XDG_DATA_HOME/applications/firefox.desktop"
echo "Exec=brave %U" >"$XDG_DATA_DIRS/applications/brave-browser.desktop"
# An entry of Omarchy's own left behind by a browser since removed, shadowing
# a system copy that the launchers would never read.
echo "Exec=removed-browser %U" >"$XDG_DATA_HOME/applications/removed.desktop"
echo "Exec=brave %U" >"$XDG_DATA_DIRS/applications/removed.desktop"

cat >"$XDG_CONFIG_HOME/mimeapps.list" <<'EOF'
[Added Associations]
x-scheme-handler/http=firefox.desktop;

[Default Applications]   
text/html=firefox.desktop
x-scheme-handler/http=missing.desktop;removed.desktop;chromium.desktop;
EOF

[[ $(omarchy-cmd-default-browser) == "chromium.desktop" ]] ||
  fail "default browser is the first installed http handler in mimeapps.list"
[[ ! -e $OMARCHY_TEST_XDG_SETTINGS_LOG ]] ||
  fail "default browser skips xdg-settings when mimeapps.list names one"

cat >"$XDG_CONFIG_HOME/hyprland-mimeapps.list" <<'EOF'
[Default Applications]
x-scheme-handler/http=brave-browser.desktop
EOF

[[ $(omarchy-cmd-default-browser) == "brave-browser.desktop" ]] ||
  fail "default browser prefers the desktop-specific mimeapps.list"

rm "$XDG_CONFIG_HOME/hyprland-mimeapps.list" "$XDG_CONFIG_HOME/mimeapps.list"
cat >"$XDG_DATA_DIRS/applications/mimeapps.list" <<'EOF'
[Default Applications]
x-scheme-handler/http=brave-browser.desktop
EOF

[[ $(omarchy-cmd-default-browser) == "brave-browser.desktop" ]] ||
  fail "default browser reads mimeapps.list from XDG_DATA_DIRS/applications"
[[ ! -e $OMARCHY_TEST_XDG_SETTINGS_LOG ]] ||
  fail "default browser skips xdg-settings when data-dir mimeapps.list names one"

rm "$XDG_DATA_DIRS/applications/mimeapps.list"
printf '[Default Applications]\nx-scheme-handler/http=missing.desktop\n' >"$XDG_CONFIG_HOME/mimeapps.list"
echo "Exec=brave %U" >"$XDG_DATA_DIRS/applications/fallback.desktop"

[[ $(omarchy-cmd-default-browser) == "fallback.desktop" ]] ||
  fail "default browser falls back to xdg-settings when no listed handler is installed"
[[ $(<"$OMARCHY_TEST_XDG_SETTINGS_LOG") == "unset" ]] ||
  fail "default browser unsets BROWSER before asking xdg-settings"

pass "default browser reads mimeapps.list and falls back to xdg-settings"

# With the listed handler gone, xdg-settings and xdg-mime settle on the
# routing entry, which only hands links back to omarchy-launch-browser. The
# installed handlers they stopped reporting are still in the mimeinfo caches.
cat >"$mock_bin/xdg-settings" <<'SH'
#!/bin/bash
echo omarchy-browser.desktop
SH
cat >"$mock_bin/xdg-mime" <<'SH'
#!/bin/bash
echo omarchy-browser.desktop
SH
chmod +x "$mock_bin/xdg-settings" "$mock_bin/xdg-mime"
printf '[MIME Cache]\nx-scheme-handler/https=omarchy-browser.desktop;\n' >"$XDG_DATA_HOME/applications/mimeinfo.cache"
printf '[MIME Cache]\nx-scheme-handler/https=removed.desktop;brave-browser.desktop;\n' >"$XDG_DATA_DIRS/applications/mimeinfo.cache"

[[ $(omarchy-cmd-default-browser) == "brave-browser.desktop" ]] ||
  fail "default browser falls back to an installed https handler in mimeinfo.cache" "$(omarchy-cmd-default-browser)"

pass "default browser falls back to an installed browser when the listed one is gone"

# An answer with no installed browser behind it is as useless as an empty one,
# and xdg-mime may still have a working one.
cat >"$mock_bin/xdg-settings" <<'SH'
#!/bin/bash
echo removed.desktop
SH
cat >"$mock_bin/xdg-mime" <<'SH'
#!/bin/bash
echo firefox.desktop
SH
chmod +x "$mock_bin/xdg-settings" "$mock_bin/xdg-mime"

[[ $(omarchy-cmd-default-browser) == "firefox.desktop" ]] ||
  fail "default browser skips an xdg-settings answer that is not installed" "$(omarchy-cmd-default-browser)"

pass "default browser checks that fallback answers are installed"

# Quoted Exec paths should resolve correctly
echo "Exec=\"$mock_bin/quoted-browser\" %U" >"$XDG_DATA_HOME/applications/quoted.desktop"
printf '#!/bin/bash\n' >"$mock_bin/quoted-browser"
chmod +x "$mock_bin/quoted-browser"
cat >"$mock_bin/xdg-settings" <<'SH'
#!/bin/bash
echo quoted.desktop
SH
[[ $(omarchy-cmd-default-browser) == "quoted.desktop" ]] ||
  fail "default browser resolves quoted Exec path" "$(omarchy-cmd-default-browser)"
pass "default browser resolves quoted Exec paths in desktop entries"

cat >"$mock_bin/omarchy-cmd-browser-handoff" <<SH
#!/bin/bash
printf '%s\n' "\$@" >"$test_tmp/browser-launch-exec"
exit 0
SH
chmod +x "$mock_bin/omarchy-cmd-browser-handoff"

omarchy-launch-browser "https://example.com"
mapfile -t quoted_lines <"$test_tmp/browser-launch-exec"
[[ ${quoted_lines[0]} == "$mock_bin/quoted-browser" ]] ||
  fail "omarchy-launch-browser parses quoted Exec path without quotes" "${quoted_lines[*]}"
pass "omarchy-launch-browser launches quoted Exec path without quotes"

# Wrapper-style custom browser preserves required Exec arguments
cat >"$XDG_DATA_HOME/applications/wrapper.desktop" <<SH
[Desktop Entry]
Type=Application
Name=Wrapper Browser
Exec=$mock_bin/flatpak run org.mozilla.firefox %u
Categories=Network;WebBrowser;
MimeType=x-scheme-handler/http;x-scheme-handler/https;
SH
printf '#!/bin/bash\n' >"$mock_bin/flatpak"
chmod +x "$mock_bin/flatpak"
cat >"$mock_bin/xdg-settings" <<'SH'
#!/bin/bash
echo wrapper.desktop
SH

omarchy-launch-browser "https://example.com"
mapfile -t launch_lines <"$test_tmp/browser-launch-exec"
[[ ${launch_lines[0]} == "$mock_bin/flatpak" && ${launch_lines[1]} == "run" && ${launch_lines[2]} == "org.mozilla.firefox" && ${launch_lines[3]} == "https://example.com" ]] ||
  fail "omarchy-launch-browser preserves required Exec wrapper arguments" "${launch_lines[*]}"
pass "omarchy-launch-browser preserves wrapper arguments from Exec"

# Private launch from path with spaces uses correct private flag
mkdir -p "$mock_bin/My Browser"
cat >"$mock_bin/My Browser/firefox" <<'SH'
#!/bin/bash
if [[ $1 == "--help" ]]; then
  echo "MOZ_LOG=1"
  exit 0
fi
exit 0
SH
chmod +x "$mock_bin/My Browser/firefox"
cat >"$XDG_DATA_HOME/applications/spaced.desktop" <<SH
[Desktop Entry]
Type=Application
Name=Spaced Browser
Exec="$mock_bin/My Browser/firefox" %u
Categories=Network;WebBrowser;
MimeType=x-scheme-handler/http;x-scheme-handler/https;
SH
cat >"$mock_bin/xdg-settings" <<'SH'
#!/bin/bash
echo spaced.desktop
SH

omarchy-launch-browser --private "https://example.com"
mapfile -t private_lines <"$test_tmp/browser-launch-exec"
[[ ${private_lines[0]} == "$mock_bin/My Browser/firefox" && ${private_lines[1]} == "--private-window" ]] ||
  fail "omarchy-launch-browser handles private launch from path with spaces" "${private_lines[*]}"
pass "omarchy-launch-browser handles private launches for paths containing spaces"

# Web-app launch handles quoted executable paths
cat >"$XDG_DATA_HOME/applications/vivaldi-stable.desktop" <<SH
[Desktop Entry]
Type=Application
Name=Vivaldi
Exec="$mock_bin/vivaldi" %U
Categories=Network;WebBrowser;
MimeType=x-scheme-handler/http;x-scheme-handler/https;
SH
printf '#!/bin/bash\n' >"$mock_bin/vivaldi"
chmod +x "$mock_bin/vivaldi"
cat >"$mock_bin/xdg-settings" <<'SH'
#!/bin/bash
echo vivaldi-stable.desktop
SH

omarchy-launch-webapp "https://app.example.com" "Example App"
mapfile -t webapp_lines <"$test_tmp/browser-launch-exec"
[[ ${webapp_lines[0]} == "$mock_bin/vivaldi" && ${webapp_lines[1]} == "--app=https://app.example.com" ]] ||
  fail "omarchy-launch-webapp launches quoted browser without quotes" "${webapp_lines[*]}"
pass "omarchy-launch-webapp launches web apps with quoted browser executables"

# Custom browser listing and setting
cat >"$XDG_DATA_HOME/applications/custom-nav.desktop" <<'EOF'
[Desktop Entry]
Type=Application
Name=Custom Navigator
Exec=custom-nav %U
Categories=Network;WebBrowser;
MimeType=x-scheme-handler/http;x-scheme-handler/https;
EOF
printf '#!/bin/bash\n' >"$mock_bin/custom-nav"
chmod +x "$mock_bin/custom-nav"

list_output=$(omarchy-default-browser list)
[[ $list_output == *"Custom Navigator"* && $list_output == *"custom-nav.desktop"* ]] ||
  fail "omarchy-default-browser list includes installed custom browsers" "$list_output"
[[ $list_output != *"firefox.desktop"* && $list_output != *"chromium.desktop"* ]] ||
  fail "omarchy-default-browser list excludes built-in browsers" "$list_output"
pass "omarchy-default-browser list discovers custom browsers and excludes built-in ones"

cat >"$mock_bin/xdg-settings" <<'SH'
#!/bin/bash
if [[ $1 == "set" && $2 == "default-web-browser" ]]; then
  echo "$3" >"$OMARCHY_TEST_XDG_SETTINGS_LOG"
  exit 0
fi
SH
cat >"$mock_bin/omarchy-notification-send" <<'SH'
#!/bin/bash
exit 0
SH
chmod +x "$mock_bin/omarchy-notification-send"

omarchy-default-browser custom-nav.desktop || fail "omarchy-default-browser sets custom browser by desktop id"
[[ $(<"$OMARCHY_TEST_XDG_SETTINGS_LOG") == "custom-nav.desktop" ]] ||
  fail "omarchy-default-browser passes desktop id to xdg-settings"

omarchy-default-browser "Custom Navigator" || fail "omarchy-default-browser sets custom browser by Name"
[[ $(<"$OMARCHY_TEST_XDG_SETTINGS_LOG") == "custom-nav.desktop" ]] ||
  fail "omarchy-default-browser resolves custom browser by Name"
pass "omarchy-default-browser sets custom browsers by id and by name"

cat >"$XDG_DATA_HOME/applications/not-a-browser.desktop" <<'EOF'
[Desktop Entry]
Type=Application
Name=Not A Browser
Exec=not-a-browser %U
Categories=Utility;
EOF
printf '#!/bin/bash\n' >"$mock_bin/not-a-browser"
chmod +x "$mock_bin/not-a-browser"

if omarchy-default-browser not-a-browser.desktop >/dev/null 2>&1; then
  fail "omarchy-default-browser rejects non-browser desktop entries"
fi
pass "omarchy-default-browser rejects non-browser desktop entries"

# User override desktop entry takes precedence over system copy
cat >"$XDG_DATA_DIRS/applications/shadowed.desktop" <<'EOF'
[Desktop Entry]
Type=Application
Name=System Shadowed Browser
Exec=system-shadowed %U
Categories=Network;WebBrowser;
EOF
cat >"$XDG_DATA_HOME/applications/shadowed.desktop" <<'EOF'
[Desktop Entry]
Type=Application
Name=User Effective Browser
Exec=user-effective %U
Categories=Network;WebBrowser;
EOF
printf '#!/bin/bash\n' >"$mock_bin/system-shadowed"
printf '#!/bin/bash\n' >"$mock_bin/user-effective"
chmod +x "$mock_bin/system-shadowed" "$mock_bin/user-effective"

if omarchy-default-browser "System Shadowed Browser" >/dev/null 2>&1; then
  fail "omarchy-default-browser must not resolve by shadowed system entry name"
fi
omarchy-default-browser "User Effective Browser" || fail "omarchy-default-browser resolves by effective user entry name"
[[ $(<"$OMARCHY_TEST_XDG_SETTINGS_LOG") == "shadowed.desktop" ]] ||
  fail "omarchy-default-browser sets effective shadowed desktop id"
pass "omarchy-default-browser prioritizes effective user entries over system entries"

# Browser names with brackets or pattern characters match literally
cat >"$XDG_DATA_HOME/applications/bracketed.desktop" <<'EOF'
[Desktop Entry]
Type=Application
Name=Navigator [Work]
Exec=work-browser %U
Categories=Network;WebBrowser;
EOF
printf '#!/bin/bash\n' >"$mock_bin/work-browser"
chmod +x "$mock_bin/work-browser"

omarchy-default-browser "Navigator [Work]" || fail "omarchy-default-browser matches names containing brackets"
[[ $(<"$OMARCHY_TEST_XDG_SETTINGS_LOG") == "bracketed.desktop" ]] ||
  fail "omarchy-default-browser sets bracketed desktop id"
pass "omarchy-default-browser matches names containing pattern characters literally"
