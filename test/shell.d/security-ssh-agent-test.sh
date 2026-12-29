#!/bin/bash

set -euo pipefail

source "$(dirname "$0")/base-test.sh"

test_dir=$(mktemp -d)
modern_tpm_pid=""
slb_tpm_pid=""
cleanup() {
  [[ -n $modern_tpm_pid ]] && kill "$modern_tpm_pid" 2>/dev/null && wait "$modern_tpm_pid" 2>/dev/null || true
  [[ -n $slb_tpm_pid ]] && kill "$slb_tpm_pid" 2>/dev/null && wait "$slb_tpm_pid" 2>/dev/null || true
  rm -rf "$test_dir"
}
trap cleanup EXIT

export HOME="$test_dir/home" XDG_RUNTIME_DIR="$test_dir/run" CALL_LOG="$test_dir/calls"
mkdir -p "$test_dir/bin" "$HOME" "$XDG_RUNTIME_DIR" "$test_dir/tpm-modern" "$test_dir/tpm-slb"
touch "$test_dir/tpm"

start_fake_tpm() {
  local dir=$1 profile=$2 pid_var=$3
  OMARCHY_PATH="$ROOT" /usr/bin/python3 "$ROOT/test/shell.d/tpm2-gate-checks.py" --serve "$dir" "$profile" >/dev/null 2>&1 &
  local pid=$!
  printf -v "$pid_var" '%s' "$pid"
  local i
  for (( i = 0; i < 250; i++ )); do
    [[ -f $dir/.ready ]] && return 0
    sleep 0.02
  done
  fail "fake TPM server ($profile) failed to start"
}

start_fake_tpm "$test_dir/tpm-modern" modern modern_tpm_pid
start_fake_tpm "$test_dir/tpm-slb" slb9665 slb_tpm_pid

# Report each socket's state and log changes.
cat >"$test_dir/bin/systemctl" <<'STUB'
#!/bin/bash
args=" $* "
if [[ $args == *" is-enabled "* ]]; then
  case "$args" in
    *" gcr-ssh-agent.socket "*) state=$GCR_STATE ;;
    *" ssh-tpm-agent.socket "*) state=$TPM_STATE ;;
    *" ssh-agent.socket "*) state=${SSH_AGENT_STATE:-disabled} ;;
    *" ssh-tpm-agent.service "*) state=${TPM_SERVICE_STATE:-static} ;;
    *) state=static ;;
  esac
  [[ $args == *" -q "* ]] || echo "$state"
  [[ $state == "enabled" ]]
  exit
fi
printf 'systemctl %s\n' "$*" >>"$CALL_LOG"
if [[ $args == *" start "* ]]; then
  exit "${START_STATUS:-0}"
fi
if [[ $args == *" enable "* ]]; then
  exit "${ENABLE_STATUS:-0}"
fi
STUB
chmod +x "$test_dir/bin/systemctl"

auto() {
  : >"$CALL_LOG"
  PATH="$test_dir/bin:$PATH" GCR_STATE=$1 TPM_STATE=$2 OMARCHY_TPM_DEVICE=$3 SSH_AGENT_STATE=${4:-disabled} \
    OMARCHY_TPM2_GATE_TEST_ROOT=${5:-$test_dir/tpm-modern} \
    bash "$ROOT/bin/omarchy-security-ssh-agent" --auto >/dev/null
}

set_up() {
  grep -Eq "(start|enable --now) ssh-agent.socket ssh-tpm-agent.socket" "$CALL_LOG"
}

auto disabled masked "$test_dir/tpm"
! set_up || fail "--auto leaves a masked TPM agent masked instead of failing on it"
pass "--auto leaves a masked TPM agent alone"

auto disabled disabled "$test_dir/tpm" masked
! set_up || fail "--auto leaves a masked OpenSSH agent alone"
pass "--auto leaves a masked OpenSSH agent alone"

TPM_SERVICE_STATE=masked auto disabled disabled "$test_dir/tpm"
! set_up || fail "--auto leaves a masked TPM agent service alone"
pass "--auto leaves a masked TPM agent service alone"

auto enabled disabled "$test_dir/tpm"
! set_up || fail "--auto keeps gcr's agent for someone who set it up"
pass "--auto keeps gcr's agent for someone who set it up"

auto disabled disabled "$test_dir/no-tpm"
! set_up || fail "--auto sets up nothing without a TPM"
pass "--auto sets up nothing without a TPM"

env_file="$HOME/.config/environment.d/95-ssh-tpm-agent.conf"
: >"$CALL_LOG"
if START_STATUS=1 PATH="$test_dir/bin:$PATH" GCR_STATE=enabled OMARCHY_TPM_DEVICE="$test_dir/tpm" \
  bash "$ROOT/bin/omarchy-security-ssh-agent" >/dev/null; then
  fail "manual setup reports a socket activation failure"
fi
[[ ! -e $env_file ]] || fail "failed setup leaves the login SSH agent alone"
! grep -q "disable --now gcr-ssh-agent.socket" "$CALL_LOG" || fail "failed setup keeps gcr running"
! grep -q "enable ssh-agent.socket ssh-tpm-agent.socket" "$CALL_LOG" || fail "failed activation remains retryable"
pass "failed setup leaves the login SSH agent and gcr alone"

auto disabled disabled "$test_dir/tpm"
set_up || fail "--auto sets up the TPM agent on a TPM computer with nothing chosen" "$(<"$CALL_LOG")"
[[ -f $env_file ]] || fail "successful setup selects the TPM agent for the next login"
pass "--auto sets up the TPM agent on a TPM computer with nothing chosen"

