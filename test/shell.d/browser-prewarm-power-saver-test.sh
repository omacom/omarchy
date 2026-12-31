#!/bin/bash

set -euo pipefail

# shellcheck source=test/shell.d/base-test.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

tmp_dir=$(mktemp -d)
trap 'rm -rf "$tmp_dir"' EXIT

mkdir -p "$tmp_dir/bin" "$tmp_dir/state" "$tmp_dir/runtime" "$tmp_dir/home/.config" "$tmp_dir/home/.local/share/applications"

export PATH="$tmp_dir/bin:$ROOT/bin:$PATH"
export OMARCHY_POWERPROFILES_STATE_DIR="$tmp_dir/state"
export XDG_RUNTIME_DIR="$tmp_dir/runtime"
export WAYLAND_DISPLAY="wayland-test"
export SYSTEMCTL_LOG="$tmp_dir/systemctl.log"
export PREWARM_ACTIVE_FILE="$tmp_dir/prewarm-active"
export BROWSER_OPEN_FILE="$tmp_dir/browser-open"
export PROFILE_FILE="$tmp_dir/profile"
printf 'balanced\n' >"$PROFILE_FILE"

cat >"$tmp_dir/bin/powerprofilesctl" <<'STUB'
#!/bin/bash
case "${1:-}" in
  list)
    printf '  power-saver:\n* balanced:\n  performance:\n'
    ;;
  set)
    printf '%s\n' "$2" >"$PROFILE_FILE"
    ;;
  get)
    cat "$PROFILE_FILE"
    ;;
esac
STUB

cat >"$tmp_dir/bin/busctl" <<'STUB'
#!/bin/bash
echo "b false"
STUB

cat >"$tmp_dir/bin/omarchy-shell" <<'STUB'
#!/bin/bash
exit 0
STUB

cat >"$tmp_dir/bin/omarchy-runs-browser" <<'STUB'
#!/bin/bash
[[ -f $BROWSER_OPEN_FILE ]]
STUB

cat >"$tmp_dir/bin/systemctl" <<'STUB'
#!/bin/bash
if [[ $* == "--user is-active --quiet omarchy-browser-prewarm.service" ]]; then
  [[ -f $PREWARM_ACTIVE_FILE ]]
  exit $?
fi
printf '%s\n' "$*" >>"$SYSTEMCTL_LOG"
case "$*" in
  "--user stop --no-block omarchy-browser-prewarm.service")
    rm -f "$PREWARM_ACTIVE_FILE"
    ;;
  "--user start --no-block omarchy-browser-prewarm.service")
    : >"$PREWARM_ACTIVE_FILE"
    ;;
esac
STUB

