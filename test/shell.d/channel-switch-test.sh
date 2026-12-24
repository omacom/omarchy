#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"
source "$SHELL_TEST_DIR/fixtures/sudo-boundary-test.sh"
copy_boundary_file bin/omarchy-channel-set
copy_boundary_file bin/omarchy-refresh-pacman
copy_boundary_file bin/omarchy-apply-pacman
copy_boundary_file bin/omarchy-update
export OMARCHY_UPDATE_LOGGED=1

# Keep the package handoff and systemd boot detection inside the fixture.
systemd_runtime="$boundary_tmp/systemd-system"
python3 - "$SUDO_TEST_ROOT/bin/omarchy-channel-set" "$SUDO_TEST_ROOT" "$systemd_runtime" <<'PY'
import sys
from pathlib import Path
p = Path(sys.argv[1])
p.write_text(p.read_text().replace('/usr/share/omarchy', sys.argv[2]).replace('/run/systemd/system', sys.argv[3]))
PY

for command in omarchy-dev-link omarchy-dev-unlink omarchy-state gum git; do
  cat >"$SUDO_TEST_ROOT/bin/$command" <<'STUB'
#!/bin/bash
set -euo pipefail
step=${0##*/}
printf 'step:%s %s\n' "$step" "$*" >>"$SUDO_TEST_LOG"
case "$step" in
  omarchy-dev-link|omarchy-dev-unlink) sudo /usr/bin/true ;;
  git)
    [[ $1 == "clone" ]] || exit 90
    /usr/bin/cp -a "$SUDO_TEST_ROOT" "${@: -1}"
    mkdir -p "${@: -1}/.git" "${@: -1}/shell"
    ;;
esac
STUB
  chmod +x "$SUDO_TEST_ROOT/bin/$command"
done

assert_channel_order() {
  python3 - "$SUDO_TEST_LOG" <<'PY'
import os, sys
events = open(sys.argv[1]).read().splitlines()
# The refresh hook runs before the transaction; the update it hands off to
# authorizes once up front for its own phases, post-update hook included.
hooks = [i for i, event in enumerate(events) if event.startswith('step:omarchy-hook ')]
assert len(hooks) == 2, events
assert events[hooks[0]] == 'step:omarchy-hook pre-refresh-pacman', events
assert events[hooks[1]] == 'step:omarchy-hook post-update', events
transaction = next(i for i, event in enumerate(events) if event.startswith('step:pacman '))
# The package swap calls pacman itself, so an older release can't strand it.
swap = next(i for i, event in enumerate(events) if event.startswith('step:pacman -S --needed --noconfirm --ask 4 '))
auth = events.index('sudo true', swap)
assert hooks[0] < transaction < swap < auth < hooks[1], events
PY
}

run_channel() {
  "$OMARCHY_PATH/bin/omarchy-channel-set" "$@" >"$boundary_tmp/output" 2>&1
}
for channel in stable rc edge dev; do
  reset_boundary
  run_channel "$channel" || fail "$channel failed" "$(<"$boundary_tmp/output")"
  assert_channel_order
  pass "$channel runs the refresh hook before the transaction and hands off to one update authorization"
done

swap_pacman='pacman -S --needed --noconfirm --ask 4 omarchy omarchy-settings'
reset_boundary
run_channel stable || fail "unscoped swap failed" "$(<"$boundary_tmp/output")"
grep -Fxq "sudo env OMARCHY_UPDATE_PACMAN=1 $swap_pacman" "$SUDO_TEST_LOG" ||
  fail "an unbooted system should swap packages directly" "$(<"$SUDO_TEST_LOG")"

mkdir "$systemd_runtime"
reset_boundary
run_channel stable || fail "scoped swap failed" "$(<"$boundary_tmp/output")"
grep -Fxq "sudo env OMARCHY_UPDATE_PACMAN=1 systemd-run --scope --quiet --collect $swap_pacman" "$SUDO_TEST_LOG" ||
  fail "a booted system should swap packages in a system scope" "$(<"$SUDO_TEST_LOG")"
rmdir "$systemd_runtime"
pass "the package swap uses a system scope only when booted under systemd"

# sudo remembers a password per terminal, and script(1) opens a new one: the
# switch starts the update's log before its first sudo, and the update stays in it.
cat >"$SUDO_TEST_ROOT/bin/script" <<'STUB'
#!/bin/bash
printf 'step:script %s\n' "${@: -1}" >>"$SUDO_TEST_LOG"
exec /usr/bin/bash -c "$2"
STUB
chmod +x "$SUDO_TEST_ROOT/bin/script"
reset_boundary
OMARCHY_UPDATE_LOGGED='' run_channel rc || fail "an unlogged rc switch failed" "$(<"$boundary_tmp/output")"
assert_channel_order
python3 - "$SUDO_TEST_LOG" <<'PY' || fail "the switch and its update share one log" "$(<"$SUDO_TEST_LOG")"
import sys
events = open(sys.argv[1]).read().splitlines()
scripts = [i for i, event in enumerate(events) if event.startswith('step:script ')]
assert len(scripts) == 1 and events[scripts[0]] == 'step:script /tmp/omarchy-update.log', events
assert scripts[0] < next(i for i, event in enumerate(events) if event.startswith('sudo ')), events
PY
rm "$SUDO_TEST_ROOT/bin/script"
pass "an unlogged switch logs before its first sudo, so its update asks for the password no second time"

# Every aarch64 platform switches to all four channels, copying its own
# templates.
for platform in aarch64 aarch64-apple; do
  case $platform in
    aarch64-apple) templates=default/pacman/aarch64-apple channels="stable rc edge dev" ;;
    *) templates=default/pacman/aarch64 channels="stable rc edge dev" ;;
  esac
  for channel in $channels; do
    # dev refreshes from the checkout it links, on edge.
    pacman_channel=$channel root=$SUDO_TEST_ROOT
    [[ $channel != "dev" ]] || pacman_channel=edge root=$SUDO_TEST_HOME/omarchy
    reset_boundary
    SUDO_TEST_PLATFORM=$platform run_channel "$channel" || fail "$platform $channel failed" "$(<"$boundary_tmp/output")"
    assert_channel_order
    # The caller renders from the platform's template; root copies the result.
    grep -Eq "^step:cp $root/$templates/pacman-$pacman_channel.conf [^ ]+/pacman.conf\$" "$SUDO_TEST_LOG" ||
      fail "$platform $channel renders its own template" "$(<"$SUDO_TEST_LOG")"
  done
done
pass "aarch64 platforms switch to every channel they have templates for through their own templates"

# A platform without a stable template refuses stable before anything changes.
mv "$SUDO_TEST_ROOT/default/pacman/aarch64-apple/pacman-stable.conf" "$boundary_tmp/saved-template"
for channel in stable; do
  reset_boundary
  if SUDO_TEST_PLATFORM=aarch64-apple run_channel "$channel"; then fail "aarch64-apple accepted $channel"; fi
  if grep -Eq '^step:|^sudo ' "$SUDO_TEST_LOG"; then fail "aarch64-apple $channel was refused before any change" "$(<"$SUDO_TEST_LOG")"; fi
  grep -q "Omarchy has no $channel channel for aarch64-apple" "$boundary_tmp/output" || fail "aarch64-apple $channel: the refusal says why" "$(<"$boundary_tmp/output")"
done
mv "$boundary_tmp/saved-template" "$SUDO_TEST_ROOT/default/pacman/aarch64-apple/pacman-stable.conf"
pass "a platform without a stable template refuses stable before any change"

# A channel the platform has no template for stops before anything, the dev
# confirmation included.
mv "$SUDO_TEST_ROOT/default/pacman/aarch64-apple/pacman-edge.conf" "$boundary_tmp/saved-template"
for channel in edge dev; do
  reset_boundary
  if SUDO_TEST_PLATFORM=aarch64-apple run_channel "$channel"; then fail "a channel without a template was accepted ($channel)"; fi
  if grep -Eq '^step:|^sudo ' "$SUDO_TEST_LOG"; then fail "$channel was refused before any change" "$(<"$SUDO_TEST_LOG")"; fi
  grep -q "Omarchy has no edge channel for aarch64-apple" "$boundary_tmp/output" || fail "the refusal says why" "$(<"$boundary_tmp/output")"
done
mv "$boundary_tmp/saved-template" "$SUDO_TEST_ROOT/default/pacman/aarch64-apple/pacman-edge.conf"
pass "a channel without a template for the platform is refused before any change"

reset_boundary
required="$SUDO_TEST_HOME/omarchy/bin/omarchy-refresh-pacman"
mv "$required" "$boundary_tmp/saved-required"
if run_channel dev; then fail "an old checkout without its refresh was accepted"; fi
if grep -Eq '^step:omarchy-(dev-link|state)|^sudo ' "$SUDO_TEST_LOG"; then
  fail "an incompatible dev checkout changed the system before rejection"
fi
grep -q 'Update the checkout before switching to dev' "$boundary_tmp/output" || fail "stale checkout rejection lacks recovery guidance"
mv "$boundary_tmp/saved-required" "$required"
pass "a stale dev checkout is rejected before linking or privileged work"

# On aarch64 the checkout's own refresh keeps the machine's repositories only
# once it tells platforms apart: a checkout without that is refused the same way.
checkout="$SUDO_TEST_HOME/omarchy"
for required in bin/omarchy-hw-platform install/helpers/pacman.sh; do
  for platform in aarch64; do
    reset_boundary
    mv "$checkout/$required" "$boundary_tmp/saved-required"
    if SUDO_TEST_PLATFORM=$platform run_channel dev; then fail "$platform: a dev checkout without $required was accepted"; fi
    mv "$boundary_tmp/saved-required" "$checkout/$required"
    if grep -Eq '^step:omarchy-(dev-link|state)|^step:pacman|^sudo ' "$SUDO_TEST_LOG"; then
      fail "$platform: a dev checkout without $required changed the system before rejection" "$(<"$SUDO_TEST_LOG")"
    fi
    grep -q "Update the checkout before switching to dev; on $platform it needs $required" "$boundary_tmp/output" ||
      fail "$platform: the rejection names $required" "$(<"$boundary_tmp/output")"
  done
done
pass "on aarch64 a dev checkout that can't keep the machine's repositories is rejected before linking"

# The checkout's own refresh copies its own templates, so one without them for
# this platform is refused before linking.
template=$checkout/default/pacman/aarch64/mirrorlist-edge
mv "$template" "$boundary_tmp/saved-template"
reset_boundary
if SUDO_TEST_PLATFORM=aarch64 run_channel dev; then fail "a dev checkout without its templates was accepted"; fi
mv "$boundary_tmp/saved-template" "$template"
if grep -Eq '^step:omarchy-(dev-link|state)|^step:pacman|^sudo ' "$SUDO_TEST_LOG"; then
  fail "a dev checkout without its templates changed the system before rejection" "$(<"$SUDO_TEST_LOG")"
fi
grep -q "Update the checkout before switching to dev; it has no edge templates for aarch64" "$boundary_tmp/output" ||
  fail "the rejection names the missing templates" "$(<"$boundary_tmp/output")"
pass "a dev checkout without its templates for the platform is rejected before linking"

reset_boundary
OMARCHY_PATH="$SUDO_TEST_HOME/omarchy" run_channel stable || fail "leaving dev failed" "$(<"$boundary_tmp/output")"
assert_channel_order
grep -Fxq 'step:omarchy-dev-unlink --no-reboot' "$SUDO_TEST_LOG" || fail "leaving dev did not unlink" "$(<"$SUDO_TEST_LOG")"
pass "leaving dev unlinks and hands off to the packaged update"

mkdir "$boundary_tmp/user tools"
cat >"$boundary_tmp/user tools/channel-user-tool" <<'STUB'
#!/bin/bash
printf 'user-tool:%s\n' "$*" >>"$SUDO_TEST_LOG"
STUB
chmod +x "$boundary_tmp/user tools/channel-user-tool"
for command in omarchy-hook omarchy-update-mise; do
  rm "$SUDO_TEST_ROOT/bin/$command"
  cat >"$SUDO_TEST_ROOT/bin/$command" <<'STUB'
#!/bin/bash
# The update's own phases run under its single authorization.
[[ ${1:-} == "pre-refresh-pacman" || -e $SUDO_TEST_CACHE ]] || exit 94
channel-user-tool "${0##*/}" "$@"
STUB
  chmod +x "$SUDO_TEST_ROOT/bin/$command"
done
reset_boundary
PATH="$boundary_tmp/user tools:$PATH" run_channel stable || fail "channel hooks lost the user's PATH" "$(<"$boundary_tmp/output")"
for event in 'omarchy-hook post-update' 'omarchy-update-mise' 'omarchy-hook pre-refresh-pacman'; do
  grep -Fxq "user-tool:$event" "$SUDO_TEST_LOG" || fail "user PATH was not preserved for $event"
done
for command in omarchy-hook omarchy-update-mise; do
  ln -sfn test-step "$SUDO_TEST_ROOT/bin/$command"
done
pass "channel switching preserves user tools for both hooks and mise"

for step in pacman omarchy-update-system-pkgs omarchy-hook; do
  reset_boundary
  if SUDO_TEST_FAIL_STEP="$step" run_channel stable; then fail "$step failure was ignored"; fi
  if grep -q '^step:omarchy-hook post-update$' "$SUDO_TEST_LOG"; then fail "$step failure reached the post-update hook"; fi
  pass "$step failure stops before the post-update hook"
done

# A terminal signals its whole foreground group, so the switch runs in a group
# of its own and the stand-in signals all of it, as Ctrl-C would.
for signal in HUP INT TERM; do
  reset_boundary
  cat >"$SUDO_TEST_ROOT/bin/omarchy-dev-unlink" <<'STUB'
#!/bin/bash
sudo /usr/bin/true || exit 1
kill -s "$SUDO_TEST_CHANNEL_SIGNAL" 0
STUB
  if SUDO_TEST_CHANNEL_SIGNAL="$signal" setsid -w "$OMARCHY_PATH/bin/omarchy-channel-set" stable >"$boundary_tmp/output" 2>&1; then fail "$signal was ignored"; fi
  if grep -q '^step:omarchy-hook post-update$' "$SUDO_TEST_LOG"; then fail "$signal reached the post-update hook"; fi
  pass "$signal stops the channel transition"
done
cat >"$SUDO_TEST_ROOT/bin/omarchy-dev-unlink" <<'STUB'
#!/bin/bash
set -euo pipefail
printf 'step:omarchy-dev-unlink %s\n' "$*" >>"$SUDO_TEST_LOG"
sudo /usr/bin/true
STUB
chmod +x "$SUDO_TEST_ROOT/bin/omarchy-dev-unlink"

# Native systemd user session units in /etc/systemd/user/ are staged under
# /run/systemd/user/ before BOTH transactions (refresh for rc -> stable and
# swap for edge -> stable) so a downgrade that removes them does not let
# daemon-reload-user tear down graphical-session.target mid-switch.
setup_native_session_fixture() {
  rm -rf \
    "$OMARCHY_SESSION_ETC_USER_UNITS_DIR" \
    "$OMARCHY_SESSION_RUNTIME_USER_UNITS_DIR" \
    "$OMARCHY_SESSION_USER_RUNTIME_UNITS_DIR" \
    "$OMARCHY_SESSION_USER_CONFIG_UNITS_DIR"
  mkdir -p "$OMARCHY_SESSION_ETC_USER_UNITS_DIR"
  for unit in omarchy-hyprland.service omarchy-session.target omarchy-session-shutdown.target; do
    /usr/bin/cp "$ROOT/etc/systemd/user/$unit" "$OMARCHY_SESSION_ETC_USER_UNITS_DIR/$unit"
  done
}

install_swap_pacman_stub() {
  rm -f "$SUDO_TEST_ROOT/bin/pacman" "$SUDO_TEST_ROOT/mock/pacman"
  cat >"$SUDO_TEST_ROOT/bin/pacman" <<'STUB'
#!/bin/bash
set -euo pipefail
if [[ ${1:-} == "-Q" ]]; then exit 1; fi
printf 'step:pacman %s\n' "$*" >>"$SUDO_TEST_LOG"
check_staged() {
  if [[ ${SUDO_TEST_EXPECT_STAGED:-1} == "1" ]]; then
    for unit in omarchy-hyprland.service omarchy-session.target omarchy-session-shutdown.target; do
      [[ -e $OMARCHY_SESSION_RUNTIME_USER_UNITS_DIR/$unit || -L $OMARCHY_SESSION_RUNTIME_USER_UNITS_DIR/$unit ]] || {
        echo "missing runtime unit during pacman $1: $unit" >&2
        exit 88
      }
    done
  else
    [[ ! -e $OMARCHY_SESSION_RUNTIME_USER_UNITS_DIR ]] || {
      echo "unexpected staged runtime units during pacman $1" >&2
      exit 89
    }
  fi
}
if [[ ${1:-} == "-Syyuu" ]]; then
  check_staged "$1"
  if [[ ${SUDO_TEST_DROP_ON_REFRESH:-0} == "1" ]]; then
    /usr/bin/rm -f \
      "$OMARCHY_SESSION_ETC_USER_UNITS_DIR/omarchy-hyprland.service" \
      "$OMARCHY_SESSION_ETC_USER_UNITS_DIR/omarchy-session.target" \
      "$OMARCHY_SESSION_ETC_USER_UNITS_DIR/omarchy-session-shutdown.target"
  fi
elif [[ ${1:-} == "-S" ]]; then
  check_staged "$1"
  if [[ ${SUDO_TEST_DROP_SESSION_UNITS:-0} == "1" ]]; then
    /usr/bin/rm -f \
      "$OMARCHY_SESSION_ETC_USER_UNITS_DIR/omarchy-hyprland.service" \
      "$OMARCHY_SESSION_ETC_USER_UNITS_DIR/omarchy-session.target" \
      "$OMARCHY_SESSION_ETC_USER_UNITS_DIR/omarchy-session-shutdown.target"
  fi
  if [[ -n ${SUDO_TEST_SWAP_SIGNAL:-} ]]; then
    kill -s "$SUDO_TEST_SWAP_SIGNAL" 0
  fi
  if [[ ${SUDO_TEST_FAIL_SWAP:-0} == "1" ]]; then
    exit 19
  fi
fi
STUB
  chmod +x "$SUDO_TEST_ROOT/bin/pacman"
  ln -s ../bin/pacman "$SUDO_TEST_ROOT/mock/pacman"
}

