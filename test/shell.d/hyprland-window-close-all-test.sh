#!/bin/bash

source "$(dirname "$0")/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

mock_bin="$test_tmp/bin"
hyprctl_log="$test_tmp/hyprctl.log"
mkdir -p "$mock_bin"

cat >"$mock_bin/hyprctl" <<'SH'
#!/bin/bash

if [[ $1 == "clients" ]]; then
  default_clients='[{"address":"0xabc"},{"address":"0xdef"}]'
  printf '%s\n' "${TEST_CLIENTS:-$default_clients}"
elif [[ $1 == "monitors" ]]; then
  default_monitors='[{"focused":true,"activeWorkspace":{"id":1},"specialWorkspace":{"id":0,"name":""}}]'
  printf '%s\n' "${TEST_MONITORS:-$default_monitors}"
elif [[ $1 == "activeworkspace" ]]; then
  default_workspace='{"id":1}'
  printf '%s\n' "${TEST_ACTIVE_WORKSPACE:-$default_workspace}"
else
  printf '%s\n' "$*" >>"$HYPRCTL_LOG"
fi
SH
chmod +x "$mock_bin/hyprctl"

PATH="$mock_bin:$PATH" HYPRCTL_LOG="$hyprctl_log" "$ROOT/bin/omarchy-hyprland-window-close-all"

expected_log="$test_tmp/expected.log"
cat >"$expected_log" <<'EOF'
--batch dispatch hl.dsp.window.close({ window = "address:0xabc" }) ; dispatch hl.dsp.window.close({ window = "address:0xdef" })
dispatch o.workspaces.focus(1)
EOF

diff -u "$expected_log" "$hyprctl_log" || fail "close-all batches window closes with the Lua dispatcher"
pass "close-all batches window closes with the Lua dispatcher"

cat >"$mock_bin/omarchy-shell" <<'SH'
#!/bin/bash
printf '%s\n' "$*" >>"${SHELL_LOG:-/dev/null}"
if [[ -n ${WAIT_FOR_CLOSE_LOG:-} ]]; then
  until [[ -s $WAIT_FOR_CLOSE_LOG ]]; do
    sleep 0.05
  done
fi
SH
chmod +x "$mock_bin/omarchy-shell"

shutdown_log="$test_tmp/shutdown.log"
shutdown_shell_log="$test_tmp/shutdown-shell.log"
PATH="$mock_bin:$PATH" HYPRCTL_LOG="$shutdown_log" SHELL_LOG="$shutdown_shell_log" WAIT_FOR_CLOSE_LOG="$shutdown_log" \
  timeout 2s "$ROOT/bin/omarchy-hyprland-window-close-all" --wait || fail "shutdown dispatches window closes even when shell IPC is slow"
diff -u "$expected_log" "$shutdown_log" || fail "shutdown still closes windows and returns to the first workspace"
grep -Fxq -- "-q shell hideAll" "$shutdown_shell_log" || fail "close-all dismisses shell overlays"
pass "shutdown dispatches window closes even when shell IPC is slow"

ws_log="$test_tmp/ws-hyprctl.log"
ws_shell_log="$test_tmp/ws-shell.log"
ws_expected="$test_tmp/ws-expected.log"
TEST_MONITORS='[{"focused":true,"activeWorkspace":{"id":2},"specialWorkspace":{"id":0,"name":""}}]' \
TEST_CLIENTS='[{"address":"0x111","workspace":{"id":1}},{"address":"0x222","workspace":{"id":2}},{"address":"0x333","workspace":{"id":3}},{"address":"0x444","workspace":{"id":2}}]' \
  PATH="$mock_bin:$PATH" HYPRCTL_LOG="$ws_log" SHELL_LOG="$ws_shell_log" "$ROOT/bin/omarchy-hyprland-window-close-all" --workspace || fail "workspace close succeeds"
cat >"$ws_expected" <<'EOF'
--batch dispatch hl.dsp.window.close({ window = "address:0x222" }) ; dispatch hl.dsp.window.close({ window = "address:0x444" })
EOF
diff -u "$ws_expected" "$ws_log" || fail "--workspace closes only active workspace windows and stays on it"
[[ ! -s $ws_shell_log ]] || fail "--workspace leaves shell overlays open" "$(cat "$ws_shell_log")"
pass "--workspace closes only active workspace windows and leaves overlays and other workspaces alone"

special_log="$test_tmp/special-hyprctl.log"
special_expected="$test_tmp/special-expected.log"
TEST_MONITORS='[{"focused":true,"activeWorkspace":{"id":2},"specialWorkspace":{"id":-99,"name":"special:scratchpad"}}]' \
TEST_CLIENTS='[{"address":"0x222","workspace":{"id":2,"name":"2"}},{"address":"0x555","workspace":{"id":-99,"name":"special:scratchpad"}}]' \
  PATH="$mock_bin:$PATH" HYPRCTL_LOG="$special_log" "$ROOT/bin/omarchy-hyprland-window-close-all" --workspace || fail "special workspace close succeeds"
