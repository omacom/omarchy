#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_dir=$(mktemp -d)
trap 'rm -rf "$test_dir"' EXIT

runtime_dir="$test_dir/run"
stub_bin="$test_dir/bin"
mkdir -p "$runtime_dir" "$stub_bin"

# A bound AF_UNIX socket outlives the process that bound it, which is exactly the
# corpse a dead compositor leaves behind. Binding one is the only way to get a
# file that passes -S, and the sandboxes this guard exists for are the ones that
# deny it, so treat the fixture as optional rather than fail there.
socket_bound=1
if command -v python3 >/dev/null; then
  python3 -c 'import socket, sys; socket.socket(socket.AF_UNIX).bind(sys.argv[1])' \
    "$runtime_dir/wayland-1" 2>/dev/null || socket_bound=0
else
  socket_bound=0
fi

attempts_log="$test_dir/hyprctl-attempts"

stub_hyprctl() {
  : >"$attempts_log"
  cat >"$stub_bin/hyprctl" <<STUB
#!/bin/bash
echo asked >>"$attempts_log"
exit $1
STUB
  chmod +x "$stub_bin/hyprctl"
}

# Answers only from the second query on, the way Hyprland behaves while it is
# busy reconfiguring outputs.
stub_flaky_hyprctl() {
  : >"$attempts_log"
  cat >"$stub_bin/hyprctl" <<STUB
#!/bin/bash
echo asked >>"$attempts_log"
(( \$(grep -c asked "$attempts_log") > 1 ))
STUB
  chmod +x "$stub_bin/hyprctl"
}

attempts() {
  grep -c asked "$attempts_log" || true
}

# The guard exits the shell it runs in, so run it in a child and report back what
# it did: the skip line, or the core limit it left behind for Quickshell.
run_guard() {
  env "$@" PATH="$stub_bin:$PATH" bash -c '
    source "$1/base-test.sh"
    ulimit -c unlimited 2>/dev/null || true
    require_compositor "sample runtime test"
    printf "launched with core limit %s\n" "$(ulimit -c)"
  ' bash "$SHELL_TEST_DIR" 2>&1 || printf 'guard exited %s\n' "$?"
}

skipped="ok - no Wayland compositor; skipping sample runtime test # SKIP"

output=$(run_guard -u WAYLAND_DISPLAY XDG_RUNTIME_DIR="$runtime_dir")
[[ $output == "$skipped" ]] || fail "guard skips without a display" "$output"
pass "guard skips without a display"

# The sandbox shape from the bug report: the variable comes through, the runtime
# directory does not.
output=$(run_guard WAYLAND_DISPLAY=wayland-1 XDG_RUNTIME_DIR="$test_dir/blocked")
[[ $output == "$skipped" ]] || fail "guard skips when the socket is unreachable" "$output"
pass "guard skips when the socket is unreachable"

# Non-compositor test files scrub ambient desktop, compositor, and D-Bus
# session variables so host session state cannot leak into commands under test.
cat >"$test_dir/scrub-env-test.sh" <<SH
#!/bin/bash
set -euo pipefail
source "$SHELL_TEST_DIR/base-test.sh"
printf '%s\n' \
  "\${HYPRLAND_INSTANCE_SIGNATURE-unset}" \
  "\${WAYLAND_DISPLAY-unset}" \
  "\${SWAYSOCK-unset}" \
  "\${I3SOCK-unset}" \
  "\${XDG_CURRENT_DESKTOP-unset}" \
  "\${XDG_SESSION_DESKTOP-unset}" \
  "\${XDG_SESSION_TYPE-unset}" \
  "\${DBUS_SESSION_BUS_ADDRESS-unset}"
SH
scrub_output=$(
  env \
    -u OMARCHY_TEST_USE_LIVE_COMPOSITOR \
    HYPRLAND_INSTANCE_SIGNATURE=hostleak \
    WAYLAND_DISPLAY=wayland-99 \
    SWAYSOCK=/nonexistent/sway.sock \
    I3SOCK=/nonexistent/i3.sock \
    XDG_CURRENT_DESKTOP=Hyprland \
    XDG_SESSION_DESKTOP=Hyprland \
    XDG_SESSION_TYPE=wayland \
    DBUS_SESSION_BUS_ADDRESS=unix:path=/nonexistent/bus \
    "$BASH" "$test_dir/scrub-env-test.sh" 2>&1
)
expected_scrub=$(printf 'unset\n%.0s' {1..8})
[[ $scrub_output == "$expected_scrub" ]] ||
  fail "base-test.sh scrubs ambient desktop and D-Bus session variables for non-compositor tests" "$scrub_output"