restore_session_test_stubs() {
  ln -sfn test-step "$SUDO_TEST_ROOT/bin/pacman"
  ln -sfn ../bin/test-step "$SUDO_TEST_ROOT/mock/pacman"
  rmdir "$systemd_runtime" 2>/dev/null || true
  rm -rf \
    "$OMARCHY_SESSION_ETC_USER_UNITS_DIR" \
    "$OMARCHY_SESSION_RUNTIME_USER_UNITS_DIR" \
    "$OMARCHY_SESSION_USER_RUNTIME_UNITS_DIR" \
    "$OMARCHY_SESSION_USER_CONFIG_UNITS_DIR"
}

assert_staged_unit_matches() {
  local unit="$1" src="${2:-$ROOT/etc/systemd/user/$1}"
  { printf '# staged-by: omarchy-channel-set\n'; /usr/bin/cat -- "$src"; } |
    cmp -s -- - "$OMARCHY_SESSION_RUNTIME_USER_UNITS_DIR/$unit" ||
    fail "staged runtime copy of $unit does not match expected packaged unit"
}

mkdir -p "$systemd_runtime"

# Case 1: Downgrade removes the native session units during Transaction 2 (edge -> stable).
# Real packaged unit files must be staged before Transaction 1, remain afterward, and
# mark reboot-required exactly once.
setup_native_session_fixture
install_swap_pacman_stub
reset_boundary
SUDO_TEST_DROP_SESSION_UNITS=1 run_channel stable ||
  fail "downgrade removing native session units failed" "$(<"$boundary_tmp/output")"
assert_channel_order
for unit in omarchy-hyprland.service omarchy-session.target omarchy-session-shutdown.target; do
  assert_staged_unit_matches "$unit"
done
(( $(grep -Fxc 'step:omarchy-state set reboot-required' "$SUDO_TEST_LOG") == 1 )) ||
  fail "downgrade removing native session units should mark reboot-required exactly once" "$(<"$SUDO_TEST_LOG")"
pass "downgrading off native session units stages real unit copies before refresh and marks reboot-required once"

# Case 2: Downgrade removes the native session units during Transaction 1 (rc -> stable).
setup_native_session_fixture
reset_boundary
SUDO_TEST_DROP_ON_REFRESH=1 run_channel stable ||
  fail "refresh downgrade removing native session units failed" "$(<"$boundary_tmp/output")"
for unit in omarchy-hyprland.service omarchy-session.target omarchy-session-shutdown.target; do
  assert_staged_unit_matches "$unit"
done
(( $(grep -Fxc 'step:omarchy-state set reboot-required' "$SUDO_TEST_LOG") == 1 )) ||
  fail "refresh downgrade removing native session units did not mark reboot-required once" "$(<"$SUDO_TEST_LOG")"
pass "rc -> stable downgrade removing units during Transaction 1 is protected and marks reboot-required"

# Case 3: Unusable runtime entries (masks, directories, dangling symlinks, symlinks
# into /etc/systemd/user/, and per-user shadows) are never overwritten and refuse
# cleanly before sudo or pacman runs; a valid independent fallback succeeds.
assert_unusable_refused() {
  local label="$1"
  reset_boundary
  if SUDO_TEST_DROP_SESSION_UNITS=1 run_channel stable; then
    fail "$label was accepted instead of refused" "$(<"$boundary_tmp/output")"
  fi
  ! grep -Eq '^sudo |^step:pacman ' "$SUDO_TEST_LOG" ||
    fail "$label reached sudo or pacman before refusing" "$(<"$SUDO_TEST_LOG")"
}

# 3a: /dev/null mask in /run/systemd/user
setup_native_session_fixture
mkdir -p "$OMARCHY_SESSION_RUNTIME_USER_UNITS_DIR"
ln -s /dev/null "$OMARCHY_SESSION_RUNTIME_USER_UNITS_DIR/omarchy-hyprland.service"
assert_unusable_refused "/dev/null mask"
[[ -L $OMARCHY_SESSION_RUNTIME_USER_UNITS_DIR/omarchy-hyprland.service && $(readlink "$OMARCHY_SESSION_RUNTIME_USER_UNITS_DIR/omarchy-hyprland.service") == "/dev/null" ]] ||
  fail "/dev/null mask was disturbed"

# 3b: 0-byte empty mask in /run/systemd/user
setup_native_session_fixture
mkdir -p "$OMARCHY_SESSION_RUNTIME_USER_UNITS_DIR"
: >"$OMARCHY_SESSION_RUNTIME_USER_UNITS_DIR/omarchy-session.target"
assert_unusable_refused "0-byte empty mask"
[[ -f $OMARCHY_SESSION_RUNTIME_USER_UNITS_DIR/omarchy-session.target && ! -s $OMARCHY_SESSION_RUNTIME_USER_UNITS_DIR/omarchy-session.target ]] ||
  fail "0-byte empty mask was disturbed"

# 3c: dangling symlink in /run/systemd/user
setup_native_session_fixture
mkdir -p "$OMARCHY_SESSION_RUNTIME_USER_UNITS_DIR"
ln -s "$boundary_tmp/does-not-exist" "$OMARCHY_SESSION_RUNTIME_USER_UNITS_DIR/omarchy-session-shutdown.target"
assert_unusable_refused "dangling runtime symlink"
[[ -L $OMARCHY_SESSION_RUNTIME_USER_UNITS_DIR/omarchy-session-shutdown.target && $(readlink "$OMARCHY_SESSION_RUNTIME_USER_UNITS_DIR/omarchy-session-shutdown.target") == "$boundary_tmp/does-not-exist" ]] ||
  fail "dangling runtime symlink was disturbed"

# 3d: existing directory at unit destination
setup_native_session_fixture
mkdir -p "$OMARCHY_SESSION_RUNTIME_USER_UNITS_DIR/omarchy-hyprland.service"
assert_unusable_refused "directory destination"
[[ -d $OMARCHY_SESSION_RUNTIME_USER_UNITS_DIR/omarchy-hyprland.service && ! -e $OMARCHY_SESSION_RUNTIME_USER_UNITS_DIR/omarchy-hyprland.service/omarchy-hyprland.service ]] ||
  fail "directory destination was disturbed"

# 3e: symlink in /run/systemd/user pointing back into /etc/systemd/user
setup_native_session_fixture
mkdir -p "$OMARCHY_SESSION_RUNTIME_USER_UNITS_DIR"
ln -s "$OMARCHY_SESSION_ETC_USER_UNITS_DIR/omarchy-session.target" "$OMARCHY_SESSION_RUNTIME_USER_UNITS_DIR/omarchy-session.target"
assert_unusable_refused "runtime symlink pointing into /etc/systemd/user"
[[ -L $OMARCHY_SESSION_RUNTIME_USER_UNITS_DIR/omarchy-session.target && $(readlink "$OMARCHY_SESSION_RUNTIME_USER_UNITS_DIR/omarchy-session.target") == "$OMARCHY_SESSION_ETC_USER_UNITS_DIR/omarchy-session.target" ]] ||
  fail "/etc-pointing runtime symlink was disturbed"

# 3f: higher-precedence per-user runtime and config shadows
setup_native_session_fixture
mkdir -p "$OMARCHY_SESSION_USER_RUNTIME_UNITS_DIR"
ln -s /dev/null "$OMARCHY_SESSION_USER_RUNTIME_UNITS_DIR/omarchy-session.target"
assert_unusable_refused "per-user runtime mask shadow"
[[ -L $OMARCHY_SESSION_USER_RUNTIME_UNITS_DIR/omarchy-session.target && $(readlink "$OMARCHY_SESSION_USER_RUNTIME_UNITS_DIR/omarchy-session.target") == "/dev/null" ]] ||
  fail "per-user runtime mask shadow was disturbed"

setup_native_session_fixture
mkdir -p "$OMARCHY_SESSION_USER_CONFIG_UNITS_DIR"
ln -s /dev/null "$OMARCHY_SESSION_USER_CONFIG_UNITS_DIR/omarchy-session.target"
assert_unusable_refused "per-user config mask shadow"
[[ -L $OMARCHY_SESSION_USER_CONFIG_UNITS_DIR/omarchy-session.target && $(readlink "$OMARCHY_SESSION_USER_CONFIG_UNITS_DIR/omarchy-session.target") == "/dev/null" ]] ||
  fail "per-user config mask shadow was disturbed"

# 3g: unmanaged stale/mismatched content at /run/systemd/user is refused without disturbing it
setup_native_session_fixture
mkdir -p "$OMARCHY_SESSION_RUNTIME_USER_UNITS_DIR"
printf '# stale incompatible unit\n' >"$OMARCHY_SESSION_RUNTIME_USER_UNITS_DIR/omarchy-session.target"
assert_unusable_refused "stale mismatched runtime unit"
[[ $(<"$OMARCHY_SESSION_RUNTIME_USER_UNITS_DIR/omarchy-session.target") == "# stale incompatible unit" ]] ||
  fail "stale mismatched runtime unit was disturbed"

# 3h: competing directory appearing right before staging (between preflight and ln -T)
# must neither receive a link inside it nor allow pacman to run.
setup_native_session_fixture
/usr/bin/cp "$SUDO_TEST_ROOT/mock/sudo" "$boundary_tmp/saved-sudo"
cat >"$SUDO_TEST_ROOT/mock/sudo" <<'STUB'
#!/bin/bash
set -euo pipefail
if [[ ${1:-} == "/usr/bin/bash" ]]; then
  /usr/bin/mkdir -p "$OMARCHY_SESSION_RUNTIME_USER_UNITS_DIR/omarchy-session.target"
fi
exec "$SUDO_TEST_RACE_REAL_SUDO" "$@"
STUB
chmod +x "$SUDO_TEST_ROOT/mock/sudo"
reset_boundary
if SUDO_TEST_RACE_REAL_SUDO="$boundary_tmp/saved-sudo" SUDO_TEST_DROP_SESSION_UNITS=1 run_channel stable; then
  /usr/bin/mv "$boundary_tmp/saved-sudo" "$SUDO_TEST_ROOT/mock/sudo"
  fail "raced directory appearing before staging was accepted" "$(<"$boundary_tmp/output")"
fi
/usr/bin/mv "$boundary_tmp/saved-sudo" "$SUDO_TEST_ROOT/mock/sudo"
[[ -d $OMARCHY_SESSION_RUNTIME_USER_UNITS_DIR/omarchy-session.target && -z $(ls -A "$OMARCHY_SESSION_RUNTIME_USER_UNITS_DIR/omarchy-session.target") ]] ||
  fail "ln -T wrote inside a raced directory destination"
! grep -Eq '^step:pacman ' "$SUDO_TEST_LOG" ||
  fail "post-staging validation let pacman run after raced directory" "$(<"$SUDO_TEST_LOG")"

# 3i: valid independent pre-existing fallback symlink matching the packaged unit succeeds
setup_native_session_fixture
mkdir -p "$OMARCHY_SESSION_RUNTIME_USER_UNITS_DIR" "$boundary_tmp/independent-units"
/usr/bin/cp "$ROOT/etc/systemd/user/omarchy-session.target" "$boundary_tmp/independent-units/omarchy-session.target"
ln -s "$boundary_tmp/independent-units/omarchy-session.target" "$OMARCHY_SESSION_RUNTIME_USER_UNITS_DIR/omarchy-session.target"
reset_boundary
SUDO_TEST_DROP_SESSION_UNITS=0 run_channel edge ||
  fail "valid independent fallback symlink failed" "$(<"$boundary_tmp/output")"
[[ -L $OMARCHY_SESSION_RUNTIME_USER_UNITS_DIR/omarchy-session.target ]] ||
  fail "valid pre-existing symlink was unnecessarily replaced"
! grep -Fxq 'step:omarchy-state set reboot-required' "$SUDO_TEST_LOG" ||
  fail "keeping native session units needlessly marked reboot-required" "$(<"$SUDO_TEST_LOG")"
pass "unusable/stale/raced runtime and user overrides are preserved and refused before pacman, while matching fallbacks succeed"

# Case 4a: Package-backed (NOT leaving dev) with pre-existing runtime copies still detects
# /etc unit removal and marks reboot-required once.
setup_native_session_fixture
mkdir -p "$OMARCHY_SESSION_RUNTIME_USER_UNITS_DIR"
for unit in omarchy-hyprland.service omarchy-session.target omarchy-session-shutdown.target; do
  /usr/bin/cp "$ROOT/etc/systemd/user/$unit" "$OMARCHY_SESSION_RUNTIME_USER_UNITS_DIR/$unit"
done
reset_boundary
SUDO_TEST_DROP_SESSION_UNITS=1 run_channel stable ||
  fail "package-backed downgrade with pre-existing runtime copies failed" "$(<"$boundary_tmp/output")"
(( $(grep -Fxc 'step:omarchy-state set reboot-required' "$SUDO_TEST_LOG") == 1 )) ||
  fail "pre-existing runtime copies did not trigger reboot-required on unit removal" "$(<"$SUDO_TEST_LOG")"

# Case 4b: Leaving dev during a downgrade that also removes /etc units deduplicates
# reboot-required to exactly one invocation.
setup_native_session_fixture
reset_boundary
OMARCHY_PATH="$SUDO_TEST_HOME/omarchy" SUDO_TEST_DROP_SESSION_UNITS=1 run_channel stable ||
  fail "leaving dev with unit removal failed" "$(<"$boundary_tmp/output")"
(( $(grep -Fxc 'step:omarchy-state set reboot-required' "$SUDO_TEST_LOG") == 1 )) ||
  fail "leaving dev plus unit removal should mark reboot-required exactly once" "$(<"$SUDO_TEST_LOG")"

# Case 4c: Earlier switch in the same boot left our staged copies behind, then a package
# update edited /etc/systemd/user/omarchy-hyprland.service. Subsequent switches in the
# same boot (both keeping and removing native units) must atomically replace our staged
# copy (new inode via mv -T, never an in-place rewrite) instead of refusing.
setup_native_session_fixture
reset_boundary
SUDO_TEST_DROP_SESSION_UNITS=0 run_channel edge ||
  fail "first switch in boot failed" "$(<"$boundary_tmp/output")"
assert_staged_unit_matches omarchy-hyprland.service
inode_v1=$(stat -c %i "$OMARCHY_SESSION_RUNTIME_USER_UNITS_DIR/omarchy-hyprland.service")
updated_v2="$boundary_tmp/updated-hyprland-v2.service"
{ /usr/bin/cat "$ROOT/etc/systemd/user/omarchy-hyprland.service"; printf '# updated v2 in same boot\n'; } >"$updated_v2"
/usr/bin/cp "$updated_v2" "$OMARCHY_SESSION_ETC_USER_UNITS_DIR/omarchy-hyprland.service"
reset_boundary
SUDO_TEST_DROP_SESSION_UNITS=0 run_channel edge ||
  fail "second switch in same boot after /etc unit update was refused" "$(<"$boundary_tmp/output")"
assert_staged_unit_matches omarchy-hyprland.service "$updated_v2"
inode_v2=$(stat -c %i "$OMARCHY_SESSION_RUNTIME_USER_UNITS_DIR/omarchy-hyprland.service")
[[ $inode_v2 != "$inode_v1" ]] ||
  fail "same-boot refresh rewrote staged copy in place instead of atomic rename"
! grep -Fxq 'step:omarchy-state set reboot-required' "$SUDO_TEST_LOG" ||
  fail "same-boot refresh keeping native units needlessly marked reboot-required" "$(<"$SUDO_TEST_LOG")"

# Edit /etc again before downgrading so the downgrade itself starts with a stale marked copy.
updated_v3="$boundary_tmp/updated-hyprland-v3.service"
{ /usr/bin/cat "$ROOT/etc/systemd/user/omarchy-hyprland.service"; printf '# updated v3 before downgrade\n'; } >"$updated_v3"
/usr/bin/cp "$updated_v3" "$OMARCHY_SESSION_ETC_USER_UNITS_DIR/omarchy-hyprland.service"
reset_boundary
SUDO_TEST_DROP_SESSION_UNITS=1 run_channel stable ||
  fail "downgrade starting with stale marked copy failed" "$(<"$boundary_tmp/output")"
assert_staged_unit_matches omarchy-hyprland.service "$updated_v3"
inode_v3=$(stat -c %i "$OMARCHY_SESSION_RUNTIME_USER_UNITS_DIR/omarchy-hyprland.service")
[[ $inode_v3 != "$inode_v2" ]] ||
  fail "downgrade refresh rewrote staged copy in place instead of atomic rename"
(( $(grep -Fxc 'step:omarchy-state set reboot-required' "$SUDO_TEST_LOG") == 1 )) ||
  fail "downgrade after same-boot refresh did not mark reboot-required once" "$(<"$SUDO_TEST_LOG")"
pass "pre-existing runtime copies, leaving dev deduplication, and same-boot staged copy refresh verified"

# Case 5: Failed swap before removal exits 19 without reboot-required; failed swap AFTER
# removal exits 19, retains exact staged copies, and marks reboot-required via EXIT trap.
setup_native_session_fixture
reset_boundary
rc=0
SUDO_TEST_DROP_SESSION_UNITS=0 SUDO_TEST_FAIL_SWAP=1 run_channel stable || rc=$?
(( rc == 19 )) || fail "failed swap before removal returned $rc (expected 19)" "$(<"$boundary_tmp/output")"
! grep -Fxq 'step:omarchy-state set reboot-required' "$SUDO_TEST_LOG" ||
  fail "failed swap before removal should not mark reboot-required" "$(<"$SUDO_TEST_LOG")"

