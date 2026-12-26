#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

SYNC_BIN="$ROOT/bin/omarchy-bluetooth-boot-sync"
INSTALL_HOOK="$ROOT/etc/initcpio/install/omarchy-bluetooth-early"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

FAKE_STATE="$test_tmp/bt-state"
FAKE_BOOT_ROOT="$test_tmp/boot"
FAKE_BOOT="$FAKE_BOOT_ROOT/omarchy"
FAKE_STAMP="$test_tmp/stamp"
FAKE_TPM="$test_tmp/tpmrm0"
FAKE_PCRS="$test_tmp/pcrs"
FAKE_EFIVARS="$test_tmp/efivars"
STUBS="$test_tmp/stubs"
mkdir -p "$STUBS" "$FAKE_PCRS" "$FAKE_EFIVARS" "$FAKE_BOOT_ROOT"

: >"$FAKE_TPM"

readonly EFI_GLOBAL_GUID="8be4df61-93ca-11d2-aa0d-00e098032b8c"
readonly SYSTEMD_STUB_GUID="4a67b082-0a4c-41cf-b6c7-440b29bb8c4f"
readonly ZERO_PCR="0000000000000000000000000000000000000000000000000000000000000000"
readonly PCR7_A="1111111111111111111111111111111111111111111111111111111111111111"
readonly PCR7_B="2222222222222222222222222222222222222222222222222222222222222222"
readonly PCR9_A="3333333333333333333333333333333333333333333333333333333333333333"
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

