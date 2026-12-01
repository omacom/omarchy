#!/bin/bash
source "$(dirname -- "${BASH_SOURCE[0]}")/base-test.sh"

# Tests omarchy-boot-sync Secure Boot Type 1 publishing, runtime CA fingerprint
# verification, opt-out UKI invariance, snapshot publishing, and factory-reset
# refusal while Secure Boot is enabled.

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

mkdir -p "$test_tmp/bin"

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
chmod +x "$test_tmp"/bin/*

# 1. Committed public Root CA matches pinned SHA-256 and carries no private key
ca_der=$ROOT/default/boot/omarchy-secure-boot-ca.der
ca_pem=$ROOT/default/boot/omarchy-secure-boot-ca.pem
pinned_sha=b9b3aef73dd1b80336f2ecd768a96d7697decbc1e22e23c6f9311c069c997307
[[ -s $ca_der && -s $ca_pem ]] || fail "Root CA DER and PEM exist"
[[ $(sha256sum "$ca_der" | awk '{print $1}') == "$pinned_sha" ]] ||
  fail "Root CA DER matches pinned fingerprint"
[[ $(openssl x509 -in "$ca_pem" -outform DER | sha256sum | awk '{print $1}') == "$pinned_sha" ]] ||
  fail "Root CA PEM matches pinned fingerprint"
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
  rm -rf "$test_tmp/store" "$test_tmp/esp" "$test_tmp/top" "$test_tmp/efivars" "$test_tmp/ukify.log"
  mkdir -p "$test_tmp/store/images" "$test_tmp/store/current" "$test_tmp/esp/EFI/Linux" \
    "$test_tmp/esp/EFI/systemd" "$test_tmp/esp/EFI/BOOT" "$test_tmp/esp/loader/entries" \
    "$test_tmp/top/@/etc" "$test_tmp/top/@/usr/lib/modules" "$test_tmp/top/@snapshots" \
    "$test_tmp/efivars"
  printf '0123456789abcdef0123456789abcdef\n' >"$test_tmp/machine-id"
  printf 'NAME="Omarchy"\n' >"$test_tmp/top/@/etc/os-release"
  printf 'phase=active\npreferred=linux-omarchy\n' >"$test_tmp/store/state"
  : >"$test_tmp/uki.conf"
  : >"$test_tmp/ukify.log"
  printf 'SIGNED-BY-OMARCHY-CA systemd-boot\n' >"$test_tmp/loader.efi"
  printf 'systemd-boot stock\n' >"$test_tmp/esp/EFI/systemd/systemd-bootx64.efi"
  printf 'systemd-boot stock\n' >"$test_tmp/esp/EFI/BOOT/BOOTX64.EFI"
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
    OMARCHY_BOOT_CA_PEM="${TEST_CA_PEM:-$ca_pem}" \
    OMARCHY_BOOT_EFIVARS="$test_tmp/efivars" \
    OMARCHY_BOOT_CMDLINE_ROOT="$test_tmp/top/@" \
    bash "$ROOT/bin/omarchy-boot-sync" "$subcmd" "$@"
}

# 2. Opt-out invariance: secure_boot unset keeps existing UKI output untouched
setup_machine
run_sync sync >/dev/null
[[ -f $test_tmp/esp/EFI/Linux/omarchy-$ns-live.efi ]] || fail "opt-out wrote UKI"
[[ -z $(ls -A "$test_tmp/esp/loader/entries") ]] || fail "opt-out wrote no Type 1 entries"
! grep -q "lockdown=integrity" "$test_tmp/ukify.log" || fail "opt-out did not inject Secure Boot cmdline switches"
pass "opt-out omarchy-boot-sync keeps existing UKI output untouched"

# 3. Opt-in Type 1 publishing with signed kernel + loader + hardening switches
printf 'secure_boot=enabled\n' >>"$test_tmp/store/state"
run_sync sync >/dev/null
conf=$test_tmp/esp/loader/entries/omarchy-$ns-live.conf
[[ -f $conf ]] || fail "Type 1 entry written"
[[ ! -f $test_tmp/esp/EFI/Linux/omarchy-$ns-live.efi ]] || fail "old UKI removed in Secure Boot mode"
[[ -f $test_tmp/esp/omarchy-$ns/live/vmlinuz ]] || fail "signed vmlinuz published to ESP"
[[ -f $test_tmp/esp/omarchy-$ns/live/initramfs.img ]] || fail "initramfs published to ESP"
grep -q "^linux   /omarchy-$ns/live/vmlinuz$" "$conf" || fail "entry linux path"
grep -q "^initrd  /omarchy-$ns/live/initramfs.img$" "$conf" || fail "entry initrd path"
for sw in "lockdown=integrity" "iommu.passthrough=0" "intel_iommu=on" "sysctl.kernel.kexec_load_disabled=1"; do
  grep -q "$sw" "$conf" || fail "entry options include $sw"
done
grep -qx "editor no" "$test_tmp/esp/loader/loader.conf" || fail "loader.conf sets editor no"
grep -q "SIGNED-BY-OMARCHY-CA" "$test_tmp/esp/EFI/systemd/systemd-bootx64.efi" || fail "signed loader installed"
grep -q "SIGNED-BY-OMARCHY-CA" "$test_tmp/esp/EFI/BOOT/BOOTX64.EFI" || fail "signed fallback loader updated"
pass "opt-in omarchy-boot-sync publishes Type 1 signed kernel, hardening switches, and signed loader"

# 4. Kernel upgrade keeps previous signed kernel bootable
add_image live2 linux-omarchy 7.3.6-8 1
ln -sfn ../images/live2 "$test_tmp/store/current/linux-omarchy"
install_kernel "$test_tmp/top/@" linux-omarchy 7.3.6-8 1
rm -rf "$test_tmp/top/@/usr/lib/modules/7.3.6-7"
run_sync sync >/dev/null
[[ -f $test_tmp/esp/loader/entries/omarchy-$ns-live2.conf ]] || fail "new kernel Type 1 entry written"
[[ -f $test_tmp/esp/loader/entries/omarchy-$ns-live-previous.conf ]] || fail "previous kernel Type 1 entry kept"
[[ -f $test_tmp/esp/omarchy-$ns/live/vmlinuz ]] || fail "previous signed kernel kept on ESP"
pass "kernel upgrade keeps previous signed kernel bootable"

# 5. Unsigned kernel and dual-signed (signature 2) kernel are refused in Secure Boot mode
add_image badimg linux-omarchy 7.3.6-9 0
ln -sfn ../images/badimg "$test_tmp/store/current/linux-omarchy"
install_kernel "$test_tmp/top/@" linux-omarchy 7.3.6-9 0
rm -rf "$test_tmp/top/@/usr/lib/modules/7.3.6-8"
! run_sync sync >/dev/null 2>&1 || fail "unsigned kernel refused when secure_boot=enabled"
[[ -f $test_tmp/esp/loader/entries/omarchy-$ns-live2.conf ]] || fail "previous signed entry kept after refusal"
printf 'SIGNED-BY-OMARCHY-CA\nRESIGNED-BY-SBCTL\n' >"$test_tmp/store/images/badimg/vmlinuz"
! run_sync sync >/dev/null 2>&1 || fail "dual-signed (signature 2) kernel refused when secure_boot=enabled"
pass "omarchy-boot-sync refuses unsigned and dual-signed kernels when secure_boot=enabled"

# 6. Runtime tampered CA certificate is refused against the pinned SHA-256
setup_machine
printf 'secure_boot=enabled\n' >>"$test_tmp/store/state"
printf 'not-a-valid-ca\n' >"$test_tmp/bad-ca.pem"
! TEST_CA_PEM="$test_tmp/bad-ca.pem" run_sync sync >/dev/null 2>&1 || fail "tampered CA PEM refused at runtime"
pass "omarchy-boot-sync refuses a tampered CA certificate at runtime"

# 7. Snapshots: signed snapshot publishes as Type 1 entry; unsigned snapshot is omitted
setup_machine
printf 'secure_boot=enabled\n' >>"$test_tmp/store/state"
mkdir -p "$test_tmp/top/@/.snapshots/12/snapshot" "$test_tmp/top/@/.snapshots/13/snapshot"
add_image snap_signed linux-omarchy 7.3.6-6 1
add_image snap_unsigned linux-omarchy 7.3.6-5 0
echo snap_signed >"$test_tmp/top/@/.snapshots/12/omarchy-boot-image"
printf '<snapshot><description>signed</description><date>2026-12-01 10:00:00</date></snapshot>\n' >"$test_tmp/top/@/.snapshots/12/info.xml"
echo snap_unsigned >"$test_tmp/top/@/.snapshots/13/omarchy-boot-image"
printf '<snapshot><description>unsigned</description><date>2026-12-01 09:00:00</date></snapshot>\n' >"$test_tmp/top/@/.snapshots/13/info.xml"
run_sync sync >/dev/null
[[ -s $test_tmp/esp/loader/entries/omarchy-$ns-snap_signed-snapshot-12.conf ]] || fail "signed snapshot Type 1 entry published"
[[ ! -e $test_tmp/esp/loader/entries/omarchy-$ns-snap_unsigned-snapshot-13.conf ]] || fail "unsigned snapshot omitted"
pass "signed snapshots publish as Type 1 entries and unsigned snapshots are omitted"

# 8. Disabling secure_boot keeps Type 1 entries while default is deferred or oneshot, then cleans up
printf 'phase=active\npreferred=linux-omarchy\n' >"$test_tmp/store/state"
OMARCHY_BOOT_DEFER_DEFAULT=1 run_sync sync >/dev/null
[[ -f $test_tmp/esp/EFI/Linux/omarchy-$ns-live.efi ]] || fail "UKI staged while default deferred"
[[ -f $test_tmp/esp/loader/entries/omarchy-$ns-live.conf ]] || fail "Type 1 entry preserved while default deferred"
[[ -f $test_tmp/esp/omarchy-$ns/live/vmlinuz ]] || fail "Type 1 kernel preserved while default deferred"
run_sync sync >/dev/null
[[ -f $test_tmp/esp/EFI/Linux/omarchy-$ns-live.efi ]] || fail "UKI restored after disabling secure_boot"
[[ -z $(ls -A "$test_tmp/esp/loader/entries") ]] || fail "Type 1 entries removed after disabling secure_boot"
[[ ! -d $test_tmp/esp/omarchy-$ns ]] || fail "Type 1 kernel directory cleaned up"
pass "disabling secure_boot preserves deferred Type 1 entries and cleans up after default switches"

# 9. Factory reset refuses when Omarchy secure_boot=enabled, and does not block non-opted-in users
awk '/^[a-z_]+\(\) \{/ { c = 1 } c { print } /^}/ { c = 0 }' "$ROOT/bin/omarchy-system-factory-reset" >"$test_tmp/reset-funcs"
run_reset_main() {
  (
    source "$test_tmp/reset-funcs"
    boot_store() { echo "$test_tmp/store"; }
    omarchy-cmd-present() { return 1; }
    gum() { printf "%s\n" "$*"; }
    export LOG_FILE="$test_tmp/reset.log"
    main
  ) 2>&1 || true
}
printf 'phase=active\nsecure_boot=enabled\n' >"$test_tmp/store/state"
out=$(run_reset_main)
[[ $out == *"Omarchy Secure Boot is enabled"* ]] || fail "factory reset refused when secure_boot=enabled (got: $out)"

printf 'phase=active\n' >"$test_tmp/store/state"
out=$(run_reset_main)
[[ $out != *"Omarchy Secure Boot is enabled"* ]] || fail "factory reset must not block non-opted-in users (got: $out)"
pass "factory reset refuses only when Omarchy secure_boot=enabled"

# 10. omarchy snapshot boot checks loader/entries/*.conf for Type 1 entries
setup_machine
printf 'secure_boot=enabled\n' >>"$test_tmp/store/state"
mkdir -p "$test_tmp/top/@/.snapshots/12/snapshot"
add_image snap_signed linux-omarchy 7.3.6-6 1
echo snap_signed >"$test_tmp/top/@/.snapshots/12/omarchy-boot-image"
printf '<snapshot><description>signed</description><date>2026-12-01 10:00:00</date></snapshot>\n' >"$test_tmp/top/@/.snapshots/12/info.xml"
run_sync sync >/dev/null
cat >"$test_tmp/bin/sudo" <<'EOF'
#!/bin/bash
"$@"
EOF
cat >"$test_tmp/bin/bootctl" <<'EOF'
#!/bin/bash
echo "$*" >>"$BOOTCTL_LOG"
EOF
cat >"$test_tmp/bin/omarchy-boot-backend" <<'EOF'
#!/bin/bash
echo "systemd-boot"
EOF
cat >"$test_tmp/bin/gum" <<'EOF'
#!/bin/bash
exit 1
EOF
cat >"$test_tmp/bin/findmnt" <<'EOF'
#!/bin/bash
exit 1
EOF
cat >"$test_tmp/bin/snapper" <<'EOF'
#!/bin/bash
exit 0
EOF
chmod +x "$test_tmp/bin/sudo" "$test_tmp/bin/bootctl" "$test_tmp/bin/omarchy-boot-backend" "$test_tmp/bin/gum" "$test_tmp/bin/findmnt" "$test_tmp/bin/snapper"
: >"$test_tmp/bootctl.log"
sed "s|esp=/boot|esp=$test_tmp/esp|" "$ROOT/bin/omarchy-snapshot" >"$test_tmp/omarchy-snapshot"
chmod +x "$test_tmp/omarchy-snapshot"
env PATH="$test_tmp/bin:$ROOT/bin:$PATH" OMARCHY_PATH="$ROOT" OMARCHY_BOOT_STORE="$test_tmp/store"   BOOTCTL_LOG="$test_tmp/bootctl.log" "$test_tmp/omarchy-snapshot" boot 12 >/dev/null || fail "omarchy snapshot boot works with Type 1 entry"
grep -qx "set-oneshot omarchy-$ns-snap_signed-snapshot-12.conf" "$test_tmp/bootctl.log" || fail "bootctl set-oneshot armed Type 1 snapshot entry"
pass "omarchy snapshot boot arms Type 1 snapshot entries"

# 11. restore-stage refuses a snapshot whose omarchy-boot-sync predates Secure Boot support
mkdir -p "$test_tmp/top/@/.snapshots/12/snapshot/usr/lib/modules/7.3.6-6"   "$test_tmp/top/@/.snapshots/12/snapshot/usr/bin"
printf '#!/bin/bash\necho old-sync\n' >"$test_tmp/top/@/.snapshots/12/snapshot/usr/bin/omarchy-boot-sync"
cat >"$test_tmp/bin/lsinitcpio" <<'EOF'
#!/bin/bash
echo "hooks/omarchy-restore"
EOF
chmod +x "$test_tmp/bin/lsinitcpio"
out=$(run_sync restore-stage 12 2>&1 || true)
[[ $out == *"predates Secure Boot support"* ]] || fail "restore-stage refused pre-Secure-Boot snapshot (got: $out)"
pass "restore-stage refuses restoring a snapshot that predates Secure Boot support"

# 12. Missing sbverify fails with a clear sbsigntools message
setup_machine
printf 'secure_boot=enabled\n' >>"$test_tmp/store/state"
rm -f "$test_tmp/bin/sbverify"
out=$(env PATH="$test_tmp/bin:/usr/bin:/bin" UKIFY_LOG="$test_tmp/ukify.log" OMARCHY_BOOT_TEST=1   OMARCHY_PATH="$ROOT"   OMARCHY_BOOT_STORE="$test_tmp/store" OMARCHY_BOOT_ESP="$test_tmp/esp" OMARCHY_BOOT_TOP="$test_tmp/top"   OMARCHY_BOOT_LOCK="$test_tmp/lock" OMARCHY_BOOT_MACHINE_ID="$test_tmp/machine-id"   OMARCHY_BOOT_UKI_CONFIG="$test_tmp/uki.conf"   OMARCHY_BOOT_SIGNED_LOADER="$test_tmp/loader.efi"   OMARCHY_BOOT_CA_PEM="$ca_pem"   OMARCHY_BOOT_EFIVARS="$test_tmp/efivars"   OMARCHY_BOOT_CMDLINE_ROOT="$test_tmp/top/@"   bash "$ROOT/bin/omarchy-boot-sync" sync 2>&1 || true)
if ! command -v sbverify >/dev/null 2>&1; then
  [[ $out == *"sbsigntools is required"* ]] || fail "missing sbverify reported clear sbsigntools error (got: $out)"
fi
pass "missing sbsigntools is reported clearly"
