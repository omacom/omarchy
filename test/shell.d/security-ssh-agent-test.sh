#!/bin/bash

set -euo pipefail

source "$(dirname "$0")/base-test.sh"

test_dir=$(mktemp -d)
trap 'rm -rf "$test_dir"' EXIT

export HOME="$test_dir/home" XDG_RUNTIME_DIR="$test_dir/run" CALL_LOG="$test_dir/calls"
mkdir -p "$test_dir/bin" "$HOME" "$XDG_RUNTIME_DIR"
touch "$test_dir/tpm"

# Report each socket's state and log changes.
cat >"$test_dir/bin/systemctl" <<'STUB'
#!/bin/bash
args=" $* "
if [[ $args == *" is-enabled "* ]]; then
  case "$args" in
    *" gcr-ssh-agent.socket "*) state=$GCR_STATE ;;
    *" ssh-tpm-agent.socket "*) state=$TPM_STATE ;;
    *" omarchy-ssh-agent.service "*) state=${NATIVE_AGENT_STATE:-disabled} ;;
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

NATIVE_AGENT_STATE=enabled auto disabled disabled "$test_dir/tpm"
! set_up || fail "--auto preserves the Omarchy OpenSSH agent selected during migration"
pass "--auto preserves the Omarchy OpenSSH agent selected during migration"

mkdir -p "$HOME/.config/environment.d"
touch "$HOME/.config/environment.d/90-omarchy-ssh-agent.conf"
auto disabled disabled "$test_dir/tpm"
! set_up || fail "--auto preserves the Omarchy OpenSSH agent recorded in the session environment"
rm "$HOME/.config/environment.d/90-omarchy-ssh-agent.conf"
pass "--auto preserves the Omarchy OpenSSH agent recorded in the session environment"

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
ln -sfn "$HOME/dotfiles/ssh_config" "$HOME/.ssh/config"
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

# Disabling the service must remove only Omarchy's IdentityAgent override so
# SSH_AUTH_SOCK can select the user's next agent. A symlinked config stays linked.
mkdir -p "$HOME/.ssh" "$HOME/dotfiles"
chmod u+w "$HOME/dotfiles/ssh_config" 2>/dev/null || true
cat >"$HOME/dotfiles/ssh_config" <<'CONFIG'
Host *
  IdentityAgent ${XDG_RUNTIME_DIR}/omarchy-ssh-agent/ssh-agent # Omarchy agent
  IdentityFile ~/.ssh/id_ed25519
Host work
  IdentityAgent "~/.1password/agent.sock"
# IdentityAgent ${XDG_RUNTIME_DIR}/omarchy-ssh-agent/ssh-agent
CONFIG
ln -sfn "$HOME/dotfiles/ssh_config" "$HOME/.ssh/config"
: >"$CALL_LOG"
PATH="$test_dir/bin:$PATH" bash "$ROOT/bin/omarchy-remove-service-ssh-agent" >/dev/null
grep -Fxq 'Host *' "$HOME/.ssh/config" || fail "disabling the agent keeps unrelated SSH config"
grep -Fxq '  IdentityFile ~/.ssh/id_ed25519' "$HOME/.ssh/config" || fail "disabling the agent keeps unrelated SSH directives"
grep -Fxq '  IdentityAgent "~/.1password/agent.sock"' "$HOME/.ssh/config" || fail "disabling the agent keeps other IdentityAgent directives"
grep -Fxq '# IdentityAgent ${XDG_RUNTIME_DIR}/omarchy-ssh-agent/ssh-agent' "$HOME/.ssh/config" || fail "disabling the agent keeps commented examples"
! grep -Fq 'IdentityAgent ${XDG_RUNTIME_DIR}/omarchy-ssh-agent/ssh-agent # Omarchy agent' "$HOME/.ssh/config" || fail "disabling the agent removes its live socket override"
[[ -L $HOME/.ssh/config ]] || fail "disabling the agent keeps a symlinked ssh config linked"
pass "disabling the agent removes only its IdentityAgent override"

printf 'IdentityAgent ${XDG_RUNTIME_DIR}/omarchy-ssh-agent/ssh-agent\n' >"$test_dir/read-only-ssh-config"
cp "$test_dir/read-only-ssh-config" "$test_dir/read-only-ssh-config.orig"
ln -sfn "$test_dir/read-only-ssh-config" "$HOME/.ssh/config"
chmod u-w "$test_dir/read-only-ssh-config"
: >"$CALL_LOG"
if PATH="$test_dir/bin:$PATH" bash "$ROOT/bin/omarchy-remove-service-ssh-agent" >/dev/null 2>&1; then
  fail "disabling the agent refuses a read-only config with its socket override"
fi
! grep -q "disable --now omarchy-ssh-agent.service" "$CALL_LOG" || fail "a read-only config keeps the Omarchy agent running"
cmp -s "$test_dir/read-only-ssh-config" "$test_dir/read-only-ssh-config.orig" || fail "a read-only config keeps its socket override unchanged"
pass "a read-only SSH config leaves the agent running"
