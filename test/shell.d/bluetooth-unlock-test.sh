#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

SCRIPT="$ROOT/bin/omarchy-setup-security-bluetooth-unlock"
INSTALL_HOOK="$ROOT/etc/initcpio/install/omarchy-bluetooth-unlock"
KEYBOARD=D1:03:D1:F5:77:EC

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

FAKE_ROOT="$test_tmp/root"
STUBS="$test_tmp/stubs"
DROPIN="$FAKE_ROOT/etc/mkinitcpio.conf.d/99-omarchy-bluetooth-unlock.conf"
mkdir -p "$STUBS"

reset_fixture() {
  rm -rf "$FAKE_ROOT"
  mkdir -p "$FAKE_ROOT/etc/mkinitcpio.conf.d" "$FAKE_ROOT/var/lib/bluetooth/00:11:22:33:44:55/$KEYBOARD"
  : >"$FAKE_ROOT/var/lib/bluetooth/00:11:22:33:44:55/$KEYBOARD/info"
  : >"$test_tmp/rebuild.log"
}

cat >"$STUBS/sudo" <<'STUB'
#!/bin/bash
exec "$@"
STUB
cat >"$STUBS/systemd-creds" <<'STUB'
#!/bin/bash
cat >/dev/null
STUB
cat >"$STUBS/omarchy-boot-rebuild" <<'STUB'
#!/bin/bash
echo "rebuild $([[ -f $DROPIN ]] && echo on || echo off)" >>"$LOG"
[[ ${FAIL_REBUILD:-} != "always" ]] || exit 1
[[ -z ${FAIL_REBUILD:-} ]] || [[ ! -f $DROPIN ]]
STUB
chmod +x "$STUBS"/*

run_script() {
  PATH="$STUBS:$PATH" OMARCHY_BLUETOOTH_UNLOCK_TEST_ROOT="$FAKE_ROOT" DROPIN="$DROPIN" LOG="$test_tmp/rebuild.log" \
    "$SCRIPT" "$@"
}

# The HOOKS a line ends up with once the drop-in is sourced, twice over as a
# rebuild that sources the config again would.
hooks_after_dropin() (
  HOOKS=("$@")
  source "$DROPIN"
  source "$DROPIN"
  echo "${HOOKS[*]}"
)

reset_fixture
run_script __enable "$KEYBOARD" >/dev/null
got=$(hooks_after_dropin base udev keyboard autodetect omarchy-splash block encrypt filesystems fsck)
if [[ $got == "base udev keyboard autodetect omarchy-splash block omarchy-bluetooth-unlock encrypt filesystems fsck" ]] &&
  [[ $(hooks_after_dropin base systemd autodetect block sd-encrypt filesystems) == "base systemd autodetect block sd-encrypt filesystems" ]] &&
  [[ $(<"$test_tmp/rebuild.log") == "rebuild on" ]] && run_script --active; then
  pass "enabling puts the hook before encrypt once, leaves a systemd initramfs alone, and rebuilds"
else
  fail "enabling puts the hook before encrypt once, leaves a systemd initramfs alone, and rebuilds" "$got"
fi

reset_fixture
if ! run_script __enable AA:BB:CC:DD:EE:FF >/dev/null 2>&1 && [[ ! -e $DROPIN && ! -s $test_tmp/rebuild.log ]]; then
  pass "enabling refuses a keyboard that is not paired"
else
  fail "enabling refuses a keyboard that is not paired"
fi

reset_fixture
if ! FAIL_REBUILD=1 run_script __enable "$KEYBOARD" >/dev/null 2>&1 && [[ ! -e $DROPIN ]] &&
  [[ $(<"$test_tmp/rebuild.log") == $'rebuild on\nrebuild off' ]]; then
  pass "a failed rebuild turns Bluetooth unlock back off and rebuilds without it"
else
  fail "a failed rebuild turns Bluetooth unlock back off and rebuilds without it" "$(<"$test_tmp/rebuild.log")"
fi

reset_fixture
run_script __enable "$KEYBOARD" >/dev/null
run_script __disable >/dev/null
if [[ ! -e $DROPIN ]] && ! run_script --active; then
  pass "disabling removes the drop-in"
else
  fail "disabling removes the drop-in"
fi

# A boot image that still starts Bluetooth must stay turned on, so that
# turning it off again rebuilds.
reset_fixture
run_script __enable "$KEYBOARD" >/dev/null
if ! FAIL_REBUILD=always run_script __disable >/dev/null 2>&1 && run_script --active &&
  [[ ! -e $DROPIN.off ]]; then
  pass "a failed rebuild while disabling keeps Bluetooth unlock on"
else
  fail "a failed rebuild while disabling keeps Bluetooth unlock on"
fi

# The install hook runs on every kernel update once enabled. When it can't
# seal the bond it must leave Bluetooth out, not fail the build. The fixture
# has every program the hook looks for and the keyboard's bond, so it gets as
# far as sealing.
build_adds() (
  added=()
  warning() { :; }
  add_file() { added+=("$*"); }
  add_binary() { added+=("$*"); }
  add_module() { added+=("$*"); }
  add_firmware() { added+=("$*"); }
  add_runscript() { added+=(runscript); }
  map() { local f=$1; shift; for a; do "$f" "$a"; done; }
  systemd-creds() { cat >/dev/null; : >"$test_tmp/seal-attempted"; return 1; }
  source "$INSTALL_HOOK"
  while read -r file; do
    mkdir -p "$FAKE_ROOT${file%/*}" && : >"$FAKE_ROOT$file"
  done < <(omarchy_bluetooth_unlock_files)
  OMARCHY_BLUETOOTH_UNLOCK_TEST_ROOT=$FAKE_ROOT OMARCHY_BLUETOOTH_UNLOCK_DEVICE=$1 build
  echo "${#added[@]}"
)

reset_fixture
rm -f "$test_tmp/seal-attempted"
if [[ $(build_adds "") == "0" && ! -e $test_tmp/seal-attempted ]] &&
  [[ $(build_adds "$KEYBOARD") == "0" && -e $test_tmp/seal-attempted ]]; then
  pass "the install hook adds nothing when no keyboard is named or its bond can't be sealed"
else
  fail "the install hook adds nothing when no keyboard is named or its bond can't be sealed"
fi
