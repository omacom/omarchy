#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

run_node_test <<'JS'
const model = requireFromRoot('shell/plugins/panels/adduser/AddUserModel.js')

assertEqual(JSON.stringify(model.parseEvent('ask 3')), '{"kind":"ask","value":3}', 'ask carries existing people count')
assertEqual(JSON.stringify(model.parseEvent('disklock 1')), '{"kind":"disklock","value":1}', 'disklock carries count')
assertEqual(JSON.stringify(model.parseEvent('ask 99')), '{"kind":"ask","value":99}', 'people count beyond 32 is accepted and clamped visually')
assertEqual(model.parseEvent('ask -1'), null, 'negative people count is dropped')
assertEqual(JSON.stringify(model.parseEvent('hello encrypted')), '{"kind":"hello","value":"encrypted"}', 'hello encrypted parses')
assertEqual(model.parseEvent('hello sideways'), null, 'unknown hello mode is dropped')
assertEqual(JSON.stringify(model.parseEvent('name taken')), '{"kind":"name","value":"taken"}', 'name taken parses')
assertEqual(JSON.stringify(model.parseEvent('password opens-disk')), '{"kind":"password","value":"opens-disk"}', 'password opens-disk parses')
assertEqual(JSON.stringify(model.parseEvent('confirm mismatch')), '{"kind":"confirm","value":"mismatch"}', 'confirm mismatch parses')
assertEqual(JSON.stringify(model.parseEvent('step key')), '{"kind":"step","value":"key"}', 'work step parses')
assertEqual(JSON.stringify(model.parseEvent('done')), '{"kind":"done","value":""}', 'bare done parses')
assertEqual(model.parseEvent('done extra'), null, 'bare event with extra value is dropped')
assertEqual(JSON.stringify(model.parseEvent('fail no-room')), '{"kind":"fail","value":"no-room"}', 'coded failure parses')
assertEqual(JSON.stringify(model.parseEvent('fail luks1')), '{"kind":"fail","value":"luks1"}', 'alphanumeric failure code (luks1) parses')
assertEqual(model.parseEvent('fail <b>'), null, 'non-code failure is dropped')
assertEqual(model.parseEvent('sudo chatter line'), null, 'tool chatter is dropped')

assertEqual(model.sanitizeUsername('Ada_Lovelace!'), 'ada_lovelace', 'username lowercases and strips invalid characters')
assertEqual(model.sanitizeUsername('123ada'), 'ada', 'username drops leading digits')
assertEqual(model.validDemoScenario('auto'), 'auto', 'auto demo scenario is accepted')
assertEqual(model.validDemoScenario('evil;rm'), '', 'invalid demo scenario is rejected')
assertEqual(model.stepProgress('account'), 0.3, 'account step progress')
assertEqual(model.stepProgress('key'), 0.7, 'key step progress')
assertEqual(model.stepProgress('done'), 1.0, 'done progress')
JS

pass "adduser panel event model"

# Demo broker exercises the full wire protocol without touching root or LUKS.
unfinished_out=$("$ROOT/bin/omarchy-user-add" panel --demo unfinished)
[[ $unfinished_out == "unfinished" ]] || fail "unfinished demo emits unfinished" "$unfinished_out"

plain_out=$(printf '%s\n' "mypw" "name ada" "password hunter2!" "password goodpass" "confirm wrongpass" "password goodpass" "confirm goodpass" "commit standard" |
  "$ROOT/bin/omarchy-user-add" panel --demo plain)
expected_plain=$'ask 3\nhello plain\nname ok\npassword used\npassword ok\nconfirm mismatch\npassword ok\nconfirm ok\nstep account\nstep login\ndone'
[[ $plain_out == "$expected_plain" ]] || fail "plain demo broker follows wire protocol" "got:\n$plain_out"

disklock_out=$(printf '%s\n' "confirm-disklock" "wrong" "mypw" "name root" "name ada" "password short" "password goodpass" "confirm goodpass" "commit admin" |
  "$ROOT/bin/omarchy-user-add" panel --demo disklock)