setup_native_session_fixture
reset_boundary
rc=0
SUDO_TEST_DROP_SESSION_UNITS=1 SUDO_TEST_FAIL_SWAP=1 run_channel stable || rc=$?
(( rc == 19 )) || fail "failed swap after removal returned $rc (expected 19)" "$(<"$boundary_tmp/output")"
for unit in omarchy-hyprland.service omarchy-session.target omarchy-session-shutdown.target; do
  assert_staged_unit_matches "$unit"
done
(( $(grep -Fxc 'step:omarchy-state set reboot-required' "$SUDO_TEST_LOG") == 1 )) ||
  fail "failed swap after removal did not mark reboot-required once" "$(<"$SUDO_TEST_LOG")"
pass "failed swaps preserve exit status, retain copies, and mark reboot-required iff native units were removed"

# Case 6: Signal during swap BEFORE removal skips reboot-required; signal AFTER removal
# retains copies and marks reboot-required exactly once.
setup_native_session_fixture
reset_boundary
rc=0
SUDO_TEST_DROP_SESSION_UNITS=0 SUDO_TEST_SWAP_SIGNAL=TERM setsid -w "$OMARCHY_PATH/bin/omarchy-channel-set" stable >"$boundary_tmp/output" 2>&1 || rc=$?
(( rc == 143 )) || fail "TERM before removal exited $rc (expected 143)" "$(<"$boundary_tmp/output")"
! grep -Fxq 'step:omarchy-state set reboot-required' "$SUDO_TEST_LOG" ||
  fail "TERM before removal should not mark reboot-required" "$(<"$SUDO_TEST_LOG")"

setup_native_session_fixture
reset_boundary
rc=0
SUDO_TEST_DROP_SESSION_UNITS=1 SUDO_TEST_SWAP_SIGNAL=TERM setsid -w "$OMARCHY_PATH/bin/omarchy-channel-set" stable >"$boundary_tmp/output" 2>&1 || rc=$?
(( rc == 143 )) || fail "TERM after removal exited $rc (expected 143)" "$(<"$boundary_tmp/output")"
for unit in omarchy-hyprland.service omarchy-session.target omarchy-session-shutdown.target; do
  assert_staged_unit_matches "$unit"
done
(( $(grep -Fxc 'step:omarchy-state set reboot-required' "$SUDO_TEST_LOG") == 1 )) ||
  fail "TERM after removal did not mark reboot-required once" "$(<"$SUDO_TEST_LOG")"

# Case 6b: TERM interrupting omarchy-state when leaving dev (with intact /etc units)
# triggers the EXIT trap retry so reboot-required is still marked.
setup_native_session_fixture
/usr/bin/cp "$SUDO_TEST_ROOT/bin/omarchy-state" "$boundary_tmp/saved-state"
cat >"$SUDO_TEST_ROOT/bin/omarchy-state" <<'STUB'
#!/bin/bash
set -euo pipefail
if [[ ! -e $SUDO_TEST_STATE_ONCE ]]; then
  : >"$SUDO_TEST_STATE_ONCE"
  kill -TERM "$PPID"
  exit 143
fi
printf 'step:omarchy-state %s\n' "$*" >>"$SUDO_TEST_LOG"
STUB
chmod +x "$SUDO_TEST_ROOT/bin/omarchy-state"
reset_boundary
rm -f "$boundary_tmp/state-once"
rc=0
SUDO_TEST_STATE_ONCE="$boundary_tmp/state-once" OMARCHY_PATH="$SUDO_TEST_HOME/omarchy" SUDO_TEST_DROP_SESSION_UNITS=0 "$SUDO_TEST_ROOT/bin/omarchy-channel-set" stable >"$boundary_tmp/output" 2>&1 || rc=$?
/usr/bin/mv "$boundary_tmp/saved-state" "$SUDO_TEST_ROOT/bin/omarchy-state"
(( rc == 143 )) || fail "TERM during leaving-dev reboot marker exited $rc (expected 143)" "$(<"$boundary_tmp/output")"
(( $(grep -Fxc 'step:omarchy-state set reboot-required' "$SUDO_TEST_LOG") == 1 )) ||
  fail "EXIT trap did not retry interrupted leaving-dev reboot-required marker" "$(<"$SUDO_TEST_LOG")"
pass "TERM during swap or reboot marking retains copies and retries reboot-required accurately"

# Case 7: Non-systemd host stages nothing AND omits systemd-run --scope; booted-systemd
# host with no native units stages nothing AND wraps pacman -S in systemd-run --scope.
setup_native_session_fixture
rmdir "$systemd_runtime"
reset_boundary
SUDO_TEST_EXPECT_STAGED=0 run_channel stable ||
  fail "unscoped non-systemd swap failed" "$(<"$boundary_tmp/output")"
assert_channel_order
grep -Fq 'sudo env OMARCHY_UPDATE_PACMAN=1 pacman -S --needed --noconfirm --ask 4 ' "$SUDO_TEST_LOG" ||
  fail "non-systemd swap unexpectedly added systemd-run" "$(<"$SUDO_TEST_LOG")"

mkdir -p "$systemd_runtime"
rm -rf "$OMARCHY_SESSION_ETC_USER_UNITS_DIR" "$OMARCHY_SESSION_RUNTIME_USER_UNITS_DIR"
reset_boundary
SUDO_TEST_EXPECT_STAGED=0 run_channel stable ||
  fail "scoped swap without native units failed" "$(<"$boundary_tmp/output")"
assert_channel_order
grep -Fq 'sudo env OMARCHY_UPDATE_PACMAN=1 systemd-run --scope --quiet --collect pacman -S --needed --noconfirm --ask 4 ' "$SUDO_TEST_LOG" ||
  fail "booted-systemd swap did not wrap pacman -S in systemd-run --scope" "$(<"$SUDO_TEST_LOG")"

# Case 8: Real omarchy-update-lock contention, FD inheritance across script(1) into
# omarchy-update, single dev confirmation, and zero log truncation by contenders.
lock_runtime="$boundary_tmp/lock-runtime"
mkdir -m 700 "$lock_runtime"
rm -f "$SUDO_TEST_ROOT/bin/omarchy-update-lock"
copy_boundary_file bin/omarchy-update-lock
/usr/bin/cp "$SUDO_TEST_ROOT/bin/omarchy-channel-set" "$boundary_tmp/saved-channel-set"
/usr/bin/cp "$SUDO_TEST_ROOT/bin/omarchy-update" "$boundary_tmp/saved-update"
/usr/bin/cp "$SUDO_TEST_HOME/omarchy/bin/omarchy-update" "$boundary_tmp/saved-dev-update"
lock_log="$boundary_tmp/channel-update.log"
sed -i "s#/tmp/omarchy-update\.log#$lock_log#g" "$SUDO_TEST_ROOT/bin/omarchy-channel-set"
cat >"$SUDO_TEST_ROOT/bin/omarchy-update" <<'STUB'
#!/bin/bash
set -euo pipefail
# Call the real copied omarchy-update-lock explicitly so the dev checkout's
# original test-step stub on PATH cannot shadow it.
"$SUDO_TEST_ROOT/bin/omarchy-update-lock" held || { echo "lock FD not inherited into omarchy-update" >&2; exit 91; }
printf 'step:omarchy-update-lock-inherited %s\n' "$*" >>"$SUDO_TEST_LOG"
STUB
chmod +x "$SUDO_TEST_ROOT/bin/omarchy-update"
/usr/bin/cp "$SUDO_TEST_ROOT/bin/omarchy-update" "$SUDO_TEST_HOME/omarchy/bin/omarchy-update"

# 8a: Unlogged dev switch acquires real flock, starts script(1), prompts gum once,
# and hands the live lock FD into omarchy-update.
reset_boundary
rm -f "$lock_log"
if ! env -u OMARCHY_UPDATE_LOGGED -u OMARCHY_UPDATE_LOCK_FD \
  XDG_RUNTIME_DIR="$lock_runtime" \
  SUDO_TEST_EXPECT_STAGED=0 \
  "$SUDO_TEST_ROOT/bin/omarchy-channel-set" dev >"$boundary_tmp/output" 2>&1; then
  fail "real lock + script dev switch failed" "$(<"$boundary_tmp/output")"
fi
(( $(grep -Fc 'step:gum confirm ' "$SUDO_TEST_LOG") == 1 )) ||
  fail "dev confirmation ran more than once across real lock + script re-exec" "$(<"$SUDO_TEST_LOG")"
grep -Fxq 'step:omarchy-update-lock-inherited -y' "$SUDO_TEST_LOG" ||
  fail "real lock FD was not inherited through script into omarchy-update" "$(<"$SUDO_TEST_LOG")"

# 8b: Competing switch while real flock is held fails before script(1) opens the log,
# leaving the active update's log untouched.
reset_boundary
printf 'active update log\n' >"$lock_log"
exec {held_lock_fd}<>"$lock_runtime/omarchy-update.lock"
flock -n "$held_lock_fd"
rc=0
env -u OMARCHY_UPDATE_LOGGED -u OMARCHY_UPDATE_LOCK_FD \
  XDG_RUNTIME_DIR="$lock_runtime" \
  SUDO_TEST_EXPECT_STAGED=0 \
  "$SUDO_TEST_ROOT/bin/omarchy-channel-set" stable >"$boundary_tmp/output" 2>&1 || rc=$?
exec {held_lock_fd}>&-
(( rc != 0 )) || fail "contending channel switch succeeded while real lock was held" "$(<"$boundary_tmp/output")"
[[ $(<"$lock_log") == "active update log" ]] ||
  fail "contending channel switch truncated the active update log" "$(<"$lock_log")"
! grep -Eq '^sudo |^step:pacman ' "$SUDO_TEST_LOG" ||
  fail "contending channel switch ran privileged work while lock was held" "$(<"$SUDO_TEST_LOG")"

/usr/bin/mv "$boundary_tmp/saved-channel-set" "$SUDO_TEST_ROOT/bin/omarchy-channel-set"
/usr/bin/mv "$boundary_tmp/saved-update" "$SUDO_TEST_ROOT/bin/omarchy-update"
/usr/bin/mv "$boundary_tmp/saved-dev-update" "$SUDO_TEST_HOME/omarchy/bin/omarchy-update"
ln -sfn test-step "$SUDO_TEST_ROOT/bin/omarchy-update-lock"
restore_session_test_stubs
pass "systemd-run scoping, real lock contention/inheritance, single dev confirmation, and log preservation verified"

# Case 9 & 10: Switching from edge to stable/rc:
# - Replaces installed -dev packages (both, single, or combined with Pinta)
#   only after proving in a conflict-aware isolated prepare check that no
#   unrelated conflicts, target-drop warnings, unexpected prompts, versioned-
#   conflict mismatches, or IgnorePkg/IgnoreGroup holds on sync targets exist.
# - Leaves machines already on stable/rc (no -dev installed) on plain -Syyuu
#   without --ask 4 or explicit release targets.
# - Models real pacman 7.1 stream separation, ANSI color, large stderr & multi-
#   stanza -Si output without pipefail SIGPIPE, real fail->retry and fail->pivot
#   provenance persistence, DBPath change in pre-refresh-pacman, and Validated By
#   None/Unknown rejection.
# - Every negative control clears the blocker when excluded from sim_db and has
#   a matching positive control so removing any guard fails the test.
# - Proves staged signed archive -Udd verification (refusing missing/unreadable/
#   bad .sig), exact-commit post-Suu verification, rollback (including orphan
#   deps without -dev, pruned cache, closed stderr, failed reinstall retaining
#   staged recovery dir, wrong-reason/query-error detection, and real SIGTERM
#   late-commit skip clearing provenance).
setup_downgrade_fixture() {
  rm -rf "$boundary_tmp/dep-db" "$boundary_tmp/dep-db-alt" "$boundary_tmp/dep-cache" "$boundary_tmp/dep-state" "$SUDO_TEST_HOME/.local/state/omarchy"
  mkdir -p "$boundary_tmp/dep-db/local" "$boundary_tmp/dep-db/sync" \
    "$boundary_tmp/dep-db-alt/local" "$boundary_tmp/dep-db-alt/sync" \
    "$boundary_tmp/dep-cache" "$boundary_tmp/dep-state"
  # Format: name|ver|arch|groups|reason|validated
  local spec name ver arch groups reason validated
  for spec in \
    "omarchy-dev|4.6.0.r9597-1|aarch64|None|Explicitly installed|Signature" \
    "omarchy-settings-dev|4.6.0.r9597-1|aarch64|None|Explicitly installed|Signature" \
    "omarchy-mac|0.2.14-5|aarch64|None|Explicitly installed|Signature" \
    "aquamarine|0.16.0-2.3|aarch64|None|Installed as a dependency for another package|Signature" \
    "mesa-aurora|1:27.0-3|aarch64|None|Installed as a dependency for another package|Signature" \
    "omarchy-splashd|0.1.3-1|aarch64|None|Installed as a dependency for another package|Signature" \
    "opencl-aurora|1:27.0-3|aarch64|None|Installed as a dependency for another package|Signature" \
    "orphan-edge-dep|1.0-1|any|None|Installed as a dependency for another package|Signature" \
    "edge-meta|1.0-1|any|None|Installed as a dependency for another package|Signature" \
    "edge-leaf|1.0-1|any|None|Installed as a dependency for another package|Signature" \
    "ignored-group-dep|1.0-1|any|held-grp|Installed as a dependency for another package|Signature" \
    "user-explicit-pkg|1.0-1|aarch64|None|Explicitly installed|Signature" \
    "repo-dep-pkg|1.0-1|aarch64|None|Installed as a dependency for another package|Signature" \
    "aur-dep-pkg|1.0-1|aarch64|None|Installed as a dependency for another package|Signature" \
    "rebuilt-local-dep|1.0-1|aarch64|None|Installed as a dependency for another package|None" \
    "unknown-val-dep|1.0-1|aarch64|None|Installed as a dependency for another package|Unknown" \
    "local-ver-mismatch|1.0-local|aarch64|None|Installed as a dependency for another package|Signature" \
    "my-aur-app|1.0-1|aarch64|None|Explicitly installed|None" \
    "core-dep-pkg|1.0-1|aarch64|None|Installed as a dependency for another package|Signature" \
    "pinta|3.0-1|any|None|Explicitly installed|Signature"; do
    IFS='|' read -r name ver arch groups reason validated <<<"$spec"
    case "$name" in
      omarchy-dev) [[ ${SUDO_TEST_INSTALL_DEV:-both} == "both" || ${SUDO_TEST_INSTALL_DEV:-both} == "omarchy-only" ]] || continue ;;
      omarchy-settings-dev) [[ ${SUDO_TEST_INSTALL_DEV:-both} == "both" || ${SUDO_TEST_INSTALL_DEV:-both} == "settings-only" ]] || continue ;;
      pinta) [[ ${SUDO_TEST_WITH_PINTA:-0} == "1" ]] || continue ;;
    esac
    mkdir -p "$boundary_tmp/dep-db/local/${name}-${ver}"
    mkdir -p "$boundary_tmp/dep-db-alt/local/${name}-${ver}"
    printf '%s|%s|%s|%s|%s|%s\n' "$name" "$ver" "$arch" "$groups" "$reason" "$validated" >>"$boundary_tmp/dep-state/installed"
  done

  # Write valid signed cached archives plus decoys that must be rejected.
  local cspec cname cver carch
  for cspec in \
    "omarchy-splashd|0.1.3-1|aarch64" \
    "opencl-aurora|1:27.0-3|aarch64" \
    "orphan-edge-dep|1.0-1|any" \
    "edge-meta|1.0-1|any" \
    "edge-leaf|1.0-1|any" \
    "ignored-group-dep|1.0-1|any" \
    "user-explicit-pkg|1.0-1|aarch64" \
    "repo-dep-pkg|1.0-1|aarch64" \
    "aur-dep-pkg|1.0-1|aarch64" \
    "rebuilt-local-dep|1.0-1|aarch64" \
    "unknown-val-dep|1.0-1|aarch64" \
    "local-ver-mismatch|1.0-local|aarch64" \
    "core-dep-pkg|1.0-1|aarch64"; do
    IFS='|' read -r cname cver carch <<<"$cspec"
    printf 'VALID|%s|%s|%s|SIGOK\n' "$cname" "$cver" "$carch" >"$boundary_tmp/dep-cache/${cname}-${cver}-${carch}.pkg.tar.zst"
    printf 'GOODSIG\n' >"$boundary_tmp/dep-cache/${cname}-${cver}-${carch}.pkg.tar.zst.sig"
  done
  printf 'PART\n' >"$boundary_tmp/dep-cache/omarchy-splashd-0.1.3-1-aarch64.pkg.tar.zst.part"
  printf 'VALID|opencl-aurora|1:27.0-3|x86_64|SIGOK\n' >"$boundary_tmp/dep-cache/opencl-aurora-1:27.0-3-x86_64.pkg.tar.zst.old"
  printf 'VALID|opencl-aurora|1:27.0-3|x86_64|SIGOK\n' >"$boundary_tmp/dep-cache/opencl-aurora-1:27.0-3-x86_64.pkg.tar.zst"
  printf 'GOODSIG\n' >"$boundary_tmp/dep-cache/opencl-aurora-1:27.0-3-x86_64.pkg.tar.zst.sig"
}

rm -f "$SUDO_TEST_ROOT/bin/pacman" "$SUDO_TEST_ROOT/mock/pacman" \
  "$SUDO_TEST_ROOT/bin/pactree" "$SUDO_TEST_ROOT/bin/fakeroot" "$SUDO_TEST_ROOT/bin/pacman-conf"

cat >"$SUDO_TEST_ROOT/bin/fakeroot" <<'STUB'
#!/bin/bash
exec "$@"
STUB
chmod +x "$SUDO_TEST_ROOT/bin/fakeroot"

