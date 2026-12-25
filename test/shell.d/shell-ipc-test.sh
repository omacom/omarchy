#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

require_command socat

test_tmp=$(mktemp -d)
server_pid=""
session_server_pid=""
cleanup() {
  [[ -z $SCRATCH_PID ]] || stop_scratch_shell
  [[ -n $server_pid ]] && kill "$server_pid" 2>/dev/null || true
  [[ -n $session_server_pid ]] && kill "$session_server_pid" 2>/dev/null || true
  rm -rf "$test_tmp"
}
trap cleanup EXIT

root_dir="$test_tmp/root"
run_dir="$test_tmp/run"
stub_bin="$test_tmp/bin"
mkdir -p "$root_dir/shell" "$run_dir" "$stub_bin"
touch "$root_dir/shell/shell.qml"
display="test-display"
calls="$test_tmp/qs-calls"

# qs is the fallback: it logs its arguments and answers with the display it was
# given, or hangs, or answers as a shell that is still starting.
cat >"$stub_bin/qs" <<'SH'
#!/bin/bash
printf '%s\n' "$*" >>"$QS_CALLS"
[[ -z ${QS_PATHS:-} ]] || printf '%s|%s\n' "$4" "$5" >>"$QS_PATHS"
if [[ -n ${QS_FAIL_PATH:-} && " $* " == *" -p $QS_FAIL_PATH "* ]]; then
  printf 'No running instances for "%s/shell.qml"\n' "$QS_FAIL_PATH"
  exit 255
fi
case $QS_MODE in
  hang) sleep 5 ;;
  starting) printf 'Not ready to accept queries yet.\n' ;;
  killed)
    printf 'No running instances for: handler result\n'
    exit 143
    ;;
  no-target)
    printf 'Target not found.\n'
    exit 255
    ;;
  *) printf 'from-qs on %s\n' "$WAYLAND_DISPLAY" ;;
esac
SH
chmod +x "$stub_bin/qs"

# An empty $display calls with no WAYLAND_DISPLAY at all, as callers from a
# stripped environment do.
shell_call() {
  local display_env=()
  [[ -n $display ]] && display_env=(WAYLAND_DISPLAY="$display")
  : >"$calls"
  env -u WAYLAND_DISPLAY PATH="$stub_bin:$PATH" OMARCHY_PATH="$root_dir" OMARCHY_CONF_FILE="$test_tmp/no-omarchy.conf" XDG_RUNTIME_DIR="${runtime:-$run_dir}" \
    "${display_env[@]}" QS_CALLS="$calls" QS_MODE="${qs_mode:-}" \
    OMARCHY_SHELL_IPC_TIMEOUT="${IPC_TIMEOUT:-2s}" "$ROOT/bin/omarchy-shell" "$@"
}

# qs ipc path: no shell socket in the runtime directory yet.

output=$(IPC_TIMEOUT=0.1s qs_mode=hang shell_call shell ping 2>&1) && fail "hung shell IPC returns a failure"
[[ $output == "omarchy-shell is not responding" ]] || fail "hung shell IPC reports that the shell is unresponsive" "$output"
pass "shell IPC calls time out when Quickshell is unresponsive"

# A starting shell answers on stdout and exits 0, so a ping reads it as up.
output=$(qs_mode=starting shell_call shell ping 2>&1) && fail "a starting shell answers IPC calls with a failure"
[[ $output == "omarchy-shell is not ready" ]] || fail "a starting shell reports that it is not ready" "$output"
pass "shell IPC calls fail while Quickshell is still starting"

qs_mode=starting shell_call -q shell ping >/dev/null 2>&1 || fail "quiet best-effort IPC calls tolerate a starting shell"
pass "quiet best-effort IPC calls tolerate a starting shell"

shell_call shell ping >/dev/null
[[ $(<"$calls") == "ipc -n -p $root_dir/shell call -- shell ping" ]] ||
  fail "shell IPC targets the newest live Quickshell instance of this config" "$(<"$calls")"
pass "shell IPC targets the newest live Quickshell instance of this config"

# Display recovery: qs matches instances by display.
display_run="$test_tmp/display-run"
mkdir -p "$display_run"

output=$(runtime="$display_run" display="" shell_call lock status 2>&1) && fail "shell ipc fails when no Wayland display exists"
[[ $output == "omarchy-shell is not running" && ! -s $calls ]] ||
  fail "shell ipc fails without starting qs when no Wayland display exists" "output: $output, calls: $(<"$calls")"
