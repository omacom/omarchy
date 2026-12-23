#!/bin/bash

# The initramfs is readable by whoever has the drive, so what
# omarchy-bluetooth-keyboard copies into it matters: the pairings of trusted
# keyboards and nothing else.

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

if (( EUID == 0 )); then
  skip "the install hook reads its fixture only as a user"
  exit 0
fi

tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT

adapter=/var/lib/bluetooth/00:00:00:00:00:01
state=$tmp/root$adapter
mkdir -p "$state/cache" "$tmp/build"
touch "$state/identity" "$state/settings"

device() {
  mkdir -p "$state/$1"
  printf '[General]\nName=%s\n%s\n' "$1" "$2" >"$state/$1/info"
  touch "$state/cache/$1"
}

# mkinitcpio's build functions, reduced to recording the pairing data added.
warning() { warned=1; }
plain() { :; }
map() { :; }
add_binary() { :; }
add_runscript() { runscript=1; }
add_file() {
  local dest=${2:-$1}
  [[ $dest != /var/lib/bluetooth/* ]] || printf "%s %s\n" "$dest" "$3" >>"$tmp/added"
}
BUILDROOT=$tmp/build
OMARCHY_BLUETOOTH_KEYBOARD_TEST_ROOT=$tmp/root

source "$ROOT/etc/initcpio/install/omarchy-bluetooth-keyboard"
omarchy_bluetooth_intel_firmware() { :; }

device mouse $'Appearance=0x03c2\nTrusted=true'
device headphones $'Class=0x240404\nTrusted=true'
device untrusted-keyboard $'Appearance=0x03c1\nTrusted=false'

warned=0 runscript=0
build
[[ ! -e $tmp/added ]] && (( warned && ! runscript )) ||
  fail "no trusted keyboard leaves Bluetooth out of the image" "$(cat "$tmp/added" 2>/dev/null)"
pass "no trusted keyboard leaves Bluetooth out of the image"

device le-keyboard $'Appearance=0x03c1\nTrusted=true'
device classic-keyboard $'Class=0x002540\nTrusted=true'

build
expected=$(printf "$adapter/%s 600\n" cache/classic-keyboard cache/le-keyboard classic-keyboard/info identity le-keyboard/info settings)
actual=$(LC_ALL=C sort "$tmp/added")
[[ $actual == "$expected" ]] ||
  fail "only trusted keyboards' pairings are carried, readable by root alone" "$(diff <(echo "$expected") <(echo "$actual"))"
pass "only trusted keyboards' pairings are carried, readable by root alone"
