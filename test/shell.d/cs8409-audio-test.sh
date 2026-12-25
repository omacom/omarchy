#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"
source "$ROOT/install/helpers/logging.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

mkdir "$test_tmp/bin" "$test_tmp/dmi"
sed "s|/sys/class/dmi/id/|$test_tmp/dmi/|g" \
  "$ROOT/install/hardware/apple/fix-cs8409-audio.sh" > "$test_tmp/leaf.sh"
sed "s|/sys/class/dmi/id/|$test_tmp/dmi/|g" \
  "$ROOT/bin/omarchy-hw-match" > "$test_tmp/bin/omarchy-hw-match"
cat > "$test_tmp/bin/omarchy-pkg-add" <<'SH'
#!/bin/bash
printf '%s\n' "$@" >> "$PACKAGE_LOG"
SH
chmod +x "$test_tmp/bin/omarchy-hw-match" "$test_tmp/bin/omarchy-pkg-add"
export PATH="$test_tmp/bin:$PATH" PACKAGE_LOG="$test_tmp/packages"

run_logged "$test_tmp/leaf.sh" > "$test_tmp/install.log" ||
  fail "CS8409 setup continues without DMI" "$(cat "$test_tmp/install.log")"
printf 'MacBookPro14,20\n' > "$test_tmp/dmi/product_name"
run_logged "$test_tmp/leaf.sh" >> "$test_tmp/install.log"
[[ ! -e $PACKAGE_LOG ]] || fail "CS8409 setup skips other hardware"

printf 'MacBookPro14,2\n' > "$test_tmp/dmi/product_name"
run_logged "$test_tmp/leaf.sh" >> "$test_tmp/install.log"
grep -qxF snd-hda-macbookpro-dkms-git "$PACKAGE_LOG" ||
  fail "CS8409 setup requests the driver on a supported MacBook"
pass "CS8409 setup requests the driver only for matching DMI"