runtime="$display_run" display="" shell_call -q lock status && [[ ! -s $calls ]] ||
  fail "quiet shell ipc exits cleanly without starting qs when no Wayland display exists"
pass "shell ipc skips qs when no Wayland display exists"

touch "$display_run/wayland-1" "$display_run/wayland-1.lock"

output=$(runtime="$display_run" display="" shell_call omarchy.indicators refresh)
[[ $output == "from-qs on wayland-1" ]] || fail "shell ipc recovers a missing display" "$output"
pass "shell ipc recovers a missing display"

touch "$display_run/wayland-9"
output=$(runtime="$display_run" display=wayland-9 shell_call omarchy.indicators refresh)
[[ $output == "from-qs on wayland-9" ]] || fail "shell ipc keeps an existing display" "$output"
pass "shell ipc keeps an existing display"
rm "$display_run/wayland-9"

# A second Hyprland session leaves its display in the systemd user environment
# after it ends, and services started then must still reach the live shell.
output=$(runtime="$display_run" display=wayland-2 shell_call omarchy.indicators refresh)
[[ $output == "from-qs on wayland-1" ]] || fail "shell ipc recovers from a display whose socket is gone" "$output"
pass "shell ipc recovers from a display whose socket is gone"

# A display may be an absolute path to a socket outside the runtime directory.
mkdir -p "$test_tmp/elsewhere"
touch "$test_tmp/elsewhere/wayland-5"
output=$(runtime="$display_run" display="$test_tmp/elsewhere/wayland-5" shell_call omarchy.indicators refresh)
[[ $output == "from-qs on $test_tmp/elsewhere/wayland-5" ]] || fail "shell ipc keeps a live absolute display" "$output"
pass "shell ipc keeps a live absolute display"

# Socket path: the shell names its socket after its config and display, as
# omarchy-shell derives it.
socket=$(XDG_RUNTIME_DIR="$run_dir" WAYLAND_DISPLAY="$display" shell_ipc_socket "$root_dir")

# The fake shell replies as the mode file says, and logs each request with
# its separators made visible.
cat >"$test_tmp/responder" <<'SH'
#!/bin/bash
IFS= read -r -d $'\x1e' request
printf '%s\n' "${request//$'\x1f'/|}" >>"$REQUESTS"
case $(<"$MODE") in
  ok) printf 'OK\x1f%s\x1e' "answer to ${request//$'\x1f'/ }" ;;
  skip) printf 'SKIP\x1e' ;;
  hang) sleep 2 ;;
  close) ;;
  partial) printf 'OK\x1fpartial answer' ;;
esac
SH
chmod +x "$test_tmp/responder"

mode="$test_tmp/mode"
requests="$test_tmp/requests"
start_server() {
  MODE="$mode" REQUESTS="$requests" socat UNIX-LISTEN:"$socket",fork SYSTEM:"$test_tmp/responder" 2>/dev/null &
  server_pid=$!
  for _ in $(seq 50); do [[ -S $socket ]] && break; sleep 0.05; done
}
start_server

printf 'ok' >"$mode"
output=$(shell_call media next extra-arg)
[[ $output == "answer to media next extra-arg" ]] || fail "the shell answers over its socket" "got: $output"
[[ ! -s $calls ]] || fail "an answered call never starts qs ipc"
[[ $(tail -n1 "$requests") == "media|next|extra-arg" ]] || fail "arguments travel as separate fields" "got: $(tail -n1 "$requests")"
pass "the shell answers over its socket without starting qs ipc"

output=$(shell_call -q media next)
[[ -z $output ]] || fail "quiet calls print nothing" "got: $output"
pass "quiet calls over the socket print nothing"

printf 'skip' >"$mode"
output=$(shell_call nosuch ping)
[[ $output == "from-qs on $display" && -s $calls ]] || fail "a call the shell did not run goes to qs ipc" "got: $output"
pass "a call the shell did not run goes to qs ipc for its exact answer"

printf 'ok' >"$mode"
: >"$requests"
output=$(shell_call shell summon "$(printf 'a\x1fb')")
[[ $output == "from-qs on $display" && ! -s $requests ]] || fail "an argument holding a separator goes straight to qs ipc" "got: $output"
pass "an argument holding a separator goes straight to qs ipc"

