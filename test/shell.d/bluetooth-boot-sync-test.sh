#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

SYNC_BIN="$ROOT/bin/omarchy-bluetooth-boot-sync"
INSTALL_HOOK="$ROOT/etc/initcpio/install/omarchy-bluetooth-early"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

FAKE_STATE="$test_tmp/bt-state"
FAKE_BOOT="$test_tmp/boot/omarchy"
FAKE_STAMP="$test_tmp/stamp"
FAKE_TPM="$test_tmp/tpmrm0"
FAKE_PCRS="$test_tmp/pcrs"
FAKE_EFIVARS="$test_tmp/efivars"
STUBS="$test_tmp/stubs"
mkdir -p "$STUBS" "$FAKE_PCRS" "$FAKE_EFIVARS"

: >"$FAKE_TPM"

readonly EFI_GLOBAL_GUID="8be4df61-93ca-11d2-aa0d-00e098032b8c"
readonly SYSTEMD_STUB_GUID="4a67b082-0a4c-41cf-b6c7-440b29bb8c4f"
readonly ZERO_PCR="0000000000000000000000000000000000000000000000000000000000000000"
readonly PCR7_A="1111111111111111111111111111111111111111111111111111111111111111"
readonly PCR7_B="2222222222222222222222222222222222222222222222222222222222222222"
readonly PCR9_A="3333333333333333333333333333333333333333333333333333333333333333"
readonly PCR9_B="4444444444444444444444444444444444444444444444444444444444444444"
readonly PCR12_A="5555555555555555555555555555555555555555555555555555555555555555"

write_efivar_bool() {
  local name=$1 val=$2
  printf "\x06\x00\x00\x00\x0${val}" >"$FAKE_EFIVARS/$name-$EFI_GLOBAL_GUID"
}

set_uki_secure_boot() {
  rm -rf "$FAKE_EFIVARS" "$FAKE_PCRS"
  mkdir -p "$FAKE_EFIVARS" "$FAKE_PCRS"
  write_efivar_bool SecureBoot 1
  write_efivar_bool SetupMode 0
  printf '\x06\x00\x00\x00uki' >"$FAKE_EFIVARS/StubImageIdentifier-$SYSTEMD_STUB_GUID"
  printf '%s\n' "$PCR7_A" >"$FAKE_PCRS/7"
}

set_type1_secure_boot() {
  rm -rf "$FAKE_EFIVARS" "$FAKE_PCRS"
  mkdir -p "$FAKE_EFIVARS" "$FAKE_PCRS"
  write_efivar_bool SecureBoot 1
  write_efivar_bool SetupMode 0
  printf '%s\n' "$PCR7_A" >"$FAKE_PCRS/7"
  printf '%s\n' "$PCR9_A" >"$FAKE_PCRS/9"
  printf '%s\n' "$PCR12_A" >"$FAKE_PCRS/12"
}

# Stub systemd-creds: pass through payload verbatim and record invocations.
cat >"$STUBS/systemd-creds" <<'STUB'
#!/bin/bash
printf '%s\n' "$*" >>"$CREDS_LOG"
out="${@: -1}"
cat >"$out"
STUB
chmod +x "$STUBS/systemd-creds"

ADAPTER="E0:C9:32:47:FD:78"
KBD="D1:00:E5:CA:98:C7"
MOUSE="D4:F1:1B:93:CE:32"
SPEAKER="2C:8D:48:18:E7:48"
UNTRUSTED="AA:BB:CC:DD:EE:01"
BLOCKED="AA:BB:CC:DD:EE:02"

reset_fixture() {
  rm -rf "$FAKE_STATE" "$FAKE_BOOT" "$FAKE_STAMP"
  mkdir -p "$FAKE_STATE/$ADAPTER/cache"
  printf '[General]\nPowered=true\n' >"$FAKE_STATE/$ADAPTER/settings"
  : >"$test_tmp/creds.log"
  set_uki_secure_boot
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
    OMARCHY_BT_BOOT_STATE="$FAKE_STATE" \
    OMARCHY_BT_BOOT_CRED_DIR="$FAKE_BOOT" \
    OMARCHY_BT_BOOT_STAMP_DIR="$FAKE_STAMP" \
    OMARCHY_BT_BOOT_TPM_DEV="$FAKE_TPM" \
    OMARCHY_BT_BOOT_PCR_DIR="$FAKE_PCRS" \
    OMARCHY_BT_BOOT_EFIVARS_DIR="$FAKE_EFIVARS" \
    OMARCHY_BT_BOOT_CREDS_CMD="$STUBS/systemd-creds" \
    OMARCHY_BT_BOOT_SKIP_MOUNT_CHECK=1 \
    OMARCHY_BT_BOOT_SKIP_ROOT_CHECK=1 \
    bash "$SYNC_BIN"
}

line_count() {
  wc -l <"$1"
}

last_creds_args() {
  tail -n 1 "$test_tmp/creds.log"
}

# 1. Filters strictly to paired, trusted, unblocked HID devices and binds PCR 7 on a Secure Boot UKI.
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
  [[ $(last_creds_args) == *"--tpm2-pcrs=7 "* ]]; then
  pass "seals only trusted, unblocked HID devices to PCR 7 on a Secure Boot UKI"
else
  fail "HID device filtering or UKI PCR policy mismatch" "$tar_contents | $(last_creds_args)"
fi

# 2. Second run with unchanged keys is a no-op.
run_sync
if (( $(line_count "$test_tmp/creds.log") == 1 )); then
  pass "unchanged HID bonds skip re-seal"