cat >"$SUDO_TEST_ROOT/bin/pacman-conf" <<'STUB'
#!/bin/bash
set -euo pipefail
case "${1:-}" in
  DBPath)
    if [[ ${SUDO_TEST_DBPATH_FAIL:-0} == "1" ]]; then
      printf '%s\n' "$SUDO_TEST_DEP_DB"
      exit 1
    fi
    if [[ -f ${SUDO_TEST_DEP_STATE:-}/dbpath-override ]]; then
      /usr/bin/cat "$SUDO_TEST_DEP_STATE/dbpath-override"
    else
      printf '%s\n' "$SUDO_TEST_DEP_DB"
    fi
    ;;
  CacheDir) printf '%s\n' "$SUDO_TEST_DEP_CACHE" ;;
  LocalFileSigLevel)
    case "${SUDO_TEST_LOCAL_SIG_LEVEL:-optional}" in
      never) printf 'PackageNever\n' ;;
      omitted) ;;
      fail) exit 1 ;;
      *) printf 'PackageOptional\nPackageTrustedOnly\n' ;;
    esac
    ;;
  SigLevel)
    case "${SUDO_TEST_SIG_LEVEL:-required}" in
      never) printf 'PackageNever\n' ;;
      fail) exit 1 ;;
      *) printf 'PackageRequired\nPackageTrustedOnly\n' ;;
    esac
    ;;
  IgnorePkg)
    [[ ${SUDO_TEST_PACMAN_CONF_FAIL:-} != "ignorepkg" ]] || exit 1
    [[ -z ${SUDO_TEST_IGNORE_PKGS:-} ]] || printf '%s\n' $SUDO_TEST_IGNORE_PKGS
    ;;
  IgnoreGroup)
    [[ ${SUDO_TEST_PACMAN_CONF_FAIL:-} != "ignoregroup" ]] || exit 1
    [[ -z ${SUDO_TEST_IGNORE_GROUPS:-} ]] || printf '%s\n' $SUDO_TEST_IGNORE_GROUPS
    ;;
  *) exit 1 ;;
esac
STUB
chmod +x "$SUDO_TEST_ROOT/bin/pacman-conf"

cat >"$SUDO_TEST_ROOT/bin/pactree" <<'STUB'
#!/bin/bash
set -euo pipefail
if [[ ${SUDO_TEST_PACTREE_MODE:-ok} == "fail" ]]; then
  echo "error: failed to initialize alpm" >&2
  exit 1
fi
pkg="${@: -1}"
if [[ $pkg == "core-dep-pkg" ]]; then
  printf 'core-dep-pkg\npacman\n'
else
  printf '%s\n' "$pkg"
fi
STUB
chmod +x "$SUDO_TEST_ROOT/bin/pactree"

# Allow a test to switch DBPath inside pre-refresh-pacman hook.
/usr/bin/cp "$SUDO_TEST_ROOT/bin/omarchy-hook" "$boundary_tmp/saved-hook"
rm -f "$SUDO_TEST_ROOT/bin/omarchy-hook"
cat >"$SUDO_TEST_ROOT/bin/omarchy-hook" <<'STUB'
#!/bin/bash
set -euo pipefail
printf 'step:omarchy-hook %s\n' "$*" >>"$SUDO_TEST_LOG"
if [[ ${1:-} == "pre-refresh-pacman" && -n ${SUDO_TEST_HOOK_SWITCH_DBPATH:-} ]]; then
  printf '%s\n' "$SUDO_TEST_HOOK_SWITCH_DBPATH" >"$SUDO_TEST_DEP_STATE/dbpath-override"
fi
STUB
chmod +x "$SUDO_TEST_ROOT/bin/omarchy-hook"

cat >"$SUDO_TEST_ROOT/bin/pacman" <<'STUB'
#!/bin/bash
set -euo pipefail
dbpath="$SUDO_TEST_DEP_DB"
if [[ -f $SUDO_TEST_DEP_STATE/dbpath-override ]]; then
  dbpath=$(<"$SUDO_TEST_DEP_STATE/dbpath-override")
fi
rootdir="/"
color="auto"
args=()
while (( $# )); do
  case "$1" in
    --dbpath) dbpath="$2"; shift 2 ;;
    --root) rootdir="$2"; shift 2 ;;
    --cachedir) shift 2 ;;
    --color) color="$2"; shift 2 ;;
    --disable-sandbox) shift ;;
    *) args+=("$1"); shift ;;
  esac
done
set -- "${args[@]}"

lookup_installed() {
  grep -E "^${1}\|" "$SUDO_TEST_DEP_STATE/installed"
}

commit_destination_state() {
  sed -i '/^omarchy-mac|/d;/^aquamarine|/d;/^mesa-aurora|/d' "$SUDO_TEST_DEP_STATE/installed"
  cat >>"$SUDO_TEST_DEP_STATE/installed" <<'DEST'
omarchy-mac|0.2.13-4|aarch64|None|Explicitly installed|Signature
aquamarine|0.16.0-1.4|aarch64|None|Installed as a dependency for another package|Signature
mesa-aurora|1:26.3.0-1|aarch64|None|Installed as a dependency for another package|Signature
DEST
  for t in "$@"; do
    case "$t" in
      omarchy)
        sed -i '/^omarchy-dev|/d;/^omarchy|/d' "$SUDO_TEST_DEP_STATE/installed"
        printf 'omarchy|4.6.3-1|aarch64|None|Explicitly installed|Signature\n' >>"$SUDO_TEST_DEP_STATE/installed"
        ;;
      omarchy-settings)
        sed -i '/^omarchy-settings-dev|/d;/^omarchy-settings|/d' "$SUDO_TEST_DEP_STATE/installed"
        printf 'omarchy-settings|4.6.3-1|aarch64|None|Explicitly installed|Signature\n' >>"$SUDO_TEST_DEP_STATE/installed"
        ;;
      dotnet-runtime-10.0)
        sed -i '/^dotnet-runtime-10\.0|/d' "$SUDO_TEST_DEP_STATE/installed"
        printf 'dotnet-runtime-10.0|10.0.1-1|aarch64|None|Explicitly installed|Signature\n' >>"$SUDO_TEST_DEP_STATE/installed"
        ;;
    esac
  done
  touch "$SUDO_TEST_DEP_STATE/committed"
}