printf 'hang' >"$mode"
output=$(IPC_TIMEOUT=0.5s shell_call shell ping 2>&1) && fail "a shell that never replies fails the call"
[[ $output == "omarchy-shell is not responding" && ! -s $calls ]] ||
  fail "a call that may have run is reported, not retried through qs ipc" "got: $output"
pass "a call that may have run is reported as unresponsive, not retried"

printf 'close' >"$mode"
output=$(shell_call shell ping 2>&1) && fail "a shell that closes without answering fails the call"
[[ $output == "omarchy-shell is not responding" && ! -s $calls ]] ||
  fail "a connection closed without an answer is reported, not retried" "got: $output"
pass "a connection closed without an answer is reported, not retried"

printf 'partial' >"$mode"
output=$(shell_call shell listPlugins 2>&1) && fail "a reply cut off before its end fails the call"
[[ $output == "omarchy-shell is not responding" && ! -s $calls ]] ||
  fail "a reply cut off before its end is reported, not taken or retried" "got: $output"
pass "a reply cut off before its end is reported, not taken or retried"

# SIGKILL leaves the socket file behind with nothing listening, as a crashed
# shell does; socat then never connects, so qs ipc may safely answer.
kill -9 "$server_pid"
wait "$server_pid" 2>/dev/null || true
server_pid=""
[[ -S $socket ]] || fail "a killed listener leaves its socket file behind"
output=$(shell_call shell ping)
[[ $output == "from-qs on $display" ]] || fail "a stale socket with nothing listening falls back to qs ipc" "got: $output"
pass "a stale socket with nothing listening falls back to qs ipc"

rm -f "$socket"
output=$(shell_call shell ping)
[[ $output == "from-qs on $display" ]] || fail "without the socket calls go through qs ipc" "got: $output"
pass "without the socket calls go through qs ipc"

# A call for a different display never reaches this shell's socket.
printf 'ok' >"$mode"
start_server
output=$(display="other-display" shell_call shell ping)
[[ $output == "from-qs on other-display" ]] || fail "a call for another display does not reach this shell's socket" "got: $output"
pass "a call for another display does not reach this shell's socket"

# After dev-link/dev-unlink (or omarchy channel set dev) before reboot, a
# caller using the configured install redirects to the running session shell
# once qs exits 255 with its no-instance diagnostic for the caller's path.
caller_root="$test_tmp/caller-root"
session_root="$test_tmp/Omarchy Dev"
scratch_root="$test_tmp/scratch-root"
conf_file="$test_tmp/omarchy.conf"
paths="$test_tmp/qs-paths"
mkdir -p "$caller_root/shell" "$session_root/shell" "$scratch_root/shell"
touch "$caller_root/shell/shell.qml" "$session_root/shell/shell.qml" "$scratch_root/shell/shell.qml"
printf 'export OMARCHY_PATH="%s"\n' "$caller_root" >"$conf_file"

cat >"$stub_bin/busctl" <<'SH'
#!/bin/bash
case ${BUSCTL_MODE:-ok} in
  hang) sleep 30 ;;
  fail) exit 1 ;;
  *) printf '{"type":"as","data":["HOME=/tmp","OMARCHY_PATH=%s"]}\n' "$SESSION_OMARCHY_PATH" ;;
esac
SH
chmod +x "$stub_bin/busctl"

session_call() {
  local target="$1"
  shift
  : >"$calls"
  : >"$paths"
  timeout "${WATCHDOG:-5}" env -u WAYLAND_DISPLAY PATH="$stub_bin:$PATH" OMARCHY_PATH="$target" OMARCHY_CONF_FILE="$conf_file" \
    SESSION_OMARCHY_PATH="${SESSION_OMARCHY_PATH:-$session_root}" BUSCTL_MODE="${BUSCTL_MODE:-ok}" \
    XDG_RUNTIME_DIR="$run_dir" WAYLAND_DISPLAY="$display" QS_CALLS="$calls" QS_PATHS="$paths" QS_FAIL_PATH="${QS_FAIL_PATH:-}" \
    QS_MODE="${qs_mode:-}" OMARCHY_SHELL_IPC_TIMEOUT="${IPC_TIMEOUT:-2s}" \
    "$ROOT/bin/omarchy-shell" "$@"
}

