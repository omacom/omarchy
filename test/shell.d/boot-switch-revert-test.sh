#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"
source "$SHELL_TEST_DIR/boot-core.sh"

# Bootloader switch, revert, ESP backup/restore, GPT preflight, trial/confirm
# promotion, finalize checkpoints, and fstab store entry logic live in
# omarchy-boot-core.
run_boot_go_test '^(TestBackupAndRestoreESP|TestFilterBootOrderAndRegisterTrial|TestConfirmStaleBootCurrentAndTrialBootID|TestFinalizeStepsAndRecoverySnapshotReuse|TestPreflightGPT|TestInstallFreshAndRevert|TestFinalizeCheckpointWriteFailuresProtectLimine|TestRevertTransactionRetainsStoreOnFailure|TestRegisterTrialRequiresBootOrderAndQueueReportPropagatesErrors|TestSwitchLockSerializationAndCheckCmdlineEdgeCases|TestStoreFstabEntry|TestCmdlineBaseWithoutManagedDuplicates|TestMkinitcpioHooksPreflightAndFinalize)$' \
  "omarchy-boot-switch preflight, install, trial, confirm, finalize, and revert invariants"
