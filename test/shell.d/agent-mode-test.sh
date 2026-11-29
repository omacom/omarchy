#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

mock_bin=$test_tmp/bin
log=$test_tmp/log
mkdir -p "$mock_bin" "$test_tmp/state" "$test_tmp/run"

# Every outside effect is logged: the reboot, root's commands, the resume, the
# power profile. sudo logs its command and runs only these stand-ins, unless
# the test makes it fail.
for cmd in omarchy-system omarchy-system-login omarchy-agent-resume systemctl; do
  printf '#!/bin/bash\necho "%s $*" >>"$LOG"\n' "$cmd" >"$mock_bin/$cmd"
done
cat >"$mock_bin/sudo" <<'SH'
#!/bin/bash
if [[ ${SUDO_FAILS:-} == "1" ]]; then
  exit 1
fi
if [[ $1 != "-v" ]]; then
  echo "sudo $*" >>"$LOG"
  if [[ -x $(dirname "$0")/$1 ]]; then
    "$@"
  fi
fi
SH
cat >"$mock_bin/busctl" <<'SH'
#!/bin/bash
if [[ $1 == "get-property" ]]; then
  echo 's "balanced"'
else
  echo "busctl set ${*: -1}" >>"$LOG"
fi
SH
chmod +x "$mock_bin"/*

agent_mode() {
  LOG=$log XDG_STATE_HOME=$test_tmp/state XDG_RUNTIME_DIR=$test_tmp/run \
    PATH="$mock_bin:$ROOT/bin:$PATH" "$ROOT/bin/omarchy-agent-mode" "$@"
}

# --sudo always needs root; when sudo fails, nothing stays armed.
: >"$log"
! SUDO_FAILS=1 agent_mode --sudo >/dev/null 2>&1 || fail "arming without sudo fails"
grep -q "^omarchy-agent-resume off" "$log" || fail "a failed arming takes back the resume" "$(cat "$log")"
! grep -q "^omarchy-system reboot" "$log" || fail "a failed arming doesn't reboot"
[[ ! -e $test_tmp/state/omarchy/agent-mode ]] || fail "a failed arming leaves agent mode off"
pass "arming that can't get root changes nothing and doesn't reboot"

# By default the agent resumes the latest thread here, on every login.
: >"$log"
agent_mode --agent claude >/dev/null 2>&1 || true
grep -q "^omarchy-agent-resume set --agent claude --continue --prompt .* --every-login$" "$log" ||
  fail "arming resumes the latest thread on every login" "$(cat "$log")"
pass "arming resumes the latest thread on every login by default"

# take marks the session once, keeps services off and runs at performance,
# keeping the profile it replaced; a desktop login puts that back.
mkdir -p "$test_tmp/state/omarchy"
touch "$test_tmp/state/omarchy/agent-mode"
: >"$log"
agent_mode take || fail "take succeeds in agent mode"
[[ -f $test_tmp/run/systemd/user/app-@autostart.service.d/omarchy-agent-mode.conf ]] || fail "take keeps autostarts off"
grep -qx "busctl set performance" "$log" || fail "take switches to performance" "$(cat "$log")"
[[ $(cat "$test_tmp/state/omarchy/agent-mode-power-profile") == "balanced" ]] || fail "take keeps the replaced profile"
rm -f "$test_tmp/run/omarchy-agent-mode" "$test_tmp/state/omarchy/agent-mode"
: >"$log"
! agent_mode take || fail "take fails on a desktop login"
grep -qx "busctl set balanced" "$log" || fail "a desktop login restores the profile" "$(cat "$log")"
pass "take runs agent mode at performance and the desktop gets its profile back"

# off undoes only what agent mode did, and reboots only out of agent mode.
touch "$test_tmp/state/omarchy/agent-mode" "$test_tmp/run/omarchy-agent-mode"
: >"$log"
agent_mode off >/dev/null
! grep -q "omarchy-system-login" "$log" || fail "off leaves an autologin agent mode didn't add"
grep -q "^omarchy-agent-resume off" "$log" || fail "off stops the resume"
grep -q "^omarchy-system reboot" "$log" || fail "off reboots out of agent mode"
touch "$test_tmp/state/omarchy/agent-mode" "$test_tmp/state/omarchy/agent-mode-autologin"
rm -f "$test_tmp/run/omarchy-agent-mode"
: >"$log"
agent_mode off >/dev/null
grep -q "^omarchy-system-login --no-autologin" "$log" || fail "off turns off the autologin agent mode added"
! grep -q "^omarchy-system reboot" "$log" || fail "off from the desktop doesn't reboot"
pass "off undoes what agent mode added and reboots only out of it"
