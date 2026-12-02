#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

# omarchy-refresh-limine rewrites Limine's config under the switch to
# systemd-boot's lock, and refuses while a switch is under way: the switch
# reads that config and the route to it while it runs.

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

mkdir -p "$test_tmp/bin" "$test_tmp/store"
printf '#!/bin/bash\nexec "$@"\n' >"$test_tmp/bin/sudo"
printf '#!/bin/bash\necho limine\n' >"$test_tmp/bin/omarchy-boot-backend"
printf '#!/bin/bash\necho limine-update >>"$CALLS"\n' >"$test_tmp/bin/limine-update"
printf '#!/bin/bash\necho limine-snapper-sync >>"$CALLS"\n' >"$test_tmp/bin/limine-snapper-sync"
chmod +x "$test_tmp/bin/"*

refresh() {
  : >"$test_tmp/calls"
  env PATH="$test_tmp/bin:$PATH" CALLS="$test_tmp/calls" OMARCHY_BOOT_STORE="$test_tmp/store" \
    OMARCHY_BOOT_SWITCH_LOCK="$test_tmp/switch.lock" OMARCHY_BOOT_SWITCH_LOCK_WAIT=1 \
    bash "$ROOT/bin/omarchy-refresh-limine" >"$test_tmp/out" 2>&1
}

printf 'format=2\nphase=switching\n' >"$test_tmp/store/state"
! refresh || fail "a refresh during a switch to systemd-boot is refused"
[[ ! -s $test_tmp/calls ]] && grep -q "under way" "$test_tmp/out" || fail "and changes nothing" "$(cat "$test_tmp/calls" "$test_tmp/out")"
pass "omarchy-refresh-limine refuses while a switch to systemd-boot is under way"

rm "$test_tmp/store/state"
exec 6>"$test_tmp/switch.lock"
flock 6
! refresh || fail "a refresh waits for the switch's lock"
[[ ! -s $test_tmp/calls ]] || fail "and runs nothing while it is held" "$(cat "$test_tmp/calls")"
flock -u 6
exec 6>&-
pass "omarchy-refresh-limine takes the switch's lock before it touches Limine"
