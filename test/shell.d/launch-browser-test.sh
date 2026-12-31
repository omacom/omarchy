#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
wrapper=""
browser=""
stop_fixtures() {
  local children
  if [[ -n $wrapper ]]; then
    # The wrapper traps TERM and starts another child once its first is gone.
    mapfile -t children < <(pgrep -P "$wrapper")
    kill -KILL "$wrapper" "${children[@]}" 2>/dev/null || true
    wait "$wrapper" 2>/dev/null || true
    wrapper=""
  fi
  if [[ -n $browser ]]; then
    kill "$browser" 2>/dev/null || true
    wait "$browser" 2>/dev/null || true
    browser=""
  fi
}
trap 'stop_fixtures; rm -rf "$test_tmp"' EXIT

mock_bin="$test_tmp/bin"
test_home="$test_tmp/home"
mkdir -p "$mock_bin" "$test_home/.local/share/applications" "$test_tmp/system/applications"
# Keep the launcher away from the running browser's singleton socket, which it
# would otherwise hand these test URLs to, and from the host's own browsers.
export XDG_CONFIG_HOME="$test_home/.config" XDG_CONFIG_DIRS="$test_tmp/etc"
export XDG_DATA_HOME="$test_home/.local/share" XDG_DATA_DIRS="$test_tmp/system"

cat >"$test_home/.local/share/applications/chromium.desktop" <<'EOF'
[Desktop Entry]
Exec=chromium %U
EOF

# Zen's binary name is not its window class, so only StartupWMClass finds it.
# Use a test-local path: omarchy-cmd-default-browser only accepts an installed Exec.
mkdir -p "$test_tmp/opt/zen-browser-bin"
cat >"$test_tmp/opt/zen-browser-bin/zen-bin" <<'SH'
#!/bin/bash
exit 0
SH
chmod +x "$test_tmp/opt/zen-browser-bin/zen-bin"
cat >"$test_home/.local/share/applications/zen.desktop" <<EOF
[Desktop Entry]
Exec=$test_tmp/opt/zen-browser-bin/zen-bin %u
StartupWMClass=zen
EOF

cat >"$mock_bin/xdg-settings" <<'SH'
#!/bin/bash
[[ -z ${BROWSER:-} ]] || printf '%s\n' "$BROWSER" >"$OMARCHY_TEST_XDG_SETTINGS_BROWSER"
[[ ${OMARCHY_TEST_XDG_SETTINGS_EMPTY:-0} == "1" ]] || echo "${OMARCHY_TEST_DEFAULT_BROWSER:-chromium.desktop}"
SH
cat >"$mock_bin/xdg-mime" <<'SH'
#!/bin/bash
if [[ $* == "query default x-scheme-handler/https" ]]; then
  echo "${OMARCHY_TEST_DEFAULT_BROWSER:-chromium.desktop}"
