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
printf '%s\n' "$*" >"$OMARCHY_TEST_BROWSER_LAUNCH"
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
grep -F -- 'chromium --incognito' "$launch_log" >/dev/null || fail "a private launch passes the browser's private flag"
pass "a private launch passes the browser's private flag"

rm -f "$launch_log"
launch --private "https://example.test/path/--private-doc"
grep -F -- 'chromium --incognito https://example.test/path/--private-doc' "$launch_log" >/dev/null ||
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
grep -F -- '/Ladybird --temporary-profile' "$launch_log" >/dev/null ||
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
grep -F -- ' -- vivaldi https://example.test/vivaldi' "$launch_log" >/dev/null ||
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
grep -F -- '-- chromium --app=https://example.test/app' "$launch_log" >/dev/null ||
  fail "a web app falls back to Chromium without Chrome" "$(cat "$launch_log" 2>/dev/null)"

cat >"$XDG_DATA_DIRS/applications/google-chrome.desktop" <<'EOF'
[Desktop Entry]
Exec=google-chrome-stable %U
EOF
cp "$mock_bin/chromium" "$mock_bin/google-chrome-stable"
launch_webapp
grep -F -- '-- google-chrome-stable --app=https://example.test/app' "$launch_log" >/dev/null ||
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

# Prewarming waits until omarchy-shell's tray host is answering on D-Bus so
# Chromium registers its status icon on its single startup attempt.
tray_tmp="$test_tmp/prewarm-tray"
tray_home="$tray_tmp/home"
tray_usr_bin="$tray_tmp/usr-bin"
tray_mock_bin="$tray_tmp/mock-bin"
tray_runtime="$tray_tmp/runtime"
mkdir -p "$tray_home/.config" "$tray_home/.local/share/applications" "$tray_usr_bin" "$tray_mock_bin" "$tray_runtime"

cat >"$tray_home/.local/share/applications/chromium.desktop" <<'EOF'
[Desktop Entry]
Exec=chromium %U
EOF
cat >"$tray_home/.local/share/applications/firefox.desktop" <<'EOF'
[Desktop Entry]
Exec=firefox %u
EOF
cat >"$tray_usr_bin/chromium" <<'SH'
#!/bin/bash
printf '%s\n' "$*" >"$OMARCHY_TEST_PREWARM_LAUNCH"
SH
cp "$tray_usr_bin/chromium" "$tray_usr_bin/firefox"

real_sleep=$(type -P sleep)
cat >"$tray_mock_bin/sleep" <<'SH'
#!/bin/bash
printf '%s\n' "$*" >>"$OMARCHY_TEST_SLEEP_LOG"
exec "$OMARCHY_TEST_REAL_SLEEP" "$@"
SH
cat >"$tray_mock_bin/busctl" <<'SH'
#!/bin/bash
printf '%s\n' "$*" >>"$OMARCHY_TEST_BUSCTL_LOG"
printf '%s\n' "${DBUS_SESSION_BUS_ADDRESS-unset}" >"$OMARCHY_TEST_BUSCTL_ENV"
printf '%s\n' "${XDG_RUNTIME_DIR-unset}" >"$OMARCHY_TEST_BUSCTL_RUNTIME"
count=0
[[ -f $OMARCHY_TEST_BUSCTL_COUNT ]] && read -r count <"$OMARCHY_TEST_BUSCTL_COUNT"
count=$((count + 1))
printf '%s\n' "$count" >"$OMARCHY_TEST_BUSCTL_COUNT"

# Real busctl fails instead of falling back to $XDG_RUNTIME_DIR/bus when
# DBUS_SESSION_BUS_ADDRESS is exported as an empty string.
if [[ ${DBUS_SESSION_BUS_ADDRESS+set} == set && -z $DBUS_SESSION_BUS_ADDRESS ]]; then
  echo "Failed to connect to user scope bus via local transport: Invalid argument" >&2
  exit 1
fi
if [[ -z ${DBUS_SESSION_BUS_ADDRESS+set} && ! -S ${XDG_RUNTIME_DIR:-}/bus ]]; then
  echo "Failed to connect to user scope bus via local transport: No such file or directory" >&2
  exit 1
fi

