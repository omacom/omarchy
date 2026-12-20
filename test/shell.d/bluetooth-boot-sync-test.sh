#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

SYNC_BIN="$ROOT/bin/omarchy-bluetooth-boot-sync"
INSTALL_HOOK="$ROOT/etc/initcpio/install/omarchy-bluetooth-early"
DROPIN="$ROOT/etc/mkinitcpio.conf.d/99-omarchy-bluetooth-early.conf"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

FAKE_STATE="$test_tmp/bt-state"
FAKE_BOOT="$test_tmp/boot/omarchy"
FAKE_STAMP="$test_tmp/stamp"
FAKE_MARKER="$test_tmp/bluetooth-early-in-uki"
FAKE_TPM="$test_tmp/tpmrm0"
FAKE_PCR7="$test_tmp/pcr7"
FAKE_LOCK="$test_tmp/db.lck"
STUBS="$test_tmp/stubs"
mkdir -p "$STUBS"

: >"$FAKE_TPM"
printf 'abcdef0123456789\n' >"$FAKE_PCR7"

# Stub systemd-creds: pass through payload verbatim and record invocations.
cat >"$STUBS/systemd-creds" <<'STUB'
#!/bin/bash
printf '%s\n' "$*" >>"$CREDS_LOG"
# Last two args are input ('-') and output path.
out="${@: -1}"
cat >"$out"
STUB

cat >"$STUBS/omarchy-boot-rebuild" <<'STUB'
#!/bin/bash
printf 'rebuild\n' >>"$REBUILD_LOG"
: >"$OMARCHY_BT_BOOT_UKI_MARKER"
STUB

