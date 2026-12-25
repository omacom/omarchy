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

for command in omarchy-dev-link omarchy-dev-unlink omarchy-done omarchy-state gum git; do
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
  SUDO_TEST_PACKAGES="omarchy-dev omarchy-settings-dev" run_channel "$channel" || fail "$channel failed" "$(<"$boundary_tmp/output")"
  assert_channel_order
  refresh=$(grep -m1 '^step:pacman -Syyuu ' "$SUDO_TEST_LOG") || fail "$channel skipped the refresh"
  if [[ $channel == "stable" || $channel == "rc" ]]; then
    [[ $refresh == *"--ignore omarchy-dev,omarchy-settings-dev"* && $refresh == *"--ask 4"* && $refresh == *" omarchy omarchy-settings" ]] ||
      fail "$channel must replace the ignored dev packages during the downgrade" "$refresh"
  else
    [[ $refresh == "step:pacman -Syyuu --noconfirm" ]] || fail "$channel unexpectedly changed the refresh" "$refresh"
  fi
  pass "$channel runs the refresh hook before the transaction and hands off to one update authorization"
done

# omarchy-dev needs two packages stable doesn't have: one only it needs, and one
# an AUR package needs too. themes is on both channels.
mkdir "$SUDO_TEST_ROOT/step"
rm "$SUDO_TEST_ROOT/bin/pacman"
ln -s ../bin/test-step "$SUDO_TEST_ROOT/step/pacman"
cat >"$SUDO_TEST_ROOT/bin/pacman" <<'STUB'
#!/bin/bash
case "$*" in
  "-Qi omarchy-dev") printf 'Depends On      : themes>=2  splashd  shared\n' ;;
  "-Qi splashd") printf 'Name            : splashd\nDepends On      : display>=1.6-2  freetype2\nRequired By     : omarchy-dev\n' ;;
  "-Qi shared") printf 'Name            : shared\nDepends On      : other>=4\nRequired By     : from-aur  omarchy-dev\n' ;;
  -Qi*) exit 1 ;;
  -Slq) printf '%s\n' themes display freetype2 other ;;
  *) exec "$SUDO_TEST_ROOT/step/pacman" "$@" ;;
esac
STUB
chmod +x "$SUDO_TEST_ROOT/bin/pacman"
reset_boundary
SUDO_TEST_PACKAGES="omarchy-dev omarchy-settings-dev" run_channel stable || fail "leaving edge with edge-only packages failed" "$(<"$boundary_tmp/output")"
refresh=$(grep -m1 '^step:pacman -Syyuu ' "$SUDO_TEST_LOG")
[[ $refresh == *" --assume-installed display=1.6-2 "* && $(grep -o -- --assume-installed <<<"$refresh" | wc -l) == 1 ]] ||
  fail "only the edge-only package's requirements are let through" "$refresh"
[[ $(grep -E '^step:pacman -(Syyuu|Rn) ' "$SUDO_TEST_LOG" | tail -1) == "step:pacman -Rn --noconfirm splashd" ]] ||
  fail "the edge-only package goes after the refresh, and one an AUR package needs stays" "$(<"$SUDO_TEST_LOG")"
mv -f "$SUDO_TEST_ROOT/step/pacman" "$SUDO_TEST_ROOT/bin/pacman"
pass "leaving edge lets an edge-only package's newer library go back and then removes the package"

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