fi
SH
cat >"$mock_bin/chromium" <<'SH'
#!/bin/bash
exit 0
SH
cat >"$mock_bin/systemd-run" <<'SH'
#!/bin/bash
printf '%s\n' "$@" >"$OMARCHY_TEST_BROWSER_LAUNCH"
SH
cp "$mock_bin/systemd-run" "$mock_bin/omarchy-launch-app"
cat >"$mock_bin/omarchy-hyprland-focus-app" <<'SH'
#!/bin/bash
printf '%s\n' "$1" >"$OMARCHY_TEST_BROWSER_FOCUS"
SH
chmod +x "$mock_bin"/*

launch_log="$test_tmp/launch"
focus_log="$test_tmp/focus"
xdg_settings_browser="$test_tmp/xdg-settings-browser"
HOME="$test_home" PATH="$mock_bin:$ROOT/bin:$PATH" HYPRLAND_INSTANCE_SIGNATURE=test \
  OMARCHY_TEST_BROWSER_LAUNCH="$launch_log" OMARCHY_TEST_BROWSER_FOCUS="$focus_log" \
  bash "$ROOT/bin/omarchy-launch-browser"

[[ ! -e $focus_log ]] || fail "browser launcher leaves a new window on the current workspace"

HOME="$test_home" PATH="$mock_bin:$ROOT/bin:$PATH" HYPRLAND_INSTANCE_SIGNATURE=test \
  OMARCHY_TEST_BROWSER_LAUNCH="$launch_log" OMARCHY_TEST_BROWSER_FOCUS="$focus_log" \
  bash "$ROOT/bin/omarchy-launch-browser" --private

[[ ! -e $focus_log ]] || fail "private browser launcher leaves a new window on the current workspace"

HOME="$test_home" PATH="$mock_bin:$ROOT/bin:$PATH" HYPRLAND_INSTANCE_SIGNATURE=test \
  OMARCHY_TEST_BROWSER_LAUNCH="$launch_log" OMARCHY_TEST_BROWSER_FOCUS="$focus_log" \
  bash "$ROOT/bin/omarchy-launch-browser" "https://example.test/authorize"

grep -F 'https://example.test/authorize' "$launch_log" >/dev/null || fail "browser launcher passes through the URL"
grep -Fx '^chromium.*$' "$focus_log" >/dev/null || fail "browser launcher focuses the default browser window"

rm -f "$focus_log" "$xdg_settings_browser"

HOME="$test_home" PATH="$mock_bin:$ROOT/bin:$PATH" HYPRLAND_INSTANCE_SIGNATURE=test \
  BROWSER=omarchy-launch-browser OMARCHY_TEST_XDG_SETTINGS_EMPTY=1 \
  OMARCHY_TEST_BROWSER_LAUNCH="$launch_log" OMARCHY_TEST_BROWSER_FOCUS="$focus_log" \
  OMARCHY_TEST_XDG_SETTINGS_BROWSER="$xdg_settings_browser" \
  bash "$ROOT/bin/omarchy-launch-browser" "https://example.test/fallback"

grep -F 'https://example.test/fallback' "$launch_log" >/dev/null ||
  fail "browser launcher falls back to the HTTPS handler when xdg-settings is empty"
[[ ! -e $xdg_settings_browser ]] ||
  fail "browser launcher unsets BROWSER before reading xdg-settings"
grep -Fx '^chromium.*$' "$focus_log" >/dev/null ||
  fail "browser launcher focuses the browser resolved from the HTTPS handler"

rm -f "$focus_log" "$launch_log"

HOME="$test_home" PATH="$mock_bin:$ROOT/bin:$PATH" HYPRLAND_INSTANCE_SIGNATURE=test \
  OMARCHY_TEST_DEFAULT_BROWSER=zen.desktop \
  OMARCHY_TEST_BROWSER_LAUNCH="$launch_log" OMARCHY_TEST_BROWSER_FOCUS="$focus_log" \
  bash "$ROOT/bin/omarchy-launch-browser" "https://example.test/zen"

grep -Fx '^zen$' "$focus_log" >/dev/null ||
  fail "browser launcher focuses the window class the desktop entry declares"

pass "browser launcher follows opened links to the browser workspace"

rm -f "$launch_log"
cat >"$mock_bin/omarchy-cmd-browser-handoff" <<'SH'
#!/bin/bash
[[ $1 == "chromium" && $2 == "https://example.test/running" ]]
SH
chmod +x "$mock_bin/omarchy-cmd-browser-handoff"

HOME="$test_home" PATH="$mock_bin:$ROOT/bin:$PATH" OMARCHY_TEST_BROWSER_LAUNCH="$launch_log" \
  OMARCHY_TEST_BROWSER_FOCUS="$focus_log" bash "$ROOT/bin/omarchy-launch-browser" "https://example.test/running"

[[ ! -e $launch_log ]] || fail "browser launcher starts no browser when the running one takes the URL"
pass "browser launcher hands a URL to the running browser"

rm -f "$mock_bin/omarchy-cmd-browser-handoff" "$launch_log"
help_log="$test_tmp/help"
cat >"$mock_bin/chromium" <<'SH'
#!/bin/bash
[[ $1 != "--help" ]] || printf 'probed\n' >>"$OMARCHY_TEST_BROWSER_HELP"
SH
chmod +x "$mock_bin/chromium"
launch() {
  HOME="$test_home" PATH="$mock_bin:$ROOT/bin:$PATH" OMARCHY_TEST_BROWSER_LAUNCH="$launch_log" \
    OMARCHY_TEST_BROWSER_FOCUS="$focus_log" OMARCHY_TEST_BROWSER_HELP="$help_log" \
    bash "$ROOT/bin/omarchy-launch-browser" "$@"
}

launch "https://example.test/a--private-b"
[[ ! -e $help_log ]] || fail "an ordinary launch doesn't probe the browser's flags"
grep -F 'https://example.test/a--private-b' "$launch_log" >/dev/null || fail "an ordinary launch leaves its arguments alone"
pass "an ordinary launch doesn't probe the browser's flags"

launch --private
[[ -s $help_log ]] || fail "a private launch probes the browser's private flag"
[[ $(sed '1,/^--$/d' "$launch_log") == $'chromium\n--incognito' ]] || fail "a private launch passes the browser's private flag"
pass "a private launch passes the browser's private flag"

printf '[Desktop Entry]\r\nName=Work Chromium\r\nExec=chromium --name %%c %%U\r\nStartupWMClass=chromium-crlf\r\n' >"$test_home/.local/share/applications/chromium.desktop"
rm -f "$focus_log"
HYPRLAND_INSTANCE_SIGNATURE=test launch "https://example.test/crlf"
expected=$(printf '%s\n' chromium --name "Work Chromium" https://example.test/crlf)
[[ $(sed '1,/^--$/d' "$launch_log") == "$expected" ]] ||
  fail "a CRLF entry passes its decoded name and URL without carriage returns" "$(cat "$launch_log")"
grep -Fx '^chromium-crlf$' "$focus_log" >/dev/null ||
  fail "a CRLF entry focuses its declared window class" "$(cat "$focus_log")"
pass "browser launcher reads CRLF Exec, Name and StartupWMClass values"

cat >"$test_home/.local/share/applications/chromium.desktop" <<'EOF'
[Desktop Entry]
Exec=/usr/bin/env LIBVA_DRIVER_NAME=iHD chromium "--profile-directory=Work Profile" --class=100%% %U
EOF

rm -f "$focus_log"
HOME="$test_home" PATH="$mock_bin:$ROOT/bin:$PATH" HYPRLAND_INSTANCE_SIGNATURE=test \
  OMARCHY_TEST_BROWSER_LAUNCH="$launch_log" OMARCHY_TEST_BROWSER_FOCUS="$focus_log" \
  bash "$ROOT/bin/omarchy-launch-browser" "https://example.test/wrapped"

expected=$(printf '%s\n' /usr/bin/env LIBVA_DRIVER_NAME=iHD chromium "--profile-directory=Work Profile" --class=100% https://example.test/wrapped)
[[ $(sed '1,/^--$/d' "$launch_log") == "$expected" ]] ||
  fail "wrapped Exec launcher runs the whole unquoted Exec line, then the URL"
grep -Fx '^chromium.*$' "$focus_log" >/dev/null ||
  fail "wrapped Exec launcher focuses the real browser, not env"
pass "browser launcher resolves env-wrapped desktop Exec lines"

rm -f "$help_log"
launch --private
[[ -s $help_log ]] || fail "a wrapped private launch probes the real browser, not env"
expected=$(printf '%s\n' /usr/bin/env LIBVA_DRIVER_NAME=iHD chromium "--profile-directory=Work Profile" --class=100% --incognito)
[[ $(sed '1,/^--$/d' "$launch_log") == "$expected" ]] ||
  fail "a wrapped private launch passes the real browser's private flag"
pass "a wrapped private launch passes the real browser's private flag"

cat >"$test_home/.local/share/applications/chromium.desktop" <<'EOF'
[Desktop Entry]
Name=Work\sChromium
Exec=/usr/bin/env -u BROWSER chromium --name %c -- https://start.example.test/ %U
EOF

rm -f "$help_log"
launch --private
[[ -s $help_log ]] || fail "a private launch probes the browser behind env -u, not the name it unsets"
expected=$(printf '%s\n' /usr/bin/env -u BROWSER chromium --name "Work Chromium" https://start.example.test/ --incognito)
[[ $(sed '1,/^--$/d' "$launch_log") == "$expected" ]] ||
  fail "a private launch expands %c and keeps its flag an option despite the Exec line's --"
pass "a private launch finds the browser behind env options and keeps its flag an option"

cat >"$mock_bin/firefox" <<'SH'
#!/bin/bash
[[ $1 != "--help" ]] || { printf 'probed\n' >>"$OMARCHY_TEST_BROWSER_HELP"; echo MOZ_LOG; }
SH
chmod +x "$mock_bin/firefox"
cat >"$test_home/.local/share/applications/chromium.desktop" <<'EOF'
[Desktop Entry]
Exec=/usr/bin/env -S "LABEL='Work Browser' MOZ_ENABLE_WAYLAND=1 firefox" %u
EOF

rm -f "$help_log"
launch --private
[[ -s $help_log ]] || fail "a private launch probes the browser inside env -S, not env"
expected=$(printf '%s\n' /usr/bin/env -S "LABEL='Work Browser' MOZ_ENABLE_WAYLAND=1 firefox" --private-window)
[[ $(sed '1,/^--$/d' "$launch_log") == "$expected" ]] ||
  fail "a private launch passes the private flag of the browser inside env -S"
pass "a private launch finds the browser inside env -S"

printf '[Desktop Entry]\nExec=/usr/bin/env -C "%s" ./firefox %%u\n' "$mock_bin" >"$test_home/.local/share/applications/chromium.desktop"
launch --private
expected=$(printf '%s\n' /usr/bin/env -C "$mock_bin" ./firefox --private-window)
[[ $(sed '1,/^--$/d' "$launch_log") == "$expected" ]] ||
  fail "a private launch probes Firefox from the directory set by env -C" "$(cat "$launch_log")"
pass "a private launch preserves the env wrapper for the browser probe"

split_command='-C ${OMARCHY_TEST_BROWSER_DIR} ./firefox'
printf '[Desktop Entry]\nExec=/usr/bin/env -S "%s" %%u\n' "$split_command" >"$test_home/.local/share/applications/chromium.desktop"
OMARCHY_TEST_BROWSER_DIR="$mock_bin" launch --private
expected=$(printf '%s\n' /usr/bin/env -S "$split_command" --private-window)
[[ $(sed '1,/^--$/d' "$launch_log") == "$expected" ]] ||
  fail "a private launch recognizes the working directory expanded by env -S" "$(cat "$launch_log")"
pass "a private launch preserves the env -S wrapper for the browser probe"

cp "$mock_bin/chromium" "$mock_bin/flatpak"
cat >"$test_home/.local/share/applications/chromium.desktop" <<'EOF'
[Desktop Entry]
Exec=/usr/bin/env GDK_BACKEND=wayland flatpak run --branch=stable --arch=x86_64 --command=firefox --file-forwarding org.mozilla.firefox @@u %u @@
EOF

launch --private
expected=$(printf '%s\n' /usr/bin/env GDK_BACKEND=wayland flatpak run --branch=stable --arch=x86_64 --command=firefox --file-forwarding org.mozilla.firefox @@u @@ --private-window)
[[ $(sed '1,/^--$/d' "$launch_log") == "$expected" ]] ||
  fail "a private launch of a Flatpak Firefox passes --private-window from its app id"
pass "a private launch names a Flatpak browser's flag from its app id"

cat >"$mock_bin/setsid" <<'SH'
#!/bin/bash
exec "$@"
SH
chmod +x "$mock_bin/setsid"
launch_webapp() {
  HOME="$test_home" PATH="$mock_bin:$ROOT/bin:$PATH" OMARCHY_TEST_BROWSER_LAUNCH="$launch_log" \
    bash "$ROOT/bin/omarchy-launch-webapp" "$@"
}

cat >"$test_home/.local/share/applications/chromium.desktop" <<'EOF'
[Desktop Entry]
Exec=/usr/bin/env LIBVA_DRIVER_NAME=iHD chromium "--profile-directory=Work Profile" %U
EOF

launch_webapp "https://discord.com/channels/@me" --start-maximized
expected=$(printf '%s\n' -- /usr/bin/env LIBVA_DRIVER_NAME=iHD chromium "--profile-directory=Work Profile" \
  --app=https://discord.com/channels/@me --start-maximized)
[[ $(<"$launch_log") == "$expected" ]] ||
  fail "web app launcher runs the whole Exec line, then --app and the caller's arguments" "$(cat "$launch_log")"
pass "web app launcher resolves env-wrapped desktop Exec lines"

cat >"$test_home/.local/share/applications/chromium.desktop" <<'EOF'
[Desktop Entry]
Name=Chromium
Exec=chromium --class=%c --desktop=%k -- %U
EOF

launch_webapp "https://example.test/app"
expected=$(printf '%s\n' -- chromium --class=Chromium "--desktop=$test_home/.local/share/applications/chromium.desktop" \
  --app=https://example.test/app)
[[ $(<"$launch_log") == "$expected" ]] ||
  fail "web app launcher expands %c and %k and keeps --app ahead of the Exec line's --" "$(cat "$launch_log")"
pass "web app launcher expands %c and %k and keeps --app an option"
cat >"$test_home/.local/share/applications/chromium.desktop" <<'EOF'
[Desktop Entry]
Exec=chromium %U
EOF
rm -f "$launch_log"
launch --private "https://example.test/path/--private-doc"
[[ $(sed '1,/^--$/d' "$launch_log") == $'chromium\n--incognito\nhttps://example.test/path/--private-doc' ]] ||
  fail "a private launch only replaces exact --private tokens and preserves URLs containing --private" "$(cat "$launch_log")"
pass "a private launch preserves URLs containing --private"

# Ladybird exits on a flag it doesn't know, so --incognito would open nothing.
mkdir -p "$test_tmp/opt/ladybird/bin"
cp "$test_tmp/opt/zen-browser-bin/zen-bin" "$test_tmp/opt/ladybird/bin/Ladybird"
cat >"$test_home/.local/share/applications/org.ladybird.Ladybird.desktop" <<EOF
[Desktop Entry]
Exec=$test_tmp/opt/ladybird/bin/Ladybird %U
EOF
rm -f "$launch_log"
OMARCHY_TEST_DEFAULT_BROWSER=org.ladybird.Ladybird.desktop launch --private
[[ $(sed '1,/^--$/d' "$launch_log") == *$'/Ladybird\n--temporary-profile' ]] ||
  fail "a private Ladybird launch uses a temporary profile" "$(cat "$launch_log")"
pass "a private Ladybird launch uses a temporary profile"

# The resolver reads every XDG data dir, so the launcher has to read Exec=
# from the same ones; a browser outside ~/.local and /usr used to resolve and
# then launch an empty command.
cat >"$XDG_DATA_DIRS/applications/vivaldi-stable.desktop" <<'EOF'
[Desktop Entry]
Exec=vivaldi %U
EOF
cat >"$mock_bin/vivaldi" <<'SH'
#!/bin/bash
exit 0
SH
chmod +x "$mock_bin/vivaldi"
mkdir -p "$XDG_CONFIG_HOME"
cat >"$XDG_CONFIG_HOME/mimeapps.list" <<'EOF'
[Default Applications]
x-scheme-handler/http=vivaldi-stable.desktop
EOF

rm -f "$launch_log"
launch "https://example.test/vivaldi"
[[ $(sed '1,/^--$/d' "$launch_log") == $'vivaldi\nhttps://example.test/vivaldi' ]] ||
  fail "a browser in XDG_DATA_DIRS launches from its desktop entry" "$(cat "$launch_log")"
pass "browser launcher reads Exec= from the data dirs the resolver searched"

# With nothing to launch, the failure has to be visible from a keybinding,
# where stderr goes nowhere, and must never reach uwsm-app as an empty command.
rm -f "$XDG_CONFIG_HOME/mimeapps.list" "$test_home/.local/share/applications/chromium.desktop" "$launch_log"
cat >"$mock_bin/xdg-settings" <<'SH'
#!/bin/bash
echo omarchy-browser.desktop
SH
cat >"$mock_bin/xdg-mime" <<'SH'
#!/bin/bash
echo omarchy-browser.desktop
SH
cat >"$mock_bin/omarchy-notification-send" <<'SH'
#!/bin/bash
printf '%s\n' "$*" >"$OMARCHY_TEST_BROWSER_NOTIFY"
SH
chmod +x "$mock_bin/xdg-settings" "$mock_bin/xdg-mime" "$mock_bin/omarchy-notification-send"
notify_log="$test_tmp/notify"
rm -f "$notify_log"

status=0
HOME="$test_home" PATH="$mock_bin:$ROOT/bin:$PATH" OMARCHY_PATH="$ROOT" \
  OMARCHY_TEST_BROWSER_LAUNCH="$launch_log" OMARCHY_TEST_BROWSER_NOTIFY="$notify_log" \
  bash "$ROOT/bin/omarchy-launch-browser" "https://example.test/none" 2>/dev/null || status=$?

(( status == 1 )) || fail "browser launcher exits 1 when no browser is found" "status: $status"
[[ ! -e $launch_log ]] || fail "browser launcher starts nothing when no browser is found" "$(cat "$launch_log")"
grep -F "No default browser found" "$notify_log" >/dev/null ||
  fail "browser launcher says no default browser was found" "$(cat "$notify_log" 2>/dev/null)"
pass "browser launcher fails visibly instead of handing uwsm-app an empty command"

# A web app reaches the same empty command through its Chrome or Chromium
# fallback when the default is not Chromium-based, so it needs its own guard
# and message.
cat >"$XDG_DATA_DIRS/applications/firefox.desktop" <<'EOF'
[Desktop Entry]
Exec=firefox %u
EOF
cat >"$mock_bin/firefox" <<'SH'
#!/bin/bash
exit 0
SH
chmod +x "$mock_bin/firefox"
cat >"$XDG_CONFIG_HOME/mimeapps.list" <<'EOF'
[Default Applications]
x-scheme-handler/http=firefox.desktop
EOF
rm -f "$notify_log" "$launch_log"
status=0
HOME="$test_home" PATH="$mock_bin:$ROOT/bin:$PATH" OMARCHY_PATH="$ROOT" \
  OMARCHY_TEST_BROWSER_LAUNCH="$launch_log" OMARCHY_TEST_BROWSER_NOTIFY="$notify_log" \
  bash "$ROOT/bin/omarchy-launch-webapp" "https://example.test/app" 2>/dev/null || status=$?

(( status == 1 )) || fail "web app launcher exits 1 when no browser is found" "status: $status"
[[ ! -e $launch_log ]] || fail "web app launcher starts nothing when no browser is found" "$(cat "$launch_log")"
grep -F "Web apps need a Chromium-based browser" "$notify_log" >/dev/null ||
  fail "web app launcher asks for a Chromium-based browser" "$(cat "$notify_log" 2>/dev/null)"
pass "web app launcher fails visibly instead of handing uwsm-app an empty command"

# Installs from before Chrome became the default may only have Chromium, and
# their web apps have to keep opening there. Chrome wins once both are present.
launch_webapp() {
  rm -f "$launch_log"
  HOME="$test_home" PATH="$mock_bin:$ROOT/bin:$PATH" OMARCHY_PATH="$ROOT" \
    OMARCHY_TEST_BROWSER_LAUNCH="$launch_log" OMARCHY_TEST_BROWSER_NOTIFY="$notify_log" \
    bash "$ROOT/bin/omarchy-launch-webapp" "https://example.test/app" 2>/dev/null || true
}
cat >"$XDG_DATA_DIRS/applications/chromium.desktop" <<'EOF'
[Desktop Entry]
Exec=chromium %U
EOF
launch_webapp
[[ $(<"$launch_log") == $'--\nchromium\n--app=https://example.test/app' ]] ||
  fail "a web app falls back to Chromium without Chrome" "$(cat "$launch_log" 2>/dev/null)"

cat >"$XDG_DATA_DIRS/applications/google-chrome.desktop" <<'EOF'
[Desktop Entry]
Exec=google-chrome-stable %U
EOF
cp "$mock_bin/chromium" "$mock_bin/google-chrome-stable"
launch_webapp
[[ $(<"$launch_log") == $'--\ngoogle-chrome-stable\n--app=https://example.test/app' ]] ||
  fail "a web app falls back to Chrome over Chromium" "$(cat "$launch_log" 2>/dev/null)"
pass "web app launcher falls back to Chrome, then Chromium, when the default is not Chromium-based"

# An update restarts the hidden browser only while none of its windows, web
# apps included, are open, and leaves it alone when they can't be listed.
cat >"$mock_bin/systemctl" <<'SH'
#!/bin/bash
if [[ $2 == "show" ]]; then
  echo "${OMARCHY_TEST_MAINPID:-4242}"
else
  printf '%s\n' "$*" >>"$OMARCHY_TEST_SYSTEMCTL"
fi
SH
cat >"$mock_bin/hyprctl" <<'SH'
#!/bin/bash
[[ -n $OMARCHY_TEST_CLIENTS ]] && echo "$OMARCHY_TEST_CLIENTS"
SH
cat >"$mock_bin/pgrep" <<'SH'
#!/bin/bash
[[ -z $OMARCHY_TEST_STUCK ]] && grep -q '^pkill' "$OMARCHY_TEST_SYSTEMCTL" 2>/dev/null && exit 1
[[ ${OMARCHY_TEST_MAINPID:-4242} != 0 ]] && echo "${OMARCHY_TEST_MAINPID:-4242}"
SH
cat >"$mock_bin/pkill" <<'SH'
#!/bin/bash
[[ ${OMARCHY_TEST_MAINPID:-4242} == 0 ]] && exit 1
printf 'pkill %s\n' "$*" >>"$OMARCHY_TEST_SYSTEMCTL"
SH
cat >"$mock_bin/sleep" <<'SH'
#!/bin/bash
[[ -n $OMARCHY_TEST_STUCK ]] || exec /usr/bin/sleep "$@"
SH
chmod +x "$mock_bin/systemctl" "$mock_bin/hyprctl" "$mock_bin/pgrep" "$mock_bin/pkill" "$mock_bin/sleep"
systemctl_log="$test_tmp/systemctl"
notify_restart_log="$test_tmp/notify-restart"
cat >"$mock_bin/omarchy-notification-send" <<'SH'
#!/bin/bash
printf '%s\n' "$*" >>"$OMARCHY_TEST_NOTIFY"
SH
chmod +x "$mock_bin/omarchy-notification-send"
restart_prewarm() { # <clients-json> [main-pid] [flag, --quiet as an update passes it]
  rm -f "$systemctl_log" "$notify_restart_log"
  local flag=${3---quiet}
  PATH="$mock_bin:$ROOT/bin:$PATH" OMARCHY_PATH="$ROOT" OMARCHY_TEST_SYSTEMCTL="$systemctl_log" OMARCHY_TEST_CLIENTS="$1" \
    OMARCHY_TEST_MAINPID="${2:-4242}" OMARCHY_TEST_NOTIFY="$notify_restart_log" bash "$ROOT/bin/omarchy-restart-browser" ${flag:+"$flag"}
}
restart_prewarm '[{"pid": 1, "class": "Alacritty"}]'
[[ $(head -1 "$systemctl_log" 2>/dev/null) == pkill* && $(tail -1 "$systemctl_log") == "--user restart omarchy-browser-prewarm.service" ]] ||
  fail "a browser with no windows, hidden or not, is closed and the hidden one restarted after an update" "$(cat "$systemctl_log" 2>/dev/null)"
OMARCHY_TEST_STUCK=1 restart_prewarm '[{"pid": 1, "class": "Alacritty"}]' && fail "a browser that won't close fails the restart"
grep -q -- '--user restart' "$systemctl_log" && fail "a browser that won't close isn't restarted over"
restart_prewarm '[{"pid": 4242, "class": "chrome-app.hey.com__-Default"}]'
[[ ! -e $systemctl_log ]] || fail "a hidden browser showing a web app is not restarted under it"
[[ ! -e $notify_restart_log ]] || fail "an update says nothing about the browser it leaves running"
restart_prewarm ''
[[ ! -e $systemctl_log ]] || fail "a hidden browser whose windows can't be listed is left alone"
restart_prewarm '' 0
[[ $(cat "$systemctl_log" 2>/dev/null) == "--user restart omarchy-browser-prewarm.service" ]] ||
  fail "an update starts the hidden browser when none is running, windows or not"
pass "an update restarts the hidden browser only while it has no windows open"

# Restarting from the menu under open windows would lose their tabs, so it asks
# for them to be closed instead.
restart_prewarm '[{"pid": 4242, "class": "chromium"}]' 4242 ""
[[ ! -e $systemctl_log ]] || fail "a browser restart asked for under open windows leaves them alone"
grep -F "Close the browser's windows to restart it" "$notify_restart_log" >/dev/null ||
  fail "a browser restart asked for under open windows says why it waits" "$(cat "$notify_restart_log" 2>/dev/null)"
restart_prewarm '' 4242 ""
[[ ! -e $systemctl_log && -s $notify_restart_log ]] || fail "a browser restart asked for when windows can't be listed says why it waits"
pass "a browser restart from the menu asks for its windows to be closed first"

# Any browser's windows count as open, not just the hidden one's: a browser
# started without the prewarm, as on a machine with too little memory for it.
runs_browser() { # <clients-json> <browser-pids>
  PATH="$mock_bin:$ROOT/bin:$PATH" OMARCHY_TEST_CLIENTS="$1" OMARCHY_TEST_MAINPID="$2" bash "$ROOT/bin/omarchy-runs-browser"
}
runs_browser '[{"pid": 777, "class": "firefox"}]' 777 || fail "a browser window outside the prewarm counts as open"
runs_browser '[{"pid": 1, "class": "Alacritty"}]' 777 && fail "a running browser with no windows doesn't count as open"
runs_browser '[{"pid": 1, "class": "Alacritty"}]' 0 && fail "no browser running doesn't count as open"
pass "any browser's windows count as open"

# Forced, as after installing a browser extension someone agreed to restart
# for, it restarts under open windows and opens a window again.
cat >"$mock_bin/omarchy-launch-browser" <<'SH'
#!/bin/bash
SH
chmod +x "$mock_bin/omarchy-launch-browser"
restart_prewarm '[{"pid": 4242, "class": "chromium"}]' 4242 --force
[[ $(head -1 "$systemctl_log" 2>/dev/null) == pkill* && $(tail -1 "$systemctl_log") == "--user restart omarchy-browser-prewarm.service" ]] ||
  fail "a forced browser restart closes open browsers, then restarts the hidden one" "$(cat "$systemctl_log" 2>/dev/null)"
[[ ! -e $notify_restart_log ]] || fail "a forced browser restart doesn't ask for windows to be closed"
pass "a forced browser restart restarts under open windows"

# Only the browser itself is kept running hidden. Here chromium resolves to a
# stand-in outside /usr/bin, as a user's wrapper would, so it is never started.
prewarm_log="$test_tmp/prewarm"
cat >"$XDG_CONFIG_HOME/mimeapps.list" <<'EOF'
[Default Applications]
x-scheme-handler/http=chromium.desktop
EOF
cat >"$mock_bin/chromium" <<'SH'
#!/bin/bash
printf '%s\n' "$*" >"$OMARCHY_TEST_PREWARM"
SH
HOME="$test_home" PATH="$mock_bin:$ROOT/bin:$PATH" OMARCHY_TEST_PREWARM="$prewarm_log" \
  bash "$ROOT/bin/omarchy-launch-browser-prewarm"
[[ ! -e $prewarm_log ]] || fail "a wrapper standing in for the browser is not kept running" "$(cat "$prewarm_log")"
pass "only the browser itself, not a wrapper in its place, is kept running hidden"

# Stopping the service asks the browser to quit: the process that has left the
# service's cgroup, which behind a vendor wrapper that doesn't pass signals on
# is the wrapper's child. The fake cgroup.procs lists what stayed in the unit.
own_cgroup=$(</proc/$$/cgroup)
unit_procs="$test_tmp/cgroup/${own_cgroup#0::/}/cgroup.procs"
mkdir -p "${unit_procs%/*}"
stop_prewarm() { # <main-pid>
  MAINPID="$1" OMARCHY_CGROUP_ROOT="$test_tmp/cgroup" bash "$ROOT/bin/omarchy-cmd-browser-prewarm-stop"
}
wrapper_log="$test_tmp/wrapper"
bash -c 'trap "echo signaled >>$0" TERM; sleep 30 & child=$!; while kill -0 $child 2>/dev/null; do wait $child; done; sleep 30' "$wrapper_log" >/dev/null 2>&1 &
wrapper=$!
for _ in {1..50}; do
  browser=$(pgrep -P "$wrapper" sleep) && break
  sleep 0.02
done
[[ -n $browser ]] || fail "the wrapper fixture starts its browser"
echo "$wrapper" >"$unit_procs"
stop_prewarm "$wrapper"
! kill -0 "$browser" 2>/dev/null || fail "the browser a vendor wrapper started is asked to quit"
[[ ! -s $wrapper_log ]] || fail "the wrapper left in the service is not the one asked to quit"
stop_fixtures

sleep 30 >/dev/null 2>&1 &
browser=$!
: >"$unit_procs"
stop_prewarm "$browser"
# Checked before waiting, which a browser left alone would pass by timing out.
! kill -0 "$browser" 2>/dev/null || fail "a browser the service started straight into is asked to quit"
stop_fixtures
pass "stopping the hidden browser's service asks the browser itself to quit"
