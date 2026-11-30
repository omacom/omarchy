#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

# First-boot prebuilt-uki.py fast path: copies the ISO's pre-built UKI, embeds
# the machine's kernel cmdline in place, and registers it with limine-entry-tool
# when every safety check passes; fails closed (exit 1, ESP untouched) on any
# mismatch so omarchy-provision-owner falls back to limine-update.

tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT

helper="$ROOT/install/provisioning/prebuilt-uki.py"

make_fixture() {
  rm -rf "$tmp/root" "$tmp/bin" "$tmp/calls"
  mkdir -p \
    "$tmp/root/sys/firmware/efi/efivars" \
    "$tmp/root/etc/mkinitcpio.conf.d" \
    "$tmp/root/etc/limine-entry-tool.d" \
    "$tmp/root/etc/default" \
    "$tmp/root/boot/EFI/Linux" \
    "$tmp/root/var/lib/omarchy-iso" \
    "$tmp/root/usr/lib/modules/7.3.7-1-omarchy" \
    "$tmp/root/omarchy/bin" \
    "$tmp/root/omarchy/default/splash" \
    "$tmp/bin"

  echo "092eda0ebc704d52bb8a8b501b5f14b3" >"$tmp/root/etc/machine-id"
  echo "linux-omarchy" >"$tmp/root/usr/lib/modules/7.3.7-1-omarchy/pkgbase"
  echo "MODULES=()" >"$tmp/root/etc/mkinitcpio.conf"
  echo "HOOKS=(base udev omarchy-splash)" >"$tmp/root/etc/mkinitcpio.conf.d/00-omarchy-hooks.conf"
  (
    cd "$tmp/root/etc"
    sha256sum mkinitcpio.conf mkinitcpio.conf.d/00-omarchy-hooks.conf
  ) >"$tmp/root/var/lib/omarchy-iso/prebuilt-uki.dropins"

  printf 'linux-omarchy\n' >"$tmp/root/var/lib/omarchy-iso/prebuilt-uki.kernel"
  printf '7.3.7-1-omarchy\n' >"$tmp/root/var/lib/omarchy-iso/prebuilt-uki.kver"
  : >"$tmp/root/var/lib/omarchy-iso/prebuilt-uki.splash"
  printf '\n' >"$tmp/root/var/lib/omarchy-iso/prebuilt-uki.keymap"

  cat >"$tmp/root/etc/vconsole.conf" <<'EOF'
KEYMAP=us
XKBLAYOUT=us
XKBMODEL=pc105+inet
XKBOPTIONS=terminate:ctrl_alt_bksp
EOF
  printf 'ENABLE_UKI=yes\nCUSTOM_UKI_NAME="omarchy"\n' >"$tmp/root/etc/limine-entry-tool.d/omarchy-defaults.conf"
  printf 'ESP_PATH="/boot"\n' >"$tmp/root/etc/default/limine"
  printf 'timeout: 3\n' >"$tmp/root/boot/limine.conf"

  # Build a minimal valid PE32+ UKI with .linux, .initrd, and .cmdline containing
  # the reserved omarchy.cmdline_room= placeholder.
  python3 - "$tmp/root/var/lib/omarchy-iso/prebuilt-uki.efi" <<'PY'
import struct, sys
from pathlib import Path

cmdline = (b"quiet splash omarchy.cmdline_room=" + b"x" * 256).ljust(512, b"\0")
linux = b"L" * 512
initrd = b"I" * 512

pe_off = 0x80
opt_size = 240
num_sections = 3
headers_end = pe_off + 24 + opt_size + 40 * num_sections
size_of_headers = 0x400

buf = bytearray(size_of_headers + len(cmdline) + len(linux) + len(initrd))
buf[0:2] = b"MZ"
struct.pack_into("<I", buf, 0x3C, pe_off)
buf[pe_off:pe_off + 4] = b"PE\0\0"
struct.pack_into("<HH", buf, pe_off + 4, 0x8664, num_sections)
struct.pack_into("<H", buf, pe_off + 20, opt_size)
opt_off = pe_off + 24
struct.pack_into("<H", buf, opt_off, 0x20B)
struct.pack_into("<II", buf, opt_off + 56, 0x4000, size_of_headers)
struct.pack_into("<I", buf, opt_off + 108, 16)

table = opt_off + opt_size
sections = [
    (b".cmdline", len(cmdline), 0x1000, len(cmdline), 0x400, cmdline),
    (b".linux", len(linux), 0x2000, len(linux), 0x600, linux),
    (b".initrd", len(initrd), 0x3000, len(initrd), 0x800, initrd),
]
for i, (name, vsize, vaddr, rsize, roff, payload) in enumerate(sections):
    off = table + 40 * i
    buf[off:off + len(name)] = name
    struct.pack_into("<IIII", buf, off + 8, vsize, vaddr, rsize, roff)
    buf[roff:roff + len(payload)] = payload

Path(sys.argv[1]).write_bytes(bytes(buf))
PY

  cat >"$tmp/root/omarchy/bin/omarchy-hw-platform" <<'SH'
#!/bin/bash
echo "${TEST_PLATFORM:-x86}"
SH
  chmod +x "$tmp/root/omarchy/bin/omarchy-hw-platform"

  cat >"$tmp/root/omarchy/default/splash/layouts" <<'SH'
#!/bin/bash
grep -E '^(XKBLAYOUT|XKBMODEL|XKBVARIANT|XKBOPTIONS)=' "$1" || true
SH
  chmod +x "$tmp/root/omarchy/default/splash/layouts"

  cat >"$tmp/bin/limine-entry-tool" <<SH
#!/bin/bash
echo "\$*" >>"$tmp/calls"
if [[ \$1 == "--get-cmdline" ]]; then
  echo "\${TEST_CMDLINE:-cryptdevice=PARTUUID=1111:root root=/dev/mapper/root quiet splash}"
  exit 0
fi
exit 0
SH
  chmod +x "$tmp/bin/limine-entry-tool"
}

