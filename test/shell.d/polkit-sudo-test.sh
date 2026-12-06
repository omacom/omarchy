#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

require_quickshell "polkit sudo dialog test"

export OMARCHY_SUDO_TEST_DIR=$(mktemp -d)
trap 'rm -rf "$OMARCHY_SUDO_TEST_DIR"' EXIT
mkfifo "$OMARCHY_SUDO_TEST_DIR/typed" "$OMARCHY_SUDO_TEST_DIR/cancelled" "$OMARCHY_SUDO_TEST_DIR/face"
readers=()
for name in typed cancelled face; do
  timeout 30 cat "$OMARCHY_SUDO_TEST_DIR/$name" >"$OMARCHY_SUDO_TEST_DIR/$name.out" &
  readers+=($!)
done

run_qml_fixture polkit-sudo "a sudo with no terminal gets the polkit card, the key only when armed, and its answer over the FIFO" Ui Commons

wait "${readers[@]}"
[[ $(cat "$OMARCHY_SUDO_TEST_DIR/typed.out") == $'ok\nhunter2' ]] || fail "a typed password reaches the askpass" "$(cat "$OMARCHY_SUDO_TEST_DIR/typed.out")"
[[ $(cat "$OMARCHY_SUDO_TEST_DIR/cancelled.out") == "cancel" ]] || fail "cancel tells the askpass to end the sudo" "$(cat "$OMARCHY_SUDO_TEST_DIR/cancelled.out")"
[[ $(cat "$OMARCHY_SUDO_TEST_DIR/face.out") == "ok" ]] || fail "the Copilot key answers an armed sudo with nothing" "$(cat "$OMARCHY_SUDO_TEST_DIR/face.out")"
pass "the sudo dialog's answers reach the askpass"