pass "base-test.sh scrubs ambient desktop and D-Bus session variables for non-compositor tests"

scrub_zero_output=$(
  env \
    OMARCHY_TEST_USE_LIVE_COMPOSITOR=0 \
    HYPRLAND_INSTANCE_SIGNATURE=hostleak \
    WAYLAND_DISPLAY=wayland-99 \
    SWAYSOCK=/nonexistent/sway.sock \
    I3SOCK=/nonexistent/i3.sock \
    XDG_CURRENT_DESKTOP=Hyprland \
    XDG_SESSION_DESKTOP=Hyprland \
    XDG_SESSION_TYPE=wayland \
    DBUS_SESSION_BUS_ADDRESS=unix:path=/nonexistent/bus \
    "$BASH" "$test_dir/scrub-env-test.sh" 2>&1
)
[[ $scrub_zero_output == "$expected_scrub" ]] ||
  fail "base-test.sh scrubs compositor and D-Bus variables when OMARCHY_TEST_USE_LIVE_COMPOSITOR=0" "$scrub_zero_output"
pass "base-test.sh scrubs compositor and D-Bus variables when OMARCHY_TEST_USE_LIVE_COMPOSITOR=0"

# Opting into the live compositor preserves compositor and D-Bus variables for
# non-compositor test files that have optional live checks (e.g. shell-ipc-test.sh),
# while still scrubbing ambient desktop-session identifiers.
live_opt_in_output=$(
  env \
    OMARCHY_TEST_USE_LIVE_COMPOSITOR=1 \
    HYPRLAND_INSTANCE_SIGNATURE=live-sig \
    WAYLAND_DISPLAY=wayland-1 \
    SWAYSOCK=/nonexistent/sway.sock \
    I3SOCK=/nonexistent/i3.sock \
    XDG_CURRENT_DESKTOP=Hyprland \
    XDG_SESSION_DESKTOP=Hyprland \
    XDG_SESSION_TYPE=wayland \
    DBUS_SESSION_BUS_ADDRESS=unix:path=/tmp/live-bus \
    "$BASH" "$test_dir/scrub-env-test.sh" 2>&1
)
expected_live_opt_in=$(printf '%s\n' live-sig wayland-1 unset unset unset unset unset unix:path=/tmp/live-bus)
[[ $live_opt_in_output == "$expected_live_opt_in" ]] ||
  fail "base-test.sh preserves compositor and D-Bus variables when OMARCHY_TEST_USE_LIVE_COMPOSITOR=1" "$live_opt_in_output"
pass "base-test.sh preserves compositor and D-Bus variables when OMARCHY_TEST_USE_LIVE_COMPOSITOR=1"

# A non-compositor test that embeds require_compositor inside a backslash-quoted
# heredoc still scrubs all ambient desktop, compositor, and D-Bus variables.
cat >"$test_dir/heredoc-backslash-test.sh" <<SH
#!/bin/bash
set -euo pipefail
source "$SHELL_TEST_DIR/base-test.sh"
cat >/dev/null <<\\EOF
require_compositor "inside backslash-quoted heredoc"
EOF
printf '%s\n' \
  "\${HYPRLAND_INSTANCE_SIGNATURE-unset}" \
  "\${WAYLAND_DISPLAY-unset}" \
  "\${SWAYSOCK-unset}" \
  "\${I3SOCK-unset}" \
  "\${XDG_CURRENT_DESKTOP-unset}" \
  "\${XDG_SESSION_DESKTOP-unset}" \
  "\${XDG_SESSION_TYPE-unset}" \
  "\${DBUS_SESSION_BUS_ADDRESS-unset}"
SH
backslash_output=$(
  env \
    -u OMARCHY_TEST_USE_LIVE_COMPOSITOR \
    HYPRLAND_INSTANCE_SIGNATURE=hostleak \
    WAYLAND_DISPLAY=wayland-99 \
    SWAYSOCK=/nonexistent/sway.sock \
    I3SOCK=/nonexistent/i3.sock \
    XDG_CURRENT_DESKTOP=Hyprland \
    XDG_SESSION_DESKTOP=Hyprland \
    XDG_SESSION_TYPE=wayland \
    DBUS_SESSION_BUS_ADDRESS=unix:path=/nonexistent/bus \
    "$BASH" "$test_dir/heredoc-backslash-test.sh" 2>&1
)
[[ $backslash_output == "$expected_scrub" ]] ||
  fail "base-test.sh ignores require_compositor inside backslash-quoted heredocs" "$backslash_output"
pass "base-test.sh ignores require_compositor inside backslash-quoted heredocs"