case "${1:-}" in
  -Sl)
    if [[ ${SUDO_TEST_SL_MODE:-ok} == "fail" ]]; then
      echo "error: repository 'omarchy' was not found" >&2
      exit 1
    fi
    if [[ ${SUDO_TEST_SL_MODE:-ok} == "rc-empty" ]]; then
      printf 'omarchy omarchy 4.6.3-1\nomarchy omarchy-settings 4.6.3-1\n'
      exit 0
    fi
    while IFS='|' read -r n v _ _ _ _; do
      case "$n" in
        aur-dep-pkg | my-aur-app | pinta) continue ;;
        local-ver-mismatch) printf 'omarchy %s 2.0-1 [installed: %s]\n' "$n" "$v" ;;
        *) printf 'omarchy %s %s [installed]\n' "$n" "$v" ;;
      esac
    done <"$SUDO_TEST_DEP_STATE/installed"
    exit 0
    ;;
  -Q)
    shift
    if [[ ${SUDO_TEST_Q_STDERR_WARN:-0} == "1" ]]; then
      echo "warning: config file /etc/pacman.conf, line 99: directive 'Foo' not recognized" >&2
    fi
    rc=0
    for q in "$@"; do
      if line=$(lookup_installed "$q"); then
        IFS='|' read -r n v _ _ _ _ <<<"$line"
        printf '%s %s\n' "$n" "$v"
      elif [[ ${SUDO_TEST_DEV_PROVIDER:-0} == "1" && $q == "omarchy-dev" ]] && line=$(lookup_installed omarchy); then
        # Model an installed package providing omarchy-dev after omarchy-dev is removed.
        IFS='|' read -r n v _ _ _ _ <<<"$line"
        printf '%s %s\n' "$n" "$v"
      else
        echo "error: package '$q' was not found" >&2
        rc=1
      fi
    done
    exit "$rc"
    ;;
  -Qi)
    if [[ ${SUDO_TEST_ROLLBACK_MODE:-} == "qi-error" && -e $SUDO_TEST_DEP_STATE/after-suu ]]; then
      echo "error: database lock failure" >&2
      exit 1
    fi
    if line=$(lookup_installed "$2"); then
      IFS='|' read -r n v a g r val <<<"$line"
      printf 'Name            : %s\nVersion         : %s\nArchitecture    : %s\nGroups          : %s\nInstall Reason  : %s\nValidated By    : %s\n' "$n" "$v" "$a" "$g" "$r" "$val"
      exit 0
    fi
    if [[ $2 == "omarchy" ]] && line=$(lookup_installed omarchy-dev); then
      IFS='|' read -r n v a g r val <<<"$line"
      printf 'Name            : %s\nVersion         : %s\nArchitecture    : %s\nGroups          : %s\nInstall Reason  : %s\nValidated By    : %s\n' "$n" "$v" "$a" "$g" "$r" "$val"
      exit 0
    fi
    echo "error: package '$2' was not found" >&2
    exit 1
    ;;
  -Si)
    case "$2" in
      omarchy)
        local_grp="${SUDO_TEST_SYNC_OMARCHY_GROUP:-None}"
        if [[ ${SUDO_TEST_CONFLICT_MODE:-ok} == "version-mismatch" ]]; then
          printf 'Repository      : omarchy\nName            : omarchy\nVersion         : 4.6.3-1\nGroups          : %s\nConflicts With  : omarchy-dev<1.0\n\nRepository      : extra-lowprio\nName            : omarchy\nVersion         : 4.6.3-1\nGroups          : None\nConflicts With  : omarchy-dev\n' "$local_grp"
        elif [[ ${SUDO_TEST_CONFLICT_MODE:-ok} == "large-second-stanza" ]]; then
          printf 'Repository      : omarchy\nName            : omarchy\nVersion         : 4.6.3-1\nGroups          : %s\nConflicts With  : omarchy-dev>=4.0\n\nRepository      : extra-lowprio\nName            : omarchy\nVersion         : 4.6.3-1\nGroups          : held-grp\n' "$local_grp"
          printf 'Description     : padding line %06d to exceed pipe buffer\n' {1..4000}
        elif [[ ${SUDO_TEST_CONFLICT_MODE:-ok} == "version-match" ]]; then
          printf 'Repository      : omarchy\nName            : omarchy\nVersion         : 4.6.3-1\nGroups          : %s\nConflicts With  : omarchy-dev>=4.0\n' "$local_grp"
        else
          printf 'Repository      : omarchy\nName            : omarchy\nVersion         : 4.6.3-1\nGroups          : %s\nConflicts With  : omarchy-dev\n' "$local_grp"
        fi
        ;;
      omarchy-settings)
        printf 'Repository      : omarchy\nName            : omarchy-settings\nVersion         : 4.6.3-1\nGroups          : None\nConflicts With  : omarchy-settings-dev\n'
        ;;
      *)
        echo "error: package '$2' was not found" >&2
        exit 1
        ;;
    esac
    exit 0
    ;;
  -Qp)
    [[ $2 != "$SUDO_TEST_DEP_CACHE"/* ]] || { echo "-Qp validated uncopied cache archive" >&2; exit 96; }
    [[ -r $2 ]] || exit 1
    IFS='|' read -r tag n v a _ <"$2" || exit 1
    [[ $tag == "VALID" ]] || exit 1
    printf '%s %s\n' "$n" "$v"
    exit 0
    ;;
  -Qpi)
    [[ $2 != "$SUDO_TEST_DEP_CACHE"/* ]] || { echo "-Qpi validated uncopied cache archive" >&2; exit 96; }
    [[ -r $2 ]] || exit 1
    IFS='|' read -r tag n v a _ <"$2" || exit 1
    [[ $tag == "VALID" ]] || exit 1
    printf 'Name            : %s\nVersion         : %s\nArchitecture    : %s\n' "$n" "$v" "$a"
    exit 0
    ;;
  -Qdm)
    case "${2:-}" in
      omarchy-splashd | opencl-aurora | orphan-edge-dep | edge-meta | edge-leaf | ignored-group-dep | aur-dep-pkg | rebuilt-local-dep | unknown-val-dep | local-ver-mismatch | core-dep-pkg)
        lookup_installed "$2" >/dev/null
        exit $?
        ;;
      *) exit 1 ;;
    esac
    ;;
  -Dk)
    if [[ ${SUDO_TEST_DK_MODE:-} == "incomplete-metadata" ]]; then
      echo "error: 'broken-pkg-1.0-1': file list is missing" >&2
      exit 1
    fi
    if [[ ${SUDO_TEST_DK_MODE:-} == "preexisting" ]]; then
      echo "error: missing 'missing-lib' dependency for 'preexisting-aur'" >&2
      exit 1
    fi
    if [[ ${SUDO_TEST_DK_MODE:-} == "preexisting-two-cat" ]]; then
      echo "error: missing 'missing-lib' dependency for 'preexisting-aur'" >&2
      echo "error: 'aur-a' conflicts with 'aur-b'" >&2
      exit 2
    fi
    if [[ ${SUDO_TEST_DK_MODE:-} == "reverse-rc-mismatch" ]]; then
      echo "error: missing 'missing-lib' dependency for 'preexisting-aur'" >&2
      echo "error: 'aur-a' conflicts with 'aur-b'" >&2
      if [[ -e $SUDO_TEST_DEP_STATE/committed ]]; then
        exit 1
      fi
      exit 2
    fi
    if [[ ${SUDO_TEST_DK_MODE:-} == "interrupted-137" || ${SUDO_TEST_DK_MODE:-} == "interrupted-143" || ${SUDO_TEST_DK_MODE:-} == "rc-mismatch" ]]; then
      echo "error: missing 'missing-lib' dependency for 'preexisting-aur'" >&2
      if [[ -e $SUDO_TEST_DEP_STATE/committed ]]; then
        case "$SUDO_TEST_DK_MODE" in
          interrupted-137) exit 137 ;;
          interrupted-143) exit 143 ;;
          rc-mismatch) exit 2 ;;
        esac
      fi
      exit 1
    fi
    if [[ ${SUDO_TEST_DK_MODE:-} == "sed-fails-post-dk" ]]; then
      echo "error: missing 'missing-lib' dependency for 'preexisting-aur'" >&2
      if [[ -e $SUDO_TEST_DEP_STATE/committed ]]; then
        touch "$SUDO_TEST_DEP_STATE/fail-next-sed"
      fi
      exit 1
    fi
    if [[ ${SUDO_TEST_DK_MODE:-} == "newly-broken" && -e $SUDO_TEST_DEP_STATE/committed ]]; then
      echo "error: missing 'newly-missing-dep' dependency for 'omarchy-mac'" >&2
      exit 1
    fi
    if [[ ${SUDO_TEST_DK_MODE:-} == "preexisting-plus-new" ]]; then
      echo "error: missing 'missing-lib' dependency for 'preexisting-aur'" >&2
      if [[ -e $SUDO_TEST_DEP_STATE/committed ]]; then
        echo "error: missing 'newly-missing-dep' dependency for 'omarchy-mac'" >&2
      fi
      exit 1
    fi
    if [[ ${SUDO_TEST_DEP_CASE:-} == "orphan-retry-fails" || -e $SUDO_TEST_DEP_STATE/committed ]]; then
      exit 0
    fi
    if [[ ${SUDO_TEST_DEP_CASE:-} == "retry-fails" || ${SUDO_TEST_DEP_CASE:-} == "retry-fails-pruned" || ${SUDO_TEST_DEP_CASE:-} == "retry-missing-staged-sig" || ${SUDO_TEST_DEP_CASE:-} == "retry-closed-stderr" ]]; then
      if ! lookup_installed omarchy-splashd >/dev/null 2>&1 || ! lookup_installed opencl-aurora >/dev/null 2>&1; then
        echo "error: missing 'opencl-aurora' dependency for 'omarchy-mac'" >&2
        exit 1
      fi
    fi
    exit 0
    ;;
  -Rp)
    shift
    err=""
    for p in "$@"; do
      case "$p" in
        omarchy-splashd)
          err+=":: removing omarchy-splashd breaks dependency 'omarchy-splashd>=0.1.2' required by omarchy-dev"$'\n'
          ;;
        opencl-aurora)
          if [[ ${SUDO_TEST_DEP_CASE:-} == "aur-revdep" ]]; then
            err+=":: removing opencl-aurora breaks dependency 'opencl-aurora' required by my-aur-app"$'\n'
          else
            err+=":: removing opencl-aurora breaks dependency 'opencl-aurora' required by omarchy-mac"$'\n'
          fi
          ;;
        orphan-edge-dep) ;;
        edge-leaf)
          if [[ " $* " != *" edge-meta "* ]]; then
            err+=":: removing edge-leaf breaks dependency 'edge-leaf' required by edge-meta"$'\n'
          fi
          ;;
        edge-meta)
          err+=":: removing edge-meta breaks dependency 'edge-meta' required by omarchy-mac"$'\n'
          ;;
      esac
    done
    if [[ -n $err ]]; then
      echo "error: failed to prepare transaction (could not satisfy dependencies)" >&2
      printf '%s' "$err"
      exit 1
    fi
    exit 0
    ;;
  -Udd)
    [[ $rootdir != "/" ]] || { echo "-Udd ran against real root" >&2; exit 91; }
    archive="$2"
    [[ $archive != "$SUDO_TEST_DEP_CACHE"/* ]] || { echo "-Udd validated uncopied cache archive" >&2; exit 96; }
    [[ -r $archive ]] || { echo "error: '$archive': could not open" >&2; exit 1; }
    IFS='|' read -r tag n v _ sigstate <"$archive" || { echo "error: '$archive': corrupt" >&2; exit 1; }
    if [[ $tag != "VALID" || $sigstate != "SIGOK" ]]; then
      echo "error: '$archive': invalid or corrupted package (PGP signature)" >&2
      exit 1
    fi
    if [[ -f ${archive}.sig ]] && [[ $(<"${archive}.sig") != "GOODSIG" ]]; then
      echo "error: '$archive': invalid or corrupted package (PGP signature)" >&2
      exit 1
    fi
    read -r answer || answer=""
    [[ $answer == "n" ]] || { echo "error: missing 'n' stdin in -Udd sim" >&2; exit 95; }
    printf 'loading packages...\nlooking for conflicting packages...\n\nPackage (1)  New Version  Net Change\n\n%s  %s  0.10 MiB\n\n:: Proceed with installation? [Y/n] %s\n' "$n" "$v" "$answer"
    exit 1
    ;;
  -Syy)
    printf 'step:pacman %s\n' "$*" >>"$SUDO_TEST_LOG"
    exit 0
    ;;
  -Syyuu)
    printf 'step:pacman %s\n' "$*" >>"$SUDO_TEST_LOG"
    if [[ ${SUDO_TEST_DEP_CASE:-} == "network-fail-first" ]]; then
      echo "error: failed retrieving file 'omarchy.db'" >&2
      exit 1
    fi
    if [[ ${SUDO_TEST_DEP_CASE:-} == "no-dev-dep-fail" || ${SUDO_TEST_DEP_CASE:-} == "orphan-retry-fails" ]]; then
      printf '\033[1;31merror:\033[0m failed to prepare transaction (could not satisfy dependencies)\n' >&2
      printf 'warning: padding diagnostic line %06d\n' {1..4000} >&2
      if [[ ${SUDO_TEST_DEP_CASE:-} == "orphan-retry-fails" ]]; then
        printf ':: installing mesa-aurora (1:26.3.0-1) breaks dependency '\''mesa-aurora=1:27.0-3'\'' required by orphan-edge-dep\n'
      else
        printf ':: installing mesa-aurora (1:26.3.0-1) breaks dependency '\''mesa-aurora=1:27.0-3'\'' required by opencl-aurora\n'
      fi
      exit 1
    fi
    exit 0
    ;;
  -Suup)
    [[ $dbpath != "$SUDO_TEST_DEP_DB" ]] || { echo "simulation used real dbpath" >&2; exit 91; }
    if [[ ${SUDO_TEST_DEP_CASE:-} == "ignored-revdep" ]]; then
      printf 'omarchy 4.6.3-1\nomarchy-settings 4.6.3-1\naquamarine 0.16.0-1.4\nmesa-aurora 1:26.3.0-1\n'
      exit 0
    fi
    for t in "$@"; do
      case "$t" in
        omarchy) printf 'omarchy 4.6.3-1\n' ;;
        omarchy-settings) printf 'omarchy-settings 4.6.3-1\n' ;;
        dotnet-runtime-10.0) printf 'dotnet-runtime-10.0 10.0.1-1\n' ;;
      esac
    done
    printf 'omarchy-mac 0.2.13-4\naquamarine 0.16.0-1.4\nmesa-aurora 1:26.3.0-1\n'
    exit 0
    ;;
  -Suu)
    if [[ $rootdir != "/" ]]; then
      [[ $dbpath != "$SUDO_TEST_DEP_DB" ]] || { echo "sim prepare used real dbpath" >&2; exit 91; }
      for flag in "$@"; do
        [[ $flag != "--ask" && $flag != "--noconfirm" ]] || { echo "forbidden flag $flag in sim prepare" >&2; exit 94; }
      done
      if lookup_installed omarchy-dev >/dev/null 2>&1; then
        [[ ! -e $dbpath/local/omarchy-dev-4.6.0.r9597-1 ]] || { echo "omarchy-dev not excluded" >&2; exit 92; }
      fi
      if lookup_installed omarchy-settings-dev >/dev/null 2>&1; then
        [[ ! -e $dbpath/local/omarchy-settings-dev-4.6.0.r9597-1 ]] || { echo "omarchy-settings-dev not excluded" >&2; exit 92; }
      fi
      [[ -e $dbpath/local/omarchy-mac-0.2.14-5 ]] || { echo "omarchy-mac missing from sim db" >&2; exit 93; }

      case "${SUDO_TEST_DEP_CASE:-}" in
        unrelated-conflict)
          read -r c_ans || c_ans=""
          [[ $c_ans == "n" ]] || { echo "error: missing 'n' stdin for conflict prompt" >&2; exit 95; }
          echo ":: pipewire-jack and jack2 are in conflict. Remove jack2? [y/N] $c_ans"
          echo "error: unresolvable package conflicts detected" >&2
          echo "error: failed to prepare transaction (conflicting dependencies)" >&2
          exit 1
          ;;
        unexpected-replace)
          read -r r_ans || r_ans=""
          read -r p_ans || p_ans=""
          [[ $r_ans == "n" && $p_ans == "n" ]] || { echo "error: missing 'n' stdin" >&2; exit 95; }
          echo ":: Starting full system upgrade..."
          echo ":: Replace old-pkg with extra/new-pkg? [Y/n] $r_ans"
          echo ":: Proceed with installation? [Y/n] $p_ans"
          exit 1
          ;;
        unexpected-ignore-prompt)
          read -r i_ans || i_ans=""
          read -r p_ans || p_ans=""
          [[ $i_ans == "n" && $p_ans == "n" ]] || { echo "error: missing 'n' stdin" >&2; exit 95; }
          echo ":: Starting full system upgrade..."
          echo ":: dotnet-runtime-10.0 is in IgnorePkg/IgnoreGroup. Install anyway? [Y/n] $i_ans"
          echo ":: Proceed with installation? [Y/n] $p_ans"
          exit 1
          ;;
        unexpected-provider)
          read -r pr_ans || pr_ans=""
          read -r p_ans || p_ans=""
          [[ $pr_ans == "n" && $p_ans == "n" ]] || { echo "error: missing 'n' stdin" >&2; exit 95; }
          echo ":: Starting full system upgrade..."
          echo ":: There are 2 providers available for jack:"
          echo "Enter a number (default=1): $pr_ans"
          echo ":: Proceed with installation? [Y/n] $p_ans"
          exit 1
          ;;
        target-removed-warning)
          read -r p_ans || p_ans=""
          [[ $p_ans == "n" ]] || { echo "error: missing 'n' stdin" >&2; exit 95; }
          echo ":: Starting full system upgrade..."
          echo "warning: removing 'omarchy-mac-0.2.13-4' from target list because it conflicts with 'foo-1.0'"
          echo ":: Proceed with installation? [Y/n] $p_ans"
          exit 1
          ;;
        target-removed-with-dep-error)
          # Clear blocker once excluded so removing the warning guard in
          # parse_dependency_blockers() would let recovery proceed and fail this test!
          if [[ -e $dbpath/local/opencl-aurora-1:27.0-3 ]]; then
            echo "warning: removing 'omarchy-mac-0.2.13-4' from target list because it conflicts with 'foo-1.0'"
            echo "error: failed to prepare transaction (could not satisfy dependencies)" >&2
            echo ":: installing mesa-aurora (1:26.3.0-1) breaks dependency 'mesa-aurora=1:27.0-3' required by opencl-aurora"
            exit 1
          fi
          ;;
        happy | aur-revdep | ignored-revdep | partial-cache | corrupt-cache | badsig-cache | unsigned-cache | unreadable-sig | retry-fails | retry-fails-pruned | retry-missing-staged-sig | retry-closed-stderr | committed-late-signal | silent-drop-post-suu | stderr-warn-uncommitted)
          if [[ -e $dbpath/local/omarchy-splashd-0.1.3-1 || -e $dbpath/local/opencl-aurora-1:27.0-3 ]]; then
            echo "error: failed to prepare transaction (could not satisfy dependencies)" >&2
            [[ ! -e $dbpath/local/omarchy-splashd-0.1.3-1 ]] ||
              echo ":: installing aquamarine (0.16.0-1.4) breaks dependency 'aquamarine>=0.16.0-2.3' required by omarchy-splashd"
            [[ ! -e $dbpath/local/opencl-aurora-1:27.0-3 ]] ||
              echo ":: installing mesa-aurora (1:26.3.0-1) breaks dependency 'mesa-aurora=1:27.0-3' required by opencl-aurora"
            exit 1
          fi
          ;;
        orphan-retry-fails)
          if [[ -e $dbpath/local/orphan-edge-dep-1.0-1 ]]; then
            echo "error: failed to prepare transaction (could not satisfy dependencies)" >&2
            echo ":: installing mesa-aurora (1:26.3.0-1) breaks dependency 'mesa-aurora=1:27.0-3' required by orphan-edge-dep"
            exit 1
          fi
          ;;
        no-dev-dep-fail)
          if [[ -e $dbpath/local/opencl-aurora-1:27.0-3 ]]; then
            echo "error: failed to prepare transaction (could not satisfy dependencies)" >&2
            echo ":: installing mesa-aurora (1:26.3.0-1) breaks dependency 'mesa-aurora=1:27.0-3' required by opencl-aurora"
            exit 1
          fi
          ;;
        transitive)
          if [[ -e $dbpath/local/edge-leaf-1.0-1 || -e $dbpath/local/edge-meta-1.0-1 ]]; then
            echo "error: failed to prepare transaction (could not satisfy dependencies)" >&2
            echo ":: installing mesa-aurora (1:26.3.0-1) breaks dependency 'mesa-aurora=1:27.0-3' required by edge-leaf"
            exit 1
          fi
          ;;
        explicit)
          if [[ -e $dbpath/local/user-explicit-pkg-1.0-1 ]]; then
            echo "error: failed to prepare transaction (could not satisfy dependencies)" >&2
            echo ":: installing mesa-aurora (1:26.3.0-1) breaks dependency 'mesa-aurora=1:27.0-3' required by user-explicit-pkg"
            exit 1
          fi
          ;;
        repo-pkg)
          if [[ -e $dbpath/local/repo-dep-pkg-1.0-1 ]]; then
            echo "error: failed to prepare transaction (could not satisfy dependencies)" >&2
            echo ":: installing mesa-aurora (1:26.3.0-1) breaks dependency 'mesa-aurora=1:27.0-3' required by repo-dep-pkg"
            exit 1
          fi
          ;;
        aur-dep)
          if [[ -e $dbpath/local/aur-dep-pkg-1.0-1 ]]; then
            echo "error: failed to prepare transaction (could not satisfy dependencies)" >&2
            echo ":: installing mesa-aurora (1:26.3.0-1) breaks dependency 'mesa-aurora=1:27.0-3' required by aur-dep-pkg"
            exit 1
          fi
          ;;
        rebuilt-local)
          if [[ -e $dbpath/local/rebuilt-local-dep-1.0-1 ]]; then
            echo "error: failed to prepare transaction (could not satisfy dependencies)" >&2
            echo ":: installing mesa-aurora (1:26.3.0-1) breaks dependency 'mesa-aurora=1:27.0-3' required by rebuilt-local-dep"
            exit 1
          fi
          ;;
        unknown-val)
          if [[ -e $dbpath/local/unknown-val-dep-1.0-1 ]]; then
            echo "error: failed to prepare transaction (could not satisfy dependencies)" >&2
            echo ":: installing mesa-aurora (1:26.3.0-1) breaks dependency 'mesa-aurora=1:27.0-3' required by unknown-val-dep"
            exit 1
          fi
          ;;
        ver-mismatch)
          if [[ -e $dbpath/local/local-ver-mismatch-1.0-local ]]; then
            echo "error: failed to prepare transaction (could not satisfy dependencies)" >&2
            echo ":: installing mesa-aurora (1:26.3.0-1) breaks dependency 'mesa-aurora=1:27.0-3' required by local-ver-mismatch"
            exit 1
          fi
          ;;
        ignored-pkg)
          if [[ -e $dbpath/local/opencl-aurora-1:27.0-3 ]]; then
            echo "error: failed to prepare transaction (could not satisfy dependencies)" >&2
            echo ":: installing mesa-aurora (1:26.3.0-1) breaks dependency 'mesa-aurora=1:27.0-3' required by opencl-aurora"
            exit 1
          fi
          ;;
        ignored-group)
          if [[ -e $dbpath/local/ignored-group-dep-1.0-1 ]]; then
            echo "error: failed to prepare transaction (could not satisfy dependencies)" >&2
            echo ":: installing mesa-aurora (1:26.3.0-1) breaks dependency 'mesa-aurora=1:27.0-3' required by ignored-group-dep"
            exit 1
          fi
          ;;
        core-dep)
          if [[ -e $dbpath/local/core-dep-pkg-1.0-1 ]]; then
            echo "error: failed to prepare transaction (could not satisfy dependencies)" >&2
            echo ":: installing glibc (2.40-1) breaks dependency 'glibc>=2.41' required by core-dep-pkg"
            exit 1
          fi
          ;;
        sim-fails)
          if [[ -e $dbpath/local/opencl-aurora-1:27.0-3 ]]; then
            echo "error: failed to prepare transaction (could not satisfy dependencies)" >&2
            echo ":: installing mesa-aurora (1:26.3.0-1) breaks dependency 'mesa-aurora=1:27.0-3' required by opencl-aurora"
            exit 1
          fi
          echo "error: failed to prepare transaction (could not satisfy dependencies)" >&2
          echo ":: unable to satisfy dependency 'missing-lib' required by omarchy-mac"
          exit 1
          ;;
      esac
      read -r answer || answer=""
      [[ $answer == "n" ]] || { echo "error: missing 'n' stdin at Proceed prompt" >&2; exit 95; }
      echo ":: Starting full system upgrade..."
      echo ":: Proceed with installation? [Y/n] $answer"
      exit 1
    fi

    # Real transaction execution.
    printf 'step:pacman %s\n' "$*" >>"$SUDO_TEST_LOG"
    touch "$SUDO_TEST_DEP_STATE/after-suu"
    if [[ ${SUDO_TEST_DEP_CASE:-} == "retry-fails-pruned" ]]; then
      /usr/bin/rm -f "$SUDO_TEST_DEP_CACHE"/omarchy-splashd* "$SUDO_TEST_DEP_CACHE"/opencl-aurora*
      exit 19
    fi
    if [[ ${SUDO_TEST_DEP_CASE:-} == "retry-missing-staged-sig" ]]; then
      /usr/bin/rm -f "$TMPDIR"/*/rollback-cache/opencl-aurora*.sig
      exit 19
    fi
    if [[ ${SUDO_TEST_DEP_CASE:-} == "retry-fails" || ${SUDO_TEST_DEP_CASE:-} == "retry-closed-stderr" || ${SUDO_TEST_DEP_CASE:-} == "orphan-retry-fails" ]]; then
      exit 19
    fi
    if [[ ${SUDO_TEST_DEP_CASE:-} == "stderr-warn-uncommitted" ]]; then
      # All destination packages match target versions, EXCEPT omarchy-dev is
      # STILL installed while pacman -Q emits a stderr config warning!
      commit_destination_state "$@"
      printf 'omarchy-dev|4.6.0.r9597-1|aarch64|None|Explicitly installed|Signature\n' >>"$SUDO_TEST_DEP_STATE/installed"
      exit 19
    fi
    if [[ ${SUDO_TEST_DEP_CASE:-} == "silent-drop-post-suu" ]]; then
      # Genuine partial commit: remove -dev and install every destination
      # package EXCEPT leave omarchy-mac at old version 0.2.14-5, then exit 0.
      commit_destination_state "$@"
      sed -i '/^omarchy-mac|/d' "$SUDO_TEST_DEP_STATE/installed"
      printf 'omarchy-mac|0.2.14-5|aarch64|None|Explicitly installed|Signature\n' >>"$SUDO_TEST_DEP_STATE/installed"
      exit 0
    fi
    if [[ ${SUDO_TEST_DEP_CASE:-} == "committed-late-signal" ]]; then
      commit_destination_state "$@"
      # Deliver a REAL SIGTERM to the refresh process group (via pid file).
      kill -TERM "$(<"$SUDO_TEST_DEP_STATE/refresh-pid")"
      sleep 1
      exit 143
    fi
    commit_destination_state "$@"
    exit 0
    ;;
  -Rdd)
    printf 'step:pacman %s\n' "$*" >>"$SUDO_TEST_LOG"
    shift
    for p in "$@"; do
      [[ $p == -* ]] && continue
      sed -i "/^${p}|/d" "$SUDO_TEST_DEP_STATE/installed"
    done
    exit 0
    ;;
  -U)
    printf 'step:pacman %s\n' "$*" >>"$SUDO_TEST_LOG"
    if [[ ${SUDO_TEST_ROLLBACK_MODE:-} == "u-fails" ]]; then
      echo "error: simulated pacman -U failure" >&2
      exit 1
    fi
    shift
    reason="Explicitly installed"
    for p in "$@"; do
      if [[ $p == "--asdeps" ]]; then
        reason="Installed as a dependency for another package"
        continue
      fi
      [[ $p == -* ]] && continue
      IFS='|' read -r tag n v a sigstate <"$p"
      [[ $tag == "VALID" && $sigstate == "SIGOK" ]] || exit 1
      # Model real pacman -U: only records Signature if detached .sig exists and is valid!
      val="None"
      if [[ -f ${p}.sig && $(<"${p}.sig") == "GOODSIG" ]]; then
        val="Signature"
      fi
      case "${SUDO_TEST_ROLLBACK_MODE:-}" in
        wrong-version) v="9.9.9-1" ;;
        wrong-reason) reason="Explicitly installed" ;;
      esac
      sed -i "/^${n}|/d" "$SUDO_TEST_DEP_STATE/installed"
      printf '%s|%s|%s|None|%s|%s\n' "$n" "$v" "$a" "$reason" "$val" >>"$SUDO_TEST_DEP_STATE/installed"
    done
    exit 0
    ;;
  *)
    printf 'step:pacman %s\n' "$*" >>"$SUDO_TEST_LOG"
    exit 0
    ;;
esac
STUB
chmod +x "$SUDO_TEST_ROOT/bin/pacman"
ln -s ../bin/pacman "$SUDO_TEST_ROOT/mock/pacman"

run_dep_refresh() {
  local target_ch="${1:-rc}"
  mkdir -p "$boundary_tmp/refresh-tmp"
  TMPDIR="$boundary_tmp/refresh-tmp" \
    SUDO_TEST_DEP_DB="$boundary_tmp/dep-db" \
    SUDO_TEST_DEP_CACHE="$boundary_tmp/dep-cache" \
    SUDO_TEST_DEP_STATE="$boundary_tmp/dep-state" \
    SUDO_TEST_VERSION_CHANNEL="${SUDO_TEST_FROM_CHANNEL:-edge}" \
    "$SUDO_TEST_ROOT/bin/omarchy-refresh-pacman" "$target_ch" >"$boundary_tmp/output" 2>&1
}

