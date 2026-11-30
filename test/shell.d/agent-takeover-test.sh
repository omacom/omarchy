#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

mock_bin=$test_tmp/bin
log=$test_tmp/log
state=$test_tmp/state/omarchy
mkdir -p "$mock_bin" "$state"

# Every outside effect is logged: Tiny, the resume, passwordless sudo and
# login, the models, the power profile.
for cmd in omarchy-system-reboot-tiny omarchy-agent-resume omarchy-powerprofiles-init powerprofilesctl systemctl; do
  printf '#!/bin/bash\necho "%s${*:+ $*}" >>"$LOG"\n' "$cmd" >"$mock_bin/$cmd"
done
# Arming a resume replaces the one armed before.
echo '[[ $1 != "set" ]] || echo "{\"armed\":\"$*\"}" >"$XDG_STATE_HOME/omarchy/agent-resume.json"' >>"$mock_bin/omarchy-agent-resume"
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
# Agents that can pick up their latest thread, and one that can't.
cat >"$mock_bin/omarchy-agent" <<'SH'
#!/bin/bash
[[ " $* " != *" --continue "* || " $* " == *" --agent claude "* || " $* " == *" --agent pi "* ]]
SH
chmod +x "$mock_bin"/*

greetd=$test_tmp/greetd.toml
printf '[initial_session]\ncommand = "login-session"\nuser = "%s"\n' "$(id -un)" >"$greetd"
agent_takeover() {
  LOG=$log XDG_STATE_HOME=$test_tmp/state XDG_CONFIG_HOME=$test_tmp/config \
    OMARCHY_AGENT_TAKEOVER_GREETD_CONFIG=$greetd OMARCHY_AGENT_TAKEOVER_SDDM_AUTOLOGIN=$test_tmp/none \
    PATH="$mock_bin:$ROOT/bin:$PATH" "$ROOT/bin/omarchy-system-reboot-agent" "$@" </dev/null
}
dropin=$test_tmp/config/systemd/user/omarchy-agent-resume.service.d/omarchy-system-reboot-agent.conf

# Help after another option is help, never an arming.
: >"$log"
! agent_takeover --sudo --help 2>/dev/null || fail "--help after an option exits non-zero"
[[ ! -s $log ]] || fail "--help after an option arms nothing" "$(cat "$log")"
pass "help is help wherever it appears"

# A boot that doesn't sign in by itself would leave the agent at the login
# screen, so agent takeover refuses before anything changes.
printf '[default_session]\ncommand = "greeter"\n' >"$greetd"
: >"$log"
! agent_takeover >/dev/null 2>&1 || fail "agent takeover refuses without autologin"
[[ ! -s $log ]] || fail "a refusal changes nothing" "$(cat "$log")"
printf '[initial_session]\ncommand = "login-session"\nuser = "%s"\n' "$(id -un)" >"$greetd"
pass "agent takeover refuses where boot doesn't sign in by itself"

# --sudo asks before granting, so with nobody at a terminal it's refused
# before anything changes.
: >"$log"
! agent_takeover --sudo >/dev/null 2>&1 || fail "--sudo with no one at a terminal is refused"
[[ ! -s $log && ! -e $state/agent-takeover ]] || fail "a refused --sudo changes nothing" "$(cat "$log")"
pass "--sudo needs someone at a terminal"

# The agent resumes on every login, starting its model first; agent takeover
# turns on performance and hands over to Tiny, which reboots. Started by someone
# other than an agent, the first boot opens a new thread with the prompt (the
# resume continues it after). An option's value is the option's. With no one
# at a terminal, the disk password stays.
: >"$log"
agent_takeover --agent claude --prompt --sudo >/dev/null
grep -q "^omarchy-agent-resume set --agent claude --prompt --sudo --every-login$" "$log" ||
  fail "arming resumes on every login, passing option values through" "$(cat "$log")"
grep -q 'omarchy-system-reboot-agent" serve' "$dropin" || fail "the resume starts its model first"
grep -qx "powerprofilesctl set performance" "$log" || fail "arming switches to performance"
grep -qx "omarchy-system-reboot-tiny" "$log" || fail "arming hands over to Tiny, which reboots"
[[ -f $state/agent-takeover && -f $state/agent-takeover-tiny ]] || fail "arming remembers it turned Tiny on"
! grep -q "omarchy-sudo-passwordless" "$log" || fail "a --sudo that is a prompt's value grants nothing"
! grep -q "passwordless-login always" "$log" || fail "an arming with no one at a terminal leaves the disk password on"
pass "arming resumes the agent, at performance, in Tiny"

# Run by an agent that can pick up a thread, it's its latest thread here.
rm -f "$state"/agent-takeover*
: >"$log"
OMARCHY_AGENT=claude agent_takeover >/dev/null
grep -q "^omarchy-agent-resume set --agent claude --continue --prompt .* --every-login$" "$log" ||
  fail "an agent running agent takeover comes back in its latest thread" "$(cat "$log")"
pass "an agent comes back in its latest thread"

# An agent that can't pick up a thread starts afresh with the prompt.
rm -f "$state"/agent-takeover*
: >"$log"
agent_takeover --agent grok >/dev/null
grep -q "^omarchy-agent-resume set --agent grok --prompt .* --every-login$" "$log" ||
  fail "an agent that can't continue starts afresh" "$(cat "$log")"
pass "agents that can't pick up a thread still get agent takeover"

# Run by an agent on a local model, that agent comes back on that model;
# --model must be set up here, and is served before the agent resumes.
rm -f "$state"/agent-takeover*
: >"$log"
! OMARCHY_AGENT=pi agent_takeover --model missing >/dev/null 2>&1 || fail "an unknown --model is refused"
! grep -q "^omarchy-system-reboot-tiny" "$log" || fail "an unknown --model doesn't reboot"
: >"$log"
OMARCHY_AGENT=pi OMARCHY_AGENT_LOCAL_MODEL=big agent_takeover --model big >/dev/null
grep -q "^omarchy-agent-resume set --agent pi --local-model big --continue " "$log" ||
  fail "an agent running agent takeover comes back on its own model" "$(cat "$log")"
: >"$log"
agent_takeover serve
grep -qx "omarchy-models start big" "$log" || fail "serve starts the kept model" "$(cat "$log")"
rm -f "$state/agent-takeover-model"
printf '{"agent":"pi","local_model":"small"}\n' >"$state/agent-resume.json"
: >"$log"
agent_takeover serve
grep -qx "omarchy-models start small" "$log" || fail "serve starts the resumed thread's model" "$(cat "$log")"
rm -f "$state/agent-resume.json"
pass "an agent comes back on its own local model, started before it resumes"

# A model or provider named outright picks its own agent, whichever agent
# runs agent takeover.
rm -f "$state"/agent-*
: >"$log"
OMARCHY_AGENT=claude agent_takeover --local-model big >/dev/null
grep "^omarchy-agent-resume set --local-model big " "$log" | grep -qv -- "--agent" ||
  fail "a named local model isn't resumed as the agent that asked" "$(cat "$log")"
pass "a named local model picks its own agent"

# A re-arming that fails leaves the earlier agent takeover as it was, resume and all.
cp "$state/agent-resume.json" "$test_tmp/earlier"
rm -rf "$test_tmp/config"
touch "$test_tmp/config"
: >"$log"
! agent_takeover --agent pi >/dev/null 2>&1 || fail "arming fails when its drop-in can't be written"
grep -q "^omarchy-agent-resume set --agent pi " "$log" || fail "the failed re-arming got as far as the resume" "$(cat "$log")"
[[ -f $state/agent-takeover ]] && cmp -s "$state/agent-resume.json" "$test_tmp/earlier" ||
  fail "a failed re-arming keeps the earlier agent takeover and its resume" "$(cat "$state/agent-resume.json")"
rm -f "$test_tmp/config" "$state"/agent-*
pass "a failed re-arming leaves the earlier agent takeover whole"

# Bare, it arms through the router too, rather than asking for arguments.
: >"$log"
LOG=$log XDG_STATE_HOME=$test_tmp/state XDG_CONFIG_HOME=$test_tmp/config OMARCHY_AGENT_TAKEOVER_GREETD_CONFIG=$greetd \
  PATH="$mock_bin:$ROOT/bin:$PATH" "$ROOT/bin/omarchy" system reboot agent >/dev/null </dev/null || true
grep -qx "omarchy-system-reboot-tiny" "$log" || fail "omarchy system reboot agent runs with no arguments" "$(cat "$log")"
rm -f "$state"/agent-*
pass "omarchy system reboot agent needs no arguments"

# off undoes only what agent takeover added, Tiny included, which reboots out.
touch "$state/agent-takeover" "$state/agent-takeover-sudo" "$state/agent-takeover-unlock" "$state/agent-takeover-tiny"
: >"$log"
agent_takeover off >/dev/null
grep -qx "omarchy-sudo-passwordless --disable" "$log" || fail "off turns off the sudo agent takeover added"
grep -qx "omarchy-setup-security-passwordless-login --disable" "$log" || fail "off turns off the passwordless login agent takeover added"
unlock_line=$(grep -nx "omarchy-setup-security-passwordless-login --disable" "$log" | cut -d: -f1)
sudo_line=$(grep -nx "omarchy-sudo-passwordless --disable" "$log" | cut -d: -f1)
(( unlock_line < sudo_line )) || fail "off disables passwordless login before revoking passwordless sudo" "$(cat "$log")"
grep -q "^omarchy-agent-resume off" "$log" || fail "off stops the resume"
[[ ! -e $dropin ]] || fail "off removes the resume's model start"
grep -qx "omarchy-system-reboot-tiny off" "$log" || fail "off turns off the Tiny agent takeover added"
touch "$state/agent-takeover"
: >"$log"
agent_takeover off >/dev/null
! grep -q "passwordless\|omarchy-system-reboot-tiny" "$log" || fail "off leaves what agent takeover didn't turn on" "$(cat "$log")"
grep -qx "omarchy-powerprofiles-init" "$log" || fail "off in a Tiny that stays sets the power profile back"
: >"$log"
agent_takeover off >/dev/null
! grep -q "omarchy-agent-resume off" "$log" || fail "off when agent takeover is off leaves a resume of the user's"
pass "off undoes only what agent takeover added"