chmod +x "$STUBS"/*

ADAPTER="E0:C9:32:47:FD:78"
KBD="D1:00:E5:CA:98:C7"
MOUSE="D4:F1:1B:93:CE:32"
SPEAKER="2C:8D:48:18:E7:48"
UNTRUSTED="AA:BB:CC:DD:EE:01"
BLOCKED="AA:BB:CC:DD:EE:02"

reset_fixture() {
  rm -rf "$FAKE_STATE" "$FAKE_BOOT" "$FAKE_STAMP" "$FAKE_MARKER" "$FAKE_LOCK"
  mkdir -p "$FAKE_STATE/$ADAPTER/cache"
  printf '[General]\nPowered=true\n' >"$FAKE_STATE/$ADAPTER/settings"
  : >"$test_tmp/creds.log"
  : >"$test_tmp/rebuild.log"
}

write_device() {
  local mac=$1 uuid=$2 trusted=$3 blocked=$4 key_section=$5 key_val=${6:-112233}
  mkdir -p "$FAKE_STATE/$ADAPTER/$mac"
  {
    printf '[General]\nName=Dev-%s\nTrusted=%s\n' "$mac" "$trusted"
    [[ $blocked == "true" ]] && printf 'Blocked=true\n'
    printf 'Services=%s;\n' "$uuid"
    [[ -n $key_section ]] && printf '[%s]\nKey=%s\n' "$key_section" "$key_val"
  } >"$FAKE_STATE/$ADAPTER/$mac/info"
  printf 'cache-%s\n' "$mac" >"$FAKE_STATE/$ADAPTER/cache/$mac"
}

run_sync() {
  CREDS_LOG="$test_tmp/creds.log" \
    REBUILD_LOG="$test_tmp/rebuild.log" \
    OMARCHY_BT_BOOT_STATE="$FAKE_STATE" \
    OMARCHY_BT_BOOT_CRED_DIR="$FAKE_BOOT" \
    OMARCHY_BT_BOOT_STAMP_DIR="$FAKE_STAMP" \
    OMARCHY_BT_BOOT_UKI_MARKER="$FAKE_MARKER" \
    OMARCHY_BT_BOOT_TPM_DEV="$FAKE_TPM" \
    OMARCHY_BT_BOOT_PCR7_FILE="$FAKE_PCR7" \
    OMARCHY_BT_BOOT_PACMAN_LOCK="$FAKE_LOCK" \
    OMARCHY_BT_BOOT_CREDS_CMD="$STUBS/systemd-creds" \
    OMARCHY_BT_BOOT_REBUILD_CMD="$STUBS/omarchy-boot-rebuild" \
    OMARCHY_BT_BOOT_SKIP_MOUNT_CHECK=1 \
    OMARCHY_BT_BOOT_SKIP_ROOT_CHECK=1 \
    bash "$SYNC_BIN"
}

line_count() {
  wc -l <"$1"
}

# 1. Filters strictly to paired, trusted, unblocked HID devices (ignores audio, untrusted, blocked).
reset_fixture
write_device "$KBD" "00001812-0000-1000-8000-00805f9b34fb" "true" "false" "LongTermKey" "AAA"
write_device "$MOUSE" "00001124-0000-1000-8000-00805f9b34fb" "true" "false" "LinkKey" "BBB"
write_device "$SPEAKER" "0000110b-0000-1000-8000-00805f9b34fb" "true" "false" "LinkKey" "CCC"
write_device "$UNTRUSTED" "00001812-0000-1000-8000-00805f9b34fb" "false" "false" "LongTermKey" "DDD"
write_device "$BLOCKED" "00001812-0000-1000-8000-00805f9b34fb" "true" "true" "LongTermKey" "EEE"

run_sync
tar_contents=$(tar -tf "$FAKE_BOOT/bt-hid.cred")
if grep -qF "$ADAPTER/$KBD/info" <<<"$tar_contents" &&
  grep -qF "$ADAPTER/$MOUSE/info" <<<"$tar_contents" &&
  ! grep -qF "$SPEAKER" <<<"$tar_contents" &&
  ! grep -qF "$UNTRUSTED" <<<"$tar_contents" &&
  ! grep -qF "$BLOCKED" <<<"$tar_contents" &&
  (( $(line_count "$test_tmp/creds.log") == 1 )) &&
  (( $(line_count "$test_tmp/rebuild.log") == 1 )); then
  pass "seals only trusted, unblocked HID devices and runs one-time rebuild when UKI marker is absent"
else
  fail "HID device filtering or initial rebuild mismatch" "$tar_contents"
fi

# 2. Second run with unchanged keys is a no-op (no re-seal, no rebuild).
run_sync
if (( $(line_count "$test_tmp/creds.log") == 1 )) && (( $(line_count "$test_tmp/rebuild.log") == 1 )); then
  pass "unchanged HID bonds skip re-seal and UKI rebuild"
else
  fail "unchanged run should not re-seal or rebuild"
fi

# 3. Re-pairing updates bt-hid.cred without rebuilding the UKI (marker is already set).
write_device "$KBD" "00001812-0000-1000-8000-00805f9b34fb" "true" "false" "LongTermKey" "NEWKEY999"
run_sync
if (( $(line_count "$test_tmp/creds.log") == 2 )) && (( $(line_count "$test_tmp/rebuild.log") == 1 )); then
  pass "re-pairing re-seals bt-hid.cred without rebuilding the UKI"
else
  fail "re-pairing should re-seal once and not rebuild UKI"
fi

# 4. PCR 7 change forces re-seal without rebuilding the UKI.
printf '9999999999999999\n' >"$FAKE_PCR7"
run_sync
if (( $(line_count "$test_tmp/creds.log") == 3 )) && (( $(line_count "$test_tmp/rebuild.log") == 1 )); then
  pass "PCR 7 change re-seals bt-hid.cred"
else
  fail "PCR 7 change should trigger re-seal"
fi

# 5. Pacman lock defers the one-time rebuild until a later run.
rm -f "$FAKE_MARKER"
: >"$FAKE_LOCK"
run_sync
if (( $(line_count "$test_tmp/rebuild.log") == 1 )); then
  pass "defers one-time UKI rebuild while pacman lock is held"
else
  fail "should not rebuild UKI while pacman lock exists"
fi
rm -f "$FAKE_LOCK"

# 6. Removing all HID devices deletes bt-hid.cred and stamp.
rm -rf "${FAKE_STATE:?}/$ADAPTER/$KBD" "${FAKE_STATE:?}/$ADAPTER/$MOUSE"
run_sync
if [[ ! -e $FAKE_BOOT/bt-hid.cred && ! -e $FAKE_STAMP/last-sync.sha256 ]]; then
  pass "removes bt-hid.cred when no paired HID devices remain"
else
  fail "bt-hid.cred should be removed when no HID devices remain"
fi

# 7. mkinitcpio drop-in inserts hook before encrypt once and leaves sd-encrypt untouched.
hooks_after_dropin() (
  HOOKS=("$@")
  # shellcheck disable=SC1090
  source "$DROPIN"
  # shellcheck disable=SC1090
  source "$DROPIN"
  echo "${HOOKS[*]}"
)
got_busybox=$(hooks_after_dropin base udev keyboard autodetect omarchy-splash block encrypt filesystems fsck)
got_systemd=$(hooks_after_dropin base systemd autodetect block sd-encrypt filesystems)
if [[ $got_busybox == "base udev keyboard autodetect omarchy-splash block omarchy-bluetooth-early encrypt filesystems fsck" &&
  $got_systemd == "base systemd autodetect block sd-encrypt filesystems" ]]; then
  pass "mkinitcpio drop-in inserts omarchy-bluetooth-early before encrypt once and skips sd-encrypt"
else
  fail "mkinitcpio drop-in hook ordering mismatch" "$got_busybox | $got_systemd"
fi

# 8. Install hook adds 0 files when bt-hid.cred is absent, and bundles + marks when present.
FAKE_ROOT="$test_tmp/hookroot"
build_probe() (
  added=()
  warning() { :; }
  add_file() { added+=("file:$*"); }
  add_binary() { added+=("bin:$*"); }
  add_module() { added+=("mod:$*"); }
  add_firmware() { added+=("fw:$*"); }
  add_runscript() { added+=("runscript"); }
  map() { local f=$1; shift; for a; do "$f" "$a"; done; }
  # shellcheck disable=SC1090
  source "$INSTALL_HOOK"
  OMARCHY_BT_EARLY_TEST_ROOT="$FAKE_ROOT" \
    OMARCHY_BT_EARLY_ESP_PARTUUID="448c8d8f-0aa5-49c1-b599-739df3a39c51" \
    build
  echo "${#added[@]}"
)

mkdir -p "$FAKE_ROOT/boot/omarchy" "$FAKE_ROOT/var/lib/omarchy"
: >"$FAKE_ROOT/var/lib/omarchy/bluetooth-early-in-uki"
count_absent=$(build_probe)
if (( count_absent == 0 )) && [[ ! -e $FAKE_ROOT/var/lib/omarchy/bluetooth-early-in-uki ]]; then
  pass "install hook adds nothing and clears marker when bt-hid.cred is absent"
else
  fail "install hook should add 0 items when bt-hid.cred is absent" "count=$count_absent"
fi

while read -r f; do
  mkdir -p "$FAKE_ROOT${f%/*}"
  : >"$FAKE_ROOT$f"
done < <(bash -c "source '$INSTALL_HOOK'; omarchy_bluetooth_early_files")
printf 'sealed' >"$FAKE_ROOT/boot/omarchy/bt-hid.cred"
count_present=$(build_probe)
if (( count_present > 0 )) && [[ -f $FAKE_ROOT/var/lib/omarchy/bluetooth-early-in-uki ]]; then
  pass "install hook bundles runtime and writes marker when bt-hid.cred is present"
else
  fail "install hook failed to bundle runtime when bt-hid.cred is present" "count=$count_present"
fi
