#!/bin/bash

set -euo pipefail
source "$(dirname -- "${BASH_SOURCE[0]}")/base-test.sh"

test_dir=$(mktemp -d)
trap 'rm -rf "$test_dir"' EXIT
mkdir -p "$test_dir/bin"
export TEST_LOG="$test_dir/calls" TEST_PROVIDER=missing TEST_DB_FAIL=0 XDG_RUNTIME_DIR="$test_dir/runtime"
cat >"$test_dir/bin/pacman" <<'SH'
#!/bin/bash
[[ $TEST_DB_FAIL == 0 ]] || exit 1
if [[ $* == '-Qq docker' ]]; then
  [[ $TEST_PROVIDER != missing ]] || exit 1
  echo "$TEST_PROVIDER"
fi
SH
for command in systemctl omarchy-pkg-add omarchy-pkg-drop dbus-update-activation-environment omarchy-refresh-pacman omarchy-update-pacman; do
  cat >"$test_dir/bin/$command" <<'SH'
#!/bin/bash
echo "${0##*/} $*" >>"$TEST_LOG"
case "${0##*/} $*" in
  "systemctl --user show-environment") printf '%s\n' "${MANAGER_ENV:-}" ;;
  "omarchy-pkg-drop podman-docker") exit "${DROP_STATUS:-0}" ;;
esac
SH
done
chmod +x "$test_dir/bin/"*
export PATH="$test_dir/bin:$PATH"
unset DOCKER_HOST DOCKER_CONTEXT

for TEST_PROVIDER in docker docker-git; do
  : >"$TEST_LOG"
  ! "$ROOT/bin/omarchy-install-docker-compat" >"$test_dir/output" 2>&1 || fail "existing engine must block shim installation"
  [[ ! -s $TEST_LOG ]] || fail "existing engine guard changes packages or services"
done
TEST_PROVIDER=missing TEST_DB_FAIL=1
! "$ROOT/bin/omarchy-install-docker-compat" >"$test_dir/output" 2>&1 || fail "failed package query must block installation"
TEST_DB_FAIL=0
"$ROOT/bin/omarchy-install-docker-compat" >"$test_dir/output" 2>&1
grep -q '^omarchy-pkg-add podman-docker$' "$TEST_LOG" || fail "optional shim not installed"
grep -q '^dbus-update-activation-environment --systemd DOCKER_HOST$' "$TEST_LOG" || fail "API activation environment not refreshed"
for variable in DOCKER_HOST DOCKER_CONTEXT; do
  : >"$TEST_LOG"
  env "$variable=custom" "$ROOT/bin/omarchy-install-docker-compat" >"$test_dir/output" 2>&1
  ! grep -q '^dbus-update' "$TEST_LOG" || fail "explicit $variable overwritten"
done
managed="DOCKER_HOST=unix://$XDG_RUNTIME_DIR/podman/podman.sock"
for MANAGER_ENV in '' 'DOCKER_HOST=ssh://remote' "$managed.other"; do
  : >"$TEST_LOG"
  MANAGER_ENV="$MANAGER_ENV" DOCKER_HOST="${managed#*=}" "$ROOT/bin/omarchy-remove-docker-compat" >"$test_dir/output" 2>&1
  ! grep -Eq 'unset-environment|dbus-update' "$TEST_LOG" || fail "removal changed an unmanaged activation endpoint"
done
: >"$TEST_LOG"
! MANAGER_ENV="$managed" DROP_STATUS=1 "$ROOT/bin/omarchy-remove-docker-compat" >"$test_dir/output" 2>&1 ||
  fail "compatibility removal hid a package failure"
! grep -Eq 'unset-environment|dbus-update' "$TEST_LOG" || fail "failed package removal changed the activation endpoint"
: >"$TEST_LOG"
MANAGER_ENV="$managed" "$ROOT/bin/omarchy-remove-docker-compat" >"$test_dir/output" 2>&1
grep -q '^omarchy-pkg-drop podman-docker$' "$TEST_LOG" || fail "optional removal targets wrong package"
grep -Fxq 'dbus-update-activation-environment DOCKER_HOST=' "$TEST_LOG" || fail "D-Bus retains the removed default"
grep -Fxq "systemctl --user unset-environment $managed DOCKER_HOST=" "$TEST_LOG" || fail "lingering manager retains the removed default"
pass "compatibility removal clears only the managed endpoint in D-Bus and the lingering user manager"

