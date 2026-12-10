#!/bin/bash

set -euo pipefail

source "$(dirname "${BASH_SOURCE[0]}")/base-test.sh"

test_dir=$(mktemp -d)
trap 'rm -rf "$test_dir"' EXIT
stub_bin="$test_dir/bin"
home="$test_dir/home"
config="$home/config"
runtime="$test_dir/runtime"
mkdir -p "$stub_bin" "$home/.config/environment.d" "$config/environment.d"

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
  env HOME=$home XDG_CONFIG_HOME=$config XDG_CONFIG_DIRS="$test_dir/no-system-config" \
    XDG_DATA_HOME="$test_dir/no-user-data" XDG_DATA_DIRS="$test_dir/no-system-data" XDG_RUNTIME_DIR=$runtime \
    SSH_AUTH_SOCK="$1" PATH="$stub_bin:/usr/bin:/bin" \
    python3 "$test_dir/uwsm-manager-test.py"
}

cat >"$test_dir/uwsm-manager-test.py" <<'PY'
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

HOME=$home XDG_CONFIG_HOME=$config XDG_RUNTIME_DIR=$runtime PATH="$stub_bin:$PATH" \
  "$ROOT/bin/omarchy-security-ssh-agent" --disable-gcr >"$test_dir/remove.log"
[[ $(prepare_session "$runtime/gcr/ssh") == "unset" ]] ||
  fail "UWSM session preparation removes the stale socket restored from the prior login"
[[ $(prepare_session "$runtime/other-agent/ssh") == "$runtime/other-agent/ssh" ]] ||
  fail "UWSM session preparation preserves another agent's socket"
[[ ! -e $systemd_env_file ]] || fail "removal leaves no environment.d socket setting"
[[ ! -e $legacy_env_file ]] || fail "removal also clears the legacy file under the default config path"
pass "removal clears only the stale gcr socket during UWSM session preparation"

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

rm "$config/gcr-agent-active" "$config/uwsm/env.d/90-omarchy-ssh-agent" \
  "$home/.config/environment.d/95-ssh-tpm-agent.conf"
touch "$test_dir/tpm"
HOME=$home XDG_CONFIG_HOME=$config XDG_RUNTIME_DIR=$runtime PATH="$stub_bin:$PATH" \
  OMARCHY_TPM_DEVICE="$test_dir/tpm" "$ROOT/bin/omarchy-security-ssh-agent" >"$test_dir/setup.log"
[[ $(prepare_session "$runtime/gcr/ssh") == "$runtime/ssh-tpm-agent.sock" ]] ||
  fail "TPM setup replaces a stale gcr socket even when gcr is already disabled"
pass "TPM setup installs session cleanup when gcr is already disabled"

mv "$home/.config/environment.d/95-ssh-tpm-agent.conf" "$config/environment.d/"
[[ $(prepare_session "$runtime/gcr/ssh") == "$runtime/ssh-tpm-agent.sock" ]] ||
  fail "UWSM preserves a selected active TPM socket configured under XDG_CONFIG_HOME"
pass "UWSM recognizes a TPM selection in the XDG config directory"