run_helper() {
  PATH="$tmp/bin:$PATH" python3 "$helper" \
    --root "$tmp/root" \
    --omarchy-path "$tmp/root/omarchy"
}

make_fixture
run_helper >"$tmp/out" 2>&1 || fail "prebuilt-uki deploys cleanly on matching x86 fixture" "$(cat "$tmp/out")"
uki="$tmp/root/boot/EFI/Linux/omarchy_linux-omarchy.efi"
[[ -f $uki ]] || fail "deployed UKI exists on ESP"
grep -qa "cryptdevice=PARTUUID=1111:root root=/dev/mapper/root quiet splash" "$uki" ||
  fail "deployed UKI embeds the resolved kernel cmdline"
! grep -qa "omarchy.cmdline_room=" "$uki" || fail "placeholder cmdline was overwritten"
grep -qx -- '--add-uki linux-omarchy /boot/EFI/Linux/omarchy_linux-omarchy.efi --comment Pre-built UKI' "$tmp/calls" ||
  fail "limine-entry-tool called with expected --add-uki arguments (no --no-mutex/--no-hooks)" "$(cat "$tmp/calls")"
pass "prebuilt-uki deploys matching UKI, embeds cmdline in place, and invokes limine-entry-tool --add-uki"

# Extra initramfs drop-in (e.g. provisioning key restored or nvidia.conf) forces fallback.
make_fixture
echo 'FILES+=(/etc/omarchy/provisioning.key)' >"$tmp/root/etc/mkinitcpio.conf.d/99-omarchy-provisioning-key.conf"
if run_helper >"$tmp/out" 2>&1; then fail "extra mkinitcpio drop-in must reject prebuilt-uki"; fi
[[ ! -e $tmp/root/boot/EFI/Linux/omarchy_linux-omarchy.efi ]] || fail "rejected run leaves ESP untouched"
pass "extra mkinitcpio drop-in rejects prebuilt-uki and falls back"