session_socket=$(XDG_RUNTIME_DIR="$run_dir" WAYLAND_DISPLAY="$display" shell_ipc_socket "$session_root")
MODE="$mode" REQUESTS="$requests" socat UNIX-LISTEN:"$session_socket",fork SYSTEM:"$test_tmp/responder" 2>/dev/null &
session_server_pid=$!
for _ in $(seq 50); do [[ -S $session_socket ]] && break; sleep 0.05; done

# 1) Configured caller tries its own qs first, then redirects to session shell socket (spaces safe) and preserves -q.
printf 'ok' >"$mode"
: >"$requests"
output=$(QS_FAIL_PATH="$caller_root/shell" session_call "$caller_root" notifications ping)
[[ $output == "answer to notifications ping" && $(<"$calls") == "ipc -n -p $caller_root/shell call -- notifications ping" ]] ||
  fail "configured caller redirects to session shell socket after caller qs misses" "output=$output calls=$(<"$calls")"
quiet_out=$(QS_FAIL_PATH="$caller_root/shell" session_call "$caller_root" -q omarchy.system-update clear 2>&1) ||
  fail "redirected quiet call succeeds"
[[ -z $quiet_out && $(tail -n1 "$requests") == "omarchy.system-update|clear" ]] ||
  fail "redirected quiet call reaches the session shell silently" "out=$quiet_out req=$(tail -n1 "$requests")"
for pair in \
  "lock lock" \
  "lock status" \
  "shell ping"; do
  read -r target method <<<"$pair"
  output=$(QS_FAIL_PATH="$caller_root/shell" session_call "$caller_root" "$target" "$method" 2>&1) ||
    fail "$target $method redirects to the session shell" "output=$output"
  [[ $output == "answer to $target $method" ]] ||
    fail "$target $method redirects to the session shell" "output=$output"
done
for entry in \
  "notifications|dismiss|Update ready" \
  "background|set|/tmp/my wall.png"; do
  IFS='|' read -r target method arg <<<"$entry"
  output=$(QS_FAIL_PATH="$caller_root/shell" session_call "$caller_root" "$target" "$method" "$arg" 2>&1) ||
    fail "$target $method forwards arguments to the session shell" "output=$output"
  [[ $output == "answer to $target $method $arg" && $(tail -n1 "$requests") == "$entry" ]] ||
    fail "$target $method forwards arguments as a single field" "output=$output req=$(tail -n1 "$requests")"
done
# A BASH_ENV that sources /etc/omarchy.conf (even when marked readonly) must not reset OMARCHY_PATH and loop on re-exec.
readonly_bash_env="$test_tmp/readonly-bash-env"
printf 'readonly BASH_ENV\nexport OMARCHY_PATH="%s"\n' "$caller_root" >"$readonly_bash_env"
output=$(BASH_ENV="$readonly_bash_env" QS_FAIL_PATH="$caller_root/shell" session_call "$caller_root" notifications ping)
[[ $output == "answer to notifications ping" && $(<"$calls") == "ipc -n -p $caller_root/shell call -- notifications ping" ]] ||
  fail "redirect succeeds without looping even when readonly BASH_ENV resets OMARCHY_PATH" "output=$output calls=$(<"$calls")"
pass "configured caller redirects all allowlisted session calls (including spaces, -q, and BASH_ENV)"

# 2) Working caller qs ipc keeps precedence even when a session socket exists on disk.
output=$(session_call "$caller_root" notifications ping)
[[ $output == "from-qs on $display" && $(<"$calls") == "ipc -n -p $caller_root/shell call -- notifications ping" ]] ||
  fail "working caller qs ipc keeps precedence over session redirect" "output=$output calls=$(<"$calls")"
pass "working caller qs ipc keeps precedence over session redirect"

# 3) A killed qs client (status 143, even with matching stdout prefix) never replays on the session shell.
: >"$requests"
output=$(qs_mode=killed session_call "$caller_root" notifications ping 2>&1) && status=0 || status=$?
(( status != 0 )) && [[ $output == "omarchy-shell is not running" && ! -s $requests ]] ||
  fail "killed qs client never replays request on the session shell" "status=$status output=$output req=$(<"$requests")"
pass "killed qs client never replays request on the session shell"