# 9a: Clean edge -> rc/stable with -dev installed and no blockers runs -Syy,
# proves conflict-free prepare (including matching versioned conflict and a
# >128 KiB second -Si stanza without pipefail SIGPIPE), and carries release pair.
for target_ch in stable rc; do
  SUDO_TEST_INSTALL_DEV=both setup_downgrade_fixture
  reset_boundary
  SUDO_TEST_CONFLICT_MODE=large-second-stanza SUDO_TEST_IGNORE_GROUPS="held-grp" SUDO_TEST_DEP_CASE=clean run_dep_refresh "$target_ch" ||
    fail "$target_ch clean -dev swap with large second -Si stanza failed" "$(<"$boundary_tmp/output")"
  grep -Fxq 'step:pacman -Syy --noconfirm' "$SUDO_TEST_LOG" || fail "$target_ch did not sync DBs" "$(<"$SUDO_TEST_LOG")"
  grep -Fxq 'step:pacman -Suu --noconfirm --ignore omarchy-dev,omarchy-settings-dev --ask 4 omarchy omarchy-settings' "$SUDO_TEST_LOG" ||
    fail "$target_ch did not execute verified release replacement" "$(<"$SUDO_TEST_LOG")"
  ! grep -q '^step:pacman -Rdd ' "$SUDO_TEST_LOG" || fail "$target_ch unexpectedly removed packages" "$(<"$SUDO_TEST_LOG")"
  [[ ! -e $SUDO_TEST_HOME/.local/state/omarchy/refresh-prev-repo ]] || fail "$target_ch did not clear prev-repo state after success"
done

# 9b: Single -dev package installed (omarchy-dev only) + Pinta installed.
SUDO_TEST_INSTALL_DEV=omarchy-only SUDO_TEST_WITH_PINTA=1 setup_downgrade_fixture
reset_boundary
SUDO_TEST_DEP_CASE=clean run_dep_refresh rc || fail "single-dev + pinta swap failed" "$(<"$boundary_tmp/output")"
grep -Fxq 'step:pacman -Suu --noconfirm --ignore omarchy-dev,omarchy-settings-dev --needed --ask 4 omarchy dotnet-runtime-10.0' "$SUDO_TEST_LOG" ||
  fail "single-dev + pinta did not carry exact targets" "$(<"$SUDO_TEST_LOG")"

# 9c: Already on stable/rc (neither -dev installed) runs plain -Syyuu without --ask 4 or targets.
SUDO_TEST_INSTALL_DEV=none setup_downgrade_fixture
reset_boundary
SUDO_TEST_FROM_CHANNEL=stable SUDO_TEST_DEP_CASE=clean run_dep_refresh stable || fail "stable standalone refresh failed" "$(<"$boundary_tmp/output")"
grep -Fxq 'step:pacman -Syyuu --noconfirm --ignore omarchy-dev,omarchy-settings-dev' "$SUDO_TEST_LOG" ||
  fail "stable without -dev should not pass --ask 4 or release targets" "$(<"$SUDO_TEST_LOG")"

# 9d: Refusals BEFORE --ask 4: unrelated conflict, Replace/IgnorePkg/provider
# prompts, automatic target-removal warning, IgnorePkg/IgnoreGroup on sync
# targets, versioned-conflict mismatch, and separate IgnorePkg/IgnoreGroup
# pacman-conf failures.
for refuse_case in unrelated-conflict unexpected-replace unexpected-ignore-prompt unexpected-provider target-removed-warning target-removed-with-dep-error; do
  SUDO_TEST_INSTALL_DEV=both setup_downgrade_fixture
  reset_boundary
  if SUDO_TEST_DEP_CASE="$refuse_case" run_dep_refresh rc; then
    fail "$refuse_case was accepted instead of refused" "$(<"$boundary_tmp/output")"
  fi
  ! grep -Eq '^step:pacman (-Suu|-Rdd) ' "$SUDO_TEST_LOG" || fail "$refuse_case ran -Suu with --ask 4" "$(<"$SUDO_TEST_LOG")"
done

SUDO_TEST_INSTALL_DEV=both setup_downgrade_fixture
reset_boundary
if SUDO_TEST_IGNORE_PKGS="omarchy" SUDO_TEST_DEP_CASE=clean run_dep_refresh rc; then
  fail "IgnorePkg=omarchy was overridden" "$(<"$boundary_tmp/output")"
fi
! grep -Eq '^step:pacman (-Suu|-Rdd) ' "$SUDO_TEST_LOG" || fail "IgnorePkg=omarchy still ran -Suu" "$(<"$SUDO_TEST_LOG")"

SUDO_TEST_INSTALL_DEV=both setup_downgrade_fixture
reset_boundary
if SUDO_TEST_SYNC_OMARCHY_GROUP="rel-held-grp" SUDO_TEST_IGNORE_GROUPS="rel-held-grp" SUDO_TEST_DEP_CASE=clean run_dep_refresh rc; then
  fail "IgnoreGroup on incoming sync omarchy was missed" "$(<"$boundary_tmp/output")"
fi
! grep -Eq '^step:pacman (-Suu|-Rdd) ' "$SUDO_TEST_LOG" || fail "IgnoreGroup sync target still ran -Suu" "$(<"$SUDO_TEST_LOG")"

SUDO_TEST_INSTALL_DEV=both setup_downgrade_fixture
reset_boundary
SUDO_TEST_IGNORE_GROUPS="unrelated-grp" SUDO_TEST_DEP_CASE=clean run_dep_refresh rc ||
  fail "unrelated IgnoreGroup falsely rejected clean swap" "$(<"$boundary_tmp/output")"

SUDO_TEST_INSTALL_DEV=both setup_downgrade_fixture
reset_boundary
if SUDO_TEST_CONFLICT_MODE=version-mismatch SUDO_TEST_DEP_CASE=clean run_dep_refresh rc; then
  fail "versioned conflict mismatch / lower-priority stanza was accepted" "$(<"$boundary_tmp/output")"
fi
! grep -Eq '^step:pacman (-Suu|-Rdd) ' "$SUDO_TEST_LOG" || fail "versioned conflict mismatch ran -Suu" "$(<"$SUDO_TEST_LOG")"

for conf_fail in ignorepkg ignoregroup; do
  SUDO_TEST_INSTALL_DEV=both setup_downgrade_fixture
  reset_boundary
  if SUDO_TEST_PACMAN_CONF_FAIL="$conf_fail" SUDO_TEST_DEP_CASE=clean run_dep_refresh rc; then
    fail "pacman-conf $conf_fail failure was swallowed" "$(<"$boundary_tmp/output")"
  fi
  ! grep -Eq '^step:pacman (-Suu|-Rdd) ' "$SUDO_TEST_LOG" || fail "pacman-conf $conf_fail failure ran -Suu" "$(<"$SUDO_TEST_LOG")"
done

# 10a: Happy path (omarchy-splashd + opencl-aurora blocked on real stdout/stderr split).
SUDO_TEST_INSTALL_DEV=both setup_downgrade_fixture
reset_boundary
SUDO_TEST_DEP_CASE=happy run_dep_refresh rc || fail "happy foreign-dep downgrade failed" "$(<"$boundary_tmp/output")"
grep -Fxq 'step:pacman -Rdd --noconfirm omarchy-splashd opencl-aurora' "$SUDO_TEST_LOG" ||
  fail "happy path did not remove exact foreign dep blockers" "$(<"$SUDO_TEST_LOG")"
grep -Fxq 'step:pacman -Suu --noconfirm --ignore omarchy-dev,omarchy-settings-dev --ask 4 omarchy omarchy-settings' "$SUDO_TEST_LOG" ||
  fail "happy path did not run verified -Suu" "$(<"$SUDO_TEST_LOG")"
! grep -q '^step:pacman -U ' "$SUDO_TEST_LOG" || fail "happy path unexpectedly ran rollback" "$(<"$SUDO_TEST_LOG")"

# 10b: Two-level transitive chain (omarchy-mac -> edge-meta -> edge-leaf).
SUDO_TEST_INSTALL_DEV=both setup_downgrade_fixture
reset_boundary
SUDO_TEST_DEP_CASE=transitive run_dep_refresh rc || fail "transitive foreign-dep downgrade failed" "$(<"$boundary_tmp/output")"
grep -Fxq 'step:pacman -Rdd --noconfirm edge-leaf edge-meta' "$SUDO_TEST_LOG" ||
  fail "transitive chain did not remove both foreign deps" "$(<"$SUDO_TEST_LOG")"

# 10c: Real end-to-end persisted provenance across failure -> retry (large
# ANSI-colored stderr), failure -> pivot to stable, failed fresh capture
# clearing stale state, mixed channel rejection, and pre-refresh-pacman hook
# changing DBPath.
SUDO_TEST_INSTALL_DEV=none setup_downgrade_fixture
reset_boundary
if SUDO_TEST_FROM_CHANNEL=edge SUDO_TEST_DEP_CASE=network-fail-first run_dep_refresh rc; then
  fail "network-fail-first unexpectedly succeeded"
fi
[[ -f $SUDO_TEST_HOME/.local/state/omarchy/refresh-prev-repo ]] ||
  fail "failed edge->rc did not persist provenance state"

reset_boundary
SUDO_TEST_FROM_CHANNEL=rc SUDO_TEST_SL_MODE=rc-empty SUDO_TEST_DEP_CASE=no-dev-dep-fail run_dep_refresh rc ||
  fail "real persisted-provenance retry with large colored stderr failed" "$(<"$boundary_tmp/output")"
grep -Fxq 'step:pacman -Rdd --noconfirm opencl-aurora' "$SUDO_TEST_LOG" ||
  fail "persisted provenance retry did not remove opencl-aurora" "$(<"$SUDO_TEST_LOG")"
grep -Fxq 'step:pacman -Suu --noconfirm --ignore omarchy-dev,omarchy-settings-dev' "$SUDO_TEST_LOG" ||
  fail "no-dev retry should not add --ask 4" "$(<"$SUDO_TEST_LOG")"
[[ ! -e $SUDO_TEST_HOME/.local/state/omarchy/refresh-prev-repo ]] ||
  fail "persisted provenance state was not cleared after retry succeeded"

SUDO_TEST_INSTALL_DEV=none setup_downgrade_fixture
reset_boundary
if SUDO_TEST_FROM_CHANNEL=edge SUDO_TEST_DEP_CASE=network-fail-first run_dep_refresh rc; then
  fail "pivot setup unexpectedly succeeded"
fi
# Cancelling sudo during an rc -> stable pivot must leave refresh-prev-repo at
# to=rc (in sync with /etc/pacman.conf) so the next stable attempt still recovers.
reset_boundary
if SUDO_TEST_SUDO_FAIL=1 SUDO_TEST_FROM_CHANNEL=rc SUDO_TEST_SL_MODE=rc-empty SUDO_TEST_DEP_CASE=no-dev-dep-fail run_dep_refresh stable; then
  fail "pivot with cancelled sudo unexpectedly succeeded"
fi
grep -Fxq 'to=rc' "$SUDO_TEST_HOME/.local/state/omarchy/refresh-prev-repo" ||
  fail "cancelled sudo during pivot mutated refresh-prev-repo target" "$(<"$SUDO_TEST_HOME/.local/state/omarchy/refresh-prev-repo")"
reset_boundary
SUDO_TEST_FROM_CHANNEL=rc SUDO_TEST_SL_MODE=rc-empty SUDO_TEST_DEP_CASE=no-dev-dep-fail run_dep_refresh stable ||
  fail "pivot from failed edge->rc to stable after cancelled sudo lost edge provenance" "$(<"$boundary_tmp/output")"
grep -Fxq 'step:pacman -Rdd --noconfirm opencl-aurora' "$SUDO_TEST_LOG" ||
  fail "pivot to stable did not remove opencl-aurora" "$(<"$SUDO_TEST_LOG")"

# Cancelling sudo on a fresh switch must not create refresh-prev-repo.
SUDO_TEST_INSTALL_DEV=none setup_downgrade_fixture
reset_boundary
if SUDO_TEST_SUDO_FAIL=1 SUDO_TEST_FROM_CHANNEL=edge SUDO_TEST_DEP_CASE=clean run_dep_refresh rc; then
  fail "fresh switch with cancelled sudo unexpectedly succeeded"
fi
[[ ! -e $SUDO_TEST_HOME/.local/state/omarchy/refresh-prev-repo ]] ||
  fail "cancelled sudo on fresh switch created refresh-prev-repo"

# Cancelling sudo when pending_state_action is clear (failed -Sl capture) must
# leave existing refresh-prev-repo intact until /etc/pacman.conf actually changes.
SUDO_TEST_INSTALL_DEV=none setup_downgrade_fixture
reset_boundary
if SUDO_TEST_FROM_CHANNEL=edge SUDO_TEST_DEP_CASE=network-fail-first run_dep_refresh rc; then
  fail "cancelled-clear setup unexpectedly succeeded"
fi
reset_boundary
if SUDO_TEST_SUDO_FAIL=1 SUDO_TEST_FROM_CHANNEL=edge SUDO_TEST_SL_MODE=fail SUDO_TEST_DEP_CASE=no-dev-dep-fail run_dep_refresh rc; then
  fail "cancelled-clear with failed sudo unexpectedly succeeded"
fi
grep -Fxq 'to=rc' "$SUDO_TEST_HOME/.local/state/omarchy/refresh-prev-repo" ||
  fail "cancelled sudo cleared existing refresh-prev-repo before pacman.conf changed"

SUDO_TEST_INSTALL_DEV=none setup_downgrade_fixture
reset_boundary
if SUDO_TEST_FROM_CHANNEL=edge SUDO_TEST_DEP_CASE=network-fail-first run_dep_refresh rc; then
  fail "stale setup unexpectedly succeeded"
fi
reset_boundary
if SUDO_TEST_FROM_CHANNEL=edge SUDO_TEST_SL_MODE=fail SUDO_TEST_DEP_CASE=no-dev-dep-fail run_dep_refresh rc; then
  fail "failed fresh -Sl capture reused stale provenance state" "$(<"$boundary_tmp/output")"
fi
! grep -q '^step:pacman -Rdd ' "$SUDO_TEST_LOG" || fail "failed fresh capture ran -Rdd" "$(<"$SUDO_TEST_LOG")"
[[ ! -e $SUDO_TEST_HOME/.local/state/omarchy/refresh-prev-repo ]] ||
  fail "failed fresh capture did not delete stale provenance state file"

SUDO_TEST_INSTALL_DEV=both setup_downgrade_fixture
reset_boundary
if SUDO_TEST_FROM_CHANNEL="edge / rc" SUDO_TEST_DEP_CASE=happy run_dep_refresh rc; then
  fail "mixed departing channel 'edge / rc' authorized recovery" "$(<"$boundary_tmp/output")"
fi
! grep -Eq '^step:pacman (-Rdd|-Suu|-U) ' "$SUDO_TEST_LOG" || fail "mixed channel mutated packages" "$(<"$SUDO_TEST_LOG")"

# pre-refresh-pacman changing DBPath must invalidate provenance captured from old DB.
SUDO_TEST_INSTALL_DEV=both setup_downgrade_fixture
reset_boundary
if SUDO_TEST_HOOK_SWITCH_DBPATH="$boundary_tmp/dep-db-alt" SUDO_TEST_DEP_CASE=happy run_dep_refresh rc; then
  fail "provenance crossed DBPath boundary after pre-refresh-pacman hook" "$(<"$boundary_tmp/output")"
fi
! grep -Eq '^step:pacman (-Rdd|-Suu|-U) ' "$SUDO_TEST_LOG" || fail "DBPath mismatch mutated packages" "$(<"$SUDO_TEST_LOG")"

# Failed initial pacman-conf DBPath (even with partial stdout) must not record
# provenance and must clear any stale state on a fresh channel switch.
SUDO_TEST_INSTALL_DEV=none setup_downgrade_fixture
reset_boundary
if SUDO_TEST_FROM_CHANNEL=edge SUDO_TEST_DEP_CASE=network-fail-first run_dep_refresh rc; then
  fail "dbpath-fail setup unexpectedly succeeded"
fi
[[ -f $SUDO_TEST_HOME/.local/state/omarchy/refresh-prev-repo ]] || fail "dbpath-fail setup missing state"
reset_boundary
if SUDO_TEST_FROM_CHANNEL=edge SUDO_TEST_DBPATH_FAIL=1 SUDO_TEST_DEP_CASE=no-dev-dep-fail run_dep_refresh rc; then
  fail "failed initial DBPath lookup authorized recovery" "$(<"$boundary_tmp/output")"
fi
! grep -q '^step:pacman -Rdd ' "$SUDO_TEST_LOG" || fail "failed initial DBPath ran -Rdd" "$(<"$SUDO_TEST_LOG")"
[[ ! -e $SUDO_TEST_HOME/.local/state/omarchy/refresh-prev-repo ]] ||
  fail "failed initial DBPath left stale provenance state behind"

# 10d: Rigorous negative controls — every simulator clears the blocker if
# excluded from sim_db, so removing any production guard fails the test.
for neg_case in explicit repo-pkg aur-dep rebuilt-local unknown-val ver-mismatch aur-revdep ignored-revdep sim-fails core-dep; do
  SUDO_TEST_INSTALL_DEV=both setup_downgrade_fixture
  reset_boundary
  if SUDO_TEST_DEP_CASE="$neg_case" run_dep_refresh rc; then
    fail "negative control '$neg_case' unexpectedly succeeded" "$(<"$boundary_tmp/output")"
  fi
  ! grep -Eq '^step:pacman (-Rdd|-Suu|-U) ' "$SUDO_TEST_LOG" ||
    fail "negative control '$neg_case' mutated packages" "$(<"$SUDO_TEST_LOG")"
done