write_type1_entry() {
  local id=$1 initrd_bytes=$2 options=$3
  mkdir -p "$FAKE_BOOT_ROOT/loader/entries" "$FAKE_BOOT_ROOT/omarchy-test/$id"
  printf '%s' "$initrd_bytes" >"$FAKE_BOOT_ROOT/omarchy-test/$id/initramfs.img"
  cat >"$FAKE_BOOT_ROOT/loader/entries/omarchy-test-$id.conf" <<CONF
title   Omarchy ($id)
version 7.3.10
linux   /omarchy-test/$id/vmlinuz
initrd  /omarchy-test/$id/initramfs.img
options $options
CONF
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
  rm -rf "$FAKE_STATE" "$FAKE_BOOT_ROOT" "$FAKE_STAMP"
  mkdir -p "$FAKE_STATE/$ADAPTER/cache" "$FAKE_BOOT_ROOT"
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
    OMARCHY_BT_BOOT_DIR="$FAKE_BOOT_ROOT" \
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
  [[ $(last_creds_args) == *"--tpm2-pcrs=7 "* && ! -e $FAKE_BOOT/bt-hid.sig.json ]]; then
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

# 4. PCR 7 change on UKI forces re-seal.
printf '%s\n' "$PCR7_B" >"$FAKE_PCRS/7"
run_sync
if (( $(line_count "$test_tmp/creds.log") == 3 )); then
  pass "PCR 7 change re-seals bt-hid.cred"
else
  fail "PCR 7 change should trigger re-seal"
fi

# 5. Type 1 Secure Boot seals with a LUKS-protected public key over PCR 7+9+12 and signs newly published entries.
set_type1_secure_boot
write_type1_entry "img-new" "new-initramfs-payload" "root=/dev/mapper/root rw quiet"
run_sync
if [[ -s $FAKE_BOOT/bt-hid.cred && -s $FAKE_BOOT/bt-hid.sig.json ]] &&
  (( $(line_count "$test_tmp/creds.log") == 4 )) &&
  [[ $(last_creds_args) == *"--tpm2-public-key=$FAKE_STAMP/pcr-public.pem --tpm2-public-key-pcrs=7+9+12 "* ]] &&
  python3 - "$FAKE_BOOT/bt-hid.sig.json" "$FAKE_STAMP/pcr-public.pem" "$PCR7_A" "$PCR9_A" "$PCR12_A" "new-initramfs-payload" "root=/dev/mapper/root rw quiet" <<'PY'
import base64, hashlib, json, struct, subprocess, sys, tempfile

sig_path, pub_path, pcr7, pcr9_live, pcr12_live, initrd_text, options = sys.argv[1:8]
doc = json.load(open(sig_path))
entries = doc["sha256"]
assert len(entries) >= 3, f"expected live + predicted policies, got {len(entries)}"

pcr9_new = hashlib.sha256(b"\x00" * 32 + hashlib.sha256(initrd_text.encode()).digest()).hexdigest()
pcr12_new = hashlib.sha256(b"\x00" * 32 + hashlib.sha256((options + "\x00").encode("utf-16le")).digest()).hexdigest()

bitmap = bytearray(3)
for p in (7, 9, 12):
    bitmap[p // 8] |= 1 << (p % 8)
tpml = struct.pack(">IHB", 1, 0x000B, 3) + bytes(bitmap)

def pol_for(a, b, c):
    d = hashlib.sha256(bytes.fromhex(a) + bytes.fromhex(b) + bytes.fromhex(c)).digest()
    return hashlib.sha256(b"\x00" * 32 + struct.pack(">I", 0x0000017F) + tpml + d).hexdigest()

got_pols = {e["pol"]: e for e in entries}
for want in (
    pol_for(pcr7, pcr9_live, pcr12_live),
    pol_for(pcr7, pcr9_new, pcr12_live),
    pol_for(pcr7, pcr9_new, pcr12_new),
):
    assert want in got_pols, f"missing expected policy {want}"
    with tempfile.NamedTemporaryFile() as sigf:
        sigf.write(base64.b64decode(got_pols[want]["sig"]))
        sigf.flush()
        subprocess.run(
            ["openssl", "dgst", "-sha256", "-verify", pub_path, "-signature", sigf.name],
            input=bytes.fromhex(want),
            check=True,
            stdout=subprocess.DEVNULL,
            stderr=subprocess.DEVNULL,
        )
PY
then
  pass "Type 1 Secure Boot uses signed PCR 7+9+12 policy covering live and newly published entries"
else
  fail "Type 1 Secure Boot signed PCR policy verification failed" "$(last_creds_args)"
fi

# 6. Publishing a newer Type 1 initramfs refreshes bt-hid.sig.json without re-sealing bt-hid.cred.
sig_before=$(sha256sum "$FAKE_BOOT/bt-hid.sig.json" | awk '{print $1}')
write_type1_entry "img-next" "upgraded-initramfs-payload-v2" "root=/dev/mapper/root rw quiet"
run_sync
sig_after=$(sha256sum "$FAKE_BOOT/bt-hid.sig.json" | awk '{print $1}')
if (( $(line_count "$test_tmp/creds.log") == 4 )) && [[ $sig_before != "$sig_after" ]]; then
  pass "new Type 1 boot image refreshes signed PCR policy without re-sealing bt-hid.cred"
else
  fail "new Type 1 image should refresh bt-hid.sig.json only"
fi

# 7. Type 1 Secure Boot with unmeasured (all-zero) PCR 9 or PCR 12 refuses export and removes existing files.
printf '%s\n' "$ZERO_PCR" >"$FAKE_PCRS/9"
run_sync
if [[ ! -e $FAKE_BOOT/bt-hid.cred && ! -e $FAKE_BOOT/bt-hid.sig.json && ! -e $FAKE_STAMP/last-sync.sha256 ]]; then
  pass "Type 1 Secure Boot skips export and cleans up when PCR 9 is unmeasured"
else
  fail "unmeasured PCR 9 should skip export and remove bt-hid.cred and bt-hid.sig.json"
fi

set_type1_secure_boot
run_sync
printf '%s\n' "$ZERO_PCR" >"$FAKE_PCRS/12"
run_sync
if [[ ! -e $FAKE_BOOT/bt-hid.cred && ! -e $FAKE_BOOT/bt-hid.sig.json ]]; then
  pass "Type 1 Secure Boot skips export and cleans up when PCR 12 is unmeasured"
else
  fail "unmeasured PCR 12 should skip export and remove bt-hid.cred and bt-hid.sig.json"
fi

# 8. Disabling Secure Boot refuses export and cleans up any existing bt-hid.cred.
set_uki_secure_boot
run_sync
write_efivar_bool SecureBoot 0
run_sync
if [[ ! -e $FAKE_BOOT/bt-hid.cred && ! -e $FAKE_STAMP/last-sync.sha256 ]]; then
  pass "skips export and removes bt-hid.cred when Secure Boot is off"
else
  fail "Secure Boot off should skip export and remove existing bt-hid.cred"
fi

# 9. SetupMode=1 refuses export even with Secure Boot on.
set_uki_secure_boot
write_efivar_bool SetupMode 1
run_sync
if [[ ! -e $FAKE_BOOT/bt-hid.cred ]]; then
  pass "skips export when UEFI SetupMode is enabled"
else
  fail "SetupMode=1 should skip export"
fi

# 10. Removing all HID devices deletes bt-hid.cred and stamp.
set_uki_secure_boot
run_sync
rm -rf "${FAKE_STATE:?}/$ADAPTER/$KBD" "${FAKE_STATE:?}/$ADAPTER/$MOUSE"
run_sync
if [[ ! -e $FAKE_BOOT/bt-hid.cred && ! -e $FAKE_STAMP/last-sync.sha256 ]]; then
  pass "removes bt-hid.cred when no paired HID devices remain"
else
  fail "bt-hid.cred should be removed when no HID devices remain"
fi

# 11. Install hook adds 0 files without TPM2 or Bluetooth hardware, and bundles runtime + BLE crypto modules when both exist.
FAKE_ROOT="$test_tmp/hookroot"
HOOK_BIN="$test_tmp/hookbin"
INSTALL_HOOK_COPY="$test_tmp/install-hook.sh"
RUNTIME_HOOK="$ROOT/etc/initcpio/hooks/omarchy-bluetooth-early"
mkdir -p "$HOOK_BIN"
cat >"$HOOK_BIN/findmnt" <<'STUB'
#!/bin/bash
printf '448c8d8f-0aa5-49c1-b599-739df3a39c51\n'
STUB
cat >"$HOOK_BIN/journalctl" <<'STUB'
#!/bin/bash
exit 0
STUB
chmod +x "$HOOK_BIN/findmnt" "$HOOK_BIN/journalctl"
sed "s|^  local root=\"\"|  local root=\"$FAKE_ROOT\"|" "$INSTALL_HOOK" >"$INSTALL_HOOK_COPY"
grep -qF "local root=\"$FAKE_ROOT\"" "$INSTALL_HOOK_COPY" || fail "install hook test copy did not bind FAKE_ROOT"

build_probe_items() (
  export PATH="$HOOK_BIN:$PATH"
  added=()
  warning() { :; }
  add_file() { added+=("file:$*"); }
  add_binary() { added+=("bin:$*"); }
  add_module() { added+=("mod:$*"); }
  add_firmware() { added+=("fw:$*"); }
  add_runscript() { added+=("runscript"); }
  map() { local f=$1; shift; for a; do "$f" "$a"; done; }
  # shellcheck disable=SC1090
  source "$INSTALL_HOOK_COPY"
  build
  printf '%s\n' "${added[@]}"
)

while read -r f; do
  mkdir -p "$FAKE_ROOT${f%/*}"
  : >"$FAKE_ROOT$f"
done < <(bash -c "source '$INSTALL_HOOK'; omarchy_bluetooth_early_files")

count_no_tpm=$(build_probe_items | grep -c . || true)
mkdir -p "$FAKE_ROOT/dev"
: >"$FAKE_ROOT/dev/tpmrm0"
count_no_bt=$(build_probe_items | grep -c . || true)
mkdir -p "$FAKE_ROOT/sys/class/bluetooth/hci0"
ready_items=$(build_probe_items)
count_ready=$(grep -c . <<<"$ready_items" || true)
if (( count_no_tpm == 0 && count_no_bt == 0 && count_ready > 0 )) &&
  grep -qE '^mod:cmac\??$' <<<"$ready_items" &&
  grep -qE '^mod:algif_hash\??$' <<<"$ready_items" &&
  grep -qE '^mod:algif_skcipher\??$' <<<"$ready_items"; then
  pass "install hook adds 0 items without TPM2/Bluetooth and bundles runtime + BLE AF_ALG/CMAC modules when both are present"
else
  fail "install hook gating or BLE crypto module mismatch" "no_tpm=$count_no_tpm no_bt=$count_no_bt ready=$count_ready"
fi

# 12. Runtime hook unseals HID bonds and loads Bluetooth HID + BLE AF_ALG/CMAC modules before starting bluetoothd.
RT_ROOT="$test_tmp/rtroot"
RT_BIN="$test_tmp/rtbin"
RT_HOOK="$test_tmp/runtime-hook.sh"
RT_EVENTS="$test_tmp/rt-events.log"
RT_PARTUUID="448c8d8f-0aa5-49c1-b599-739df3a39c51"
RT_STATE="$RT_ROOT/var/lib/omarchy-bluetooth-early"
RT_ESP_DEV="$RT_ROOT/dev/disk/by-partuuid/$RT_PARTUUID"
RT_ESP_SRC="$test_tmp/rt-esp-src"
mkdir -p \
  "$RT_BIN" \
  "$RT_ROOT/usr/lib/omarchy-bluetooth-early" \
  "$RT_ROOT/usr/lib/bluetooth" \
  "$RT_ROOT/dev/disk/by-partuuid" \
  "$RT_ROOT/etc" \
  "$RT_ROOT/run/omarchy-bluetooth-early" \
  "$RT_STATE" \
  "$RT_ESP_SRC/omarchy" \
  "$test_tmp/rt-bond-src/$ADAPTER/$KBD"

printf '%s\n' "$RT_PARTUUID" >"$RT_ROOT/usr/lib/omarchy-bluetooth-early/esp-partuuid"
: >"$RT_ESP_DEV"
ln -s /dev/null "$RT_ROOT/dev/tpmrm0"
printf '[General]\nName=Early-KBD\n' >"$test_tmp/rt-bond-src/$ADAPTER/$KBD/info"
tar -cf "$RT_ESP_SRC/omarchy/bt-hid.cred" -C "$test_tmp/rt-bond-src" "$ADAPTER"
printf '{"sha256":[]}\n' >"$RT_ESP_SRC/omarchy/bt-hid.sig.json"
: >"$RT_EVENTS"

cat >"$RT_BIN/modprobe" <<'STUB'
#!/bin/bash
printf 'modprobe %s\n' "$*" >>"$RT_EVENTS"
STUB
cat >"$RT_BIN/mount" <<'STUB'
#!/bin/bash
printf 'mount %s\n' "$*" >>"$RT_EVENTS"
mnt="${@: -1}"
mkdir -p "$mnt/omarchy"
cp "$RT_ESP_SRC/omarchy/bt-hid.cred" "$mnt/omarchy/bt-hid.cred"
cp "$RT_ESP_SRC/omarchy/bt-hid.sig.json" "$mnt/omarchy/bt-hid.sig.json"
STUB
cat >"$RT_BIN/umount" <<'STUB'
#!/bin/bash
mnt="${@: -1}"
rm -rf "$mnt/omarchy"
STUB
cat >"$RT_BIN/systemd-creds" <<'STUB'
#!/bin/bash
printf 'systemd-creds %s\n' "$*" >>"$RT_EVENTS"
cp "${@: -2:1}" "${@: -1}"
STUB
cat >"$RT_BIN/dbus-daemon" <<'STUB'
#!/bin/bash
printf 'dbus-daemon %s\n' "$*" >>"$RT_EVENTS"
exec python3 - "$RT_STATE/bus" <<'PY'
import signal, socket, sys, time
s = socket.socket(socket.AF_UNIX, socket.SOCK_STREAM)
s.bind(sys.argv[1])
s.listen(1)
signal.signal(signal.SIGTERM, lambda *_: sys.exit(0))
time.sleep(10)
PY
STUB
cat >"$RT_ROOT/usr/lib/bluetooth/bluetoothd" <<'STUB'
#!/bin/bash
printf 'bluetoothd %s %s\n' "${DBUS_SYSTEM_BUS_ADDRESS:-}" "$*" >>"$RT_EVENTS"
STUB
chmod +x "$RT_BIN"/{modprobe,mount,umount,systemd-creds,dbus-daemon} "$RT_ROOT/usr/lib/bluetooth/bluetoothd"

sed -e "s|/usr/lib/omarchy-bluetooth-early|$RT_ROOT/usr/lib/omarchy-bluetooth-early|g" \
  -e "s|/var/lib/omarchy-bluetooth-early|$RT_STATE|g" \
  -e "s|/run/omarchy-bluetooth-early|$RT_ROOT/run/omarchy-bluetooth-early|g" \
  -e "s|/dev/disk/by-partuuid/|$RT_ROOT/dev/disk/by-partuuid/|g" \
  -e "s|/dev/tpmrm0|$RT_ROOT/dev/tpmrm0|g" \
  -e "s|/var/lib/bluetooth|$RT_ROOT/var/lib/bluetooth|g" \
  -e "s|/etc/machine-id|$RT_ROOT/etc/machine-id|g" \
  -e "s|/usr/lib/bluetooth/bluetoothd|$RT_ROOT/usr/lib/bluetooth/bluetoothd|g" \
  -e 's|\[ ! -b "\$esp_dev" \]|[ ! -e "$esp_dev" ]|g' \
  "$RUNTIME_HOOK" >"$RT_HOOK"

rt_rc=0
(
  export PATH="$RT_BIN:$PATH" RT_EVENTS RT_ESP_SRC RT_STATE
  sh -c '
    . "$1"
    omarchy_bluetooth_early_start >/dev/null
    rc=$?
    if [ -r "$2/bluetoothd.pid" ]; then
      wait "$(cat "$2/bluetoothd.pid")" 2>/dev/null || true
    fi
    if [ -r "$2/dbus.pid" ]; then
      kill "$(cat "$2/dbus.pid")" 2>/dev/null || true
      wait "$(cat "$2/dbus.pid")" 2>/dev/null || true
    fi
    exit "$rc"
  ' sh "$RT_HOOK" "$RT_STATE"
) || rt_rc=$?

bt_line=$(grep -n '^bluetoothd ' "$RT_EVENTS" | head -n1 | cut -d: -f1 || true)
pre_bt_modprobes=""
if [[ -n $bt_line ]] && (( bt_line > 1 )); then
  pre_bt_modprobes=$(sed -n "1,$((bt_line - 1))p" "$RT_EVENTS" | grep '^modprobe ' || true)
fi

missing_mods=()
for mod in bluetooth uhid hidp cmac algif_hash algif_skcipher ecb; do
  if ! grep -Eq "(^|[[:space:]])${mod}([[:space:]]|$)" <<<"$pre_bt_modprobes"; then
    missing_mods+=("$mod")
  fi
done

if (( rt_rc == 0 )) && [[ -n $bt_line ]] &&
  (( ${#missing_mods[@]} == 0 )) &&
  grep -qF "mount -t vfat -o ro $RT_ESP_DEV $RT_STATE/esp" "$RT_EVENTS" &&
  grep -qF "bluetoothd unix:path=$RT_STATE/bus " "$RT_EVENTS" &&
  grep -qF -- "--tpm2-signature=$RT_STATE/bond.sig.json" "$RT_EVENTS" &&
  [[ -s $RT_ROOT/var/lib/bluetooth/$ADAPTER/$KBD/info ]] &&
  [[ ! -e $RT_STATE/bond.cred && ! -e $RT_STATE/bond.tar && ! -e $RT_STATE/bond.sig.json ]]; then
  pass "runtime hook unseals HID bonds and loads Bluetooth HID + BLE AF_ALG/CMAC modules before starting bluetoothd"
else
  fail "runtime hook startup or module loading mismatch" "rc=$rt_rc missing_mods=(${missing_mods[*]:-}) events=$(tr '\n' ';' <"$RT_EVENTS")"
fi
