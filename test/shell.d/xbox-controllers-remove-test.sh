#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

if ! unshare --user --map-root-user --mount true 2>/dev/null; then
  skip "no unprivileged mount namespace for Xbox controller removal"
  exit 0
fi

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT
mkdir "$test_tmp/modprobe.d" "$test_tmp/modules-load.d"

export -f fail pass
unshare --user --map-root-user --mount bash -euo pipefail -s -- "$test_tmp" <<'NAMESPACE'
mount --bind "$1/modprobe.d" /etc/modprobe.d
mount --bind "$1/modules-load.d" /etc/modules-load.d

# Keep package operations off the live system while exercising real file operations.
sudo() { "$@"; }
pacman() { :; }
omarchy-pkg-present() { return 1; }
export -f sudo pacman omarchy-pkg-present
export PATH="$ROOT/bin:$PATH"

remover="$ROOT/bin/omarchy-remove-gaming-xbox-controllers"
legacy=/etc/modprobe.d/blacklist-xpad.conf
marker=/etc/modules-load.d/xpadneo.conf

printf 'hid_xpadneo\n' >"$marker"
printf 'blacklist xpad\n# local settings\n' >"$legacy"
"$remover" </dev/null >/dev/null
[[ -f $legacy && $(<"$legacy") == $'blacklist xpad\n# local settings' && ! -e $marker ]] ||
  fail "removing Xbox support preserves a customized xpad blacklist"

printf 'blacklist xpad\n' >"$legacy"
"$remover" </dev/null >/dev/null
[[ -f $legacy ]] || fail "an identical blacklist survives without an Xbox installer footprint"

printf 'hid_xpadneo\n' >"$marker"
"$remover" </dev/null >/dev/null
[[ ! -e $legacy && ! -e $marker ]] ||
  fail "removing Xbox support clears the legacy installer blacklist"
pass "Xbox controller removal clears only the legacy installer blacklist"
NAMESPACE
