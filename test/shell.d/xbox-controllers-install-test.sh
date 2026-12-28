#!/bin/bash

set -euo pipefail

source "$(dirname "$0")/base-test.sh"

test_dir=$(mktemp -d)
trap 'rm -rf "$test_dir"' EXIT

# Every way to change the system is recorded rather than performed.
mkdir -p "$test_dir/bin"
for command in sudo pkexec usermod gum omarchy-apply-app-setup omarchy-pkg-add omarchy-pkg-add-curated; do
  printf '#!/bin/bash\necho "%s $*" >>"%s"\n' "$command" "$test_dir/calls" >"$test_dir/bin/$command"
done
chmod +x "$test_dir/bin"/*

PATH="$test_dir/bin:$ROOT/bin:$PATH" bash "$ROOT/bin/omarchy-install-gaming-xbox-controllers" >/dev/null

# A controller is reached through systemd's 70-uaccess.rules, which ACLs every
# ID_INPUT_JOYSTICK device to the seat's active user. Membership of `input`
# would instead grant read access to every input device including the keyboard,
# which is what migration 1787865477 removed from the default install.
[[ $(<"$test_dir/calls") == "omarchy-apply-app-setup xbox-controllers" ]] ||
  fail "the installer only runs the fixed setup, with no group, prompt or sudo" "$(<"$test_dir/calls")"
pass "the installer only runs the fixed setup, with no group, prompt or sudo"
