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

# Use a separate login environment for the UWSM relogin cases.
session_dir="$test_dir/session"
stub_bin="$session_dir/bin"
home="$session_dir/home"
config="$home/config"
runtime="$session_dir/runtime"
session_data="$session_dir/data"
mkdir -p "$stub_bin" "$home/.config/environment.d" "$config/environment.d" "$session_data/uwsm/env.d"
ln -s "$ROOT/default/uwsm/default" "$session_data/uwsm/env.d/10-omarchy"

for command in omarchy-hw-amd-gfx6-8 omarchy-hibernation-encrypted omarchy-system-tiny; do
  ln -s /usr/bin/false "$stub_bin/$command"
done

cat >"$stub_bin/systemctl" <<'STUB'
#!/bin/bash
case $* in
  "--user show-environment") printf 'SSH_AUTH_SOCK=%s/gcr/ssh\n' "$XDG_RUNTIME_DIR" ;;
  "--user -q is-enabled gcr-ssh-agent.socket") exit 1 ;;
  "--user -q is-active gcr-ssh-agent.socket") [[ -e $XDG_CONFIG_HOME/gcr-agent-active ]] ;;
  "--user -q is-active ssh-tpm-agent.socket") [[ -e $XDG_CONFIG_HOME/tpm-agent-active ]] ;;
  "--user is-enabled -q xdg-user-dirs.service") exit 0 ;;
  *) ;;
esac
STUB
chmod +x "$stub_bin/systemctl"

systemd_env_file="$config/environment.d/90-gcr-ssh-agent.conf"
legacy_env_file="$home/.config/environment.d/90-gcr-ssh-agent.conf"
touch "$systemd_env_file" "$legacy_env_file"

prepare_session() {
  env HOME=$home XDG_CONFIG_HOME=$config XDG_CONFIG_DIRS="$session_dir/no-system-config" \
    XDG_DATA_HOME="$session_dir/no-user-data" XDG_DATA_DIRS="$session_data" XDG_RUNTIME_DIR=$runtime \
    SSH_AUTH_SOCK="$1" PATH="$stub_bin:/usr/bin:/bin" \
    python3 "$session_dir/uwsm-manager-test.py"
}

cat >"$session_dir/uwsm-manager-test.py" <<'PY'
import contextlib
import io
import os
import sys

sys.path.insert(0, "/usr/share/uwsm/modules")
from uwsm import main

manager = {
    key: os.environ[key]
    for key in ("HOME", "PATH", "XDG_CONFIG_HOME", "XDG_CONFIG_DIRS", "XDG_DATA_DIRS", "XDG_RUNTIME_DIR")
}
manager["SSH_AUTH_SOCK"] = os.environ["SSH_AUTH_SOCK"]


class FakeManager:
    def get_systemd_vars(self):
        return dict(manager)

    def get_unit_property(self, unit, prop):
        return "dbus-broker.service"

    def set_systemd_vars(self, values):
        manager.update(values)

    def unset_systemd_vars(self, names):
        for name in names:
            manager.pop(name, None)


fake_manager = FakeManager()
main.DbusInteractions = lambda bus: fake_manager
main.CompGlobals.name = "uwsm"
main.CompGlobals.bin_name = "uwsm"
main.CompGlobals.id = "hyprland"
main.CompGlobals.id_unit_string = "hyprland"
main.CompGlobals.bin_id = "hyprland"
main.CompGlobals.desktop_names = ["Hyprland"]
main.CompGlobals.cli_desktop_names_exclusive = False
with contextlib.redirect_stdout(io.StringIO()):
    # Supply the login state as UWSM normally gets it so it skips host profiles.
    main.save_env("env_login", {"XDG_SEAT": "seat0", "XDG_SESSION_ID": "1"})
    main.prepare_env()
print(manager.get("SSH_AUTH_SOCK", "unset"))
PY

[[ $(prepare_session "$runtime/gcr/ssh") == "unset" ]] ||
  fail "UWSM session preparation clears stale gcr without rerunning SSH-agent setup or removal"
[[ $(prepare_session "$runtime/other-agent/ssh") == "$runtime/other-agent/ssh" ]] ||
  fail "UWSM session preparation preserves another agent's socket"
pass "UWSM clears only the stale gcr socket even when gcr was disabled before the update"

HOME=$home XDG_CONFIG_HOME=$config XDG_RUNTIME_DIR=$runtime PATH="$stub_bin:$PATH" \
  "$ROOT/bin/omarchy-security-ssh-agent" --disable-gcr >"$session_dir/remove.log"
[[ ! -e $systemd_env_file ]] || fail "removal leaves no environment.d socket setting"
[[ ! -e $legacy_env_file ]] || fail "removal also clears the legacy file under the default config path"
pass "removal clears the gcr environment.d drop-ins from both config paths"

printf '%s\n' 'SSH_AUTH_SOCK=$XDG_RUNTIME_DIR/ssh-tpm-agent.sock' > "$home/.config/environment.d/95-ssh-tpm-agent.conf"
[[ $(prepare_session "$runtime/gcr/ssh") == "unset" ]] ||
  fail "UWSM does not replace a stale gcr socket with an inactive TPM socket"
touch "$config/tpm-agent-active"
[[ $(prepare_session "$runtime/gcr/ssh") == "$runtime/ssh-tpm-agent.sock" ]] ||
  fail "UWSM restores the selected active TPM socket after gcr is removed"
pass "UWSM replaces the stale gcr socket with the selected active TPM socket"

touch "$config/gcr-agent-active"
[[ $(prepare_session "$runtime/gcr/ssh") == "$runtime/gcr/ssh" ]] ||
  fail "UWSM preserves a gcr agent reactivated after removal"
pass "removal does not hide a reactivated gcr agent"

rm "$config/gcr-agent-active" "$home/.config/environment.d/95-ssh-tpm-agent.conf"
touch "$session_dir/tpm"
HOME=$home XDG_CONFIG_HOME=$config XDG_RUNTIME_DIR=$runtime PATH="$stub_bin:$PATH" \
  OMARCHY_TPM_DEVICE="$session_dir/tpm" "$ROOT/bin/omarchy-security-ssh-agent" >"$session_dir/setup.log"
[[ $(prepare_session "$runtime/gcr/ssh") == "$runtime/ssh-tpm-agent.sock" ]] ||
  fail "TPM setup replaces a stale gcr socket even when gcr is already disabled"
pass "UWSM selects the TPM socket installed when gcr is already disabled"

mv "$home/.config/environment.d/95-ssh-tpm-agent.conf" "$config/environment.d/"
[[ $(prepare_session "$runtime/gcr/ssh") == "$runtime/ssh-tpm-agent.sock" ]] ||
  fail "UWSM preserves a selected active TPM socket configured under XDG_CONFIG_HOME"
pass "UWSM recognizes a TPM selection in the XDG config directory"