# Repair must retain the installed engine even if defaults include its shim.
cat >"$test_dir/bin/omarchy-pkg-defaults" <<'SH'
#!/bin/bash
printf '%s\n' podman podman-docker docker-compose podman-compose
SH
cat >"$test_dir/bin/omarchy-hw-platform" <<'SH'
#!/bin/bash
echo x86
SH
chmod +x "$test_dir/bin/omarchy-pkg-defaults" "$test_dir/bin/omarchy-hw-platform"
for TEST_PROVIDER in docker docker-git podman-docker; do
  : >"$TEST_LOG"
  "$ROOT/bin/omarchy-reinstall-pkgs" >"$test_dir/output" 2>&1 || fail "package repair fails for $TEST_PROVIDER"
  install=$(grep '^omarchy-update-pacman -Syu ' "$TEST_LOG")
  if [[ $TEST_PROVIDER == "podman-docker" ]]; then
    [[ " $install " == *" podman-docker "* ]] || fail "repair drops the installed compatibility provider"
  else
    [[ " $install " != *" podman-docker "* ]] || fail "repair replaces $TEST_PROVIDER before workload transfer"
  fi
done
TEST_DB_FAIL=1
: >"$TEST_LOG"
! "$ROOT/bin/omarchy-reinstall-pkgs" >"$test_dir/output" 2>&1 || fail "repair accepts a failed package query"
! grep -q '^omarchy-update-pacman -Syu ' "$TEST_LOG" || fail "repair installs packages after a failed provider query"
pass "package repair preserves existing engines and refuses unreadable package state"

# Exercise the real batch preflight and the caller's distinction between a
# project requiring its own networks and a failed inspection. Redirect only
# the machine lock; no host engine, package manager or service is touched.
(
  export HOME="$test_dir/home" TEST_PROVIDER=docker TEST_DB_FAIL=0
  mkdir -p "$HOME/.local/state/omarchy"
  touch "$HOME/.local/state/omarchy/preinstalls-removed" "$test_dir/lock"
  sed "s|^migration_lock_path=.*|migration_lock_path=$test_dir/lock|" "$ROOT/bin/omarchy-migrate-docker" >"$test_dir/migrate"
  cat >"$test_dir/bin/sudo" <<'SH'
#!/bin/bash
case "$*" in
  '/usr/bin/systemd-tmpfiles --create -') cat >/dev/null ;;
  "python3 $OMARCHY_PATH/default/podman/allocate-subids.py "* | 'systemctl start docker.socket' | 'systemctl --global enable podman.socket podman-restart.service') ;;
  'docker --host unix:///var/run/docker.sock ps '*)
    printf '%064d project-db\n' 1 ;;
  '/usr/bin/docker --host unix:///var/run/docker.sock info '*)
    echo '["name=seccomp,profile=builtin"]' ;;
  '/usr/bin/docker --host unix:///var/run/docker.sock container inspect project-db')
    [[ ${FAIL_INSPECT:-0} == 0 ]] || exit 1
    printf '[{"Id":"%064d","Name":"/project-db","Config":{},"HostConfig":{"NetworkMode":"project_default"}}]\n' 1 ;;
  *) echo "unexpected $*" >>"$TEST_LOG"; exit 1 ;;
esac
SH
  printf '#!/bin/bash\n[[ $* == "--remote=false info" ]]\n' >"$test_dir/bin/podman"
  printf '#!/bin/bash\n[[ $1 == "--user" ]]\n' >"$test_dir/bin/systemctl"
  printf '#!/bin/bash\ncase "$*" in "-T "*) exit 127 ;; "-Qq"*) echo docker ;; *) exit 1 ;; esac\n' >"$test_dir/bin/pacman"
  chmod +x "$test_dir/bin/"*
  : >"$TEST_LOG"
  launcher="$HOME/.local/share/applications/Docker.desktop"
  mkdir -p "$(dirname "$launcher")"
  cat >"$launcher" <<'DESKTOP'