chmod +x "$tmp_dir/bin"/*
pause_marker="$XDG_RUNTIME_DIR/omarchy-browser-prewarm-paused"

# 1. Switching to power-saver with prewarm active and zero open browser windows
# stops the hidden browser service and records the pause marker.
: >"$PREWARM_ACTIVE_FILE"
: >"$SYSTEMCTL_LOG"
"$ROOT/bin/omarchy-powerprofiles-set" battery power-saver
[[ $(<"$SYSTEMCTL_LOG") == "--user stop --no-block omarchy-browser-prewarm.service" ]] ||
  fail "switching to power-saver stops idle browser prewarm" "$(cat "$SYSTEMCTL_LOG")"
[[ -f $pause_marker ]] || fail "switching to power-saver records pause marker"
pass "power-saver stops idle browser prewarm and records pause marker"

# 2. Leaving power-saver resumes prewarm once and clears the marker.
: >"$SYSTEMCTL_LOG"
"$ROOT/bin/omarchy-powerprofiles-set" ac balanced
[[ $(<"$SYSTEMCTL_LOG") == "--user start --no-block omarchy-browser-prewarm.service" ]] ||
  fail "leaving power-saver resumes paused browser prewarm" "$(cat "$SYSTEMCTL_LOG")"
[[ ! -e $pause_marker ]] || fail "leaving power-saver clears pause marker"
pass "leaving power-saver resumes paused browser prewarm"

# 3. Switching balanced <-> performance without a pause marker never starts a
# stopped/masked prewarm service.
rm -f "$PREWARM_ACTIVE_FILE" "$pause_marker"
: >"$SYSTEMCTL_LOG"
"$ROOT/bin/omarchy-powerprofiles-set" ac performance
[[ ! -s $SYSTEMCTL_LOG ]] || fail "profile switch outside power-saver does not touch unpaused prewarm" "$(cat "$SYSTEMCTL_LOG")"
pass "switching profiles outside power-saver leaves manually stopped prewarm alone"

# 4. Switching to power-saver while browser windows are open leaves the running
# browser untouched so open tabs are never killed.
: >"$PREWARM_ACTIVE_FILE"
: >"$BROWSER_OPEN_FILE"
: >"$SYSTEMCTL_LOG"
"$ROOT/bin/omarchy-powerprofiles-set" battery power-saver
[[ ! -s $SYSTEMCTL_LOG ]] || fail "power-saver does not stop prewarm while browser windows are open" "$(cat "$SYSTEMCTL_LOG")"
[[ ! -e $pause_marker ]] || fail "open browser windows leave pause marker unset"
rm -f "$BROWSER_OPEN_FILE"
pass "power-saver leaves browser prewarm alone while browser windows are open"

# 5. Switching to power-saver when prewarm is already inactive is a no-op.
rm -f "$PREWARM_ACTIVE_FILE" "$pause_marker"
: >"$SYSTEMCTL_LOG"
"$ROOT/bin/omarchy-powerprofiles-set" battery power-saver
[[ ! -s $SYSTEMCTL_LOG && ! -e $pause_marker ]] ||
  fail "power-saver ignores an inactive prewarm service" "$(cat "$SYSTEMCTL_LOG")"
pass "power-saver ignores an inactive prewarm service"

# 6. Without WAYLAND_DISPLAY (for example root/headless context), skip user systemd.
: >"$PREWARM_ACTIVE_FILE"
: >"$SYSTEMCTL_LOG"
WAYLAND_DISPLAY="" "$ROOT/bin/omarchy-powerprofiles-set" battery power-saver
[[ ! -s $SYSTEMCTL_LOG && ! -e $pause_marker ]] ||
  fail "headless power profile switch skips user systemd prewarm sync"
pass "headless power profile switch skips user systemd prewarm sync"

# 7. Symlink at pause_marker is never overwritten or followed to start prewarm.
target_file="$tmp_dir/outside-target"
printf 'keep\n' >"$target_file"
ln -s "$target_file" "$pause_marker"
: >"$PREWARM_ACTIVE_FILE"
: >"$SYSTEMCTL_LOG"
"$ROOT/bin/omarchy-powerprofiles-set" battery power-saver
[[ $(<"$target_file") == "keep" ]] || fail "power-saver does not overwrite symlink target"
: >"$SYSTEMCTL_LOG"
"$ROOT/bin/omarchy-powerprofiles-set" ac balanced
[[ ! -s $SYSTEMCTL_LOG && -L $pause_marker ]] || fail "symlink marker does not trigger start or unlink"
rm -f "$pause_marker"
pass "symlink at pause marker is ignored safely"

# 8. omarchy-launch-browser-prewarm: wrapper outside /usr/bin stays rejected
# without touching pause_marker even in power-saver.
cat >"$tmp_dir/home/.config/mimeapps.list" <<'EOF'
[Default Applications]
x-scheme-handler/http=chromium.desktop
EOF
cat >"$tmp_dir/home/.local/share/applications/chromium.desktop" <<'EOF'
[Desktop Entry]
Exec=chromium %U
EOF
cat >"$tmp_dir/bin/chromium" <<'STUB'
#!/bin/bash
exit 99
STUB
chmod +x "$tmp_dir/bin/chromium"
printf 'power-saver\n' >"$PROFILE_FILE"
HOME="$tmp_dir/home" XDG_CONFIG_HOME="$tmp_dir/home/.config" \
  XDG_DATA_HOME="$tmp_dir/home/.local/share" XDG_DATA_DIRS="$tmp_dir/empty" \
  bash "$ROOT/bin/omarchy-launch-browser-prewarm"
[[ ! -e $pause_marker ]] || fail "rejected browser wrapper must not leave a pause marker"
pass "browser wrapper stays rejected without writing pause marker"

# 9. When a supported Chromium binary exists in /usr/bin, omarchy-launch-browser-prewarm
# exits cleanly in power-saver and writes the pause marker without launching it.
system_browser=""
for candidate in chromium google-chrome-stable brave brave-origin microsoft-edge-stable; do
  if [[ -x /usr/bin/$candidate ]]; then
    system_browser="/usr/bin/$candidate"
    break
  fi
done
if [[ -n $system_browser ]]; then
  rm -f "$tmp_dir/bin/chromium" "$pause_marker"
  cat >"$tmp_dir/home/.local/share/applications/chromium.desktop" <<EOF
[Desktop Entry]
Exec=$system_browser %U
EOF
  printf 'power-saver\n' >"$PROFILE_FILE"
  timeout 5 env HOME="$tmp_dir/home" XDG_CONFIG_HOME="$tmp_dir/home/.config" \
    XDG_DATA_HOME="$tmp_dir/home/.local/share" XDG_DATA_DIRS="$tmp_dir/empty" \
    PATH="$tmp_dir/bin:$ROOT/bin:/usr/bin:/bin" \
    bash "$ROOT/bin/omarchy-launch-browser-prewarm"
  [[ -f $pause_marker ]] || fail "omarchy-launch-browser-prewarm skips launch and records pause marker in power-saver"
  pass "omarchy-launch-browser-prewarm skips launch and records pause marker in power-saver"
else
  skip "no supported /usr/bin Chromium browser installed; skipping omarchy-launch-browser-prewarm power-saver check"
fi