# Non-US keyboard layout forces fallback so the LUKS prompt gets the chosen layout.
make_fixture
printf 'KEYMAP=dk\nXKBLAYOUT=dk\n' >"$tmp/root/etc/vconsole.conf"
if run_helper >"$tmp/out" 2>&1; then fail "non-US keyboard layout must reject prebuilt-uki"; fi
[[ ! -e $tmp/root/boot/EFI/Linux/omarchy_linux-omarchy.efi ]] || fail "rejected keymap leaves ESP untouched"
pass "non-US keyboard layout rejects prebuilt-uki and falls back"

# Provisioning cryptkey still present in cmdline must never be deployed.
make_fixture
if TEST_CMDLINE="root=/dev/mapper/root cryptkey=rootfs:/etc/omarchy/provisioning.key" run_helper >"$tmp/out" 2>&1; then
  fail "cmdline carrying provisioning cryptkey must reject prebuilt-uki"
fi
[[ ! -e $tmp/root/boot/EFI/Linux/omarchy_linux-omarchy.efi ]] || fail "rejected cryptkey leaves ESP untouched"
pass "cmdline carrying provisioning cryptkey rejects prebuilt-uki"

# Platform with board-specific boot images (e.g. Qualcomm/N1x) falls back.
make_fixture
if TEST_PLATFORM="aarch64-qualcomm" run_helper >"$tmp/out" 2>&1; then
  fail "platform-specific boot hardware must reject generic prebuilt-uki"
fi
pass "non-generic platform rejects prebuilt-uki and falls back"

# Extra installed kernel (e.g. linux-t2) falls back so all kernels get UKIs.
make_fixture
mkdir -p "$tmp/root/usr/lib/modules/7.3.7-1-t2"
echo "linux-t2" >"$tmp/root/usr/lib/modules/7.3.7-1-t2/pkgbase"
if run_helper >"$tmp/out" 2>&1; then fail "extra kernel must reject prebuilt-uki"; fi
pass "extra installed kernel rejects prebuilt-uki and falls back"

# Secure Boot enabled via sbctl falls back so limine-update signs the UKI.
make_fixture
cat >"$tmp/bin/sbctl" <<'SH'
#!/bin/bash
echo '{"installed": true}'
SH
chmod +x "$tmp/bin/sbctl"
if run_helper >"$tmp/out" 2>&1; then fail "Secure Boot enabled must reject prebuilt-uki"; fi
pass "Secure Boot enabled rejects prebuilt-uki and falls back"

# Indeterminate sbctl check (error or malformed JSON) fails closed.
make_fixture
cat >"$tmp/bin/sbctl" <<'SH'
#!/bin/bash
exit 1
SH
chmod +x "$tmp/bin/sbctl"
if run_helper >"$tmp/out" 2>&1; then fail "failing sbctl check must fail closed"; fi
cat >"$tmp/bin/sbctl" <<'SH'
#!/bin/bash
echo 'not-json'
SH
chmod +x "$tmp/bin/sbctl"
if run_helper >"$tmp/out" 2>&1; then fail "malformed sbctl JSON must fail closed"; fi
pass "failing or malformed sbctl check fails closed and falls back"

# Missing efivars directory fails closed (cannot determine Secure Boot state).
make_fixture
rmdir "$tmp/root/sys/firmware/efi/efivars"
if run_helper >"$tmp/out" 2>&1; then fail "missing efivars directory must fail closed"; fi
pass "missing efivars directory fails closed"

# Firmware Secure Boot efivar active rejects unsigned prebuilt-uki even without sbctl.
make_fixture
printf '\x06\x00\x00\x00\x01' >"$tmp/root/sys/firmware/efi/efivars/SecureBoot-8be4df61-93ca-11d2-aa0d-00e098032b8c"
if run_helper >"$tmp/out" 2>&1; then fail "active SecureBoot efivar must reject unsigned prebuilt-uki"; fi
pass "active firmware SecureBoot efivar rejects unsigned prebuilt-uki"

