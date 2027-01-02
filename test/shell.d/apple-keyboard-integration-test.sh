#!/bin/bash

set -euo pipefail
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"
source "$ROOT/install/helpers/apple-spi-keyboard.sh"

test_dir=$(mktemp -d)
trap 'rm -rf "$test_dir"' EXIT
overrides="$test_dir/local-overrides.quirks"
printf '%s\n%s\n%s' '[Existing User Override]' 'MatchName=Apple SPI Keyboard' 'AttrKeyboardIntegration=external' >"$overrides"
cp -- "$overrides" "$test_dir/original"

# Run the real merge against a writable fixture.
sudo() {
  "$@"
}

install_apple_spi_keyboard_quirk "$test_dir"
install_apple_spi_keyboard_quirk "$test_dir"

[[ $(grep -cxF '[Omarchy MacBookPro13,3 SPI Keyboard]' "$overrides") == 1 ]] ||
  fail 'installing the quirk twice adds one section'
grep -qxF 'AttrKeyboardIntegration=internal' "$overrides" ||
  fail 'the installed section marks the keyboard as internal'
tail -n 3 "$overrides" | cmp -s "$test_dir/original" - ||
  fail 'the existing user quirk keeps precedence and is preserved byte for byte'
pass 'installing the keyboard quirk twice adds one section before existing user settings'

(
  umask 077
  install_apple_spi_keyboard_quirk "$test_dir/fresh"
)
[[ $(stat -c %a "$test_dir/fresh") == 755 && $(stat -c %a "$test_dir/fresh/local-overrides.quirks") == 644 ]] ||
  fail 'the session can read a newly created override under a restrictive umask'
pass 'a newly created libinput override is readable by the session'
