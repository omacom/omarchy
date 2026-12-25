#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

# The production leaf pins /sys and /etc when EUID == 0 so a dev-linked checkout
# cannot redirect firmware/initcpio writes. Skip fixture tests if run as root so
# they never mutate a real host's /etc.
if (( EUID == 0 )); then
  skip "running as root, where the HP 8F22 leaf ignores fixture paths"
  exit 0
fi

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

mock_bin="$test_tmp/bin"
mkdir -p "$mock_bin"

cat >"$mock_bin/omarchy-hw-aarch64-n1x" <<'SH'
#!/bin/bash
exit 0
SH
cat >"$mock_bin/omarchy-boot-backend" <<'SH'
#!/bin/bash
echo "${backend:-limine}"
SH
cat >"$mock_bin/omarchy-boot-rebuild" <<'SH'
#!/bin/bash
[[ ! -e $OMARCHY_HP_8F22_OVERRIDE_DIR/dsdt_hp_8f22.aml ]] || exit 1
echo rebuild >> "$OMARCHY_HP_8F22_OVERRIDE_DIR/rebuilds"
exit "${rebuild_status:-0}"
SH
chmod +x "$mock_bin"/omarchy-*

dmi_dir="$test_tmp/dmi"
override_dir="$test_tmp/acpi_override"
mkinitcpio_dir="$test_tmp/mkinitcpio.conf.d"
dsdt_path="$test_tmp/DSDT"
lockdown_path="$test_tmp/lockdown"
mkdir -p "$dmi_dir"
printf '[none] integrity confidentiality\n' >"$lockdown_path"

set_dmi() {
  printf '%s\n' "$1" >"$dmi_dir/sys_vendor"
  printf '%s\n' "$2" >"$dmi_dir/board_name"
  printf '%s\n' "$3" >"$dmi_dir/bios_version"
}

write_synthetic_dsdt() {
  local rev="$1"
  local include_bug="$2"
  python3 - "$dsdt_path" "$rev" "$include_bug" <<'PY'
import pathlib, struct, sys

dst = pathlib.Path(sys.argv[1])
rev = int(sys.argv[2], 16)
include_bug = sys.argv[3] == "1"

payload = bytes.fromhex("5b13425546460ad00b900144415441") if include_bug else b"\x00" * 16
body = b"\x00" * 32 + payload + b"\x00" * 32
length = 36 + len(body)

hdr = bytearray(36)
hdr[0:4] = b"DSDT"
struct.pack_into("<I", hdr, 4, length)
hdr[8] = 2
hdr[10:16] = b"HPQOEM"
hdr[16:24] = b"8F22    "
struct.pack_into("<I", hdr, 24, rev)
hdr[28:32] = b"ACPI"
struct.pack_into("<I", hdr, 32, 0x20230628)
hdr[9] = 0
hdr[9] = (-sum(hdr)) & 0xFF

dst.write_bytes(bytes(hdr) + body)
PY
}

run_leaf() {
  PATH="$mock_bin:$ROOT/bin:$PATH" \
    OMARCHY_HP_8F22_DMI_DIR="$dmi_dir" \
    OMARCHY_HP_8F22_DSDT="$dsdt_path" \
    OMARCHY_HP_8F22_OVERRIDE_DIR="$override_dir" \
    OMARCHY_MKINITCPIO_CONF_DIR="$mkinitcpio_dir" \
    OMARCHY_HP_8F22_LOCKDOWN_PATH="$lockdown_path" \
    bash -eE -c 'source "$1"' bash "$ROOT/install/hardware/hp/fix-hp-omnibook-x14-ks000-acpi.sh"
}

# 1. A non-8F22 HP board gets nothing.
set_dmi HP 8E6A F.06
write_synthetic_dsdt 0x01072009 1
run_leaf
[[ ! -e $override_dir/dsdt_hp_8f22.aml ]] || fail "non-8F22 board must not get an override"
[[ ! -e $mkinitcpio_dir/zz-omarchy-hp-8f22-acpi.conf ]] || fail "non-8F22 board must not get a drop-in"
pass "non-8F22 board is skipped"

# 2. A non-HP vendor is skipped even on the same board name.
set_dmi Lenovo 8F22 F.06
run_leaf
[[ ! -e $override_dir/dsdt_hp_8f22.aml ]] || fail "non-HP vendor must not get an override"
pass "non-HP vendor is skipped"

# 3. Matching 8F22 / F.06 patches the CreateField to Noops, bumps the OEM
#    revision, fixes the checksum, and writes the drop-in.
set_dmi HP 8F22 F.06
write_synthetic_dsdt 0x01072009 1
run_leaf
[[ -f $override_dir/dsdt_hp_8f22.aml ]] || fail "matching 8F22 F.06 must write the override"
[[ -f $mkinitcpio_dir/zz-omarchy-hp-8f22-acpi.conf ]] || fail "matching 8F22 F.06 must write the drop-in"
python3 - "$override_dir/dsdt_hp_8f22.aml" <<'PY'
import pathlib, struct, sys