# A compositor test with herestrings and arithmetic shifts before
# require_compositor preserves compositor/D-Bus variables while scrubbing
# ambient desktop-session identifiers.
cat >"$test_dir/comp-after-shift-test.sh" <<SH
#!/bin/bash
set -euo pipefail
source "$SHELL_TEST_DIR/base-test.sh"
cat >/dev/null <<<"literal"
shift_val=\$(( 1 << 4 ))
(( shift_val == 16 )) || exit 1
printf '%s\n' \
  "\${HYPRLAND_INSTANCE_SIGNATURE-unset}" \
  "\${WAYLAND_DISPLAY-unset}" \
  "\${DBUS_SESSION_BUS_ADDRESS-unset}" \
  "\${XDG_CURRENT_DESKTOP-unset}" \
  "\${XDG_SESSION_DESKTOP-unset}" \
  "\${XDG_SESSION_TYPE-unset}" \
  "\${SWAYSOCK-unset}" \
  "\${I3SOCK-unset}"
exit 0
require_compositor "after herestring and arithmetic shift"
SH
comp_shift_output=$(
  env \
    -u OMARCHY_TEST_USE_LIVE_COMPOSITOR \
    OMARCHY_TEST_HEADLESS_ACTIVE=1 \
    HYPRLAND_INSTANCE_SIGNATURE=headless-sig \
    WAYLAND_DISPLAY=wayland-7 \
    DBUS_SESSION_BUS_ADDRESS=unix:path=/tmp/headless-bus \
    XDG_CURRENT_DESKTOP=Hyprland \
    XDG_SESSION_DESKTOP=Hyprland \
    XDG_SESSION_TYPE=wayland \
    SWAYSOCK=/nonexistent/sway.sock \
    I3SOCK=/nonexistent/i3.sock \
    "$BASH" "$test_dir/comp-after-shift-test.sh" 2>&1
)
expected_comp_shift=$(printf '%s\n' headless-sig wayland-7 unix:path=/tmp/headless-bus unset unset unset unset unset)
[[ $comp_shift_output == "$expected_comp_shift" ]] ||
  fail "base-test.sh preserves compositor and D-Bus variables across herestrings and arithmetic shifts" "$comp_shift_output"
pass "base-test.sh preserves compositor and D-Bus variables across herestrings and arithmetic shifts"

# Everything below needs a socket to stand in for a live or abandoned compositor.
if (( ! socket_bound )); then
  skip "cannot bind a Unix socket here; skipping the cases that need one"
  exit 0
fi

# Hyprland can miss a single query mid-reconfigure, so only a compositor that
# stays silent counts as gone.
stub_hyprctl 1
output=$(run_guard WAYLAND_DISPLAY=wayland-1 XDG_RUNTIME_DIR="$runtime_dir" HYPRLAND_INSTANCE_SIGNATURE=test)
[[ $output == "$skipped" ]] || fail "guard skips when the compositor stopped answering" "$output"
pass "guard skips when the compositor stopped answering"

[[ $(attempts) == 3 ]] || fail "guard retries a silent compositor before giving up" "asked $(attempts) times"
pass "guard retries a silent compositor before giving up"

stub_flaky_hyprctl
output=$(run_guard WAYLAND_DISPLAY=wayland-1 XDG_RUNTIME_DIR="$runtime_dir" HYPRLAND_INSTANCE_SIGNATURE=test)
[[ $output == "launched with core limit 0" ]] || fail "guard rides out a missed query" "$output"
pass "guard rides out a missed query"

# Without a signature there is nothing to ask, and a live socket is all the
# evidence there is: run rather than skip real coverage.
stub_hyprctl 1
output=$(run_guard -u HYPRLAND_INSTANCE_SIGNATURE WAYLAND_DISPLAY=wayland-1 XDG_RUNTIME_DIR="$runtime_dir")
[[ $output == "launched with core limit 0" ]] || fail "guard runs when hyprctl cannot be asked" "$output"
pass "guard runs when hyprctl cannot be asked"

[[ $(attempts) == 0 ]] || fail "guard leaves hyprctl alone without a signature" "asked $(attempts) times"
pass "guard leaves hyprctl alone without a signature"

# Quickshell aborts if the compositor disappears mid-run, so the tests it is
# about to launch must not be able to dump core.
stub_hyprctl 0
output=$(run_guard WAYLAND_DISPLAY=wayland-1 XDG_RUNTIME_DIR="$runtime_dir" HYPRLAND_INSTANCE_SIGNATURE=test)
[[ $output == "launched with core limit 0" ]] || fail "guard runs with core dumps disabled" "$output"
pass "guard runs with core dumps disabled"