case "${OMARCHY_TEST_BUSCTL_MODE:-ready}" in
  ready)
    printf 'b true\n'
    ;;
  sequence)
    if (( count == 1 )); then
      echo "Failed to get property IsStatusNotifierHostRegistered: org.freedesktop.DBus.Error.ServiceUnknown" >&2
      exit 1
    elif (( count == 2 )); then
      printf 'b false\n'
    else
      printf 'b true\n'
    fi
    ;;
  never)
    echo "Failed to get property IsStatusNotifierHostRegistered: org.freedesktop.DBus.Error.ServiceUnknown" >&2
    exit 1
    ;;
esac
SH
chmod +x "$tray_usr_bin/chromium" "$tray_usr_bin/firefox" "$tray_mock_bin/sleep" "$tray_mock_bin/busctl"

tray_launch_log="$tray_tmp/launch"
tray_busctl_log="$tray_tmp/busctl"
tray_busctl_env="$tray_tmp/busctl.env"
tray_busctl_runtime="$tray_tmp/busctl.runtime"
tray_busctl_count="$tray_tmp/busctl.count"
tray_sleep_log="$tray_tmp/sleep"

set_prewarm_default_browser() {
  cat >"$tray_home/.config/mimeapps.list" <<EOF
[Default Applications]
x-scheme-handler/http=$1
EOF
}

run_prewarm_tray() { # [extra env vars via env ...]
  rm -f "$tray_launch_log" "$tray_busctl_log" "$tray_busctl_env" "$tray_busctl_runtime" "$tray_busctl_count" "$tray_sleep_log"
  env \
    HOME="$tray_home" \
    XDG_CONFIG_HOME="$tray_home/.config" \
    XDG_CONFIG_DIRS="$tray_tmp/etc" \
    XDG_DATA_HOME="$tray_home/.local/share" \
    XDG_DATA_DIRS="$tray_tmp/system" \
    XDG_CURRENT_DESKTOP="" \
    XDG_RUNTIME_DIR="$tray_runtime" \
    DBUS_SESSION_BUS_ADDRESS="unix:path=$tray_runtime/bus" \
    PATH="$tray_mock_bin:$tray_usr_bin:$ROOT/bin:$PATH" \
    OMARCHY_PREWARM_BIN_DIR="$tray_usr_bin" \
    OMARCHY_TEST_PREWARM_LAUNCH="$tray_launch_log" \
    OMARCHY_TEST_BUSCTL_LOG="$tray_busctl_log" \
    OMARCHY_TEST_BUSCTL_ENV="$tray_busctl_env" \
    OMARCHY_TEST_BUSCTL_RUNTIME="$tray_busctl_runtime" \
    OMARCHY_TEST_BUSCTL_COUNT="$tray_busctl_count" \
    OMARCHY_TEST_SLEEP_LOG="$tray_sleep_log" \
    OMARCHY_TEST_REAL_SLEEP="$real_sleep" \
    "$@" \
    /bin/bash "$ROOT/bin/omarchy-launch-browser-prewarm"
}

expected_busctl_args="--user --timeout=1 get-property org.kde.StatusNotifierWatcher /StatusNotifierWatcher org.kde.StatusNotifierWatcher IsStatusNotifierHostRegistered"
expected_browser_args="--no-startup-window --keep-alive-for-test"

set_prewarm_default_browser chromium.desktop

run_prewarm_tray OMARCHY_TEST_BUSCTL_MODE=ready
[[ $(cat "$tray_launch_log" 2>/dev/null) == "$expected_browser_args" ]] ||
  fail "prewarm launches Chromium immediately when tray host is already registered" "$(cat "$tray_launch_log" 2>/dev/null)"
[[ $(cat "$tray_busctl_log" 2>/dev/null) == "$expected_busctl_args" ]] ||
  fail "prewarm queries IsStatusNotifierHostRegistered on StatusNotifierWatcher" "$(cat "$tray_busctl_log" 2>/dev/null)"
[[ $(cat "$tray_busctl_env" 2>/dev/null) == "unix:path=$tray_runtime/bus" ]] ||
  fail "prewarm preserves an explicit DBUS_SESSION_BUS_ADDRESS" "$(cat "$tray_busctl_env" 2>/dev/null)"
[[ ! -e $tray_sleep_log ]] ||
  fail "prewarm does not sleep when tray host is ready on first check" "$(cat "$tray_sleep_log")"
pass "prewarm launches immediately without sleeping when the tray host is already registered"

run_prewarm_tray OMARCHY_TEST_BUSCTL_MODE=sequence OMARCHY_PREWARM_TRAY_POLL=0.05 OMARCHY_PREWARM_TRAY_TIMEOUT=5
[[ $(cat "$tray_launch_log" 2>/dev/null) == "$expected_browser_args" ]] ||
  fail "prewarm launches Chromium once tray host transitions to registered" "$(cat "$tray_launch_log" 2>/dev/null)"