data = pathlib.Path(sys.argv[1]).read_bytes()
assert bytes.fromhex("5b13425546460ad00b900144415441") not in data, "broken CreateField survived"
assert data.count(b"\xa3" * 15) == 1, "expected one 15-byte Noop run"
assert struct.unpack_from("<I", data, 24)[0] == 0x0107200A, "OEM revision not bumped"
assert sum(data) % 256 == 0, "ACPI checksum not fixed"
PY
pass "matching 8F22 F.06 patches, bumps the revision and fixes the checksum"

# 4. Running again on the already-patched table leaves both files untouched.
before_aml=$(sha256sum "$override_dir/dsdt_hp_8f22.aml")
before_conf=$(sha256sum "$mkinitcpio_dir/zz-omarchy-hp-8f22-acpi.conf")
cp "$override_dir/dsdt_hp_8f22.aml" "$dsdt_path"
run_leaf
[[ $(sha256sum "$override_dir/dsdt_hp_8f22.aml") == "$before_aml" ]] || fail "re-run must not rewrite the override"
[[ $(sha256sum "$mkinitcpio_dir/zz-omarchy-hp-8f22-acpi.conf") == "$before_conf" ]] || fail "re-run must not rewrite the drop-in"
pass "already-patched table is left untouched"

rm "$mkinitcpio_dir/zz-omarchy-hp-8f22-acpi.conf"
run_leaf
[[ $(sha256sum "$mkinitcpio_dir/zz-omarchy-hp-8f22-acpi.conf") == "$before_conf" ]] || fail "missing drop-in must be restored"
rm "$override_dir/dsdt_hp_8f22.aml"
run_leaf
cmp "$dsdt_path" "$override_dir/dsdt_hp_8f22.aml" || fail "missing override must be restored"
pass "an already-patched boot repairs incomplete staging"

# 5. A BIOS version other than F.06 removes a previous override.
set_dmi HP 8F22 F.07
if backend=none run_leaf 2>/dev/null; then
  fail "cleanup needs a managed boot image to rebuild"
fi
[[ -f $override_dir/dsdt_hp_8f22.aml.disabled && ! -e $override_dir/rebuilds ]] || fail "no backend must preserve cleanup for retry"
set_dmi HP 8F22 F.06
run_leaf
cmp "$dsdt_path" "$override_dir/dsdt_hp_8f22.aml" || fail "rollback must restore the table still in the boot image"
pass "an interrupted cleanup survives a rollback to F.06"

set_dmi HP 8F22 F.07
write_synthetic_dsdt 0x0107200A 0
if rebuild_status=1 run_leaf; then
  fail "F.07 cleanup must propagate a failed rebuild"
fi
run_leaf
run_leaf
[[ $(wc -l < "$override_dir/rebuilds") == 2 ]] || fail "cleanup must retry the failed rebuild and stop after success"
[[ ! -e $override_dir/dsdt_hp_8f22.aml ]] || fail "F.07 must remove the override"
[[ ! -e $mkinitcpio_dir/zz-omarchy-hp-8f22-acpi.conf ]] || fail "F.07 must remove the drop-in"
pass "a newer BIOS removes the override"

# 6. A DSDT without the matching CreateField sequence is left alone.
set_dmi HP 8F22 F.06
write_synthetic_dsdt 0x01072009 0
run_leaf
[[ ! -e $override_dir/dsdt_hp_8f22.aml ]] || fail "unmatched DSDT must not be patched"
pass "a DSDT without the matching CreateField is left alone"

# 7. Kernel lockdown skips the override rather than writing one that cannot load.
printf '[integrity] confidentiality\n' >"$lockdown_path"
set_dmi HP 8F22 F.06
write_synthetic_dsdt 0x01072009 1
run_leaf 2>/dev/null
[[ ! -e $override_dir/dsdt_hp_8f22.aml ]] || fail "lockdown must skip the override"
[[ ! -e $mkinitcpio_dir/zz-omarchy-hp-8f22-acpi.conf ]] || fail "lockdown must skip the drop-in"
pass "kernel lockdown skips the override"

printf '[none] integrity confidentiality\n' >"$lockdown_path"

# 8. A write error is propagated instead of being swallowed.
set_dmi HP 8F22 F.06
write_synthetic_dsdt 0x01072009 1
mkdir -p "$test_tmp/readonly-override"
chmod 500 "$test_tmp/readonly-override"
if PATH="$mock_bin:$ROOT/bin:$PATH" \
  OMARCHY_HP_8F22_DMI_DIR="$dmi_dir" \
  OMARCHY_HP_8F22_DSDT="$dsdt_path" \
  OMARCHY_HP_8F22_OVERRIDE_DIR="$test_tmp/readonly-override" \
  OMARCHY_MKINITCPIO_CONF_DIR="$mkinitcpio_dir" \
  OMARCHY_HP_8F22_LOCKDOWN_PATH="$lockdown_path" \
  bash -eE -c 'source "$1"' bash "$ROOT/install/hardware/hp/fix-hp-omnibook-x14-ks000-acpi.sh" 2>/dev/null; then
  fail "an unwritable override directory must fail the leaf"
fi
chmod 700 "$test_tmp/readonly-override"
pass "a write error fails the leaf instead of being swallowed"
