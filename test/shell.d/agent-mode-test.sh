#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

mock_bin=$test_tmp/bin
log=$test_tmp/log
state=$test_tmp/state/omarchy
mkdir -p "$mock_bin" "$state" "$test_tmp/run"

# Every outside effect is logged: the reboot, the resume, passwordless sudo,
# the models, the power profile.
for cmd in omarchy-system omarchy-agent-resume systemctl; do
  printf '#!/bin/bash\necho "%s $*" >>"$LOG"\n' "$cmd" >"$mock_bin/$cmd"
done
cat >"$mock_bin/omarchy-sudo-passwordless" <<'SH'
#!/bin/bash
echo "omarchy-sudo-passwordless $*" >>"$LOG"
case $1 in
--active) [[ -f $LOG.sudo ]] ;;
permanent) [[ ${SUDO_FAILS:-} != "1" ]] && touch "$LOG.sudo" ;;
--disable) rm -f "$LOG.sudo" ;;
esac
SH
# An encrypted root, and passwordless login as a stand-in.
printf '#!/bin/bash\necho /dev/mapper/root[/@]\n' >"$mock_bin/findmnt"
printf '#!/bin/bash\nprintf "crypt\\ndisk\\n"\n' >"$mock_bin/lsblk"
cat >"$mock_bin/omarchy-setup-security-passwordless-login" <<'SH'
#!/bin/bash
echo "omarchy-setup-security-passwordless-login $*" >>"$LOG"
case $1 in
--active) [[ -f $LOG.unlock ]] ;;
always) touch "$LOG.unlock" ;;
--disable) rm -f "$LOG.unlock" ;;
esac
SH
cat >"$mock_bin/omarchy-models" <<'SH'
#!/bin/bash
echo "omarchy-models $*" >>"$LOG"
if [[ $1 == "status" ]]; then
  echo '{"models":{"big":{}}}'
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
    PATH="$mock_bin:$ROOT/bin:$PATH" "$ROOT/bin/omarchy-agent-mode" "$@" </dev/null
}

# Help after another option is help, never an arming.
: >"$log"
! agent_mode --sudo --help 2>/dev/null || fail "--help after an option exits non-zero"
[[ ! -s $log ]] || fail "--help after an option arms nothing" "$(cat "$log")"
pass "help is help wherever it appears"

# When --sudo is turned down, nothing this run did stays.
: >"$log"
! SUDO_FAILS=1 agent_mode --sudo >/dev/null 2>&1 || fail "arming without sudo fails"
grep -q "^omarchy-agent-resume off" "$log" || fail "a failed arming takes back the resume" "$(cat "$log")"
! grep -q "^omarchy-system reboot" "$log" || fail "a failed arming doesn't reboot"
[[ ! -e $state/agent-mode ]] || fail "a failed arming leaves agent mode off"
pass "an arming that fails takes back what it did and doesn't reboot"

# By default the agent resumes the latest thread here, on every login. An
# option's value is the option's.
: >"$log"
agent_mode --agent claude --prompt --sudo >/dev/null
grep -q "^omarchy-agent-resume set --agent claude --prompt --sudo --continue --every-login$" "$log" ||
  fail "arming resumes the latest thread on every login, passing option values through" "$(cat "$log")"
[[ -f $state/agent-mode ]] || fail "arming turns agent mode on"
grep -q "^omarchy-system reboot" "$log" || fail "arming reboots"
! grep -q "omarchy-sudo-passwordless" "$log" || fail "a --sudo that is a prompt's value grants nothing"
! grep -q "passwordless-login always" "$log" || fail "an arming with no one at a terminal leaves the disk password on"
[[ ! -f $state/agent-mode-unlock ]] || fail "an arming that didn't turn on passwordless login doesn't claim it"
pass "arming resumes the latest thread and reboots"

# Run by an agent on a local model, that agent comes back on that model;
# --model must be set up here, and is kept for every boot.
: >"$log"
! OMARCHY_AGENT=pi agent_mode --model missing >/dev/null 2>&1 || fail "an unknown --model is refused"
! grep -q "^omarchy-system reboot" "$log" || fail "an unknown --model doesn't reboot"
: >"$log"
OMARCHY_AGENT=pi OMARCHY_AGENT_LOCAL_MODEL=big agent_mode --model big >/dev/null
grep -q "^omarchy-agent-resume set --agent pi --local-model big --continue " "$log" ||
  fail "an agent running agent mode comes back on its own model" "$(cat "$log")"
[[ $(cat "$state/agent-mode-model") == "big" ]] || fail "--model is kept for every boot"
: >"$log"
agent_mode serve
grep -qx "omarchy-models start big" "$log" || fail "serve starts the kept model" "$(cat "$log")"
rm -f "$state/agent-mode-model"
printf '{"agent":"pi","local_model":"small"}\n' >"$state/agent-resume.json"
: >"$log"
agent_mode serve
grep -qx "omarchy-models start small" "$log" || fail "serve starts the resumed thread's model" "$(cat "$log")"
rm -f "$state/agent-resume.json"
pass "an agent comes back on its own local model, started before it resumes"

# take marks the session once, keeps services off, has the resume start its
# model first, and runs at performance, keeping the profile it replaced; a
# desktop login puts that back.
: >"$log"
agent_mode take || fail "take succeeds in agent mode"
grep -qx 'ConditionPathExists=!%t/omarchy-agent-mode' "$test_tmp/run/systemd/user/app-@autostart.service.d/omarchy-agent-mode.conf" ||
  fail "take keeps autostarts off"
grep -q 'omarchy-agent-mode" serve' "$test_tmp/run/systemd/user/omarchy-agent-resume.service.d/omarchy-agent-mode.conf" ||
  fail "take has the resume start its model first"
grep -qx "busctl set performance" "$log" || fail "take switches to performance" "$(cat "$log")"
[[ $(cat "$state/agent-mode-power-profile") == "balanced" ]] || fail "take keeps the replaced profile"
rm -f "$test_tmp/run/omarchy-agent-mode" "$state/agent-mode"
: >"$log"
! agent_mode take || fail "take fails on a desktop login"
grep -qx "busctl set balanced" "$log" || fail "a desktop login restores the profile" "$(cat "$log")"
pass "take runs agent mode at performance and the desktop gets its profile back"

# off undoes only what agent mode added, and reboots only out of agent mode.
touch "$state/agent-mode" "$test_tmp/run/omarchy-agent-mode"
: >"$log"
agent_mode off >/dev/null
! grep -q "omarchy-sudo-passwordless" "$log" || fail "off leaves sudo agent mode didn't turn on"
! grep -q "passwordless-login --disable" "$log" || fail "off leaves passwordless login agent mode didn't turn on"
grep -q "^omarchy-agent-resume off" "$log" || fail "off stops the resume"
grep -q "^omarchy-system reboot" "$log" || fail "off reboots out of agent mode"
touch "$state/agent-mode" "$state/agent-mode-sudo" "$state/agent-mode-unlock"
: >"$log"
agent_mode off >/dev/null
grep -qx "omarchy-setup-security-passwordless-login --disable" "$log" || fail "off turns off the passwordless login agent mode added"
grep -qx "omarchy-sudo-passwordless --disable" "$log" || fail "off turns off the sudo agent mode added"
! grep -q "^omarchy-system reboot" "$log" || fail "off from the desktop doesn't reboot"
pass "off undoes what agent mode added and reboots only out of it"