# 3b) Other qs exit 255 errors (without "No running instances for") never replay on the session shell.
: >"$requests"
output=$(qs_mode=no-target session_call "$caller_root" notifications ping 2>&1) && status=0 || status=$?
(( status != 0 )) && [[ $output == "omarchy-shell is not running" && ! -s $requests ]] ||
  fail "other qs 255 errors never replay on the session shell" "status=$status output=$output req=$(<"$requests")"
pass "other qs 255 errors never replay on the session shell"

# 4) Stale caller socket (E connect) redirects after caller qs misses.
caller_socket=$(XDG_RUNTIME_DIR="$run_dir" WAYLAND_DISPLAY="$display" shell_ipc_socket "$caller_root")
MODE="$mode" REQUESTS="$requests" socat UNIX-LISTEN:"$caller_socket",fork SYSTEM:"$test_tmp/responder" 2>/dev/null &
stale_pid=$!
for _ in $(seq 50); do [[ -S $caller_socket ]] && break; sleep 0.05; done
kill -9 "$stale_pid" 2>/dev/null || true
wait "$stale_pid" 2>/dev/null || true
[[ -S $caller_socket ]] || fail "stale caller socket fixture exists before redirect"
output=$(QS_FAIL_PATH="$caller_root/shell" session_call "$caller_root" notifications ping)
rm -f "$caller_socket"
[[ $output == "answer to notifications ping" ]] ||
  fail "stale caller socket redirects to session shell socket" "output=$output"
pass "stale caller socket redirects to session shell socket"

# 5) Unconfigured scratch/worktree paths and calls outside the allowlist never redirect while session listener is up.
: >"$requests"
output=$(QS_FAIL_PATH="$scratch_root/shell" session_call "$scratch_root" notifications ping 2>&1) && status=0 || status=$?
(( status != 0 )) && [[ $output == "omarchy-shell is not running" && ! -s $requests ]] ||
  fail "unconfigured scratch/worktree path stays isolated from the live session shell" "status=$status output=$output"
for pair in \
  "shell putBarWidget" \
  "shell enablePlugin" \
  "shell toggleBarTransparency" \
  "shell summon" \
  "omarchy.elsewhen refresh"; do
  read -r target method <<<"$pair"
  output=$(QS_FAIL_PATH="$caller_root/shell" session_call "$caller_root" "$target" "$method" 2>&1) && status=0 || status=$?
  (( status != 0 )) && [[ $output == "omarchy-shell is not running" && ! -s $requests ]] ||
    fail "$target $method stays outside the cross-tree redirect allowlist" "status=$status output=$output"
done
for pair in \
  "notifications dismissAll" \
  "lock unlock" \
  "omarchy.system-update check"; do
  read -r target method <<<"$pair"
  output=$(QS_FAIL_PATH="$caller_root/shell" session_call "$caller_root" "$target" "$method" 2>&1) && status=0 || status=$?
  (( status != 0 )) && [[ $output == "omarchy-shell is not running" && ! -s $requests ]] ||
    fail "unlisted method $target $method never redirects to the session shell" "status=$status output=$output"
done
output=$(QS_FAIL_PATH="$caller_root/shell" session_call "$caller_root" "notifications ping" extra 2>&1) && status=0 || status=$?
(( status != 0 )) && [[ $output == "omarchy-shell is not running" && ! -s $requests ]] ||
  fail "space-containing target never spoofs the redirect allowlist" "status=$status output=$output"
pass "unconfigured paths and non-allowlisted calls never redirect to the live session shell"

# 6) Trailing slash when session equals configured, plus failed or 30s-hung busctl (while session listener is up),
#    all fail cleanly without looping or waiting on a stalled bus.
: >"$requests"
output=$(SESSION_OMARCHY_PATH="$caller_root" QS_FAIL_PATH="$caller_root//shell" session_call "$caller_root/" notifications ping 2>&1) && status=0 || status=$?
(( status != 0 )) && [[ $(<"$calls") == "ipc -n -p $caller_root//shell call -- notifications ping" && ! -s $requests ]] ||
  fail "matching paths with trailing slash fail once without looping" "status=$status calls=$(<"$calls")"
output=$(BUSCTL_MODE=fail QS_FAIL_PATH="$caller_root/shell" session_call "$caller_root" notifications ping 2>&1) && status=0 || status=$?
(( status != 0 )) && [[ $output == "omarchy-shell is not running" && ! -s $requests ]] ||
  fail "failing busctl lookup falls back cleanly to not running" "status=$status output=$output"