else
  fail "unchanged run should not re-seal"
fi

# 3. Re-pairing updates bt-hid.cred.
write_device "$KBD" "00001812-0000-1000-8000-00805f9b34fb" "true" "false" "LongTermKey" "NEWKEY999"
run_sync
if (( $(line_count "$test_tmp/creds.log") == 2 )); then
  pass "re-pairing re-seals bt-hid.cred"
else
  fail "re-pairing should re-seal once"
fi

# 4. PCR 7 change forces re-seal.
printf '%s\n' "$PCR7_B" >"$FAKE_PCRS/7"
run_sync
if (( $(line_count "$test_tmp/creds.log") == 3 )); then
  pass "PCR 7 change re-seals bt-hid.cred"
else
  fail "PCR 7 change should trigger re-seal"
fi

# 5. Type 1 Secure Boot (no StubImageIdentifier) binds PCR 7+9+12 and re-seals when PCR 9 changes.
set_type1_secure_boot
run_sync
if [[ -s $FAKE_BOOT/bt-hid.cred ]] &&
  (( $(line_count "$test_tmp/creds.log") == 4 )) &&
  [[ $(last_creds_args) == *"--tpm2-pcrs=7+9+12 "* ]]; then
  pass "Type 1 Secure Boot binds HID credential to PCR 7+9+12"
else
  fail "Type 1 Secure Boot should bind PCR 7+9+12" "$(last_creds_args)"
fi

printf '%s\n' "$PCR9_B" >"$FAKE_PCRS/9"
run_sync
if (( $(line_count "$test_tmp/creds.log") == 5 )); then
  pass "PCR 9 change on Type 1 Secure Boot triggers re-seal"
else
  fail "PCR 9 change should trigger re-seal"
fi

# 6. Type 1 Secure Boot with unmeasured (all-zero) PCR 9 or PCR 12 refuses export and removes existing cred.
printf '%s\n' "$ZERO_PCR" >"$FAKE_PCRS/9"
run_sync
if [[ ! -e $FAKE_BOOT/bt-hid.cred && ! -e $FAKE_STAMP/last-sync.sha256 ]] && (( $(line_count "$test_tmp/creds.log") == 5 )); then
  pass "Type 1 Secure Boot skips export and cleans up when PCR 9 is unmeasured"
else
  fail "unmeasured PCR 9 should skip export and remove bt-hid.cred"
fi

set_type1_secure_boot
run_sync
printf '%s\n' "$ZERO_PCR" >"$FAKE_PCRS/12"
run_sync
if [[ ! -e $FAKE_BOOT/bt-hid.cred && ! -e $FAKE_STAMP/last-sync.sha256 ]] && (( $(line_count "$test_tmp/creds.log") == 6 )); then
  pass "Type 1 Secure Boot skips export and cleans up when PCR 12 is unmeasured"
else
  fail "unmeasured PCR 12 should skip export and remove bt-hid.cred"
fi

# 7. Disabling Secure Boot refuses export and cleans up any existing bt-hid.cred.
set_uki_secure_boot
run_sync
write_efivar_bool SecureBoot 0
run_sync
if [[ ! -e $FAKE_BOOT/bt-hid.cred && ! -e $FAKE_STAMP/last-sync.sha256 ]] && (( $(line_count "$test_tmp/creds.log") == 7 )); then
  pass "skips export and removes bt-hid.cred when Secure Boot is off"
else
  fail "Secure Boot off should skip export and remove existing bt-hid.cred"
fi

# 8. SetupMode=1 refuses export even with Secure Boot on.
set_uki_secure_boot
write_efivar_bool SetupMode 1
run_sync
if [[ ! -e $FAKE_BOOT/bt-hid.cred ]] && (( $(line_count "$test_tmp/creds.log") == 7 )); then
  pass "skips export when UEFI SetupMode is enabled"
else
  fail "SetupMode=1 should skip export"
fi

# 9. Removing all HID devices deletes bt-hid.cred and stamp.
set_uki_secure_boot
run_sync
rm -rf "${FAKE_STATE:?}/$ADAPTER/$KBD" "${FAKE_STATE:?}/$ADAPTER/$MOUSE"
run_sync
if [[ ! -e $FAKE_BOOT/bt-hid.cred && ! -e $FAKE_STAMP/last-sync.sha256 ]]; then
  pass "removes bt-hid.cred when no paired HID devices remain"
else
  fail "bt-hid.cred should be removed when no HID devices remain"
fi

# 10. Install hook adds 0 files without TPM2 or Bluetooth hardware, and bundles when both exist.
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

while read -r f; do
  mkdir -p "$FAKE_ROOT${f%/*}"
  : >"$FAKE_ROOT$f"
done < <(bash -c "source '$INSTALL_HOOK'; omarchy_bluetooth_early_files")

count_no_tpm=$(build_probe)
mkdir -p "$FAKE_ROOT/dev"
: >"$FAKE_ROOT/dev/tpmrm0"
count_no_bt=$(build_probe)
mkdir -p "$FAKE_ROOT/sys/class/bluetooth/hci0"
count_ready=$(build_probe)
if (( count_no_tpm == 0 && count_no_bt == 0 && count_ready > 0 )); then
  pass "install hook adds 0 items without TPM2/Bluetooth and bundles runtime when both are present"
else
  fail "install hook gating mismatch" "no_tpm=$count_no_tpm no_bt=$count_no_bt ready=$count_ready"
fi
