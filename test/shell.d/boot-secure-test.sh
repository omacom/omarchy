#!/bin/bash
source "$(dirname -- "${BASH_SOURCE[0]}")/base-test.sh"

# Tests omarchy-boot-sync Secure Boot Type 1 publishing and omarchy-boot-secure
# guardrails, key backup/enrollment, owner-key preservation, and clean disable.

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

mkdir -p "$test_tmp/bin"

# Stub ukify, pacman, sbverify, sbctl, omarchy-boot-backend, omarchy-hw-match, omarchy-pkg-present, dkms
cat >"$test_tmp/bin/ukify" <<'EOF'
#!/bin/bash
out=""
for a in "$@"; do [[ $a == --output=* ]] && out=${a#--output=}; done
printf 'uki\n' >"$out"
echo "$*" >>"$UKIFY_LOG"
EOF
cat >"$test_tmp/bin/pacman" <<'EOF'
#!/bin/bash
for a in "$@"; do
  [[ $a == */modules.builtin ]] && [[ -e "${a%/modules.builtin}/.owned" ]] && exit 0
done
exit 1
EOF
cat >"$test_tmp/bin/sbverify" <<'EOF'
#!/bin/bash
# Stub: file containing "SIGNED-BY-OMARCHY-CA" verifies against matching CA;
# "RESIGNED-BY-SBCTL" appends signature 2 under --list just like real sbctl sign.
target="${@: -1}"
if [[ $1 == "--list" ]]; then
  [[ -f $target ]] || exit 1
  if grep -q "SIGNED-BY-OMARCHY-CA" "$target"; then
    echo "signature 1"
  fi
  if grep -q "RESIGNED-BY-SBCTL" "$target"; then
    echo "signature 2"
  fi
  exit 0
fi
[[ -f $target ]] && grep -q "SIGNED-BY-OMARCHY-CA" "$target"
EOF
cat >"$test_tmp/bin/sbctl" <<'EOF'
#!/bin/bash
echo "$*" >>"${SBCTL_LOG:-/dev/null}"
if [[ ${SBCTL_FAIL_IMMUTABLE:-0} == "1" && $1 == "enroll-keys" ]]; then
  echo "failed to write efivar: File is immutable" >&2
  exit 1
fi
if [[ $1 == "create-keys" ]]; then
  mkdir -p "${SBCTL_KEYS_DIR:?}/PK" "${SBCTL_KEYS_DIR}/KEK" "${SBCTL_KEYS_DIR}/db"
  printf 'pk' >"${SBCTL_KEYS_DIR}/PK/PK.key"
  printf 'kek' >"${SBCTL_KEYS_DIR}/KEK/KEK.key"
  printf 'db' >"${SBCTL_KEYS_DIR}/db/db.key"
fi
if [[ $1 == "enroll-keys" && -r ${SBCTL_KEYS_DIR:?}/custom/db/omarchy-secure-boot-ca.der && -d ${OMARCHY_BOOT_EFIVARS:-} ]]; then
  cat "${SBCTL_KEYS_DIR}/custom/db/omarchy-secure-boot-ca.der" >>"${OMARCHY_BOOT_EFIVARS}/db-d719b2cb-3d3a-4596-a3bc-dad00e67656f"
fi
if [[ $1 == "remove-file" && -r ${SBCTL_FILES_JSON:-} ]]; then
  tmp_json=$(mktemp)
  jq --arg p "$2" 'del(.[$p])' "$SBCTL_FILES_JSON" >"$tmp_json" && mv -f "$tmp_json" "$SBCTL_FILES_JSON"
fi
exit 0
EOF
cat >"$test_tmp/bin/omarchy-boot-backend" <<'EOF'
#!/bin/bash
echo "${TEST_BOOT_BACKEND:-systemd-boot}"
EOF
cat >"$test_tmp/bin/omarchy-hw-match" <<'EOF'
#!/bin/bash
[[ ${TEST_DMI_PRODUCT:-Generic} == *"$1"* ]]
EOF
cat >"$test_tmp/bin/omarchy-pkg-present" <<'EOF'
#!/bin/bash
[[ " ${TEST_PKGS:-} " == *" $1 "* ]]
EOF
cat >"$test_tmp/bin/dkms" <<'EOF'
#!/bin/bash
printf '%s' "${TEST_DKMS_STATUS:-}"
EOF
chmod +x "$test_tmp"/bin/*

# 1. Committed public Root CA fingerprint and no private key
ca_der=$ROOT/default/boot/omarchy-secure-boot-ca.der
ca_pem=$ROOT/default/boot/omarchy-secure-boot-ca.pem
[[ -s $ca_der && -s $ca_pem ]] || fail "Root CA DER and PEM exist"
[[ $(sha256sum "$ca_der" | awk '{print $1}') == "b9b3aef73dd1b80336f2ecd768a96d7697decbc1e22e23c6f9311c069c997307" ]] ||
  fail "Root CA DER matches pinned fingerprint"
! grep -q "PRIVATE KEY" "$ca_pem" || fail "Root CA PEM contains no private key"
pass "committed public Root CA matches pinned fingerprint and carries no private key"

ns=01234567
add_image() {
  local name=$1 pkgbase=$2 kver=$3 signed=${4:-1} cmdline=${5:-"root=UUID=1 rootflags=subvol=@ rw"}
  mkdir -p "$test_tmp/store/images/$name"
  if [[ $signed == "1" ]]; then
    printf 'SIGNED-BY-OMARCHY-CA %s\n' "$kver" >"$test_tmp/store/images/$name/vmlinuz"
  else
    printf 'UNSIGNED %s\n' "$kver" >"$test_tmp/store/images/$name/vmlinuz"
  fi
  printf 'initramfs %s\n' "$kver" >"$test_tmp/store/images/$name/initramfs.img"
  printf 'PKGBASE=%s\nKVER=%s\nCMDLINE=%s\n' "$pkgbase" "$kver" "$cmdline" >"$test_tmp/store/images/$name/manifest"
}
install_kernel() {
  local root=$1 pkgbase=$2 kver=$3 signed=${4:-1}
  mkdir -p "$root/usr/lib/modules/$kver"
  echo "$pkgbase" >"$root/usr/lib/modules/$kver/pkgbase"
  touch "$root/usr/lib/modules/$kver/.owned"
  if [[ $signed == "1" ]]; then
    printf 'SIGNED-BY-OMARCHY-CA %s\n' "$kver" >"$root/usr/lib/modules/$kver/vmlinuz"
  else
    printf 'UNSIGNED %s\n' "$kver" >"$root/usr/lib/modules/$kver/vmlinuz"
  fi
}

setup_machine() {
  rm -rf "$test_tmp/store" "$test_tmp/top" "$test_tmp/esp" "$test_tmp/ukify.log" "$test_tmp/sync.log" "$test_tmp/sbctl.log" "$test_tmp/sbctl-keys" "$test_tmp/efivars" "$test_tmp/sys" "${test_tmp:?}/dev" "$test_tmp/loader.efi"
  mkdir -p "$test_tmp/store/current" "$test_tmp/esp/loader" "$test_tmp/esp/EFI/systemd" "$test_tmp/esp/EFI/BOOT" \
    "$test_tmp/sbctl-keys/custom/db" "$test_tmp/efivars" \
    "$test_tmp/sys/class/dmi/id" "$test_tmp/sys/class/tpm/tpm0" "$test_tmp/sys/kernel/iommu_groups/0" "$test_tmp/sys/firmware/efi" "$test_tmp/dev"
  echo "${ns}89abcdef0123456789abcdef" >"$test_tmp/machine-id"
  printf 'backend=systemd-boot\nphase=active\n' >"$test_tmp/store/state"
  printf 'timeout 0\neditor yes\n' >"$test_tmp/esp/loader/loader.conf"
  printf 'SIGNED-BY-OMARCHY-CA systemd-boot\n' >"$test_tmp/loader.efi"
  printf 'GenericVendor\n' >"$test_tmp/sys/class/dmi/id/sys_vendor"
  printf '2\n' >"$test_tmp/sys/class/tpm/tpm0/tpm_version_major"
  touch "$test_tmp/dev/tpmrm0"
  # SetupMode = 1, SecureBoot = 0
  printf '\x06\x00\x00\x00\x01' >"$test_tmp/efivars/SetupMode-8be4df61-93ca-11d2-aa0d-00e098032b8c"
  printf '\x06\x00\x00\x00\x00' >"$test_tmp/efivars/SecureBoot-8be4df61-93ca-11d2-aa0d-00e098032b8c"
  printf '\x07\x00\x00\x00OLDDB' >"$test_tmp/efivars/db-d719b2cb-3d3a-4596-a3bc-dad00e67656f"
  add_image live linux-omarchy 7.3.6-7 1
  ln -s ../images/live "$test_tmp/store/current/linux-omarchy"
  install_kernel "$test_tmp/top/@" linux-omarchy 7.3.6-7 1
}

run_sync() {
  local subcmd=${1:-sync}
  shift || true
  env PATH="$test_tmp/bin:$ROOT/bin:$PATH" UKIFY_LOG="$test_tmp/ukify.log" OMARCHY_BOOT_TEST=1 \
    OMARCHY_PATH="$ROOT" \
    OMARCHY_BOOT_STORE="$test_tmp/store" OMARCHY_BOOT_ESP="$test_tmp/esp" OMARCHY_BOOT_TOP="$test_tmp/top" \
    OMARCHY_BOOT_LOCK="$test_tmp/lock" OMARCHY_BOOT_MACHINE_ID="$test_tmp/machine-id" \
    OMARCHY_BOOT_UKI_CONFIG="$test_tmp/uki.conf" \
    OMARCHY_BOOT_SIGNED_LOADER="$test_tmp/loader.efi" \
    OMARCHY_BOOT_CA_PEM="$ca_pem" \
    OMARCHY_BOOT_EFIVARS="$test_tmp/efivars" \
    OMARCHY_BOOT_CMDLINE_ROOT="$test_tmp/top/@" \
    bash "$ROOT/bin/omarchy-boot-sync" "$subcmd" "$@"
}

run_secure() {
  env PATH="$test_tmp/bin:$ROOT/bin:$PATH" UKIFY_LOG="$test_tmp/ukify.log" OMARCHY_BOOT_TEST=1 \
    OMARCHY_PATH="$ROOT" \
    OMARCHY_BOOT_STORE="$test_tmp/store" OMARCHY_BOOT_ESP="$test_tmp/esp" OMARCHY_BOOT_TOP="$test_tmp/top" \
    OMARCHY_BOOT_LOCK="$test_tmp/lock" OMARCHY_BOOT_MACHINE_ID="$test_tmp/machine-id" \
    OMARCHY_BOOT_UKI_CONFIG="$test_tmp/uki.conf" \
    OMARCHY_BOOT_SIGNED_LOADER="$test_tmp/loader.efi" \
    OMARCHY_BOOT_CA_PEM="$ca_pem" OMARCHY_BOOT_CA_DER="$ca_der" \
    OMARCHY_BOOT_EFIVARS="$test_tmp/efivars" \
    OMARCHY_BOOT_MODULES="$test_tmp/top/@/usr/lib/modules" \
    OMARCHY_BOOT_SYS="$test_tmp/sys" OMARCHY_BOOT_DEV="$test_tmp/dev" \
    OMARCHY_BOOT_ARCH="${TEST_ARCH:-x86_64}" \
    SBCTL_KEYS_DIR="$test_tmp/sbctl-keys" SBCTL_LOG="$test_tmp/sbctl.log" \
    bash "$ROOT/bin/omarchy-boot-secure" "$@"
}

# 2. Opt-out invariance: secure_boot unset -> identical UKI behavior, zero Type 1 entries
setup_machine
run_sync sync >>"$test_tmp/sync.log" 2>&1 || fail "opt-out sync runs" "$(cat "$test_tmp/sync.log")"
[[ -s $test_tmp/esp/EFI/Linux/omarchy-$ns-live.efi ]] || fail "opt-out writes UKI"
[[ ! -d $test_tmp/esp/omarchy-$ns ]] || fail "opt-out creates no Type 1 dir"
[[ ! -e $test_tmp/esp/loader/entries/omarchy-$ns-live.conf ]] || fail "opt-out creates no Type 1 conf"
pass "opt-out omarchy-boot-sync keeps existing UKI output untouched"

# 3. Opt-in Type 1 publishing + signed loader + 4 Epic switches + previous signed kernel + disable
printf 'secure_boot=enabled\n' >>"$test_tmp/store/state"
run_sync sync >>"$test_tmp/sync.log" 2>&1 || fail "opt-in sync runs" "$(cat "$test_tmp/sync.log")"
[[ -s $test_tmp/esp/omarchy-$ns/live/vmlinuz && -s $test_tmp/esp/omarchy-$ns/live/initramfs.img ]] ||
  fail "opt-in publishes Type 1 vmlinuz and initramfs"
[[ -s $test_tmp/esp/loader/entries/omarchy-$ns-live.conf ]] || fail "opt-in publishes Type 1 entry conf"
conf=$(<"$test_tmp/esp/loader/entries/omarchy-$ns-live.conf")
[[ $conf == *"linux   /omarchy-$ns/live/vmlinuz"* && $conf == *"initrd  /omarchy-$ns/live/initramfs.img"* ]] ||
  fail "Type 1 conf points at signed kernel and initramfs" "$conf"
for sw in "lockdown=integrity" "iommu.passthrough=0" "intel_iommu=on" "sysctl.kernel.kexec_load_disabled=1"; do
  [[ $conf == *"$sw"* ]] || fail "Type 1 conf carries $sw" "$conf"
done
[[ ! -e $test_tmp/esp/EFI/Linux/omarchy-$ns-live.efi ]] || fail "opt-in removes unsigned UKIs"
grep -q "^default omarchy-$ns-live.conf$" "$test_tmp/esp/loader/loader.conf" ||
  fail "loader.conf defaults to Type 1 entry" "$(cat "$test_tmp/esp/loader/loader.conf")"
grep -q "^editor no$" "$test_tmp/esp/loader/loader.conf" ||
  fail "loader.conf sets editor no" "$(cat "$test_tmp/esp/loader/loader.conf")"
cmp -s "$test_tmp/loader.efi" "$test_tmp/esp/EFI/systemd/systemd-bootx64.efi" || fail "signed loader installed to EFI/systemd"
cmp -s "$test_tmp/loader.efi" "$test_tmp/esp/EFI/BOOT/BOOTX64.EFI" || fail "signed loader installed to fallback EFI/BOOT"
run_sync verify >>"$test_tmp/sync.log" 2>&1 || fail "verify passes on valid Type 1 boot files"
pass "opt-in omarchy-boot-sync publishes Type 1 signed kernel, 4 Epic switches, and signed loader"

# 4. Kernel upgrade keeps previous signed kernel bootable
mkdir -p "$test_tmp/top/@/etc/kernel"
echo "root=UUID=1 rootflags=subvol=@ rw" >"$test_tmp/top/@/etc/kernel/cmdline"
install_kernel "$test_tmp/top/@" linux-omarchy 7.3.6-8 1
rm "$test_tmp/top/@/usr/lib/modules/7.3.6-7/.owned"
printf 'initramfs 7.3.6-8\n' >"$test_tmp/new-initramfs.img"
run_sync import linux-omarchy 7.3.6-8 "$test_tmp/top/@/usr/lib/modules/7.3.6-8/vmlinuz" "$test_tmp/new-initramfs.img" >>"$test_tmp/sync.log" 2>&1 ||
  fail "import new signed kernel succeeds"
run_sync sync >>"$test_tmp/sync.log" 2>&1 || fail "sync after kernel upgrade succeeds"
new_img=$(basename "$(readlink "$test_tmp/store/current/linux-omarchy")")
[[ -s $test_tmp/esp/loader/entries/omarchy-$ns-$new_img.conf ]] || fail "new live entry published"
[[ -s $test_tmp/esp/loader/entries/omarchy-$ns-live-previous.conf ]] || fail "previous signed kernel stays bootable"
[[ -d $test_tmp/store/images/live ]] || fail "gc_images keeps previous signed image"
pass "kernel upgrade keeps previous signed kernel bootable"

# 5. Unsigned kernel refused under secure_boot=enabled
add_image bad_unsigned linux-omarchy 7.3.6-9 0
ln -sfn ../images/bad_unsigned "$test_tmp/store/current/linux-omarchy"
install_kernel "$test_tmp/top/@" linux-omarchy 7.3.6-9 0
rm "$test_tmp/top/@/usr/lib/modules/7.3.6-8/.owned"
! run_sync sync >>"$test_tmp/sync.log" 2>&1 || fail "sync refuses unsigned kernel when secure_boot=enabled"
pass "omarchy-boot-sync refuses unsigned kernel when secure_boot=enabled"

# 6. omarchy-boot-secure --check refuses every unsupported condition
setup_machine
run_secure --check >/dev/null || fail "preflight passes on valid machine"

! TEST_ARCH=aarch64 run_secure --check >/dev/null 2>&1 || fail "refuses aarch64"
! TEST_BOOT_BACKEND=limine run_secure --check >/dev/null 2>&1 || fail "refuses Limine"
rm -rf "$test_tmp/sys/firmware/efi"
! run_secure --check >/dev/null 2>&1 || fail "refuses BIOS"
mkdir -p "$test_tmp/sys/firmware/efi"

printf 'Apple Inc.\n' >"$test_tmp/sys/class/dmi/id/sys_vendor"
! run_secure --check >/dev/null 2>&1 || fail "refuses Intel Mac"
printf 'GenericVendor\n' >"$test_tmp/sys/class/dmi/id/sys_vendor"

! TEST_PKGS="linux-t2" run_secure --check >/dev/null 2>&1 || fail "refuses T2 Mac"
! TEST_DMI_PRODUCT="HP ZBook Ultra G3a 16" run_secure --check >/dev/null 2>&1 || fail "refuses HP ZBook Ultra G3a 16"

rm -f "$test_tmp/dev/tpmrm0"
! run_secure --check >/dev/null 2>&1 || fail "refuses missing TPM 2.0"
touch "$test_tmp/dev/tpmrm0"

rm -rf "$test_tmp/sys/kernel/iommu_groups"
! run_secure --check >/dev/null 2>&1 || fail "refuses missing IOMMU"
mkdir -p "$test_tmp/sys/kernel/iommu_groups/0"

! TEST_DKMS_STATUS="broadcom-wl/6.30, 7.3.6-7-omarchy, x86_64: installed" run_secure --check >/dev/null 2>&1 || fail "refuses active DKMS module"

printf 'UNSIGNED\n' >"$test_tmp/store/images/live/vmlinuz"
! run_secure --check >/dev/null 2>&1 || fail "refuses unsigned kernel"
printf 'SIGNED-BY-OMARCHY-CA 7.3.6-7\n' >"$test_tmp/store/images/live/vmlinuz"

printf 'UNSIGNED loader\n' >"$test_tmp/loader.efi"
! run_secure --check >/dev/null 2>&1 || fail "refuses unsigned loader"
pass "omarchy-boot-secure --check refuses every unsupported condition"

# 7. Fresh enable: backs up efivars, creates keys, enrolls CA, sets secure_boot=enabled
setup_machine
run_secure enable --yes >/dev/null || fail "fresh enable succeeds"
[[ -d $test_tmp/store/efivars-backup ]] && [[ -n $(find "$test_tmp/store/efivars-backup" -name 'db-*') ]] ||
  fail "efivars backed up before enrollment"
cmp -s "$ca_der" "$test_tmp/sbctl-keys/custom/db/omarchy-secure-boot-ca.der" || fail "Root CA DER copied to sbctl custom db"
grep -q "^create-keys$" "$test_tmp/sbctl.log" || fail "fresh enable creates sbctl keys"
grep -q "^enroll-keys .*--custom" "$test_tmp/sbctl.log" || fail "fresh enable enrolls custom CA"
grep -q "^secure_boot=enabled$" "$test_tmp/store/state" || fail "state set to secure_boot=enabled"
[[ -s $test_tmp/esp/loader/entries/omarchy-$ns-live.conf ]] || fail "Type 1 entry written on enable"
pass "fresh enable backs up efivars, enrolls CA, and publishes Type 1 entry"

# 8. Existing sbctl owner in User Mode: preserves keys, appends CA without replacing PK/KEK
setup_machine
printf '\x06\x00\x00\x00\x00' >"$test_tmp/efivars/SetupMode-8be4df61-93ca-11d2-aa0d-00e098032b8c"
printf '\x06\x00\x00\x00\x01' >"$test_tmp/efivars/SecureBoot-8be4df61-93ca-11d2-aa0d-00e098032b8c"
mkdir -p "$test_tmp/sbctl-keys/PK" "$test_tmp/sbctl-keys/KEK" "$test_tmp/sbctl-keys/db"
printf 'owner-pk' >"$test_tmp/sbctl-keys/PK/PK.key"
printf 'owner-kek' >"$test_tmp/sbctl-keys/KEK/KEK.key"
run_secure enable --yes >/dev/null || fail "owner-key enable succeeds"
! grep -q "^create-keys$" "$test_tmp/sbctl.log" || fail "owner keys are not recreated"
grep -q "^enroll-keys --custom --append --partial db --ignore-immutable$" "$test_tmp/sbctl.log" ||
  fail "owner-key enable appends CA to db only" "$(cat "$test_tmp/sbctl.log")"
[[ $(<"$test_tmp/sbctl-keys/PK/PK.key") == "owner-pk" ]] || fail "owner PK untouched"
pass "existing sbctl owner keys are preserved and CA is appended to db"

# 9. Immutable efivar failure leaves secure_boot disabled
setup_machine
! SBCTL_FAIL_IMMUTABLE=1 run_secure enable --yes >/dev/null 2>&1 || fail "immutable efivar fails enable"
! grep -q "^secure_boot=enabled$" "$test_tmp/store/state" || fail "failed enrollment does not enable secure_boot"
pass "immutable efivar failure aborts cleanly without enabling secure_boot"

# 10. Clean disable restores UKIs and removes Type 1 entries
setup_machine
run_secure enable --yes >/dev/null || fail "enable before disable"
run_secure disable --yes >/dev/null || fail "disable succeeds"
grep -q "^secure_boot=off$" "$test_tmp/store/state" || fail "state set to secure_boot=off"
[[ ! -e $test_tmp/esp/loader/entries/omarchy-$ns-live.conf && ! -d $test_tmp/esp/omarchy-$ns ]] ||
  fail "disable removes Type 1 files"
[[ -s $test_tmp/esp/EFI/Linux/omarchy-$ns-live.efi ]] || fail "disable restores UKI"
pass "disable removes Type 1 entries and restores UKI cleanly"

# 11. Signed snapshots publish as Type 1 entries under Secure Boot; unsigned snapshots are skipped
setup_machine
run_secure enable --yes >/dev/null || fail "enable for snapshot test"
mkdir -p "$test_tmp/top/@/.snapshots/12/snapshot" "$test_tmp/top/@/.snapshots/13/snapshot"
add_image snap_signed linux-omarchy 7.3.6-6 1
add_image snap_unsigned linux-omarchy 7.3.6-5 0
echo snap_signed >"$test_tmp/top/@/.snapshots/12/omarchy-boot-image"
printf '<snapshot><description>signed</description><date>2026-12-01 10:00:00</date></snapshot>\n' >"$test_tmp/top/@/.snapshots/12/info.xml"
echo snap_unsigned >"$test_tmp/top/@/.snapshots/13/omarchy-boot-image"
printf '<snapshot><description>unsigned</description><date>2026-12-01 09:00:00</date></snapshot>\n' >"$test_tmp/top/@/.snapshots/13/info.xml"
run_sync sync >>"$test_tmp/sync.log" 2>&1 || fail "sync with signed and unsigned snapshots succeeds"
[[ -s $test_tmp/esp/loader/entries/omarchy-$ns-snap_signed-snapshot-12.conf ]] || fail "signed snapshot published as Type 1 entry"
[[ ! -e $test_tmp/esp/loader/entries/omarchy-$ns-snap_unsigned-snapshot-13.conf ]] || fail "unsigned snapshot omitted under Secure Boot"
pass "signed snapshots publish as Type 1 entries and unsigned snapshots are omitted"

# 12. Disable refuses while firmware still enforces Secure Boot (prevents rebooting into unsigned UKI)
setup_machine
run_secure enable --yes >/dev/null || fail "enable before enforced-disable check"
printf '\x06\x00\x00\x00\x00' >"$test_tmp/efivars/SetupMode-8be4df61-93ca-11d2-aa0d-00e098032b8c"
printf '\x06\x00\x00\x00\x01' >"$test_tmp/efivars/SecureBoot-8be4df61-93ca-11d2-aa0d-00e098032b8c"
! run_secure disable --yes >/dev/null 2>&1 || fail "disable refuses while Secure Boot is enforced in firmware"
grep -q "^secure_boot=enabled$" "$test_tmp/store/state" || fail "refused disable keeps secure_boot=enabled"
[[ -s $test_tmp/esp/loader/entries/omarchy-$ns-live.conf ]] || fail "refused disable keeps Type 1 entry intact"
pass "disable refuses while firmware still enforces Secure Boot"

# 13. Unreadable SecureBoot/SetupMode efivars fail disable closed (unless --force)
setup_machine
run_secure enable --yes >/dev/null || fail "enable before unreadable-efivar disable test"
rm -f "$test_tmp/efivars/SecureBoot-8be4df61-93ca-11d2-aa0d-00e098032b8c"
! run_secure disable --yes >/dev/null 2>&1 || fail "disable fails closed when SecureBoot efivar is missing"
run_secure disable --yes --force >/dev/null || fail "disable --force overrides unreadable efivar"
pass "disable fails closed when SecureBoot efivar is unreadable"

# 14. sbctl re-signed ESP loader and kernel are detected, untracked, and restored to clean Omarchy signatures
setup_machine
run_secure enable --yes >/dev/null || fail "initial enable before sbctl tamper"
printf 'RESIGNED-BY-SBCTL\n' >>"$test_tmp/esp/EFI/systemd/systemd-bootx64.efi"
printf 'RESIGNED-BY-SBCTL\n' >>"$test_tmp/esp/omarchy-$ns/live/vmlinuz"
cat >"$test_tmp/files.json" <<EOF
{
  "$test_tmp/esp/EFI/systemd/systemd-bootx64.efi": {
    "file": "$test_tmp/esp/EFI/systemd/systemd-bootx64.efi",
    "output_file": "$test_tmp/esp/EFI/systemd/systemd-bootx64.efi"
  },
  "$test_tmp/esp/omarchy-$ns/live/vmlinuz": {
    "file": "$test_tmp/esp/omarchy-$ns/live/vmlinuz",
    "output_file": "$test_tmp/esp/omarchy-$ns/live/vmlinuz"
  },
  "$test_tmp/esp/EFI/other/unrelated.efi": {
    "file": "$test_tmp/esp/EFI/other/unrelated.efi",
    "output_file": "$test_tmp/esp/EFI/other/unrelated.efi"
  }
}
EOF
! SBCTL_FILES_JSON="$test_tmp/files.json" run_sync verify >/dev/null 2>&1 ||
  fail "verify rejects sbctl-resigned ESP binaries"
SBCTL_FILES_JSON="$test_tmp/files.json" run_secure enable --yes >/dev/null ||
  fail "re-running enable recovers from sbctl re-signing"
cmp -s "$test_tmp/loader.efi" "$test_tmp/esp/EFI/systemd/systemd-bootx64.efi" ||
  fail "ESP systemd-bootx64.efi restored to clean Omarchy signature"
cmp -s "$test_tmp/store/images/live/vmlinuz" "$test_tmp/esp/omarchy-$ns/live/vmlinuz" ||
  fail "ESP vmlinuz restored to clean Omarchy signature"
grep -q "^remove-file $test_tmp/esp/EFI/systemd/systemd-bootx64.efi$" "$test_tmp/sbctl.log" ||
  fail "ESP loader untracked from sbctl"
grep -q "^remove-file $test_tmp/esp/omarchy-$ns/live/vmlinuz$" "$test_tmp/sbctl.log" ||
  fail "ESP kernel untracked from sbctl"
! grep -q "unrelated.efi" "$test_tmp/sbctl.log" ||
  fail "unrelated sbctl entries are not touched"
pass "sbctl re-signed ESP binaries are detected, untracked, and restored cleanly"

# 15. Stored kernel re-signed by sbctl (signature 2) is refused with clear remediation
setup_machine
printf 'RESIGNED-BY-SBCTL\n' >>"$test_tmp/store/images/live/vmlinuz"
out=$(run_secure --check 2>&1 || true)
[[ $out == *"extra signature"* && $out == *"linux-omarchy"* ]] ||
  fail "check warns clearly when stored kernel was re-signed by sbctl" "$out"
! run_secure --check >/dev/null 2>&1 || fail "check refuses sbctl-resigned stored kernel"
pass "stored kernel with extra sbctl signature is refused with clear remediation"

# 16. sbctl entry keyed by unsigned systemd-bootx64.efi with output_file=.signed is removed by key
setup_machine
unsigned_loader=${test_tmp}/loader.efi
signed_loader=${test_tmp}/loader.efi.signed
cp "$test_tmp/loader.efi" "$signed_loader"
cat >"$test_tmp/files.json" <<EOF
{
  "$unsigned_loader": {
    "file": "$unsigned_loader",
    "output_file": "$signed_loader"
  }
}
EOF
OMARCHY_BOOT_SIGNED_LOADER="$signed_loader" SBCTL_FILES_JSON="$test_tmp/files.json" run_secure enable --yes >/dev/null ||
  fail "enable untracks unsigned->signed loader key"
grep -q "^remove-file $unsigned_loader$" "$test_tmp/sbctl.log" ||
  fail "sbctl remove-file called with actual map key (unsigned loader)" "$(cat "$test_tmp/sbctl.log")"
[[ $(jq 'length' "$test_tmp/files.json") == "0" ]] ||
  fail "unsigned->signed loader entry removed from files.json" "$(cat "$test_tmp/files.json")"
pass "sbctl unsigned-key -> .signed loader entry is removed by its actual key"

# 17. ASUS and Gigabyte boards omit --firmware-builtin to avoid duplicate builtin-db violation
setup_machine
echo "ASUSTeK COMPUTER INC." >"$test_tmp/sys/class/dmi/id/board_vendor"
run_secure enable --yes >/dev/null || fail "ASUS enable succeeds"
grep -q "^enroll-keys --microsoft --custom$" "$test_tmp/sbctl.log" ||
  fail "ASUS omits --firmware-builtin" "$(cat "$test_tmp/sbctl.log")"
setup_machine
echo "Gigabyte Technology Co., Ltd." >"$test_tmp/sys/class/dmi/id/board_vendor"
run_secure enable --yes >/dev/null || fail "Gigabyte enable succeeds"
grep -q "^enroll-keys --microsoft --custom$" "$test_tmp/sbctl.log" ||
  fail "Gigabyte omits --firmware-builtin" "$(cat "$test_tmp/sbctl.log")"
pass "ASUS and Gigabyte motherboards omit --firmware-builtin during enrollment"

# 18. Steam Deck is refused in preflight
setup_machine
echo "Valve" >"$test_tmp/sys/class/dmi/id/sys_vendor"
echo "Jupiter" >"$test_tmp/sys/class/dmi/id/product_name"
! run_secure --check >/dev/null 2>&1 || fail "Steam Deck refused in preflight"
pass "Steam Deck is refused in preflight"

# 19. enable installs mkinitcpio /etc/initcpio/post/sbctl guard skipping Omarchy-signed kernels and delegating others; disable removes it
setup_machine
mkdir -p "$test_tmp/etc-post" "$test_tmp/usr-post"
cat >"$test_tmp/usr-post/sbctl" <<'EOF'
#!/bin/bash
echo "DELEGATED $1" >>"$SBCTL_POST_LOG"
EOF
chmod +x "$test_tmp/usr-post/sbctl"
OMARCHY_BOOT_INITCPIO_POST_DIR="$test_tmp/etc-post" OMARCHY_BOOT_USR_SBCTL_POST="$test_tmp/usr-post/sbctl"   run_secure enable --yes >/dev/null || fail "enable installs mkinitcpio sbctl guard"
[[ -x $test_tmp/etc-post/sbctl ]] || fail "mkinitcpio sbctl post guard exists"
# Running guard on Omarchy-signed kernel must NOT delegate to /usr/lib/initcpio/post/sbctl
PATH="$test_tmp/bin:$PATH" SBCTL_POST_LOG="$test_tmp/post.log" "$test_tmp/etc-post/sbctl" "$test_tmp/store/images/live/vmlinuz" "" "" ||
  fail "guard exits 0 on signed kernel"
[[ ! -s $test_tmp/post.log ]] || fail "guard skipped sbctl signing for Omarchy-signed kernel" "$(cat "$test_tmp/post.log")"
# Running guard on unsigned/other kernel MUST delegate so existing sbctl owners keep signing their other kernels
printf 'OTHER-KERNEL\n' >"$test_tmp/other-vmlinuz"
PATH="$test_tmp/bin:$PATH" SBCTL_POST_LOG="$test_tmp/post.log" "$test_tmp/etc-post/sbctl" "$test_tmp/other-vmlinuz" "" "" ||
  fail "guard delegates for non-Omarchy kernel"
grep -q "^DELEGATED $test_tmp/other-vmlinuz$" "$test_tmp/post.log" || fail "guard delegated non-Omarchy kernel"
OMARCHY_BOOT_INITCPIO_POST_DIR="$test_tmp/etc-post" OMARCHY_BOOT_USR_SBCTL_POST="$test_tmp/usr-post/sbctl"   run_secure disable --yes >/dev/null || fail "disable cleans up mkinitcpio sbctl guard"
[[ ! -e $test_tmp/etc-post/sbctl ]] || fail "disable removed managed mkinitcpio sbctl guard"
pass "mkinitcpio sbctl post hook skips Omarchy-signed kernels, delegates others, and cleans up on disable"