[Desktop Entry]
Version=1.0
Name=Docker
Exec=xdg-terminal-exec --app-id=TUI.tile -e omarchy-launch-docker-tui
Terminal=false
Type=Application
Icon=docker
StartupNotify=true
DESKTOP
  cp "$launcher" "$test_dir/stock"
  bash "$test_dir/migrate" --keep-networks >"$test_dir/output" 2>&1 || fail "a Compose project network blocked the update" "$(<"$test_dir/output")"
  [[ ! -e $launcher ]] || fail "retaining Docker left a launcher for the removed TUI wrapper"
  grep -q 'project-db:' "$test_dir/output" && grep -q 'omarchy migrate docker' "$test_dir/output" ||
    fail "side-by-side setup identifies the project and how to finish migration"
  sed 's/Name=Docker/Name=My project/' "$test_dir/stock" >"$launcher"
  bash "$test_dir/migrate" --keep-networks >"$test_dir/output" 2>&1
  grep -qx 'Name=My project' "$launcher" || fail "migration removed a customized Docker launcher"
  ln -sf "$test_dir/stock" "$launcher"
  bash "$test_dir/migrate" --keep-networks >"$test_dir/output" 2>&1
  [[ -L $launcher && -f $test_dir/stock ]] || fail "migration removed a symlink-managed Docker launcher"
  pass "retaining Docker retires the obsolete stock launcher but preserves custom files and symlinks"
  ! bash "$test_dir/migrate" >"$test_dir/output" 2>&1 || fail "manual transfer reports success with an unsupported network"
  ! FAIL_INSPECT=1 bash "$test_dir/migrate" --keep-networks >"$test_dir/output" 2>&1 || fail "failed inspection was treated as a network blocker"
  ! grep -Eq '^unexpected |podman-docker|dbus-update' "$TEST_LOG" || fail "blocked migration touched Docker workloads or API" "$(<"$TEST_LOG")"
  pass "project networks keep Docker intact without blocking setup or hiding inspection failures"
)

(
  stub_dir="$test_dir/firewall"
  mkdir -p "$stub_dir"

  export TEST_LOG="$stub_dir/firewall.log" OMARCHY_FIREWALL_STAMP="$stub_dir/stamp"
  ufw() { printf 'ufw %s\n' "$*" >>"$TEST_LOG"; }
  sed() { printf 'sed %s\n' "$*" >>"$TEST_LOG"; }
  systemctl() { printf 'systemctl %s\n' "$*" >>"$TEST_LOG"; }
  apply_firewall() (
    source "$ROOT/install/config/firewall.sh"
  )
  printf '1\n' >"$OMARCHY_FIREWALL_STAMP"
  OMARCHY_FIREWALL_RULES_ONLY=1 apply_firewall

  grep -q '^ufw allow in on podman+ to any port 53 proto udp' "$TEST_LOG" || fail "Podman DNS is allowed"
  grep -q '^ufw allow in on podman+ to any port 53 proto tcp' "$TEST_LOG" || fail "Podman TCP DNS is allowed"
  grep -q '^ufw route allow in on podman+' "$TEST_LOG" || fail "Podman egress is allowed"
  ! grep -Eq '^ufw (enable|reload)|^ufw-docker ' "$TEST_LOG" || fail "installation changes the live firewall"
  ! grep -Eq '^(sed|systemctl) ' "$TEST_LOG" || fail "prebaking changes activation"
  : >"$TEST_LOG"
  apply_firewall
  ! grep -q '^ufw ' "$TEST_LOG" || fail "the current stamp avoids reapplying firewall rules"
  grep -q '^systemctl enable ufw$' "$TEST_LOG" || fail "ufw is enabled for next boot"

  pass "firewall config permits Podman DNS and egress without activating live UFW"
)