expected_dl=$'disklock 3\nask 3\nwrong\nhello encrypted\nname taken\nname ok\npassword short\npassword ok\nconfirm ok\nstep account\nstep disklock\nstep key\nstep login\ndone'
[[ $disklock_out == "$expected_dl" ]] || fail "disklock demo broker follows wire protocol" "got:\n$disklock_out"

pass "omarchy-user-add panel demo broker protocol"

# Production panel broker: must exit immediately when the privileged helper
# exits (never hang waiting on open stdin) and forward explicit Disk Lock
# confirmation only when the user confirmed it.
tmpdir=$(mktemp -d)
trap 'rm -rf "$tmpdir"' EXIT
mock_bin="$tmpdir/bin"
mkdir -p "$mock_bin"
args_log="$tmpdir/helper-args"

cat >"$mock_bin/omarchy-user-list" <<'SH'
#!/bin/bash
printf 'alice\nbob\n'
SH
cat >"$mock_bin/omarchy-luks-tpm2" <<'SH'
#!/bin/bash
[[ ${MOCK_DISKLOCK:-0} == 1 ]]
SH
cat >"$mock_bin/id" <<'SH'
#!/bin/bash
if [[ ${1:-} == "-nG" ]]; then
  echo "alice ${MOCK_GROUPS-wheel}"
else
  exec /usr/bin/id "$@"
fi
SH
cat >"$mock_bin/setsid" <<'SH'
#!/bin/bash
shift # -w
exec "$@"
SH
cat >"$mock_bin/sudo" <<'SH'
#!/bin/bash
while [[ $# -gt 0 ]]; do
  case "$1" in
    -S) shift ;;
    -p) shift 2 ;;
    -v)
      IFS= read -r pw || exit 1
      [[ ${MOCK_CACHED_SUDO:-0} == 1 || $pw == "secret" ]]
      exit $?
      ;;
    *) break ;;
  esac
done
exec "$@"
SH
cat >"$mock_bin/omarchy-user-helper" <<'SH'
#!/bin/bash
printf '%s\n' "$*" >"$MOCK_ARGS_LOG"
if [[ ${MOCK_HELPER_MODE:-fail} == "fail" ]]; then
  for i in 1 2 3; do
    IFS= read -r _ || exit 1
  done
  echo "fail luks1"
  exit 1
fi

# Run the real protocol with fixtures only at the system boundaries.
caller=alice
state_changed=0
password_of() { [[ $1 == "secret" ]] && echo alice; }
check_disk_ready() { disk=""; }
getent() { return 2; }
add() { [[ $1 == "paneltestuser" && $2 == "--admin" && $new == "goodpass" ]] || exit 2; }
SH
sed -n '/^emit()/,/^}/p; /^fail_coded()/,/^}/p; /^opens_disk()/,/^}/p; /^run_session()/,/^}/p' "$ROOT/bin/omarchy-user-helper" |
  sed "s|/run/lock/omarchy-user.lock|$tmpdir/user.lock|" >>"$mock_bin/omarchy-user-helper"