# Candidate IgnorePkg hold + positive control proving candidate is reached.
SUDO_TEST_INSTALL_DEV=both setup_downgrade_fixture
reset_boundary
SUDO_TEST_DEP_CASE=ignored-pkg run_dep_refresh rc ||
  fail "positive control for ignored-pkg candidate failed" "$(<"$boundary_tmp/output")"
grep -Fxq 'step:pacman -Rdd --noconfirm opencl-aurora' "$SUDO_TEST_LOG" ||
  fail "positive control did not reach opencl-aurora" "$(<"$SUDO_TEST_LOG")"

SUDO_TEST_INSTALL_DEV=both setup_downgrade_fixture
reset_boundary
if SUDO_TEST_IGNORE_PKGS="opencl-*" SUDO_TEST_DEP_CASE=ignored-pkg run_dep_refresh rc; then
  fail "IgnorePkg glob on candidate was bypassed" "$(<"$boundary_tmp/output")"
fi
! grep -Eq '^step:pacman (-Rdd|-Suu|-U) ' "$SUDO_TEST_LOG" || fail "IgnorePkg candidate was mutated" "$(<"$SUDO_TEST_LOG")"

# Candidate IgnoreGroup hold + positive control proving ignored-group-dep is reached.
SUDO_TEST_INSTALL_DEV=both setup_downgrade_fixture
reset_boundary
SUDO_TEST_IGNORE_GROUPS="unrelated-grp" SUDO_TEST_DEP_CASE=ignored-group run_dep_refresh rc ||
  fail "positive control for ignored-group candidate with unrelated IgnoreGroup failed" "$(<"$boundary_tmp/output")"
grep -Fxq 'step:pacman -Rdd --noconfirm ignored-group-dep' "$SUDO_TEST_LOG" ||
  fail "positive control did not reach ignored-group-dep" "$(<"$SUDO_TEST_LOG")"

SUDO_TEST_INSTALL_DEV=both setup_downgrade_fixture
reset_boundary
if SUDO_TEST_IGNORE_GROUPS="held-grp" SUDO_TEST_DEP_CASE=ignored-group run_dep_refresh rc; then
  fail "IgnoreGroup on candidate was bypassed" "$(<"$boundary_tmp/output")"
fi
! grep -Eq '^step:pacman (-Rdd|-Suu|-U) ' "$SUDO_TEST_LOG" || fail "IgnoreGroup candidate was mutated" "$(<"$SUDO_TEST_LOG")"

# Failing pactree AND missing pactree (with positive control on the IDENTICAL
# restricted PATH with pactree restored, verifying -Syy actually ran!).
SUDO_TEST_INSTALL_DEV=both setup_downgrade_fixture
reset_boundary
if SUDO_TEST_PACTREE_MODE=fail SUDO_TEST_DEP_CASE=happy run_dep_refresh rc; then
  fail "failing pactree failed open" "$(<"$boundary_tmp/output")"
fi
! grep -Eq '^step:pacman (-Rdd|-Suu|-U) ' "$SUDO_TEST_LOG" || fail "failing pactree mutated packages" "$(<"$SUDO_TEST_LOG")"

no_pactree_path="$boundary_tmp/no-pactree-bin"
rm -rf "$no_pactree_path"
mkdir -p "$no_pactree_path"
for tool in basename bash cat chmod cp env find grep install ln mkdir mktemp mv printf rm sed stat touch vercmp; do
  tool_src=$(command -v "$tool" || true)
  [[ -z $tool_src ]] || ln -s "$tool_src" "$no_pactree_path/$tool"
done

# Positive control: identical restricted PATH WITH pactree MUST succeed.
SUDO_TEST_INSTALL_DEV=both setup_downgrade_fixture
reset_boundary
PATH="$SUDO_TEST_ROOT/bin:$no_pactree_path" SUDO_TEST_DEP_CASE=happy run_dep_refresh rc ||
  fail "restricted-PATH positive control with pactree failed" "$(<"$boundary_tmp/output")"
grep -Fxq 'step:pacman -Rdd --noconfirm omarchy-splashd opencl-aurora' "$SUDO_TEST_LOG" ||
  fail "restricted-PATH positive control did not run expected recovery" "$(<"$SUDO_TEST_LOG")"

# Negative control: identical restricted PATH WITHOUT pactree MUST reach -Syy and fail closed.
SUDO_TEST_INSTALL_DEV=both setup_downgrade_fixture
reset_boundary
/usr/bin/mv "$SUDO_TEST_ROOT/bin/pactree" "$boundary_tmp/saved-pactree"
rc=0
PATH="$SUDO_TEST_ROOT/bin:$no_pactree_path" SUDO_TEST_DEP_CASE=happy run_dep_refresh rc || rc=$?
/usr/bin/mv "$boundary_tmp/saved-pactree" "$SUDO_TEST_ROOT/bin/pactree"
(( rc != 0 )) || fail "missing pactree failed open" "$(<"$boundary_tmp/output")"
grep -Fxq 'step:pacman -Syy --noconfirm' "$SUDO_TEST_LOG" || fail "missing-pactree test failed before -Syy" "$(<"$SUDO_TEST_LOG")"
! grep -Eq '^step:pacman (-Rdd|-Suu|-U) ' "$SUDO_TEST_LOG" || fail "missing pactree mutated packages" "$(<"$SUDO_TEST_LOG")"

# Cache validation: partial cache, corrupt archive, bad .sig, unsigned archive
# (no .sig — would lose Validated By: Signature on rollback), and unreadable .sig.
SUDO_TEST_INSTALL_DEV=both setup_downgrade_fixture
rm -f "$boundary_tmp/dep-cache/opencl-aurora-1:27.0-3-aarch64.pkg.tar.zst"
reset_boundary
if SUDO_TEST_DEP_CASE=partial-cache run_dep_refresh rc; then
  fail "partial cache (wrong-arch + .old decoys only) was accepted" "$(<"$boundary_tmp/output")"
fi
! grep -Eq '^step:pacman (-Rdd|-Suu|-U) ' "$SUDO_TEST_LOG" || fail "partial cache ran -Rdd" "$(<"$SUDO_TEST_LOG")"
grep -Fq "no validated signed cached archive" "$boundary_tmp/output" || fail "partial cache lacked archive error message" "$(<"$boundary_tmp/output")"

SUDO_TEST_INSTALL_DEV=both setup_downgrade_fixture
printf 'CORRUPT\n' >"$boundary_tmp/dep-cache/opencl-aurora-1:27.0-3-aarch64.pkg.tar.zst"
reset_boundary
if SUDO_TEST_DEP_CASE=corrupt-cache run_dep_refresh rc; then
  fail "corrupt cached archive was accepted" "$(<"$boundary_tmp/output")"
fi
! grep -Eq '^step:pacman (-Rdd|-Suu|-U) ' "$SUDO_TEST_LOG" || fail "corrupt archive ran -Rdd" "$(<"$SUDO_TEST_LOG")"

SUDO_TEST_INSTALL_DEV=both setup_downgrade_fixture
printf 'BADSIG\n' >"$boundary_tmp/dep-cache/opencl-aurora-1:27.0-3-aarch64.pkg.tar.zst.sig"
reset_boundary
if SUDO_TEST_DEP_CASE=badsig-cache run_dep_refresh rc; then
  fail "bad-signature cached archive passed -Udd validation" "$(<"$boundary_tmp/output")"
fi
! grep -Eq '^step:pacman (-Rdd|-Suu|-U) ' "$SUDO_TEST_LOG" || fail "bad-signature archive ran -Rdd" "$(<"$SUDO_TEST_LOG")"

SUDO_TEST_INSTALL_DEV=both setup_downgrade_fixture
rm -f "$boundary_tmp/dep-cache/opencl-aurora-1:27.0-3-aarch64.pkg.tar.zst.sig"
reset_boundary
if SUDO_TEST_DEP_CASE=unsigned-cache run_dep_refresh rc; then
  fail "unsigned cached archive (missing .sig) was accepted" "$(<"$boundary_tmp/output")"
fi
! grep -Eq '^step:pacman (-Rdd|-Suu|-U) ' "$SUDO_TEST_LOG" || fail "unsigned archive ran -Rdd" "$(<"$SUDO_TEST_LOG")"

SUDO_TEST_INSTALL_DEV=both setup_downgrade_fixture
chmod 000 "$boundary_tmp/dep-cache/opencl-aurora-1:27.0-3-aarch64.pkg.tar.zst.sig"
reset_boundary
rc=0
SUDO_TEST_DEP_CASE=unreadable-sig run_dep_refresh rc || rc=$?
chmod 644 "$boundary_tmp/dep-cache/opencl-aurora-1:27.0-3-aarch64.pkg.tar.zst.sig"
(( rc != 0 )) || fail "unreadable .sig archive was accepted" "$(<"$boundary_tmp/output")"
! grep -Eq '^step:pacman (-Rdd|-Suu|-U) ' "$SUDO_TEST_LOG" || fail "unreadable .sig ran -Rdd" "$(<"$SUDO_TEST_LOG")"

# LocalFileSigLevel=Never disables signature verification on -U, so refuse before -Rdd.
# When LocalFileSigLevel is omitted, libalpm inherits SigLevel: accept Required, refuse Never!
SUDO_TEST_INSTALL_DEV=both setup_downgrade_fixture
reset_boundary
if SUDO_TEST_LOCAL_SIG_LEVEL=never SUDO_TEST_DEP_CASE=happy run_dep_refresh rc; then
  fail "LocalFileSigLevel=Never was accepted before -Rdd" "$(<"$boundary_tmp/output")"
fi
! grep -Eq '^step:pacman (-Rdd|-Suu|-U) ' "$SUDO_TEST_LOG" || fail "LocalFileSigLevel=Never ran -Rdd" "$(<"$SUDO_TEST_LOG")"

SUDO_TEST_INSTALL_DEV=both setup_downgrade_fixture
reset_boundary
SUDO_TEST_LOCAL_SIG_LEVEL=omitted SUDO_TEST_SIG_LEVEL=required SUDO_TEST_DEP_CASE=happy run_dep_refresh rc ||
  fail "inherited LocalFileSigLevel (from SigLevel=Required) was rejected" "$(<"$boundary_tmp/output")"

SUDO_TEST_INSTALL_DEV=both setup_downgrade_fixture
reset_boundary
if SUDO_TEST_LOCAL_SIG_LEVEL=omitted SUDO_TEST_SIG_LEVEL=never SUDO_TEST_DEP_CASE=happy run_dep_refresh rc; then
  fail "inherited SigLevel=Never was accepted before -Rdd" "$(<"$boundary_tmp/output")"
fi
! grep -Eq '^step:pacman (-Rdd|-Suu|-U) ' "$SUDO_TEST_LOG" || fail "inherited SigLevel=Never ran -Rdd" "$(<"$SUDO_TEST_LOG")"

# Incomplete baseline -Dk check (missing desc/files metadata) must refuse before -Rdd.
SUDO_TEST_INSTALL_DEV=both setup_downgrade_fixture
reset_boundary
if SUDO_TEST_DK_MODE=incomplete-metadata SUDO_TEST_DEP_CASE=happy run_dep_refresh rc; then
  fail "incomplete -Dk metadata failure was allowed to proceed into -Rdd" "$(<"$boundary_tmp/output")"
fi
! grep -Eq '^step:pacman (-Rdd|-Suu|-U) ' "$SUDO_TEST_LOG" || fail "incomplete -Dk ran -Rdd" "$(<"$SUDO_TEST_LOG")"

# 10e: Rollback verification:
# - Failed retry with intact cache restores exact signed dep packages AND a
#   subsequent retry succeeds cleanly end-to-end!
SUDO_TEST_INSTALL_DEV=both setup_downgrade_fixture
reset_boundary
rc=0
SUDO_TEST_DEP_CASE=retry-fails run_dep_refresh rc || rc=$?
(( rc != 0 )) || fail "retry-fails unexpectedly exited 0" "$(<"$boundary_tmp/output")"
grep -Fxq 'step:pacman -Rdd --noconfirm omarchy-splashd opencl-aurora' "$SUDO_TEST_LOG" ||
  fail "retry-fails did not reach -Rdd" "$(<"$SUDO_TEST_LOG")"
grep -Eq '^step:pacman -U --noconfirm --asdeps .*/omarchy-splashd-0\.1\.3-1-aarch64\.pkg\.tar\.zst .*/opencl-aurora-1:27\.0-3-aarch64\.pkg\.tar\.zst$' "$SUDO_TEST_LOG" ||
  fail "retry failure did not restore staged archives" "$(<"$SUDO_TEST_LOG")"
if ! grep -q '^omarchy-splashd|0\.1\.3-1|.*|Installed as a dependency for another package|Signature$' "$boundary_tmp/dep-state/installed" ||
  ! grep -q '^opencl-aurora|1:27\.0-3|.*|Installed as a dependency for another package|Signature$' "$boundary_tmp/dep-state/installed"; then
  fail "rollback did not restore exact dep versions with Signature validation" "$(<"$boundary_tmp/dep-state/installed")"
fi

reset_boundary
SUDO_TEST_FROM_CHANNEL=rc SUDO_TEST_SL_MODE=rc-empty SUDO_TEST_DEP_CASE=happy run_dep_refresh rc ||
  fail "subsequent retry after signed rollback failed" "$(<"$boundary_tmp/output")"
grep -Fxq 'step:pacman -Rdd --noconfirm omarchy-splashd opencl-aurora' "$SUDO_TEST_LOG" ||
  fail "subsequent retry did not remove restored deps" "$(<"$SUDO_TEST_LOG")"

# - Pruned cache mid-downgrade restores both packages with Signature validation,
#   persists signed copies in caller state, AND a subsequent retry SUCCEEDS
#   while original cache remains empty, then cleans up persisted rollback-cache!
#   Also verify TAB in TMPDIR does not truncate staged archive paths.
SUDO_TEST_INSTALL_DEV=both setup_downgrade_fixture
reset_boundary
rc=0
tab_tmp="$boundary_tmp/refresh"$'\t'"tmp"
mkdir -p "$tab_tmp"
TMPDIR="$tab_tmp" \
  SUDO_TEST_DEP_DB="$boundary_tmp/dep-db" \
  SUDO_TEST_DEP_CACHE="$boundary_tmp/dep-cache" \
  SUDO_TEST_DEP_STATE="$boundary_tmp/dep-state" \
  SUDO_TEST_VERSION_CHANNEL=edge \
  SUDO_TEST_DEP_CASE=retry-fails-pruned \
  "$SUDO_TEST_ROOT/bin/omarchy-refresh-pacman" rc >"$boundary_tmp/output" 2>&1 || rc=$?
(( rc == 19 )) || fail "retry-fails-pruned exited $rc (expected 19)" "$(<"$boundary_tmp/output")"
grep -Eq '^step:pacman -U --noconfirm --asdeps .*/omarchy-splashd-0\.1\.3-1-aarch64\.pkg\.tar\.zst .*/opencl-aurora-1:27\.0-3-aarch64\.pkg\.tar\.zst$' "$SUDO_TEST_LOG" ||
  fail "pruned-cache rollback (with TAB in TMPDIR) did not restore staged archives" "$(<"$SUDO_TEST_LOG")"
if ! grep -q '^omarchy-splashd|0\.1\.3-1|.*|Installed as a dependency for another package|Signature$' "$boundary_tmp/dep-state/installed" ||
  ! grep -q '^opencl-aurora|1:27\.0-3|.*|Installed as a dependency for another package|Signature$' "$boundary_tmp/dep-state/installed"; then
  fail "pruned-cache rollback did not restore both installed records" "$(<"$boundary_tmp/dep-state/installed")"
fi
[[ ! -e $boundary_tmp/dep-cache/opencl-aurora-1:27.0-3-aarch64.pkg.tar.zst ]] || fail "original cache was not pruned"
reset_boundary
SUDO_TEST_FROM_CHANNEL=rc SUDO_TEST_SL_MODE=rc-empty SUDO_TEST_DEP_CASE=happy run_dep_refresh rc ||
  fail "subsequent retry after pruned-cache rollback failed" "$(<"$boundary_tmp/output")"
grep -Fxq 'step:pacman -Rdd --noconfirm omarchy-splashd opencl-aurora' "$SUDO_TEST_LOG" ||
  fail "pruned-cache second retry did not complete recovery" "$(<"$SUDO_TEST_LOG")"
[[ ! -e $SUDO_TEST_HOME/.local/state/omarchy/rollback-cache ]] ||
  fail "persisted rollback-cache was not cleaned up after successful retry"
rm -rf -- "$tab_tmp"

