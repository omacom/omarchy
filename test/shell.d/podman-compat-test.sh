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
  "systemctl --user show-environment")
    if [[ -e $TEST_LOG.reloaded && -v AFTER_RELOAD ]]; then
      printf '%s\n' "$AFTER_RELOAD"
    else
      printf '%s\n' "${MANAGER_ENV:-}"
    fi ;;
  "systemctl --user daemon-reload") touch "$TEST_LOG.reloaded" ;;
  "omarchy-pkg-drop podman-docker") exit "${DROP_STATUS:-0}" ;;
esac
SH
done
chmod +x "$test_dir/bin/"*
export PATH="$test_dir/bin:$ROOT/bin:$PATH"
export HOME="$test_dir/home"
unset DOCKER_HOST DOCKER_CONTEXT DOCKER_CONFIG MANAGER_ENV AFTER_RELOAD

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
  : >"$TEST_LOG"
  MANAGER_ENV=$'OTHER=value\n'"$variable=remote" "$ROOT/bin/omarchy-install-docker-compat" >"$test_dir/output" 2>&1
  ! grep -q '^dbus-update' "$TEST_LOG" || fail "manager-only $variable overwritten"
done
managed="DOCKER_HOST=unix://$XDG_RUNTIME_DIR/podman/podman.sock"
for AFTER_RELOAD in 'DOCKER_HOST=ssh://remote' "$managed"; do
  : >"$TEST_LOG"
  rm -f "$TEST_LOG.reloaded"
  AFTER_RELOAD="$AFTER_RELOAD" "$ROOT/bin/omarchy-install-docker-compat" >"$test_dir/output" 2>&1
  if [[ $AFTER_RELOAD == "$managed" ]]; then
    grep -q '^dbus-update' "$TEST_LOG" || fail "the generator default did not reach D-Bus"
  else
    ! grep -q '^dbus-update' "$TEST_LOG" || fail "a new manager selection was overwritten"
  fi
done
pass "compatibility install preserves shell and manager selections, including changes during setup"

mkdir -p "$HOME/.docker" "$test_dir/client config"
printf '{"currentContext":"remote"}\n' >"$HOME/.docker/config.json"
: >"$TEST_LOG"
"$ROOT/bin/omarchy-install-docker-compat" >"$test_dir/output" 2>&1
! grep -q '^dbus-update' "$TEST_LOG" || fail "install overrode the saved default-directory context"
mv "$HOME/.docker/config.json" "$test_dir/client config/"
for selection in 'DOCKER_CONFIG' 'MANAGER_ENV'; do
  : >"$TEST_LOG"
  if [[ $selection == "DOCKER_CONFIG" ]]; then
    DOCKER_CONFIG="$test_dir/client config" "$ROOT/bin/omarchy-install-docker-compat" >"$test_dir/output" 2>&1
  else
    MANAGER_ENV="DOCKER_CONFIG=$test_dir/client config" "$ROOT/bin/omarchy-install-docker-compat" >"$test_dir/output" 2>&1
  fi
  ! grep -q '^dbus-update' "$TEST_LOG" || fail "install overrode a client selection in $selection"
