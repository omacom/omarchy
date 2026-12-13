#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

# A boot image's inputs include uki.conf and every device tree it names, so a
# changed tree reaches the next boot (boot-sync-test.sh has the sync rebuild
# the published image).

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

awk '
  /^[a-z_]+\(\) \{/ { copying = 1 }
  copying { print }
  /^}/ { copying = 0 }
' "$ROOT/bin/omarchy-boot-sync" >"$test_tmp/functions"

inputs() {
  bash -c 'set -euo pipefail; source "$1/functions"; UKI_CONFIG=$1/uki.conf HWIDS=$1/hwids
    omarchy-hw-aarch64() { false; }; uki_inputs | sha256sum' _ "$test_tmp"
}

none=$(inputs) || fail "no uki.conf is no input"

mkdir -p "$test_tmp/dtbs"
printf 'tree-1\n' >"$test_tmp/dtbs/x1e80100-laptop.dtb"
printf '[UKI]\nDeviceTree=%s/dtbs/x1e80100-laptop.dtb\n' "$test_tmp" >"$test_tmp/uki.conf"
first=$(inputs)
[[ $first != "$none" ]] || fail "a uki.conf changes the key"

printf 'tree-2\n' >"$test_tmp/dtbs/x1e80100-laptop.dtb"
second=$(inputs)
[[ $second != "$first" ]] || fail "a changed device tree changes the key"

printf 'tree-2\n' >"$test_tmp/dtbs/other.dtb"
printf '[UKI]\nDeviceTreeAuto=%s/dtbs/x1e80100-laptop.dtb %s/dtbs/other.dtb\n' "$test_tmp" "$test_tmp" >"$test_tmp/uki.conf"
third=$(inputs)
printf 'tree-3\n' >"$test_tmp/dtbs/other.dtb"
[[ $(inputs) != "$third" ]] || fail "every tree a list names counts"

pass "uki.conf and the device trees it names are part of a boot image's key"

# ukify reads the hardware IDs of the machine's architecture whether or not
# uki.conf names them, through symlinks too, and uki.conf can name a directory.
mkdir -p "$test_tmp/hwids/x64" "$test_tmp/vendor"
printf '{"name":"a"}\n' >"$test_tmp/hwids/x64/a.json"
before=$(inputs) || fail "uki_inputs runs"
printf '{"name":"b"}\n' >"$test_tmp/hwids/x64/a.json"
after=$(inputs) || fail "uki_inputs runs"
[[ $after != "$before" ]] || fail "a changed hardware ID changes the key"
printf '{"name":"c"}\n' >"$test_tmp/vendor/c.json"
ln -s "$test_tmp/vendor/c.json" "$test_tmp/hwids/x64/c.json"
before=$(inputs) || fail "uki_inputs runs"
printf '{"name":"d"}\n' >"$test_tmp/vendor/c.json"
after=$(inputs) || fail "uki_inputs runs"
[[ $after != "$before" ]] || fail "a changed hardware ID behind a symlink changes the key"
mkdir -p "$test_tmp/named"
printf '{"name":"e"}\n' >"$test_tmp/named/e.json"
printf '[UKI]\nHWIDs=%s/named\n' "$test_tmp" >"$test_tmp/uki.conf"
before=$(inputs) || fail "uki_inputs runs"
printf '{"name":"f"}\n' >"$test_tmp/named/e.json"
after=$(inputs) || fail "uki_inputs runs"
[[ $after != "$before" ]] || fail "a changed file in a directory uki.conf names changes the key"
pass "the hardware IDs ukify embeds are part of a boot image's key"
