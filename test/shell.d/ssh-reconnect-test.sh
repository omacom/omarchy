#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

require_command script

fns="$ROOT/default/bash/fns/ssh-reconnect"

# The behavior tests patch the 30-second drop threshold down to 2 seconds so
# they run quickly; make sure the marker they patch still exists. (Not 1:
# SECONDS is whole seconds, so a fast failure that crosses a second
# boundary would read as 1s elapsed and reconnect.)
grep -q 'SECONDS - started < 30' "$fns" ||
  fail "drop threshold marker exists for test patching"
pass "drop threshold marker exists for test patching"

# --- _ssh_interactive parsing ---

run_interactive() {
  bash -c "source '$fns'; _ssh_interactive \"\$@\"" _ "$@"
}

run_interactive -F /dev/null host || fail "plain destination is interactive"
pass "plain destination is interactive"

run_interactive -F /dev/null -p 2222 user@host || fail "separated option value is skipped"
pass "separated option value is skipped"

run_interactive -F /dev/null -4p2222 host || fail "glued option value is skipped"
pass "glued option value is skipped"

run_interactive -F /dev/null -L 8080:localhost:80 -o "ServerAliveInterval=5" host ||
  fail "forwarding and -o options are skipped"
pass "forwarding and -o options are skipped"

if run_interactive -F /dev/null -o "RemoteCommand=uptime" host; then
  fail "configured RemoteCommand is not interactive"
fi
pass "configured RemoteCommand is not interactive"

run_interactive -F /dev/null -o "RemoteCommand=none" host ||
  fail "explicit RemoteCommand none stays interactive"
pass "explicit RemoteCommand none stays interactive"

if run_interactive host uptime; then
  fail "remote command is not interactive"
fi
pass "remote command is not interactive"

if run_interactive -- host uptime; then
  fail "remote command after -- is not interactive"
fi
pass "remote command after -- is not interactive"

if run_interactive -p 2222; then
  fail "missing destination is not interactive"
fi
pass "missing destination is not interactive"

# --- reconnect behavior, run on a pty with a fake ssh ---

fake_dir=$(mktemp -d)
worker_pids=()
cleanup() {
  local pid
  for pid in "${worker_pids[@]}"; do
    kill "$pid" 2>/dev/null || true
  done
  rm -rf "$fake_dir"
}
trap cleanup EXIT