done
pass "compatibility install preserves contexts saved in the standard or selected Docker config"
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
# project requiring its own networks and a failed inspection. Redirect the
# machine lock and pinned Podman binary; all engine and system calls are fixtures.
(
  export HOME="$test_dir/home" TEST_PROVIDER=docker TEST_DB_FAIL=0
  mkdir -p "$HOME/.local/state/omarchy"
  touch "$HOME/.local/state/omarchy/preinstalls-removed" "$test_dir/lock"
  sed -e "s|^migration_lock_path=.*|migration_lock_path=$test_dir/lock|" \
    -e 's|$OMARCHY_PATH/default/podman/migrate-databases.py|'"$test_dir/migrate-databases.py"'|g' \
    "$ROOT/bin/omarchy-migrate-docker" >"$test_dir/migrate"
  sed "s|/usr/bin/podman|$test_dir/bin/podman|g" "$ROOT/default/podman/migrate-databases.py" >"$test_dir/migrate-databases.py"
  cat >"$test_dir/bin/sudo" <<'SH'
#!/bin/bash
case "$*" in
  '/usr/bin/systemd-tmpfiles --create -') cat >/dev/null ;;
  "python3 $OMARCHY_PATH/default/podman/allocate-subids.py "* | 'systemctl start docker.socket' | 'systemctl --global enable podman.socket podman-restart.service') ;;
  'docker --host unix:///var/run/docker.sock ps '*)
    [[ ${EMPTY_ENGINE:-0} == 0 ]] || exit 0
    if [[ -n ${WINDOWS_CHECK:-} ]]; then printf '%064d omarchy-windows\n' 2; fi
    printf '%064d project-db\n' 1 ;;
  "python3 $OMARCHY_PATH/default/podman/migrate-windows.py --check "*)
    echo "omarchy-windows: custom compose" >&2
    exit "$WINDOWS_CHECK" ;;
  '/usr/bin/docker --host unix:///var/run/docker.sock info '*)
    echo '["name=seccomp,profile=builtin"]' ;;
  '/usr/bin/docker --host unix:///var/run/docker.sock container inspect project-db')
    [[ ${FAIL_INSPECT:-0} == 0 ]] || exit 1
    mount='{"Type":"volume","Name":"project-data","Driver":"local","Destination":"/data","RW":true}'
    [[ ${BLOCKER:-} != bind ]] || mount='{"Type":"bind","Source":"/srv/data","Destination":"/data"}'
    printf '[{"Id":"%064d","Name":"/project-db","State":{"Running":false,"StartedAt":"start","FinishedAt":"stop"},"Config":{},"HostConfig":{"NetworkMode":"project_default","ShmSize":67108864},"Mounts":[%s]}]\n' 1 "$mount" ;;
  '/usr/bin/docker --host unix:///var/run/docker.sock volume inspect project-data')
    case ${BLOCKER:-} in
      custom) echo '[{"Options":{"type":"nfs"}}]' ;;
      unreadable) exit 1 ;;
      *) echo '[{"Options":null}]' ;;
    esac ;;
  'test -f '*) exit 1 ;;
  'python3 -') cat >/dev/null ;;
  'pacman -S --needed --noconfirm --ask 4 podman-docker') echo "sudo $*" >>"$TEST_LOG"; exit "${SWAP_STATUS:-0}" ;;
  'ufw show added')
    [[ ${UFW_FAIL:-} != inventory ]] || exit 1
    if [[ -n ${UFW_RULES:-} ]]; then
      for rule in "$UFW_RULES"/*; do
        [[ ! -f $rule ]] || cat "$rule"
      done
    fi ;;
  'ufw --force delete allow '*)
    [[ ${UFW_FAIL:-} != "$9" ]] || exit 1
    rm -- "${UFW_RULES:?}/${9%/*}" ;;
  'systemctl disable --now docker.socket docker.service' | 'systemctl daemon-reload' | 'systemctl restart systemd-resolved' | \
  'ufw '*) echo "sudo $*" >>"$TEST_LOG" ;;
  *) echo "unexpected $*" >>"$TEST_LOG"; exit 1 ;;
esac
SH
  cat >"$test_dir/bin/podman" <<'SH'
#!/bin/bash
case "$*" in
  '--remote=false info') exit 0 ;;
  '--remote=false container exists project-db') [[ ${DESTINATION:-0} != 0 ]] ;;
  '--remote=false container inspect project-db')
    if [[ $DESTINATION == manual ]]; then
      echo '[{"Id":"manual","Config":{"Labels":{"com.docker.compose.project":"restored"}}}]'
    else
      printf '[{"Id":"target","Config":{"Labels":{"io.omarchy.docker-id":"%064d"}}}]\n' 1
    fi ;;
  '--remote=false volume exists omarchy-migrated-project-data') [[ ${BLOCKER:-} == collision ]] ;;
  *) exit 125 ;;
esac
SH
  cat >"$test_dir/bin/systemctl" <<'SH'
#!/bin/bash
[[ $* != "is-active "* && $* != "is-enabled "* ]] || exit 1
echo "systemctl $*" >>"$TEST_LOG"
case "$*" in
  "--user show-environment") echo "${MANAGER_ENV:-}" ;;
  "--user show "*" --property=LoadState --value")
    if [[ $3 == "${MASKED_UNIT:-}" ]]; then echo masked; else echo loaded; fi ;;
esac
SH
  printf '#!/bin/bash\ncase "$*" in "-T once-bin") exit "${ONCE_CHECK:-127}" ;; "-T once") exit 127 ;; "-Qq"*) echo docker ;; *) exit 1 ;; esac\n' >"$test_dir/bin/pacman"
  printf '#!/bin/bash\n[[ $1 == "-nG" ]] && echo users || exec /usr/bin/id "$@"\n' >"$test_dir/bin/id"
  printf '#!/bin/bash\necho "state $*" >>"$TEST_LOG"\n' >"$test_dir/bin/omarchy-state"
  printf '#!/bin/bash\n[[ $1 == ufw ]]\n' >"$test_dir/bin/omarchy-cmd-present"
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
  for BLOCKER in bind custom unreadable collision; do
    ! BLOCKER=$BLOCKER bash "$test_dir/migrate" --keep-networks >"$test_dir/output" 2>&1 ||
      fail "a project network hid a storage blocker: $BLOCKER"
  done
  ! grep -Eq '^unexpected |podman-docker|dbus-update|^sudo |podman-tui|podman-desktop' "$TEST_LOG" ||
    fail "blocked migration changed Docker, its API or the preinstall opt-out" "$(<"$TEST_LOG")"
  pass "only network-only objections allow side-by-side setup, respecting the preinstall opt-out"

  # Exercise the real runner against a pending workload and a later system
  # repair. Only a verified cutover may clear the separate transfer request.
  (
    export OMARCHY_PATH="$test_dir" OMARCHY_MIGRATION_STATE="$test_dir/state"
    mkdir -p "$test_dir/migrations" "$OMARCHY_MIGRATION_STATE"
    ln -s "$ROOT/default" "$ROOT/install" "$test_dir/"
    install -m755 "$test_dir/migrate" "$test_dir/bin/omarchy-migrate-docker"
    printf '#!/bin/bash\necho dismissed >>"$TEST_LOG"\n' >"$test_dir/bin/omarchy-notification-dismiss"
    chmod +x "$test_dir/bin/omarchy-notification-dismiss"
    echo 'echo repaired >>"$TEST_LOG"' >"$test_dir/migrations/200-later.sh"
    runner="$ROOT/bin/omarchy-migrate"
    transfer="$OMARCHY_MIGRATION_STATE/docker-transfer"
    if ONCE_CHECK=0 "$test_dir/bin/omarchy-migrate-docker" --update >"$test_dir/output" 2>&1; then
      fail "a direct update invocation claimed deferral without a queued transfer"
    fi
    touch "$transfer"
    rm "$launcher"
    for scenario in 'BLOCKER=bind' 'BLOCKER=custom' 'WINDOWS_CHECK=69' 'ONCE_CHECK=0' \
      'MASKED_UNIT=podman.socket' 'MASKED_UNIT=podman-restart.service' 'DESTINATION=manual'; do
      : >"$TEST_LOG"
      cp "$test_dir/stock" "$launcher"
      env "$scenario" "$runner" >"$test_dir/output" 2>&1 || fail "$scenario: blocked update" "$(<"$test_dir/output")"
      [[ ! -e $launcher ]] || fail "$scenario: left a shortcut to the retired Docker command"
      [[ $("$runner" --pending) == "docker-transfer" ]] || fail "$scenario: lost transfer or held back a system migration"
      grep -q 'omarchy migrate docker' "$test_dir/output" &&
        grep -Eq 'host mounts|custom or shared volumes|omarchy-windows|Legacy ONCE|is masked|independent Podman container' "$test_dir/output" ||
        fail "$scenario: no blocker and retry instructions" "$(<"$test_dir/output")"
      ! grep -Eq 'dismissed|^sudo |unexpected|dbus-update|systemctl --user enable' "$TEST_LOG" ||
        fail "$scenario: deferred transfer changed engines or cleared the reminder" "$(<"$TEST_LOG")"
      if [[ $scenario == "BLOCKER=bind" ]]; then
        [[ $(head -1 "$TEST_LOG") == "repaired" ]] || fail "the transfer ran before later system repairs"
      fi
    done
    "$runner" >"$test_dir/output" 2>&1
    [[ -f $transfer ]] && grep -q 'systemctl --user enable --now podman.socket' "$TEST_LOG" ||
      fail "network-only setup must leave the actual transfer pending"
    pass "host binds, custom storage, Windows Compose and legacy ONCE defer only the workload transfer"

    for scenario in 'FAIL_INSPECT=1' 'BLOCKER=unreadable' 'BLOCKER=collision' 'WINDOWS_CHECK=1' 'ONCE_CHECK=1' 'DESTINATION=1'; do
      ! env "$scenario" "$runner" >"$test_dir/output" 2>&1 || fail "$scenario: update hid an error"
      [[ -f $transfer ]] || fail "$scenario: failed transfer no longer pending"
    done
    receipt="$HOME/.local/state/omarchy/podman-migration/$(printf '%064d' 1)"
    mkdir -p "$(dirname "$receipt")"
    echo corrupt >"$receipt"
    ! DESTINATION=manual "$runner" >"$test_dir/output" 2>&1 || fail "an unlabeled target hid a corrupt automatic receipt"
    ! BLOCKER=bind "$runner" >"$test_dir/output" 2>&1 || fail "host bind hid a missing recovery destination"
    ! DESTINATION=1 BLOCKER=custom "$runner" >"$test_dir/output" 2>&1 || fail "custom volume hid a corrupt receipt"
    echo '{"target":"target","source":{"StartedAt":"start","FinishedAt":"stop"}}' >"$receipt"
    ! DESTINATION=1 "$runner" >"$test_dir/output" 2>&1 || fail "network blocker hid an already started transfer"
    ! WINDOWS_CHECK=69 BLOCKER=unreadable "$runner" >"$test_dir/output" 2>&1 || fail "Windows blocker hid a failed volume inspection"
    export UFW_RULES="$test_dir/firewall-rules"
    mkdir "$UFW_RULES"
    for network in 172.16.0.0/12 192.168.0.0/16; do
      echo "ufw allow from $network to 172.17.0.1 port 53 proto udp comment 'allow-docker-dns'" >"$UFW_RULES/${network%/*}"
    done
    ! EMPTY_ENGINE=1 UFW_FAIL=inventory "$runner" >"$test_dir/output" 2>&1 || fail "failed firewall inventory was ignored"
    ! EMPTY_ENGINE=1 UFW_FAIL=192.168.0.0/16 "$runner" >"$test_dir/output" 2>&1 || fail "failed rule deletion was ignored"
    [[ ! -e $UFW_RULES/172.16.0.0 && -f $UFW_RULES/192.168.0.0 ]] || fail "partial rule cleanup did not stop at the failed deletion"
    ! EMPTY_ENGINE=1 SWAP_STATUS=75 "$runner" >"$test_dir/output" 2>&1 || fail "failed engine replacement was deferred"
    [[ -f $transfer && ! -e $UFW_RULES/192.168.0.0 ]] || fail "failed engine swap did not retain the transfer after firewall cleanup"
    echo "ufw allow from 172.16.0.0/12 to 172.17.0.1 port 53 proto udp comment 'custom'" >"$UFW_RULES/172.16.0.0"
    EMPTY_ENGINE=1 "$test_dir/bin/omarchy-migrate-docker" >"$test_dir/output" 2>&1
    [[ -f $UFW_RULES/172.16.0.0 ]] || fail "retry removed a custom DNS rule"
    pass "firewall cleanup survives a partial deletion and a failed engine swap without hiding UFW failures"
    ! "$runner" --pending || fail "manual completion did not clear the transfer"
    pass "inspection, recovery and cutover errors stay fatal; successful manual retry clears the request"
  )

  export EMPTY_ENGINE=1
  for platform in aarch64 x86; do
    fake_platform "$test_dir" "$platform"
    export HOME="$test_dir/$platform"
    for selection in 'DOCKER_HOST=ssh://remote' 'DOCKER_CONTEXT=remote' ''; do
      : >"$TEST_LOG"
      MANAGER_ENV="$selection" bash "$test_dir/migrate" --keep-networks >"$test_dir/output" 2>&1 ||
        fail "$platform: migration of an empty Docker engine" "$(<"$test_dir/output")"
      if [[ -n $selection ]]; then
        ! grep -q '^dbus-update' "$TEST_LOG" || fail "$platform: migration overwrote manager-only $selection"
      else
        grep -qx 'dbus-update-activation-environment --systemd DOCKER_HOST' "$TEST_LOG" || fail "$platform: migration missed API activation"
      fi
    done
    apps="$HOME/.local/share/applications"
    grep -qx 'omarchy-pkg-add podman docker-compose podman-compose' "$TEST_LOG" &&
      grep -qw podman-tui "$TEST_LOG" && [[ -f "$apps/Podman TUI.desktop" ]] &&
      grep -q '^sudo systemctl disable --now docker.socket' "$TEST_LOG" &&
      grep -q '^sudo ufw route allow in on podman+' "$TEST_LOG" &&
      grep -q '^sudo pacman .* podman-docker$' "$TEST_LOG" || fail "$platform: migration skipped core setup" "$(<"$TEST_LOG")"
    if [[ $platform == "x86" ]]; then
      grep -qw podman-desktop "$TEST_LOG" && [[ -f $apps/io.podman_desktop.PodmanDesktop.desktop ]] || fail "x86: Desktop not installed"
      sed 's/^Name=.*/Name=Local pods/' "$apps/Podman TUI.desktop" >"$test_dir/pods"
      ln -sf "$test_dir/pods" "$apps/Podman TUI.desktop"
      sed -i 's/^Icon=.*/Icon=custom/' "$apps/io.podman_desktop.PodmanDesktop.desktop"
      : >"$TEST_LOG"
      DOCKER_CONFIG="$test_dir/client config" bash "$test_dir/migrate" --keep-networks >"$test_dir/output" 2>&1
      ! grep -q '^dbus-update' "$TEST_LOG" || fail "migration overrode a saved Docker context"
      [[ -L "$apps/Podman TUI.desktop" ]] && grep -qx 'Name=Local pods' "$test_dir/pods" || fail "migration replaced a linked Podman launcher"
      grep -qx 'Icon=custom' "$apps/io.podman_desktop.PodmanDesktop.desktop" || fail "migration overwrote a custom Podman launcher"
      pass "repeating the transfer preserves customized and linked Podman launchers"
    else
      ! grep -qw podman-desktop "$TEST_LOG" && [[ ! -e $apps/io.podman_desktop.PodmanDesktop.desktop ]] || fail "ARM: migration requests unavailable Desktop"
    fi
  done
  pass "migration preserves remote selections and completes engine and firewall setup on x86 and ARM"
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