# Limine config enrollment enabled falls back so limine-update runs hooks.
make_fixture
printf 'ENABLE_ENROLL_LIMINE_CONFIG=yes\n' >>"$tmp/root/etc/default/limine"
if run_helper >"$tmp/out" 2>&1; then fail "ENABLE_ENROLL_LIMINE_CONFIG=yes must reject prebuilt-uki"; fi
pass "ENABLE_ENROLL_LIMINE_CONFIG=yes rejects prebuilt-uki and falls back"

# MKINITCPIO_FALLBACK enabled or stale fallback UKI on ESP forces fallback.
make_fixture
printf 'MKINITCPIO_FALLBACK=yes\n' >>"$tmp/root/etc/default/limine"
if run_helper >"$tmp/out" 2>&1; then fail "MKINITCPIO_FALLBACK=yes must reject prebuilt-uki"; fi
make_fixture
: >"$tmp/root/boot/EFI/Linux/omarchy_linux-omarchy-fallback.efi"
if run_helper >"$tmp/out" 2>&1; then fail "existing fallback UKI must reject prebuilt-uki"; fi
pass "MKINITCPIO_FALLBACK or existing fallback UKI rejects prebuilt-uki"

# Duplicate KEYMAP= line (last wins) and KEYMAP_TOGGLE reject; missing vconsole.conf succeeds for US.
make_fixture
printf 'KEYMAP=us\nKEYMAP=dk\nXKBLAYOUT=dk\n' >"$tmp/root/etc/vconsole.conf"
if run_helper >"$tmp/out" 2>&1; then fail "last KEYMAP= line must win"; fi
make_fixture
printf 'KEYMAP=us\nKEYMAP_TOGGLE=de\n' >"$tmp/root/etc/vconsole.conf"
if run_helper >"$tmp/out" 2>&1; then fail "KEYMAP_TOGGLE must reject prebuilt-uki"; fi
make_fixture
rm -f "$tmp/root/etc/vconsole.conf"
run_helper >"$tmp/out" 2>&1 || fail "missing vconsole.conf with US baked keymap must succeed" "$(cat "$tmp/out")"
pass "KEYMAP last-wins, KEYMAP_TOGGLE rejection, and missing vconsole.conf work"

# Symlinked metadata, overlong cmdline, and --add-uki failure fail closed.
make_fixture
ln -sf /etc/hostname "$tmp/root/var/lib/omarchy-iso/prebuilt-uki.keymap"
if run_helper >"$tmp/out" 2>&1; then fail "symlinked metadata file must fail closed"; fi
make_fixture
long_cmdline=$(python3 -c 'print("root=/dev/mapper/root " + "a"*600)')
if TEST_CMDLINE="$long_cmdline" run_helper >"$tmp/out" 2>&1; then fail "overlong cmdline must fail closed"; fi
[[ ! -e $tmp/root/boot/EFI/Linux/omarchy_linux-omarchy.efi ]] || fail "overlong cmdline leaves ESP untouched"
make_fixture
cat >"$tmp/bin/limine-entry-tool" <<'SH'
#!/bin/bash
if [[ $1 == "--get-cmdline" ]]; then
  echo "cryptdevice=PARTUUID=1111:root root=/dev/mapper/root quiet splash"
  exit 0
fi
exit 1
SH
chmod +x "$tmp/bin/limine-entry-tool"
if run_helper >"$tmp/out" 2>&1; then fail "failing --add-uki must return non-zero"; fi
pass "symlinked metadata, overlong cmdline, and failing --add-uki fail closed"

# Extra kernel directory with modules.builtin but missing pkgbase fails closed.
make_fixture
mkdir -p "$tmp/root/usr/lib/modules/7.3.7-1-custom"
: >"$tmp/root/usr/lib/modules/7.3.7-1-custom/modules.builtin"
if run_helper >"$tmp/out" 2>&1; then fail "kernel dir without pkgbase must fail closed"; fi
pass "extra kernel directory without pkgbase fails closed"
