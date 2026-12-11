#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

# The production leaf pins /sys and /etc when EUID == 0 so a dev-linked checkout
# cannot redirect firmware/initcpio writes. Skip fixture tests if run as root so
# they never mutate a real host's /etc.
if (( EUID == 0 )); then
  pass "skipping HP 8E6A fixture tests as root (leaf pins /sys and /etc when EUID == 0)"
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
chmod +x "$mock_bin/omarchy-hw-aarch64-n1x"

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
hdr[16:24] = b"8E6A    "
struct.pack_into("<I", hdr, 24, rev)
hdr[28:32] = b"ACPI"
struct.pack_into("<I", hdr, 32, 0x20230628)

table = hdr + body
table[9] = (-sum(table)) & 0xFF
dst.write_bytes(table)
PY
}

run_leaf() {
  PATH="$mock_bin:$PATH" \
    OMARCHY_HP_8E6A_DSDT="$dsdt_path" \
    OMARCHY_HP_8E6A_DMI_DIR="$dmi_dir" \
    OMARCHY_HP_8E6A_OVERRIDE_DIR="$override_dir" \
    OMARCHY_MKINITCPIO_CONF_DIR="$mkinitcpio_dir" \
    OMARCHY_HP_8E6A_LOCKDOWN_PATH="$lockdown_path" \
    bash -euo pipefail -c 'source "$1"' bash "$ROOT/install/hardware/hp/fix-hp-omnibook-ultra-16-acpi.sh"
}

# 1. Wrong board_name (e.g. HP 8E33) skips cleanly and writes nothing.
set_dmi "HP" "8E33" "F.06"
write_synthetic_dsdt 0x01072009 1
run_leaf
[[ ! -e $override_dir/dsdt_hp_8e6a.aml && ! -e $mkinitcpio_dir/zz-omarchy-hp-8e6a-acpi.conf ]] ||
  fail "wrong board_name (8E33) writes nothing"
pass "non-8E6A HP board is skipped cleanly"

# 2. Wrong sys_vendor (e.g. Dell with board_name 8E6A) skips cleanly and writes nothing.
set_dmi "Dell" "8E6A" "F.06"
run_leaf
[[ ! -e $override_dir/dsdt_hp_8e6a.aml && ! -e $mkinitcpio_dir/zz-omarchy-hp-8e6a-acpi.conf ]] ||
  fail "wrong sys_vendor (Dell) writes nothing"
pass "non-HP vendor is skipped cleanly"

# 3. Matching HP + 8E6A + F.06 DSDT produces patched override with <=18 char filename, valid checksum, and guarded hook.
set_dmi "HP" "8E6A" "F.06"
write_synthetic_dsdt 0x01072009 1
run_leaf

[[ -f $override_dir/dsdt_hp_8e6a.aml ]] || fail "F.06 DSDT generates dsdt_hp_8e6a.aml"
[[ -f $mkinitcpio_dir/zz-omarchy-hp-8e6a-acpi.conf ]] || fail "F.06 writes mkinitcpio acpi_override drop-in"
basename_aml="dsdt_hp_8e6a.aml"
(( ${#basename_aml} <= 18 )) || fail "override filename stays within 18-char MAX_CPIO_FILE_NAME"
bash -n "$mkinitcpio_dir/zz-omarchy-hp-8e6a-acpi.conf" || fail "mkinitcpio drop-in has valid bash syntax"
# Sourcing with acpi_override already present must not duplicate the hook.
hook_count=$(bash -euo pipefail -c 'HOOKS=(base acpi_override); source "$1"; printf "%s\n" "${HOOKS[@]}" | grep -cx acpi_override' bash "$mkinitcpio_dir/zz-omarchy-hp-8e6a-acpi.conf")
(( hook_count == 1 )) || fail "mkinitcpio drop-in avoids duplicate acpi_override hook entries"
python3 - "$override_dir/dsdt_hp_8e6a.aml" <<'PY' || fail "patched DSDT has 0x0130 length, 0x0107200A OEM rev, and valid checksum"
import pathlib, struct, sys

data = pathlib.Path(sys.argv[1]).read_bytes()
assert sum(data) % 256 == 0
assert struct.unpack_from("<I", data, 24)[0] == 0x0107200A
assert bytes.fromhex("5b13425546460ad00b300144415441") in data
assert bytes.fromhex("5b13425546460ad00b900144415441") not in data
PY
pass "HP 8E6A F.06 DSDT patches FFA0.RBUF 0x0190 -> 0x0130 with valid ACPI checksum"

# 4. Re-running on a machine already booted with the patched 0x0107200A DSDT leaves existing files intact.
cp "$override_dir/dsdt_hp_8e6a.aml" "$test_tmp/expected.aml"
cp "$override_dir/dsdt_hp_8e6a.aml" "$dsdt_path"
run_leaf
cmp -s "$override_dir/dsdt_hp_8e6a.aml" "$test_tmp/expected.aml" ||
  fail "already-patched 0x0107200A DSDT leaves existing dsdt_hp_8e6a.aml intact"
[[ -f $mkinitcpio_dir/zz-omarchy-hp-8e6a-acpi.conf ]] ||
  fail "already-patched 0x0107200A DSDT leaves existing mkinitcpio drop-in intact"
pass "already-patched 0x0107200A DSDT is an idempotent no-op"

# 5. Newer BIOS F.07 cleans up obsolete override and hook.
set_dmi "HP" "8E6A" "F.07"
run_leaf
[[ ! -e $override_dir/dsdt_hp_8e6a.aml ]] || fail "F.07 removes obsolete dsdt_hp_8e6a.aml"
[[ ! -e $mkinitcpio_dir/zz-omarchy-hp-8e6a-acpi.conf ]] || fail "F.07 removes obsolete mkinitcpio hook"
pass "BIOS update past F.06 removes obsolete ACPI override"

# 6. Unexpected F.06 DSDT without the exact CreateField sequence is left untouched.
set_dmi "HP" "8E6A" "F.06"
write_synthetic_dsdt 0x01072009 0
run_leaf
[[ ! -e $override_dir/dsdt_hp_8e6a.aml && ! -e $mkinitcpio_dir/zz-omarchy-hp-8e6a-acpi.conf ]] ||
  fail "DSDT without exact FFA0.RBUF pattern is not patched"
pass "non-matching DSDT is skipped safely"

# 7. Active kernel lockdown (Secure Boot) skips cleanly without writing override files.
rm -f "$override_dir/dsdt_hp_8e6a.aml" "$mkinitcpio_dir/zz-omarchy-hp-8e6a-acpi.conf"
set_dmi "HP" "8E6A" "F.06"
write_synthetic_dsdt 0x01072009 1
printf 'none [integrity] confidentiality\n' >"$lockdown_path"
run_leaf 2>/dev/null
[[ ! -e $override_dir/dsdt_hp_8e6a.aml && ! -e $mkinitcpio_dir/zz-omarchy-hp-8e6a-acpi.conf ]] ||
  fail "active kernel lockdown skips writing ACPI override files"
pass "active kernel lockdown (Secure Boot) skips override cleanly"
printf '[none] integrity confidentiality\n' >"$lockdown_path"

# 8. Real write errors (e.g. read-only override dir) propagate non-zero rather than being swallowed.
if (( EUID != 0 )); then
  write_synthetic_dsdt 0x01072009 1
  chmod 0555 "$override_dir"
  error_status=0
  run_leaf 2>/dev/null || error_status=$?
  chmod 0755 "$override_dir"
  (( error_status != 0 )) || fail "real Python write errors propagate non-zero"
  pass "real write errors propagate non-zero instead of exiting cleanly"
fi
