#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"
source "$SHELL_TEST_DIR/boot-core.sh"

# Restore commit, cancel, and page-size-aware swap hibernation detection live in
# omarchy-boot-core.
run_boot_go_test '^TestRestoreCommitAndCancel$' \
  "restore commit, Secure Boot state cleanup, and cancel hibernation block removal"
run_boot_go_test '^TestSwapHoldsHibernationImage$' \
  "hibernated swapfiles report an image cleanly for 4 KiB, 16 KiB, and 64 KiB pages"