# - Persistence failure during pruned-cache rollback — BOTH directory creation
#   failure (blocked by a file) AND archive copy failure (pre-existing directory
#   at destination triggering cp -fT failure) — must restore BOTH installed
#   records, emit the persistence warning, and retain ALL FOUR staged files!
for persist_mode in dir-blocked destination-directory; do
  SUDO_TEST_INSTALL_DEV=both setup_downgrade_fixture
  mkdir -p "$SUDO_TEST_HOME/.local/state/omarchy"
  if [[ $persist_mode == "dir-blocked" ]]; then
    printf 'blocker\n' >"$SUDO_TEST_HOME/.local/state/omarchy/rollback-cache"
  else
    mkdir -p "$SUDO_TEST_HOME/.local/state/omarchy/rollback-cache/omarchy-splashd-0.1.3-1-aarch64.pkg.tar.zst"
  fi
  reset_boundary
  rc=0
  SUDO_TEST_DEP_CASE=retry-fails-pruned run_dep_refresh rc || rc=$?
  (( rc == 19 )) || fail "pruned-cache persistence ($persist_mode) exited $rc (expected 19)" "$(<"$boundary_tmp/output")"
  if ! grep -q '^omarchy-splashd|0\.1\.3-1|.*|Installed as a dependency for another package|Signature$' "$boundary_tmp/dep-state/installed" ||
    ! grep -q '^opencl-aurora|1:27\.0-3|.*|Installed as a dependency for another package|Signature$' "$boundary_tmp/dep-state/installed"; then
    fail "persistence ($persist_mode) did not verify both restored package records" "$(<"$boundary_tmp/dep-state/installed")"
  fi
  grep -Fq 'Warning: could not persist rollback archive' "$boundary_tmp/output" ||
    fail "persistence ($persist_mode) did not emit persistence-specific diagnostic" "$(<"$boundary_tmp/output")"
  retained_persist_dir=$(sed -n 's/^Retained staged recovery archives in: //p' "$boundary_tmp/output" | sed $'s/\x1b\\[[0-9;]*[[:alpha:]]//g' | tail -n 1)
  [[ $retained_persist_dir == "$boundary_tmp/refresh-tmp"/*/rollback-cache && -d $retained_persist_dir ]] ||
    fail "persistence ($persist_mode) destroyed staged recovery directory" "$(<"$boundary_tmp/output")"
  for pair in \
    omarchy-splashd-0.1.3-1-aarch64.pkg.tar.zst \
    omarchy-splashd-0.1.3-1-aarch64.pkg.tar.zst.sig \
    opencl-aurora-1:27.0-3-aarch64.pkg.tar.zst \
    opencl-aurora-1:27.0-3-aarch64.pkg.tar.zst.sig; do
    [[ -f $retained_persist_dir/$pair ]] ||
      fail "persistence ($persist_mode) lost staged file '$pair' in $retained_persist_dir"
  done
  rm -rf -- "$boundary_tmp/refresh-tmp" "$SUDO_TEST_HOME/.local/state/omarchy/rollback-cache"
done

# - Provenance write failure during pivot after pruned-cache rollback must NOT
#   delete persisted rollback-cache before the downgrade finishes!
SUDO_TEST_INSTALL_DEV=both setup_downgrade_fixture
reset_boundary
rc=0
SUDO_TEST_DEP_CASE=retry-fails-pruned run_dep_refresh rc || rc=$?
(( rc == 19 )) || fail "pivot-preserve setup exited $rc" "$(<"$boundary_tmp/output")"
[[ -f $SUDO_TEST_HOME/.local/state/omarchy/rollback-cache/opencl-aurora-1:27.0-3-aarch64.pkg.tar.zst ]] ||
  fail "pivot-preserve setup did not persist rollback-cache"
# Force mktemp to fail exclusively for .refresh-prev-repo.XXXXXX so
# write_prev_repo_state provably fails during the rc -> stable pivot.
cat >"$SUDO_TEST_ROOT/bin/mktemp" <<'STUB'
#!/bin/bash
for arg in "$@"; do
  if [[ $arg == */.refresh-prev-repo.XXXXXX ]]; then
    exit 1
  fi
done
exec /usr/bin/mktemp "$@"
STUB
chmod +x "$SUDO_TEST_ROOT/bin/mktemp"
reset_boundary
rc=0
SUDO_TEST_FROM_CHANNEL=rc SUDO_TEST_SL_MODE=rc-empty SUDO_TEST_DEP_CASE=happy run_dep_refresh stable || rc=$?
/usr/bin/rm -f "$SUDO_TEST_ROOT/bin/mktemp"
(( rc == 0 )) || fail "pivot after pruned-cache rollback with failed provenance write failed ($rc)" "$(<"$boundary_tmp/output")"
grep -Fq 'Warning: could not create temporary provenance state file' "$boundary_tmp/output" ||
  fail "pivot test did not actually exercise provenance write failure" "$(<"$boundary_tmp/output")"
grep -Fxq 'step:pacman -Rdd --noconfirm omarchy-splashd opencl-aurora' "$SUDO_TEST_LOG" ||
  fail "pivot did not reuse persisted rollback-cache" "$(<"$SUDO_TEST_LOG")"
[[ ! -e $SUDO_TEST_HOME/.local/state/omarchy/rollback-cache ]] ||
  fail "persisted rollback-cache was not cleaned up after successful pivot"

# - Missing staged .sig after removal aborts rollback before -U and retains surviving files!
SUDO_TEST_INSTALL_DEV=both setup_downgrade_fixture
reset_boundary
rc=0
SUDO_TEST_DEP_CASE=retry-missing-staged-sig run_dep_refresh rc || rc=$?
(( rc != 0 )) || fail "retry-missing-staged-sig unexpectedly exited 0" "$(<"$boundary_tmp/output")"
! grep -q '^step:pacman -U ' "$SUDO_TEST_LOG" ||
  fail "rollback ran -U despite missing staged .sig" "$(<"$SUDO_TEST_LOG")"
retained_sig_dir=$(sed -n 's/^Retained staged recovery archives in: //p' "$boundary_tmp/output" | sed $'s/\x1b\\[[0-9;]*[[:alpha:]]//g' | tail -n 1)
[[ $retained_sig_dir == "$boundary_tmp/refresh-tmp"/*/rollback-cache && -d $retained_sig_dir ]] ||
  fail "missing-staged-sig did not report and retain recovery directory" "$(<"$boundary_tmp/output")"
[[ -f $retained_sig_dir/omarchy-splashd-0.1.3-1-aarch64.pkg.tar.zst && -f $retained_sig_dir/opencl-aurora-1:27.0-3-aarch64.pkg.tar.zst ]] ||
  fail "missing-staged-sig lost surviving archives in $retained_sig_dir"
rm -rf -- "$boundary_tmp/refresh-tmp"

# - Stderr config warning during downgrade_committed must NOT disguise a still-
#   installed omarchy-dev as a virtual provider.
SUDO_TEST_INSTALL_DEV=both setup_downgrade_fixture
reset_boundary
rc=0
SUDO_TEST_Q_STDERR_WARN=1 SUDO_TEST_DEP_CASE=stderr-warn-uncommitted run_dep_refresh rc || rc=$?
(( rc != 0 )) || fail "stderr-warn-uncommitted unexpectedly exited 0" "$(<"$boundary_tmp/output")"
grep -q '^step:pacman -U --noconfirm --asdeps ' "$SUDO_TEST_LOG" ||
  fail "stderr config warning suppressed rollback when omarchy-dev was still installed" "$(<"$SUDO_TEST_LOG")"

# - Genuine partial commit (-dev removed, all targets updated EXCEPT omarchy-mac
#   still at old version 0.2.14-5, -Suu exits 0) triggers rollback and fails.
SUDO_TEST_INSTALL_DEV=both setup_downgrade_fixture
reset_boundary
rc=0
SUDO_TEST_DEP_CASE=silent-drop-post-suu run_dep_refresh rc || rc=$?
(( rc != 0 )) || fail "silent-drop-post-suu exited 0 despite partial commit" "$(<"$boundary_tmp/output")"
grep -q '^step:pacman -U --noconfirm --asdeps ' "$SUDO_TEST_LOG" ||
  fail "silent-drop-post-suu did not roll back" "$(<"$SUDO_TEST_LOG")"

# - Pre-existing unrelated -Dk errors (both single-category rc=1 AND two-category
#   dep+conflict rc=2) do NOT cause false rollback when exact destination versions
#   committed; newly introduced or mismatched-rc -Dk errors DO trigger rollback!
for ok_dk in preexisting preexisting-two-cat; do
  SUDO_TEST_INSTALL_DEV=both setup_downgrade_fixture
  reset_boundary
  SUDO_TEST_DK_MODE="$ok_dk" SUDO_TEST_DEP_CASE=happy run_dep_refresh rc ||
    fail "$ok_dk -Dk warning falsely rolled back committed downgrade" "$(<"$boundary_tmp/output")"
  ! grep -q '^step:pacman -U ' "$SUDO_TEST_LOG" || fail "$ok_dk -Dk warning ran rollback" "$(<"$SUDO_TEST_LOG")"
done

for bad_dk in newly-broken preexisting-plus-new interrupted-137 interrupted-143 rc-mismatch reverse-rc-mismatch; do
  SUDO_TEST_INSTALL_DEV=both setup_downgrade_fixture
  reset_boundary
  if SUDO_TEST_DK_MODE="$bad_dk" SUDO_TEST_DEP_CASE=happy run_dep_refresh rc; then
    fail "$bad_dk -Dk error exited 0 instead of rolling back" "$(<"$boundary_tmp/output")"
  fi
  grep -q '^step:pacman -U --noconfirm --asdeps ' "$SUDO_TEST_LOG" ||
    fail "$bad_dk -Dk error did not trigger rollback" "$(<"$SUDO_TEST_LOG")"
done

# Failed strip_ansi (sed) after producing a baseline -Dk error must also fail commit check!
SUDO_TEST_INSTALL_DEV=both setup_downgrade_fixture
reset_boundary
cat >"$SUDO_TEST_ROOT/bin/sed" <<'STUB'
#!/bin/bash
if [[ -f ${SUDO_TEST_DEP_STATE:-}/fail-next-sed ]]; then
  /usr/bin/rm -f "$SUDO_TEST_DEP_STATE/fail-next-sed"
  /usr/bin/sed "$@"
  exit 1
fi
exec /usr/bin/sed "$@"
STUB
chmod +x "$SUDO_TEST_ROOT/bin/sed"
rc=0
SUDO_TEST_DK_MODE=sed-fails-post-dk SUDO_TEST_DEP_CASE=happy run_dep_refresh rc || rc=$?
/usr/bin/rm -f "$SUDO_TEST_ROOT/bin/sed"
(( rc != 0 )) || fail "sed failure during post-Suu -Dk check exited 0 instead of rolling back" "$(<"$boundary_tmp/output")"
grep -q '^step:pacman -U --noconfirm --asdeps ' "$SUDO_TEST_LOG" ||
  fail "sed failure during post-Suu -Dk check did not trigger rollback" "$(<"$SUDO_TEST_LOG")"

# - Orphaned foreign dep with NO -dev installed (so downgrade_committed actually
#   tests destination-version mismatch instead of short-circuiting on omarchy-dev)
#   whose removal leaves pacman -Dk clean MUST STILL be restored when -Suu fails!
SUDO_TEST_INSTALL_DEV=none setup_downgrade_fixture
reset_boundary
rc=0
SUDO_TEST_DEP_CASE=orphan-retry-fails run_dep_refresh rc || rc=$?
(( rc != 0 )) || fail "orphan-retry-fails unexpectedly exited 0" "$(<"$boundary_tmp/output")"
grep -Fxq 'step:pacman -Rdd --noconfirm orphan-edge-dep' "$SUDO_TEST_LOG" ||
  fail "orphan-retry-fails did not remove orphan-edge-dep" "$(<"$SUDO_TEST_LOG")"
grep -Eq '^step:pacman -U --noconfirm --asdeps .*/orphan-edge-dep-1\.0-1-any\.pkg\.tar\.zst$' "$SUDO_TEST_LOG" ||
  fail "rollback was suppressed by pacman -Dk on failed orphan downgrade (no-dev)" "$(<"$SUDO_TEST_LOG")"
grep -q '^orphan-edge-dep|1\.0-1|.*|Installed as a dependency for another package|Signature$' "$boundary_tmp/dep-state/installed" ||
  fail "orphan rollback did not restore orphan-edge-dep" "$(<"$boundary_tmp/dep-state/installed")"

# - Failed rollback (-U fails), wrong-version, wrong-reason, and -Qi query error
#   all preserve exact exit code 19 AND retain BOTH staged archive/signature pairs
#   inside the fixture-owned TMPDIR!
for rb_mode in u-fails wrong-version wrong-reason qi-error; do
  SUDO_TEST_INSTALL_DEV=both setup_downgrade_fixture
  reset_boundary
  rc=0
  SUDO_TEST_ROLLBACK_MODE="$rb_mode" SUDO_TEST_DEP_CASE=retry-fails-pruned run_dep_refresh rc || rc=$?
  (( rc == 19 )) || fail "rollback failure mode '$rb_mode' exited $rc (expected 19)" "$(<"$boundary_tmp/output")"
  retained_dir=$(sed -n 's/^Retained staged recovery archives in: //p' "$boundary_tmp/output" | sed $'s/\x1b\\[[0-9;]*[[:alpha:]]//g' | tail -n 1)
  [[ $retained_dir == "$boundary_tmp/refresh-tmp"/*/rollback-cache && -d $retained_dir ]] ||
    fail "rollback failure mode '$rb_mode' did not retain fixture-owned recovery directory" "$(<"$boundary_tmp/output")"
  for pair in \
    omarchy-splashd-0.1.3-1-aarch64.pkg.tar.zst \
    omarchy-splashd-0.1.3-1-aarch64.pkg.tar.zst.sig \
    opencl-aurora-1:27.0-3-aarch64.pkg.tar.zst \
    opencl-aurora-1:27.0-3-aarch64.pkg.tar.zst.sig; do
    [[ -f $retained_dir/$pair ]] ||
      fail "rollback failure mode '$rb_mode' lost staged file '$pair' in $retained_dir"
  done
done
rm -rf -- "$boundary_tmp/refresh-tmp"

# - Scratch cleanup failure during failed rollback must preserve exact exit
#   code 19 AND still print the retained recovery directory diagnostic!
SUDO_TEST_INSTALL_DEV=both setup_downgrade_fixture
reset_boundary
cat >"$SUDO_TEST_ROOT/bin/rm" <<'STUB'
#!/bin/bash
for arg in "$@"; do
  if [[ $arg == */root ]]; then
    exit 1
  fi
done
exec /usr/bin/rm "$@"
STUB
chmod +x "$SUDO_TEST_ROOT/bin/rm"
rc=0
SUDO_TEST_ROLLBACK_MODE=u-fails SUDO_TEST_DEP_CASE=retry-fails-pruned run_dep_refresh rc || rc=$?
/usr/bin/rm -f "$SUDO_TEST_ROOT/bin/rm"
(( rc == 19 )) || fail "cleanup failure masked exit status (got $rc, expected 19)" "$(<"$boundary_tmp/output")"
retained_rm_dir=$(sed -n 's/^Retained staged recovery archives in: //p' "$boundary_tmp/output" | sed $'s/\x1b\\[[0-9;]*[[:alpha:]]//g' | tail -n 1)
[[ $retained_rm_dir == "$boundary_tmp/refresh-tmp"/*/rollback-cache && -d $retained_rm_dir ]] ||
  fail "cleanup failure masked retained recovery diagnostic" "$(<"$boundary_tmp/output")"
rm -rf -- "$boundary_tmp/refresh-tmp"

# - Closed stderr during rollback must still execute -Rdd -> -U and restore state.
SUDO_TEST_INSTALL_DEV=both setup_downgrade_fixture
reset_boundary
rc=0
mkdir -p "$boundary_tmp/refresh-tmp"
TMPDIR="$boundary_tmp/refresh-tmp" \
  SUDO_TEST_DEP_DB="$boundary_tmp/dep-db" \
  SUDO_TEST_DEP_CACHE="$boundary_tmp/dep-cache" \
  SUDO_TEST_DEP_STATE="$boundary_tmp/dep-state" \
  SUDO_TEST_VERSION_CHANNEL=edge \
  SUDO_TEST_DEP_CASE=retry-closed-stderr \
  "$SUDO_TEST_ROOT/bin/omarchy-refresh-pacman" rc >"$boundary_tmp/output" 2>&- || rc=$?
(( rc != 0 )) || fail "retry-closed-stderr unexpectedly exited 0"
grep -Fxq 'step:pacman -Rdd --noconfirm omarchy-splashd opencl-aurora' "$SUDO_TEST_LOG" ||
  fail "closed-stderr test never ran -Rdd" "$(<"$SUDO_TEST_LOG")"
grep -q '^step:pacman -U --noconfirm --asdeps ' "$SUDO_TEST_LOG" ||
  fail "closed-stderr test never ran rollback -U" "$(<"$SUDO_TEST_LOG")"
if ! grep -q '^omarchy-splashd|0\.1\.3-1|' "$boundary_tmp/dep-state/installed" ||
  ! grep -q '^opencl-aurora|1:27\.0-3|' "$boundary_tmp/dep-state/installed"; then
  fail "rollback with closed stderr did not restore removed packages" "$(<"$boundary_tmp/dep-state/installed")"
fi

# - Real SIGTERM delivered after -Suu genuinely committed exact destination
#   versions (including when an installed package provides omarchy-dev) skips
#   spurious rollback AND clears the persisted provenance state file!
SUDO_TEST_INSTALL_DEV=both setup_downgrade_fixture
reset_boundary
rc=0
(
  printf '%s\n' "$BASHPID" >"$boundary_tmp/dep-state/refresh-pid"
  exec env \
    SUDO_TEST_DEP_DB="$boundary_tmp/dep-db" \
    SUDO_TEST_DEP_CACHE="$boundary_tmp/dep-cache" \
    SUDO_TEST_DEP_STATE="$boundary_tmp/dep-state" \
    SUDO_TEST_VERSION_CHANNEL=edge \
    SUDO_TEST_DEV_PROVIDER=1 \
    SUDO_TEST_DEP_CASE=committed-late-signal \
    "$SUDO_TEST_ROOT/bin/omarchy-refresh-pacman" rc
) >"$boundary_tmp/output" 2>&1 || rc=$?
(( rc == 143 )) || fail "committed-late-signal exited $rc (expected 143)" "$(<"$boundary_tmp/output")"
! grep -q '^step:pacman -U ' "$SUDO_TEST_LOG" ||
  fail "already-committed downgrade spuriously ran rollback -U" "$(<"$SUDO_TEST_LOG")"
[[ ! -e $SUDO_TEST_HOME/.local/state/omarchy/refresh-prev-repo ]] ||
  fail "confirmed late-commit did not clear persisted provenance state"

/usr/bin/mv "$boundary_tmp/saved-hook" "$SUDO_TEST_ROOT/bin/omarchy-hook"
rm -f "$SUDO_TEST_ROOT/bin/pactree" "$SUDO_TEST_ROOT/bin/fakeroot" "$SUDO_TEST_ROOT/bin/pacman-conf"
ln -sfn test-step "$SUDO_TEST_ROOT/bin/pacman"
ln -sfn ../bin/test-step "$SUDO_TEST_ROOT/mock/pacman"
pass "conflict-aware downgrade verification, exact provenance/holds/pactree/staged-signed-cache gates, and verified rollback all pass"