cat >"$special_expected" <<'EOF'
--batch dispatch hl.dsp.window.close({ window = "address:0x555" })
EOF
diff -u "$special_expected" "$special_log" || fail "--workspace closes only open special workspace windows and leaves workspace 2 open"
pass "--workspace prioritizes open specialWorkspace on focused monitor"

export PATH="$mock_bin:$PATH" HYPRCTL_LOG="$hyprctl_log"
sleep 0.2 &
first_pid=$!
sleep 0.4 &
second_pid=$!
export TEST_CLIENTS="[{\"address\":\"0xabc\",\"pid\":$first_pid},{\"address\":\"0xdef\",\"pid\":$second_pid},{\"address\":\"0x123\",\"pid\":$first_pid}]"
timeout 1s "$ROOT/bin/omarchy-hyprland-window-close-all" --wait || fail "waiting succeeds"
! kill -0 "$first_pid" 2>/dev/null || fail "wait includes first application"
! kill -0 "$second_pid" 2>/dev/null || fail "wait includes last application"
pass "wait follows application exits, including multiple windows from one process"

# A desktop without clients must not start an unfiltered process wait.
TEST_CLIENTS='[]' timeout 1s "$ROOT/bin/omarchy-hyprland-window-close-all" --wait || fail "empty desktop exits immediately"
pass "empty desktop exits immediately"

TEST_CLIENTS="[{\"address\":\"0xabc\",\"pid\":$first_pid},{\"address\":\"0xdef\",\"pid\":0},{\"address\":\"0x123\"}]" timeout 1s "$ROOT/bin/omarchy-hyprland-window-close-all" --wait || fail "already exited and missing PIDs succeed"
pass "already exited and missing PIDs succeed"

export HYPRCTL_LOG="$test_tmp/reject.log"
usage="Usage: omarchy-hyprland-window-close-all [--wait] [--workspace]"
for args in "-h" "--help" "--wait --help" "--workspace --help"; do
  read -r -a argv <<<"$args"
  out=$("$ROOT/bin/omarchy-hyprland-window-close-all" "${argv[@]}" 2>"$test_tmp/err") ||
    fail "close-all $args exits 0"
  [[ $out == "$usage" && ! -s $test_tmp/err && ! -e $HYPRCTL_LOG ]] ||
    fail "close-all $args prints usage without closing windows"
done
pass "close-all prints usage for -h, --help, --wait --help, and --workspace --help"

assert_rejected() {
  local out
  if out=$("$@" 2>"$test_tmp/err"); then
    fail "$* exits non-zero"
  fi
  [[ -z $out && $(cat "$test_tmp/err") == "$usage" && ! -e $HYPRCTL_LOG ]] ||
    fail "$* prints usage to stderr without closing windows"
}

for args in "--bogus-xyz extra1 extra2" "-- --help" "--wait --bogus" "--wait --wait" "--workspace --workspace"; do
  read -r -a argv <<<"$args"
  assert_rejected "$ROOT/bin/omarchy-hyprland-window-close-all" "${argv[@]}"
  assert_rejected "$ROOT/bin/omarchy" hyprland window close-all "${argv[@]}"
done
pass "direct and routed close-all reject unknown, extra, and duplicate arguments"

# Coordinate process lifetimes with signals rather than wall-clock sleeps so
# slow CI VMs cannot race pidwait before or during the command.
tail -f /dev/null &
ws_pid=$!
tail -f /dev/null &
other_pid=$!
ws_wait_log="$test_tmp/ws-wait-hyprctl.log"
trap 'kill -TERM "$ws_pid" "$other_pid" 2>/dev/null || true; rm -rf "$test_tmp"' EXIT
TEST_MONITORS='[]' \
TEST_ACTIVE_WORKSPACE='{"id":2}' \
TEST_CLIENTS="[{\"address\":\"0x111\",\"pid\":$other_pid,\"workspace\":{\"id\":1}},{\"address\":\"0x222\",\"pid\":$ws_pid,\"workspace\":{\"id\":2}}]" \
HYPRCTL_LOG="$ws_wait_log" \
  timeout 10s "$ROOT/bin/omarchy-hyprland-window-close-all" --workspace --wait &
cmd_pid=$!

deadline=$((SECONDS + 5))
while (( SECONDS < deadline )); do
  [[ -s $ws_wait_log ]] && break
  kill -0 "$cmd_pid" 2>/dev/null || break
  sleep 0.05
done
[[ -s $ws_wait_log ]] || fail "--workspace --wait dispatches close batch"
kill -0 "$cmd_pid" 2>/dev/null || fail "--workspace --wait stays blocked until active workspace process exits"

kill -TERM "$ws_pid" 2>/dev/null || true
wait "$cmd_pid" || fail "--workspace --wait ignores processes on other workspaces"
! kill -0 "$ws_pid" 2>/dev/null || fail "--workspace --wait completes after active workspace process exits"
kill -0 "$other_pid" 2>/dev/null || fail "--workspace --wait leaves other workspace process running"
kill -TERM "$other_pid" 2>/dev/null || true
wait "$other_pid" 2>/dev/null || true
pass "--workspace --wait waits only for processes on the active workspace"
