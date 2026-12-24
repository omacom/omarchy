#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

mkdir -p "$test_tmp/bin"
printf '#!/bin/bash\nexec "$@"\n' >"$test_tmp/bin/sudo"
printf '#!/bin/bash\n[[ -z ${MISSING_PACKAGE:-} || " $* " != *" $MISSING_PACKAGE "* ]]\n' >"$test_tmp/bin/omarchy-pkg-present"
chmod +x "$test_tmp/bin"/*

export OMARCHY_1PASSWORD_ALLOWED_BROWSERS="$test_tmp/etc/1password/custom_allowed_browsers"
allowed=$OMARCHY_1PASSWORD_ALLOWED_BROWSERS

apply() {
  PATH="$test_tmp/bin:$PATH" "$ROOT/bin/omarchy-apply-1password-browsers"
}

for package in 1password zen-browser-bin; do
  MISSING_PACKAGE=$package apply
  [[ ! -e $allowed ]] || fail "1Password's allowed browsers stay untouched without $package"
done
pass "Zen is only allowed when it and 1Password are both installed"

apply
[[ $(<"$allowed") == "zen-bin" ]] || fail "Zen is allowed when there is no list yet" "$(<"$allowed")"
pass "Zen is allowed when there is no list yet"

printf 'librewolf\nhelium' >"$allowed"
apply
apply
[[ $(<"$allowed") == $'librewolf\nhelium\nzen-bin' ]] || fail "Zen joins a hand-written list once" "$(<"$allowed")"
pass "Zen joins a hand-written list once, on a line of its own"

# The installer writes under /usr/share, so nothing it hands sudo runs here.
mkdir "$test_tmp/installer"
printf '#!/bin/bash\nexit 0\n' >"$test_tmp/installer/sudo"
printf '#!/bin/bash\nexit 1\n' >"$test_tmp/installer/omarchy-runs-browser"
printf '#!/bin/bash\necho "${0##*/}" >>"%s"\n' "$test_tmp/calls" >"$test_tmp/installer/omarchy-pkg-add"
cp "$test_tmp/installer/omarchy-pkg-add" "$test_tmp/installer/omarchy-apply-1password-browsers"
cp "$test_tmp/installer/sudo" "$test_tmp/installer/setsid"
cp "$test_tmp/installer/sudo" "$test_tmp/installer/omarchy-restart-browser"
chmod +x "$test_tmp/installer"/*

PATH="$test_tmp/installer:$PATH" "$ROOT/bin/omarchy-install-service-1password" >/dev/null
[[ $(<"$test_tmp/calls") == $'omarchy-pkg-add\nomarchy-apply-1password-browsers' ]] ||
  fail "Installing 1Password allows Zen once the package is there" "$(<"$test_tmp/calls")"
pass "Installing 1Password allows Zen once the package is there"