echo 'run_session "$2" "${3:-}"' >>"$mock_bin/omarchy-user-helper"
chmod +x "$mock_bin"/*

runtime_dir="$tmpdir/runtime"
mkdir -p "$runtime_dir"

# Keep stdin open via a FIFO while the helper exits immediately after fail luks1
# or after a full interactive session.
run_broker_open_stdin() {
  local disklock=$1 mode=$2 cached=$3 input=$4 fifo=$tmpdir/stdin-fifo writer_pid
  rm -f "$fifo"
  mkfifo "$fifo"
  (
    exec 1>/dev/null 3>"$fifo"
    printf '%b' "$input" >&3
    sleep 10
  ) &
  writer_pid=$!
  local rc=0
  timeout 3 env PATH="$mock_bin:$PATH" XDG_STATE_HOME="$tmpdir/state" XDG_RUNTIME_DIR="$runtime_dir" \
    MOCK_DISKLOCK="$disklock" MOCK_HELPER_MODE="$mode" MOCK_CACHED_SUDO="$cached" MOCK_ARGS_LOG="$args_log" \
    "$ROOT/bin/omarchy-user-add" panel <"$fifo" || rc=$?
  kill "$writer_pid" 2>/dev/null || true
  wait "$writer_pid" 2>/dev/null || true
  return "$rc"
}

broker_rc=0
broker_out=$(run_broker_open_stdin 0 fail 0 'secret\n') || broker_rc=$?
(( broker_rc == 1 )) || fail "production panel broker exits immediately with helper status instead of hanging on open stdin" "rc=$broker_rc out=$broker_out"
[[ $broker_out == $'ask 2\nfail luks1' ]] || fail "production panel broker forwards fail luks1" "got:\n$broker_out"
[[ $(<"$args_log") != *"--allow-disable-disklock"* ]] || fail "broker does not pass --allow-disable-disklock when Disk Lock was off" "$(<"$args_log")"
pass "production panel broker exits promptly on helper exit without Disk Lock flag"

broker_rc=0
broker_out=$(run_broker_open_stdin 1 fail 0 'confirm-disklock\nsecret\n') || broker_rc=$?
(( broker_rc == 1 )) || fail "production panel broker exits cleanly after Disk Lock confirmation" "rc=$broker_rc out=$broker_out"
[[ $broker_out == $'disklock 2\nask 2\nfail luks1' ]] || fail "production panel broker emits disklock then ask then fail luks1" "got:\n$broker_out"
[[ $(<"$args_log") == *"--allow-disable-disklock"* ]] || fail "broker passes --allow-disable-disklock after explicit confirmation" "$(<"$args_log")"
pass "production panel broker forwards explicit Disk Lock confirmation"

# Full interactive session through the real FIFO feeder, including cached-sudo
# wrong-password retry, post-auth commands, prompt exit with open stdin, and
# FIFO directory cleanup.
broker_rc=0
broker_out=$(run_broker_open_stdin 0 interactive 1 'wrongpw\nsecret\nname paneltestuser\npassword goodpass\nconfirm goodpass\ncommit admin\n') || broker_rc=$?
(( broker_rc == 0 )) || fail "production panel broker forwards cached-sudo retry and full interactive session to commit" "rc=$broker_rc out=$broker_out"
expected_full=$'ask 2\nwrong\nhello plain\nname ok\npassword ok\nconfirm ok\ndone'
[[ $broker_out == "$expected_full" ]] || fail "production panel broker delivers post-auth commands and completion" "got:\n$broker_out"
[[ -z $(ls -A "$runtime_dir") ]] || fail "production panel broker cleans up its private FIFO directory" "$(ls -la "$runtime_dir")"
pass "production panel broker forwards cached-sudo retries, post-auth commands, and cleans up FIFO"

broker_rc=0
broker_out=$(MOCK_GROUPS=users run_broker_open_stdin 1 fail 0 '') || broker_rc=$?
(( broker_rc == 1 )) && [[ $broker_out == "fail not-admin" ]] || fail "standard users receive an administrator requirement" "$broker_out"
pass "production panel broker distinguishes standard users from incorrect passwords"

exec {change_lock}>"$tmpdir/state/omarchy/drive-password.lock"
flock "$change_lock"
broker_out=$(run_broker_open_stdin 0 fail 0 '')
exec {change_lock}>&-
[[ $broker_out == unfinished ]] || fail "an active password change blocks account creation" "$broker_out"
pass "the broker respects the drive password lock"

# omarchy-apply-fingerprint-pam must only insert/normalize the non-TTY gate
# on a contiguous active Omarchy sequence and preserve custom PAM stacks.
pam_script="$tmpdir/omarchy-apply-fingerprint-pam"
sed -e "s#/etc/pam.d/sudo#$tmpdir/pam-sudo#g" \
    -e "s#/etc/pam.d/polkit-1#$tmpdir/pam-polkit#g" \
    "$ROOT/bin/omarchy-apply-fingerprint-pam" >"$pam_script"
chmod +x "$pam_script"
cat >"$tmpdir/pam-polkit" <<'PAM'
auth      [success=1 default=ignore] pam_exec.so quiet /usr/bin/omarchy-hw-laptop-closed
auth      sufficient pam_fprintd.so
auth      include system-auth
PAM
cat >"$mock_bin/sudo" <<'SH'
#!/bin/bash
exec "$@"
SH
chmod +x "$mock_bin/sudo"

# Simulate an interrupted copy before the replacement can be published.
cp "$tmpdir/pam-polkit" "$tmpdir/pam-sudo"
cat >"$mock_bin/install" <<'SH'
#!/bin/bash
: >"${!#}"
exit 1
SH
chmod +x "$mock_bin/install"
if PATH="$mock_bin:$PATH" "$pam_script" >/dev/null; then
  fail "fingerprint setup must report a failed install"
fi
cmp -s "$tmpdir/pam-polkit" "$tmpdir/pam-sudo" || fail "failed install damaged the live stack"
rm "$mock_bin/install"
pass "failed fingerprint setup keeps the previous sudo stack"

# An ordinary Omarchy setup gets a single gate before the lid check.
cp "$tmpdir/pam-polkit" "$tmpdir/pam-sudo"
PATH="$mock_bin:$PATH" "$pam_script" >/dev/null
[[ $(head -n 1 "$tmpdir/pam-sudo") == "auth      [success=2 default=ignore] pam_succeed_if.so quiet tty in :unknown" ]] ||
  fail "omarchy-apply-fingerprint-pam inserts the non-TTY gate before the lid check" "$(<"$tmpdir/pam-sudo")"

# 1. Custom module between clamshell gate and pam_fprintd must NOT get a success=2 skip.
cat >"$tmpdir/pam-sudo" <<'PAM'
auth      [success=1 default=ignore] pam_exec.so quiet /usr/bin/omarchy-hw-laptop-closed
auth      required pam_access.so
auth      sufficient pam_fprintd.so
auth      include system-auth
PAM
PATH="$mock_bin:$PATH" "$pam_script" >/dev/null
! grep -q 'pam_succeed_if\.so quiet tty in :unknown' "$tmpdir/pam-sudo" ||
  fail "omarchy-apply-fingerprint-pam preserves custom PAM stacks without skipping required rules" "$(<"$tmpdir/pam-sudo")"

# 2. Existing success=1 TTY gate above contiguous clamshell + pam_fprintd normalizes to success=2.
cat >"$tmpdir/pam-sudo" <<'PAM'
auth      [success=1 default=ignore] pam_succeed_if.so quiet tty in :unknown
auth      [success=1 default=ignore] pam_exec.so quiet /usr/bin/omarchy-hw-laptop-closed
auth      sufficient pam_fprintd.so
auth      include system-auth
PAM
PATH="$mock_bin:$PATH" "$pam_script" >/dev/null
grep -q '^auth      \[success=2 default=ignore\] pam_succeed_if\.so quiet tty in :unknown$' "$tmpdir/pam-sudo" ||
  fail "omarchy-apply-fingerprint-pam normalizes contiguous success=1 TTY gate to success=2" "$(<"$tmpdir/pam-sudo")"

# 3. Customized TTY gate with trailing conditions (e.g. user = alice) must be preserved verbatim.
cat >"$tmpdir/pam-sudo" <<'PAM'
auth      [success=1 default=ignore] pam_succeed_if.so quiet tty in :unknown user = alice
auth      [success=1 default=ignore] pam_exec.so quiet /usr/bin/omarchy-hw-laptop-closed
auth      sufficient pam_fprintd.so
auth      include system-auth
PAM
PATH="$mock_bin:$PATH" "$pam_script" >/dev/null
grep -q '^auth      \[success=1 default=ignore\] pam_succeed_if\.so quiet tty in :unknown user = alice$' "$tmpdir/pam-sudo" ||
  fail "omarchy-apply-fingerprint-pam preserves customized TTY gate conditions" "$(<"$tmpdir/pam-sudo")"

pass "omarchy-apply-fingerprint-pam preserves custom stacks and normalizes contiguous PAM sequence"
