#!/bin/bash

set -euo pipefail

source "$(dirname "${BASH_SOURCE[0]}")/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT
stubs="$test_tmp/bin"
launchers="$test_tmp/home/.local/share/applications"
offer="$launchers/Google Services.desktop"
mkdir -p "$stubs" "$launchers"

cat >"$stubs/omarchy-webapp-install" <<'STUB'
#!/bin/bash
[[ $1 != "${FAIL_APP:-}" ]] || exit 1
touch "$HOME/.local/share/applications/$1.desktop"
STUB
chmod +x "$stubs"/*

install_google() {
  HOME="$test_tmp/home" PATH="$stubs:$ROOT/bin:$PATH" OMARCHY_PATH="$ROOT" "$ROOT/bin/omarchy-install-service-google" >/dev/null 2>&1
}

cp "$ROOT/default/applications/Google Services.desktop" "$offer"
FAIL_APP="Google Meet" install_google && fail "a failed app fails the install"
[[ -f $offer ]] || fail "a failed install keeps the launcher to try again"
pass "a failed install keeps the launcher to try again"

install_google || fail "the bundle installs"
[[ ! -e $offer ]] || fail "the launcher removes itself once the apps are in"
[[ -f "$launchers/Gmail.desktop" && -f "$launchers/Google Slides.desktop" ]] || fail "the bundle installs"
pass "the launcher gives way to the apps it installs"