mkdir -p "$HOME/.ssh" "$HOME/dotfiles"
cat >"$HOME/dotfiles/ssh_config" <<'CONFIG'
Host *
  IdentityAgent ${XDG_RUNTIME_DIR}/gcr/ssh # old agent
  IdentityFile ~/.ssh/id_ed25519
Host work
  IdentityAgent "~/.1password/agent.sock"
# IdentityAgent /run/user/1000/gcr/ssh
CONFIG
cp "$HOME/dotfiles/ssh_config" "$test_dir/ssh_config.orig"
ln -s "$HOME/dotfiles/ssh_config" "$HOME/.ssh/config"
PATH="$test_dir/bin:$PATH" GCR_STATE=enabled OMARCHY_TPM_DEVICE="$test_dir/tpm" \
  bash "$ROOT/bin/omarchy-security-ssh-agent" >/dev/null
expected=$(sed 's#IdentityAgent ${XDG_RUNTIME_DIR}/gcr/ssh#IdentityAgent ${XDG_RUNTIME_DIR}/ssh-tpm-agent.sock#' "$test_dir/ssh_config.orig")
[[ $(<"$HOME/.ssh/config") == "$expected" ]] || fail "switching points only gcr's IdentityAgent at the TPM agent" "$(<"$HOME/.ssh/config")"
[[ -L $HOME/.ssh/config ]] || fail "switching keeps a symlinked ssh config linked"
cmp -s "$HOME/.ssh/config.bak" "$test_dir/ssh_config.orig" || fail "switching backs up the old ssh config"
pass "switching points gcr's IdentityAgent at the TPM agent and keeps a backup"

cp "$test_dir/ssh_config.orig" "$HOME/dotfiles/ssh_config"
rm "$env_file"
: >"$CALL_LOG"
if ENABLE_STATUS=1 PATH="$test_dir/bin:$PATH" GCR_STATE=enabled OMARCHY_TPM_DEVICE="$test_dir/tpm" \
  bash "$ROOT/bin/omarchy-security-ssh-agent" >/dev/null 2>&1; then
  fail "switching reports an enable failure"
fi
cmp -s "$HOME/.ssh/config" "$test_dir/ssh_config.orig" || fail "an enable failure keeps the previous IdentityAgent"
[[ ! -e $env_file ]] || fail "an enable failure keeps the previous login agent"

chmod u-w "$HOME/dotfiles/ssh_config"
: >"$CALL_LOG"
if PATH="$test_dir/bin:$PATH" GCR_STATE=enabled OMARCHY_TPM_DEVICE="$test_dir/tpm" \
  bash "$ROOT/bin/omarchy-security-ssh-agent" >/dev/null 2>&1; then
  fail "switching reports a read-only gcr IdentityAgent config"
fi
[[ ! -e $env_file ]] || fail "a read-only config keeps the login agent unchanged"
! set_up || fail "a read-only config leaves the TPM agent alone"
! grep -q "disable --now gcr-ssh-agent.socket" "$CALL_LOG" || fail "a read-only config keeps gcr enabled"
cmp -s "$HOME/.ssh/config" "$test_dir/ssh_config.orig" || fail "a read-only config is preserved"
pass "failed switches keep gcr selected and retryable"

touch "$test_dir/locked-tpm"
chmod 000 "$test_dir/locked-tpm"
: >"$CALL_LOG"
if PATH="$test_dir/bin:$PATH" GCR_STATE=enabled OMARCHY_TPM_DEVICE="$test_dir/locked-tpm" \
  bash "$ROOT/bin/omarchy-security-ssh-agent" >/dev/null 2>&1; then
  fail "switching refuses a TPM this session can't open"
fi
! grep -q "gcr-ssh-agent" "$CALL_LOG" || fail "switching keeps gcr when the TPM can't be opened" "$(<"$CALL_LOG")"
cat >"$test_dir/bin/omarchy-provision-next-boot" <<'STUB'
#!/bin/bash
printf 'queue %s\n' "$*" >>"$CALL_LOG"
STUB
chmod +x "$test_dir/bin/omarchy-provision-next-boot"
auto disabled disabled "$test_dir/locked-tpm"
! set_up || fail "--auto skips a TPM this session can't open"
grep -qx "queue add omarchy-security-ssh-agent-auto" "$CALL_LOG" || fail "--auto queues setup for the next login when the TPM can't be opened" "$(<"$CALL_LOG")"
if PATH="$test_dir/bin:$PATH" OMARCHY_TPM_DEVICE="$test_dir/locked-tpm" \
  bash "$ROOT/bin/omarchy-security-ssh-agent-auto" >/dev/null 2>&1; then
  fail "the queued setup stays queued while the TPM can't be opened"
fi
pass "a TPM this session can't open leaves SSH as it is until the next login"

auto disabled disabled "$test_dir/tpm-slb/dev/tpmrm0" disabled "$test_dir/tpm-slb"
! set_up || fail "--auto skips an ineligible TPM2 chip (SLB 9665 rev 1.16)" "$(<"$CALL_LOG")"
! grep -q "queue " "$CALL_LOG" || fail "--auto does not queue next-boot setup for an ineligible TPM2 chip" "$(<"$CALL_LOG")"
pass "--auto skips an ineligible TPM2 chip cleanly"