# IPC timeout is 4s and stub sleeps 30s, so a 1.5s watchdog proves the lookup is capped well below the IPC timeout.
output=$(WATCHDOG=1.5 IPC_TIMEOUT=4s BUSCTL_MODE=hang QS_FAIL_PATH="$caller_root/shell" session_call "$caller_root" notifications ping 2>&1) && status=0 || status=$?
(( status == 1 )) && [[ $output == "omarchy-shell is not running" && ! -s $requests ]] ||
  fail "hung busctl lookup finishes without waiting on the bus" "status=$status output=$output"
pass "matching paths and failed or hung busctl lookups finish cleanly without waiting on the bus"

# 7) Redirect targets the exact session qs ipc path when session has no socket, and both-shells-down tries each tree once.
kill "$session_server_pid" 2>/dev/null || true
wait "$session_server_pid" 2>/dev/null || true
session_server_pid=""
rm -f "$session_socket"
printf -v expected_both 'ipc -n -p %s/shell call -- notifications ping\nipc -n -p %s/shell call -- notifications ping' "$caller_root" "$session_root"
printf -v expected_paths '%s/shell|call\n%s/shell|call' "$caller_root" "$session_root"
output=$(QS_FAIL_PATH="$caller_root/shell" session_call "$caller_root" notifications ping)
[[ $output == "from-qs on $display" && $(<"$calls") == "$expected_both" && $(<"$paths") == "$expected_paths" ]] ||
  fail "configured caller redirects to exact session qs ipc path as a single argument" "output=$output calls=$(<"$calls") paths=$(<"$paths")"
cat >"$stub_bin/qs" <<'SH2'
#!/bin/bash
printf '%s\n' "$*" >>"$QS_CALLS"
[[ -z ${QS_PATHS:-} ]] || printf '%s|%s\n' "$4" "$5" >>"$QS_PATHS"
printf 'No running instances for "%s/shell.qml"\n' "$4"
exit 255
SH2
chmod +x "$stub_bin/qs"
output=$(session_call "$caller_root" notifications ping 2>&1) && status=0 || status=$?
(( status == 1 )) && [[ $output == "omarchy-shell is not running" && $(<"$calls") == "$expected_both" && $(<"$paths") == "$expected_paths" ]] ||
  fail "both shells down reports not running after trying each tree once" "status=$status output=$output calls=$(<"$calls") paths=$(<"$paths")"
quiet_out=$(session_call "$caller_root" -q notifications ping 2>&1) ||
  fail "redirected quiet call exits 0 when both shells are down"
[[ -z $quiet_out && $(<"$calls") == "$expected_both" && $(<"$paths") == "$expected_paths" ]] ||
  fail "redirected quiet call tries both trees once and prints nothing" "out=$quiet_out calls=$(<"$calls") paths=$(<"$paths")"
pass "redirect via session qs ipc and both-shells-down normal/-q handling target both trees once without looping"
rm -f "$stub_bin/busctl"

run_node_test <<'JS'
const fs = require('fs')
const { execSync } = require('child_process')
const shellQml = fs.readFileSync(path.join(root, 'shell/shell.qml'), 'utf8')
const registry = fs.readFileSync(path.join(root, 'shell/Commons/IpcRegistry.qml'), 'utf8')

// Only handlers that register can answer over the socket, so every
// first-party one does; the registry's own bare handler is the reference for
// the functions a handler never exposes.
const bare = execSync(`grep -rln 'IpcHandler {' ${path.join(root, 'shell')} --include=*.qml || true`).toString().trim().split('\n').filter(Boolean)
assertDeepEqual(bare.map((f) => path.relative(root, f)).sort(), ['shell/Commons/IpcRegistry.qml', 'shell/Commons/ShellIpc.qml'], 'first-party IPC handlers register through ShellIpc')

// Declared functions are allowed by name: destroy() and other QObject
// methods are callable yet not enumerable, so subtracting builtins from what a
// call can reach would let them through.
assert(
  registry.includes('readonly property var builtins: functionNames(bareHandler)') &&
    /return builtins\.indexOf\(name\) === -1 && !\/Changed\$\/\.test\(name\)/.test(registry) &&
    registry.includes('if (declaredFunctions(handler).indexOf(method) === -1) return { ran: false }') &&
    registry.includes('handler[method].length !== args.length'),
  'the socket answers only declared functions with their exact argument count'
)
assert(
  shellQml.includes('+ Qt.md5(shell.omarchyPath + "/shell\\n" + Quickshell.env("WAYLAND_DISPLAY")).slice(0, 16) + ".sock"'),
  'the shell names its socket after its config and display, as omarchy-shell does'
)

