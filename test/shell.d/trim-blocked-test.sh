#!/bin/bash

# omarchy-hw-trim-blocked decides who is offered TRIM, so it must stay quiet
# wherever TRIM already works or could never be turned on.

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT
mkdir -p "$test_tmp/bin"
printf '#!/bin/bash\necho "$ROOT_FS"\n' >"$test_tmp/bin/findmnt"
chmod +x "$test_tmp/bin/findmnt"

# blocked <uuid> <discards through the encryption> <discards on the disk> [root]
blocked() {
  local block=$test_tmp/block
  rm -rf "$block"
  mkdir -p "$block"/{disk/queue,disk/part,omarchy-test-root/{dm,queue,slaves}}
  echo "$1" >"$block/omarchy-test-root/dm/uuid"
  echo "$2" >"$block/omarchy-test-root/queue/discard_max_bytes"
  echo "$3" >"$block/disk/queue/discard_max_bytes"
  ln -s "$block/disk/part" "$block/omarchy-test-root/slaves/part"
  ROOT_FS=${4:-btrfs /dev/mapper/omarchy-test-root} OMARCHY_BLOCK_PATH=$block PATH="$test_tmp/bin:$PATH" \
    "$ROOT/bin/omarchy-hw-trim-blocked"
}

blocked CRYPT-LUKS2-abc-root 0 2199023255040 || fail "an SSD behind encryption that blocks TRIM is offered it"
pass "an SSD behind encryption that blocks TRIM is offered it"

! blocked CRYPT-LUKS2-abc-root 4294966784 2199023255040 || fail "TRIM that already gets through is left alone"
! blocked CRYPT-LUKS2-abc-root 0 0 || fail "a disk without TRIM is left alone"
! blocked CRYPT-LUKS1-abc-root 0 2199023255040 || fail "LUKS1, which cannot save the setting, is left alone"
! blocked CRYPT-LUKS2-abc-root 0 2199023255040 "btrfs /dev/nvme0n1p2" || fail "an unencrypted root is left alone"
pass "no offer where TRIM works already or cannot be turned on"
