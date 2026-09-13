#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

leaf="$ROOT/install/hardware/apple/fix-snd-hda-macbookpro.sh"
patch_file="$ROOT/install/hardware/apple/cs8409-jacktbl-7.3.patch"
all="$ROOT/install/hardware/all.sh"
migration="$ROOT/migrations/1786391102.sh"

[[ -f $leaf ]] || fail "the CS8409 speaker leaf exists"
[[ -f $patch_file ]] || fail "the jack-table patch ships beside the leaf"
[[ -f $migration ]] || fail "the backfill migration exists"

grep -Fq 'apple/fix-snd-hda-macbookpro.sh' "$all" || fail "hardware setup runs the leaf"
grep -Fq 'fix-snd-hda-macbookpro.sh' "$migration" || fail "the migration reuses the leaf"

grep -Fq 'omarchy-pkg-aur-add snd-hda-macbookpro-dkms-git' "$leaf" ||
  fail "the leaf installs the AUR package through the AUR helper"
grep -Fq 'MacBookPro1[34],[1-3]' "$leaf" || fail "the leaf gates on the pre-T2 models"
grep -Fq '106b:1801' "$leaf" || fail "the leaf excludes real T2 hardware"
grep -Fq 'HDA_JACKTBL_LIST' "$leaf" ||
  fail "the leaf detects the fix by marker, not by kernel version"
grep -Fq 'HDA_JACKTBL_LIST' "$patch_file" ||
  fail "the patch carries the linked-list jack table fix"
grep -Fq 'exit 1' "$leaf" || fail "the leaf can fail instead of always reporting success"
pass "the leaf installs from the AUR, gates the models and carries the 7.3 patch"

tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT

# The real patch must apply to the code it edits and refuse anything else.
unrelated="$tmp/unrelated"
mkdir -p "$unrelated/makefiles" "$unrelated/patch_cirrus"
printf 'subdir-ccflags-y +=\n' >"$unrelated/makefiles/Makefile_cirrus"
printf 'static int cs_8409_capture_pcm_prepare(void) {}\n' >"$unrelated/patch_cirrus/cirrus_apple.h"
if patch -p1 -d "$unrelated" --dry-run <"$patch_file" >/dev/null 2>&1; then
  fail "the patch does not apply blindly to an unrelated tree"
fi
pass "the patch does not apply blindly to an unrelated tree"

stub_bin="$tmp/bin"
calls="$tmp/calls.log"
src="$tmp/src"
modules="$tmp/modules"
mkdir -p "$stub_bin" "$src/makefiles" "$modules/7.3.6-test/build"
printf 'snd-hda-codec-cs8409-y := cs8409.o\n' >"$src/makefiles/Makefile_cirrus"

cat >"$stub_bin/lspci" <<'SH'
#!/bin/bash
printf '%s\n' "${STUB_LSPCI:-}"
SH
cat >"$stub_bin/omarchy-pkg-aur-add" <<'SH'
#!/bin/bash
printf 'pkg-aur-add %s\n' "$*" >>"$STUB_LOG"
[[ ${STUB_PKG_FAIL:-} == 1 ]] && exit 1
exit 0
SH
cat >"$stub_bin/dkms" <<'SH'
#!/bin/bash
printf 'dkms %s\n' "$*" >>"$STUB_LOG"
if [[ ${1:-} == status ]]; then
  printf 'snd-hda-macbookpro/0.1, %s, x86_64: installed\n' "$(uname -r)"
fi
SH
cat >"$stub_bin/modinfo" <<'SH'
#!/bin/bash
printf '%s\n' "${STUB_MODINFO:-/usr/lib/modules/x/updates/dkms/snd-hda-codec-cs8409.ko.zst}"
SH
cat >"$stub_bin/patch" <<'SH'
#!/bin/bash
printf 'patch %s\n' "$*" >>"$STUB_LOG"
cat >/dev/null
[[ ${STUB_PATCH_FAIL:-} == 1 ]] && exit 1
exit 0
SH
chmod +x "$stub_bin"/*

status=0
run_leaf() {
  local model="$1" pci="$2"
  shift 2
  rm -f "$calls"
  status=0
  env "$@" PATH="$stub_bin:$PATH" STUB_LOG="$calls" \
    OMARCHY_DMI_PRODUCT_NAME="$model" OMARCHY_LSPCI_NN="$pci" \
    OMARCHY_CS8409_SRC_DIR="$src" OMARCHY_CS8409_MODULES_DIR="$modules" \
    bash "$leaf" >/dev/null 2>&1 || status=$?
}

run_leaf 'MacBookPro14,2' '00:1f.3 0403: 8086:a170'
(( status == 0 )) || fail "an affected machine succeeds"
grep -Fq 'pkg-aur-add snd-hda-macbookpro-dkms-git' "$calls" ||
  fail "an affected machine installs the driver package"
grep -Fq 'patch -p1' "$calls" || fail "an unpatched source is patched before the rebuild"
grep -Fq 'dkms install --force -m snd-hda-macbookpro -v 0.1 -k 7.3.6-test' "$calls" ||
  fail "the module is rebuilt for each installed kernel"
pass "an affected machine installs, patches and rebuilds"

printf '# HDA_JACKTBL_LIST\nsnd-hda-codec-cs8409-y := cs8409.o\n' >"$src/makefiles/Makefile_cirrus"
run_leaf 'MacBookPro14,2' '00:1f.3 0403: 8086:a170'
(( status == 0 )) || fail "an already-patched machine succeeds"
! grep -Fq 'patch -p1' "$calls" || fail "a patched source is not patched twice"
pass "a patched source is left alone"

run_leaf 'MacBookPro11,5' '00:1f.3 0403: 8086:a170'
(( status == 0 )) || fail "an unaffected model succeeds"
[[ ! -s $calls ]] || fail "an unaffected model stays untouched"
run_leaf 'MacBookPro14,2' '00:00.0 0604: 106b:1801'
(( status == 0 )) || fail "T2 hardware succeeds without changes"
[[ ! -s $calls ]] || fail "real T2 hardware stays untouched"
pass "unaffected models and T2 hardware stay untouched"

printf 'snd-hda-codec-cs8409-y := cs8409.o\n' >"$src/makefiles/Makefile_cirrus"
run_leaf 'MacBookPro14,2' '00:1f.3 0403: 8086:a170' STUB_PKG_FAIL=1
(( status != 0 )) || fail "a package that cannot be installed fails the leaf"
! grep -Fq 'patch -p1' "$calls" || fail "nothing is patched when the package is missing"
pass "a package that cannot be installed fails the leaf"

run_leaf 'MacBookPro14,2' '00:1f.3 0403: 8086:a170' STUB_PATCH_FAIL=1
(( status != 0 )) || fail "a patch that does not apply fails the leaf"
pass "a patch that does not apply fails the leaf"

run_leaf 'MacBookPro14,2' '00:1f.3 0403: 8086:a170' \
  STUB_MODINFO="/usr/lib/modules/7.3.6-test/kernel/sound/hda/codecs/cirrus/snd-hda-codec-cs8409.ko.zst"
(( status != 0 )) || fail "a driver that did not replace the stock module fails the leaf"
pass "a driver that did not replace the stock module fails the leaf"