// Each bar builds its own copy of a widget, so a target has a handler per
// monitor: only the first that wants it leads, and the next takes over when
// that one goes, as when its monitor is unplugged.
const leadsSource = registry.match(/function leads\(handler, revision\) \{[\s\S]*?\n  \}/)[0]
const leadsWith = (handlers) => new Function('handlers', `${leadsSource}; return leads`)(handlers)
const first = { target: 'omarchy.monitor' }
const second = { target: 'omarchy.monitor' }
const other = { target: 'omarchy.audio' }
const handlers = [first, second, other]
const leads = leadsWith(handlers)
assert(leads(first, 0) && !leads(second, 0) && leads(other, 0), 'the first handler for each target leads')
first.target = ''
assert(!leads(first, 0) && leads(second, 0), 'a handler that gives up its target lets the next lead')
first.target = 'omarchy.monitor'
handlers.splice(0, 1)
assert(leads(second, 0), 'the next handler takes over when the leader goes')
assert(!leads(first, 0), 'a handler the registry no longer knows does not lead')

// omarchy-shell hands every argument over the socket as text, and a bool
// parameter takes the text "false" as true, so no IPC function declares one:
// a flag arrives as "true" or "false" and is compared as text.
const qmlFiles = dir => fs.readdirSync(dir, { withFileTypes: true }).flatMap(entry =>
  entry.isDirectory() ? qmlFiles(path.join(dir, entry.name)) : entry.name.endsWith('.qml') ? [path.join(dir, entry.name)] : [])
const boolParams = qmlFiles(path.join(root, 'shell')).flatMap(file => {
  const source = fs.readFileSync(file, 'utf8')
  const found = []
  for (let at = source.indexOf('ShellIpc {'); at >= 0; at = source.indexOf('ShellIpc {', at + 1)) {
    let depth = 0, end = at
    for (let i = source.indexOf('{', at); i < source.length; i++) {
      if (source[i] === '{') depth++
      else if (source[i] === '}' && --depth === 0) { end = i; break }
    }
    for (const match of source.slice(at, end).matchAll(/function (\w+)\([^)]*:\s*bool\b/g))
      found.push(path.relative(root, file) + ' ' + match[1])
  }
  return found
})
assertDeepEqual(boolParams, [], 'no shell IPC function takes a bool, which the socket would hand over as text')