busctl_calls=$(wc -l <"$tray_busctl_log")
sleep_calls=$(wc -l <"$tray_sleep_log")
(( busctl_calls == 3 && sleep_calls == 2 )) ||
  fail "prewarm polls through ServiceUnknown and false until true" "busctl=$busctl_calls sleep=$sleep_calls"
pass "prewarm waits through ServiceUnknown and false until the tray host registers"

run_prewarm_tray OMARCHY_TEST_BUSCTL_MODE=never OMARCHY_PREWARM_TRAY_POLL=0.05 OMARCHY_PREWARM_TRAY_TIMEOUT=2
[[ $(cat "$tray_launch_log" 2>/dev/null) == "$expected_browser_args" ]] ||
  fail "prewarm still launches Chromium after tray wait times out" "$(cat "$tray_launch_log" 2>/dev/null)"
busctl_calls=$(wc -l <"$tray_busctl_log")
sleep_calls=$(wc -l <"$tray_sleep_log")
(( busctl_calls >= 2 && sleep_calls >= 1 )) ||
  fail "prewarm retries before timing out when tray host never appears" "busctl=$busctl_calls sleep=$sleep_calls"
pass "prewarm still launches the browser when waiting for the tray host times out"

run_prewarm_tray DBUS_SESSION_BUS_ADDRESS="" OMARCHY_TEST_BUSCTL_MODE=never
[[ $(cat "$tray_launch_log" 2>/dev/null) == "$expected_browser_args" ]] ||
  fail "prewarm launches Chromium immediately when no session bus exists" "$(cat "$tray_launch_log" 2>/dev/null)"
[[ ! -e $tray_busctl_log && ! -e $tray_sleep_log ]] ||
  fail "prewarm skips D-Bus polling when no session bus exists" "busctl=$(cat "$tray_busctl_log" 2>/dev/null)"

python3 -c 'import socket, sys; s = socket.socket(socket.AF_UNIX); s.bind(sys.argv[1])' "$tray_runtime/bus"
run_prewarm_tray DBUS_SESSION_BUS_ADDRESS="" OMARCHY_TEST_BUSCTL_MODE=ready OMARCHY_PREWARM_TRAY_TIMEOUT=1 OMARCHY_PREWARM_TRAY_POLL=0.05
rm -f "$tray_runtime/bus"
[[ $(cat "$tray_launch_log" 2>/dev/null) == "$expected_browser_args" ]] ||
  fail "prewarm launches Chromium when session bus socket exists with empty DBUS_SESSION_BUS_ADDRESS" "$(cat "$tray_launch_log" 2>/dev/null)"
[[ $(cat "$tray_busctl_log" 2>/dev/null) == "$expected_busctl_args" ]] ||
  fail "prewarm polls D-Bus once when XDG_RUNTIME_DIR/bus socket exists" "$(cat "$tray_busctl_log" 2>/dev/null)"
[[ $(cat "$tray_busctl_env" 2>/dev/null) == "unset" ]] ||
  fail "prewarm clears an empty DBUS_SESSION_BUS_ADDRESS before calling busctl" "$(cat "$tray_busctl_env" 2>/dev/null)"
[[ $(cat "$tray_busctl_runtime" 2>/dev/null) == "$tray_runtime" ]] ||
  fail "prewarm exports XDG_RUNTIME_DIR for busctl socket discovery" "$(cat "$tray_busctl_runtime" 2>/dev/null)"
[[ ! -e $tray_sleep_log ]] ||
  fail "prewarm does not sleep when busctl resolves the runtime socket on first check" "$(cat "$tray_sleep_log")"
pass "prewarm skips D-Bus polling only when no session bus exists and clears an empty address"

set_prewarm_default_browser firefox.desktop
run_prewarm_tray OMARCHY_TEST_BUSCTL_MODE=never
[[ ! -e $tray_launch_log ]] ||
  fail "prewarm does not launch non-Chromium browsers" "$(cat "$tray_launch_log")"
[[ ! -e $tray_busctl_log && ! -e $tray_sleep_log ]] ||
  fail "prewarm does not poll D-Bus for non-Chromium browsers" "busctl=$(cat "$tray_busctl_log" 2>/dev/null)"
pass "prewarm exits before polling D-Bus for a non-Chromium default browser"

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
