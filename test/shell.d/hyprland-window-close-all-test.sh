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
if [[ -n ${WAIT_FOR_CLOSE_LOG:-} ]]; then
  until [[ -s $WAIT_FOR_CLOSE_LOG ]]; do
    sleep 0.05
  done
fi
SH
chmod +x "$mock_bin/omarchy-shell"

shutdown_log="$test_tmp/shutdown.log"
PATH="$mock_bin:$PATH" HYPRCTL_LOG="$shutdown_log" WAIT_FOR_CLOSE_LOG="$shutdown_log" \
  timeout 2s "$ROOT/bin/omarchy-hyprland-window-close-all" --wait || fail "shutdown dispatches window closes even when shell IPC is slow"
diff -u "$expected_log" "$shutdown_log" || fail "shutdown still closes windows and returns to the first workspace"
pass "shutdown dispatches window closes even when shell IPC is slow"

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

sleep 5 &
app_pid=$!
sleep 5 &
single_pid=$!
: >"$hyprctl_log"
TEST_CLIENTS="[{\"address\":\"0xabc\",\"pid\":$app_pid},{\"address\":\"0xdef\",\"pid\":$single_pid},{\"address\":\"0x123\",\"pid\":$app_pid}]" "$ROOT/bin/omarchy-hyprland-window-close-all" --quit-apps
grep -qxF -- '--batch dispatch hl.dsp.window.close({ window = "address:0xdef" })' "$hyprctl_log" || fail "quit-apps leaves a multi-window app's windows open"
wait "$app_pid"
(( $? == 143 )) || fail "quit-apps terminates a multi-window app as a whole"
kill "$single_pid"
pass "quit-apps quits a multi-window app as a whole and closes single windows"

sleep 5 &
left_pid=$!
sleep 5 &
single_pid=$!
: >"$hyprctl_log"
TEST_CLIENTS="[{\"address\":\"0xabc\",\"pid\":$left_pid},{\"address\":\"0xdef\",\"pid\":$single_pid},{\"address\":\"0x123\",\"pid\":$left_pid}]" "$ROOT/bin/omarchy-hyprland-window-close-all" --quit-apps --leave "$left_pid"
grep -qxF -- '--batch dispatch hl.dsp.window.close({ window = "address:0xdef" })' "$hyprctl_log" || fail "leave keeps the left app's windows open"
kill -KILL "$left_pid"
{ wait "$left_pid"; } 2>/dev/null
(( $? == 137 )) || fail "leave does not signal the left app"
kill "$single_pid"
pass "leave neither closes nor signals an app something else is quitting"

export HYPRCTL_LOG="$test_tmp/reject.log"
usage="Usage: omarchy-hyprland-window-close-all [--wait] [--quit-apps] [--leave <pid,...>]"
for args in "-h" "--help" "--wait --help" "--quit-apps --leave 1 --help"; do
  read -r -a argv <<<"$args"
  out=$("$ROOT/bin/omarchy-hyprland-window-close-all" "${argv[@]}" 2>"$test_tmp/err") ||
    fail "close-all $args exits 0"
  [[ $out == "$usage" && ! -s $test_tmp/err && ! -e $HYPRCTL_LOG ]] ||
    fail "close-all $args prints usage without closing windows"
done
pass "close-all prints usage for -h, --help, and --help after other options"

assert_rejected() {
  local out
  if out=$("$@" 2>"$test_tmp/err"); then
    fail "$* exits non-zero"
  fi
  [[ -z $out && $(cat "$test_tmp/err") == "$usage" && ! -e $HYPRCTL_LOG ]] ||
    fail "$* prints usage to stderr without closing windows"
}

for args in "--bogus-xyz extra1 extra2" "-- --help" "--wait --bogus" "--wait --wait" \
  "--quit-apps --quit-apps" "--leave" "--leave --wait" "--leave 1,x" "--leave 1 --leave 2"; do
  read -r -a argv <<<"$args"
  assert_rejected "$ROOT/bin/omarchy-hyprland-window-close-all" "${argv[@]}"
  assert_rejected "$ROOT/bin/omarchy" hyprland window close-all "${argv[@]}"
done
pass "direct and routed close-all reject unknown, extra, duplicate, and malformed arguments"