// OSD's IPC show() reports malformed JSON instead of claiming success, while
// valid JSON still opens the OSD and returns "ok".
const osdQml = fs.readFileSync(path.join(root, 'shell/plugins/osd/Osd.qml'), 'utf8')
const osdOpenSource = osdQml.match(/function open\(payloadJson\) \{[\s\S]*?\n  \}/)[0]
const osdIpcShowBody = osdQml.match(/ShellIpc \{[\s\S]*?function show\(payloadJson: string\): string \{([\s\S]*?)\n    \}/)[1]
let osdShows = 0
const osdOpen = new Function('show', `${osdOpenSource}; return open`)(() => { osdShows++ })
const osdIpcShow = new Function('root', 'payloadJson', osdIpcShowBody).bind(null, { open: osdOpen })
assertEqual(osdIpcShow('--help'), 'invalid payload: --help', 'osd IPC show rejects malformed JSON payloads')
assertEqual(osdShows, 0, 'osd IPC show does not open the OSD for malformed JSON')
assertEqual(osdIpcShow('{"message":"hi"}'), 'ok', 'osd IPC show accepts valid JSON payloads')
assertEqual(osdShows, 1, 'osd IPC show opens the OSD for valid JSON')
JS

# The same takeover in a real Quickshell: two ShellIpc handlers for one
# target, as two bars build, where only the first answers, the second takes
# over once the first is gone, and Quickshell never warns about the second.
if compositor_reachable && command -v quickshell >/dev/null; then
  ulimit -c 0 2>/dev/null || true
  takeover=$(mktemp -d)
  ln -s "$ROOT/shell/Commons" "$takeover/Commons"
  cp "$SHELL_TEST_DIR/fixtures/shell-ipc-takeover/shell.qml" "$takeover/shell.qml"
  output=$(timeout 10 quickshell -p "$takeover" --no-color 2>&1) || true
  rm -rf "$takeover"
  [[ $output == *"RESULT pass"* ]] || fail "a second ShellIpc for a target takes over when the first goes" "$output"
  [[ $output != *"will not be used"* ]] || fail "Quickshell does not warn about a second ShellIpc for a target" "$output"
  pass "a second ShellIpc for a target takes over when the first goes"
else
  skip "a second ShellIpc for a target takes over when the first goes (no compositor)"
fi

# A shell predating the Omarchy socket leaves every call to the real qs client.
if ! command -v qs >/dev/null; then
  skip "quickshell unavailable for IPC locale checks"
  exit 0
fi

export OMARCHY_PATH="$root_dir" OMARCHY_CONF_FILE="$test_tmp/no-omarchy.conf"
export XDG_RUNTIME_DIR="$display_run" WAYLAND_DISPLAY=wayland-1
export HOME="$test_tmp/home" PATH="$ROOT/bin:$PATH"
export QT_QPA_PLATFORM=offscreen QT_QPA_PLATFORMTHEME= QT_STYLE_OVERRIDE=
export QT_QUICK_BACKEND=software QS_DISABLE_FILE_WATCHER=1
mkdir -p "$HOME"
chmod 700 "$XDG_RUNTIME_DIR"
ulimit -c 0 2>/dev/null || true

cat >"$root_dir/shell/shell.qml" <<'QML'
import Quickshell
import Quickshell.Io

ShellRoot {
  IpcHandler {
    target: "shell"
    function ping(): string { return "ok" }
    function reply(value: string): string { return value }
    function putBarWidget(id: string, placement: string): string { return "ok" }
  }
}
QML

SCRATCH_ROOT="$root_dir"
SCRATCH_LOG="$test_tmp/server.log"
LC_ALL=C.UTF-8 qs -n -p "$root_dir/shell" >"$SCRATCH_LOG" 2>&1 &
SCRATCH_PID=$!
LC_ALL=C.UTF-8 wait_scratch_shell

for setting in LC_ALL=C LC_ALL=POSIX LANG=omarchy_MISSING.UTF-8 LC_{CTYPE,NUMERIC,TIME,COLLATE,MONETARY,MESSAGES,PAPER,NAME,ADDRESS,TELEPHONE,MEASUREMENT,IDENTIFICATION}=omarchy_MISSING.UTF-8; do
  output=$(env -u LC_ALL LANG=C.UTF-8 "$setting" omarchy-shell shell ping 2>"$test_tmp/errors") ||
    fail "IPC call succeeds with $setting" "$(<"$test_tmp/errors")"
  [[ $output == "ok" ]] || fail "IPC reply is clean with $setting" "$output"
  pass "IPC reply is clean with $setting"
done

# Bar placement captures stderr too, including any Bash startup warning from omarchy-shell.
output=$(env LC_ALL=omarchy_MISSING.UTF-8 omarchy-bar put omarchy.elsewhen --after omarchy.clock 2>"$test_tmp/errors") ||
  fail "bar put succeeds with an unavailable LC_ALL" "$(<"$test_tmp/errors")"
[[ $output == "omarchy.elsewhen is on the bar" ]] || fail "bar put survives an unavailable LC_ALL" "$output"
pass "bar put survives an unavailable LC_ALL"

payload="Lisboa — São Paulo — 東京"
output=$(LC_ALL=C "$ROOT/bin/omarchy-shell" shell reply "$payload")
[[ $output == $payload ]] || fail "IPC preserves Unicode arguments and replies" "$output"
pass "IPC preserves Unicode arguments and replies"

for target in shell missing; do
  output=$(LC_ALL=C "$ROOT/bin/omarchy-shell" "$target" missing 2>&1) &&
    fail "invalid IPC request still fails under C"
  [[ $output == "Function not found." || $output == "Target not found." ]] ||
    fail "invalid IPC request reports its exact error under C" "$output"
done
pass "invalid IPC requests still fail with their exact errors under C"

output=$(LC_ALL=C "$ROOT/bin/omarchy-shell" -q missing missing 2>&1)
[[ -z $output ]] || fail "quiet IPC errors stay silent under C" "$output"
pass "quiet IPC errors stay silent under C"