cat >"$fake_dir/ssh" <<'EOF'
#!/bin/bash
[[ $1 == "-G" ]] && { echo "remotecommand none"; exit 0; }
dir=${0%/*}
n=$(( $(cat "$dir/count" 2>/dev/null || echo 0) + 1 ))
read -r duration code <<<"$(sed -n "${n}p" "$dir/plan")"
[[ -n $duration && -n $code ]] || exit 99
printf '%s\n' "$n" >"$dir/count.tmp"
mv -f "$dir/count.tmp" "$dir/count"
sleep "$duration"
exit "$code"
EOF
chmod +x "$fake_dir/ssh"

cat >"$fake_dir/driver" <<EOF
PATH="$fake_dir:\$PATH"
source <(sed 's/< 30/< 2/' "$fns")
sleep() { :; }
ssh "\$@"
echo "rc=\$?"
EOF

# Each plan line is "<duration> <exit code>" for one fake ssh attempt.
# Uses a private per-case directory so the sleep-based cases run in parallel.
run_case_dir() {
  local dir="$1" plan="$2"
  shift 2
  mkdir -p "$dir"
  cp "$fake_dir/ssh" "$dir/ssh"
  cat >"$dir/driver" <<EOF
PATH="$dir:\$PATH"
source <(sed 's/< 30/< 2/' "$fns")
sleep() { :; }
ssh "\$@"
echo "rc=\$?"
EOF
  printf '%s\n' "$plan" >"$dir/plan"
  script -qec "bash '$dir/driver' $*" /dev/null | tr -d '\r' >"$dir/out"
}

disarm=$(printf '\e[?1000l\e[?1002l\e[?1003l\e[?1006l\e[?1004l\e[?25h')
leave_alt_screen=$(printf '\e7\e[?1049l')

# Launch all independent pty cases in parallel so the 2s thresholds overlap.
run_case_dir "$fake_dir/c7" "0 0" host & worker_pids+=("$!")
run_case_dir "$fake_dir/c1" "0 255" host & worker_pids+=("$!")
run_case_dir "$fake_dir/c2" $'2 255\n0 0' host & worker_pids+=("$!")
run_case_dir "$fake_dir/c3" $'2 255\n0 255\n0 0' host & worker_pids+=("$!")
run_case_dir "$fake_dir/c4" $'2 255\n0 0' host uptime & worker_pids+=("$!")
run_case_dir "$fake_dir/c6" $'2 255\n2 0' host & worker_pids+=("$!")
(
  mkdir -p "$fake_dir/c5"
  cp "$fake_dir/ssh" "$fake_dir/c5/ssh"
  cat >"$fake_dir/c5/driver" <<EOF
PATH="$fake_dir/c5:\$PATH"
source <(sed 's/< 30/< 2/' "$fns")
sleep() { :; }
ssh "\$@"
echo "rc=\$?"
EOF
  printf '%s\n' $'2 255\n0 0' >"$fake_dir/c5/plan"
  script -qec "bash '$fake_dir/c5/driver' host </dev/null" /dev/null | tr -d '\r' >"$fake_dir/c5/out"
) & worker_pids+=("$!")

# Ctrl-C must stop the loop, not just the in-flight attempt, and still disarm
# terminal modes. Only a real interactive shell reproduces the job-control
# process groups this depends on, so type the command, wait until the first
# retry attempt starts, then send ^C and wait for the prompt to return before
# reading the exit status. The retry would exit successfully on its own,
# so merely waiting for it cannot pass the interrupt check.
cat >"$fake_dir/rcfile" <<EOF
PATH="$fake_dir:\$PATH"
source <(sed 's/< 30/< 2/' "$fns")
sleep() { :; }
_test_prompt() {
  local rc=\$?
  [[ -e "$fake_dir/count" ]] && : >"$fake_dir/prompt-ready"
  return "\$rc"
}
PROMPT_COMMAND=_test_prompt
PS1='$ '
EOF

printf '%s\n' $'2 255\n10 0' >"$fake_dir/plan"
rm -f "$fake_dir/count" "$fake_dir/prompt-ready" "$fake_dir/done"
out_ctrlc=$({
  printf 'ssh host\n'
  for _ in {1..200}; do
    count=$(cat "$fake_dir/count" 2>/dev/null || true)
    (( ${count:-0} >= 2 )) && break
    command sleep 0.05
  done
  printf '\003'
  for _ in {1..200}; do
    [[ -e "$fake_dir/prompt-ready" ]] && break
    command sleep 0.05
  done
  printf 'echo DONE rc=$?; : >"%s"\n' "$fake_dir/done"
  for _ in {1..200}; do
    [[ -e "$fake_dir/done" ]] && break
    command sleep 0.05
  done
  printf 'exit\n'
} | env --default-signal=INT script -qec "bash --rcfile '$fake_dir/rcfile' -i" /dev/null | tr -d '\r')

for pid in "${worker_pids[@]}"; do
  wait "$pid" || fail "parallel ssh-reconnect worker exited cleanly"
done
worker_pids=()

out=$(cat "$fake_dir/c7/out")
[[ $out == *"$disarm"* && $out != *"$leave_alt_screen"* && $out == *"rc=0"* ]] ||
  fail "a clean SSH exit resets modes and keeps the primary screen" "$out"
pass "a clean SSH exit resets modes and keeps the primary screen"

out=$(cat "$fake_dir/c1/out")
[[ $out == *"$disarm"* ]] || fail "stray terminal modes are reset after ssh exits" "$out"
pass "stray terminal modes are reset after ssh exits"

[[ $out == *"$disarm$leave_alt_screen"* ]] ||
  fail "a fast 255 cleans up the alternate screen" "$out"
pass "a fast 255 cleans up the alternate screen"

[[ $out == *"rc=255"* ]] && (( $(cat "$fake_dir/c1/count") == 1 )) ||
  fail "fast connection failure does not reconnect" "$out"
pass "fast connection failure does not reconnect"

out=$(cat "$fake_dir/c2/out")
[[ $out == *"Connection lost"* ]] && [[ $out == *"rc=0"* ]] && (( $(cat "$fake_dir/c2/count") == 2 )) ||
  fail "dropped session reconnects" "$out"
pass "dropped session reconnects"

[[ $out == *"$disarm$leave_alt_screen"* ]] ||
  fail "a dropped session leaves the alternate screen" "$out"
pass "a dropped session leaves the alternate screen"

out=$(cat "$fake_dir/c6/out")
[[ ${out#*Connection lost} != *"$leave_alt_screen"* ]] ||
  fail "a reconnected session that exits cleanly leaves the alternate screen alone" "$out"
pass "a reconnected session that exits cleanly leaves the alternate screen alone"

out=$(cat "$fake_dir/c3/out")
[[ $out == *"rc=0"* ]] && (( $(cat "$fake_dir/c3/count") == 3 )) ||
  fail "reconnecting keeps retrying while the server is still down" "$out"
pass "reconnecting keeps retrying while the server is still down"

[[ ${out#*Connection lost} == *"$disarm$leave_alt_screen"* ]] ||
  fail "a retry that returns 255 quickly cleans up the alternate screen" "$out"
pass "a retry that returns 255 quickly cleans up the alternate screen"

out=$(cat "$fake_dir/c4/out")
[[ $out == *"rc=255"* ]] && (( $(cat "$fake_dir/c4/count") == 1 )) ||
  fail "remote command exiting 255 is not replayed" "$out"
pass "remote command exiting 255 is not replayed"

[[ $out == *"$disarm$leave_alt_screen"* ]] ||
  fail "a dropped remote command leaves the alternate screen" "$out"
pass "a dropped remote command leaves the alternate screen"

out=$(cat "$fake_dir/c5/out")
[[ $out == *"rc=255"* ]] && (( $(cat "$fake_dir/c5/count") == 1 )) ||
  fail "redirected stdin does not reconnect" "$out"
pass "redirected stdin does not reconnect"

after_lost=${out_ctrlc##*"Connection lost"}
[[ $out_ctrlc == *"Connection lost"* ]] && [[ $out_ctrlc == *"DONE rc=130"* ]] && [[ $after_lost == *"$disarm"* ]] && (( $(cat "$fake_dir/count") == 2 )) ||
  fail "Ctrl-C during a retry attempt stops the reconnect loop and disarms terminal modes" "$out_ctrlc"
pass "Ctrl-C during a retry attempt stops the reconnect loop and disarms terminal modes"
