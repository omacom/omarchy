#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"
source "$SHELL_TEST_DIR/boot-core.sh"

# A boot image's inputs include uki.conf, every device tree it names, and
# hardware IDs ukify embeds; tested directly in omarchy-boot-core.
run_boot_go_test '^TestUKIInputs$' \
  "uki.conf, device trees, and hardware IDs are part of a boot image's key"
