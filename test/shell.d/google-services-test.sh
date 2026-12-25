#!/bin/bash

set -euo pipefail

source "$(dirname "${BASH_SOURCE[0]}")/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT
stubs="$test_tmp/bin"
launchers="$test_tmp/home/.local/share/applications"
offer="$launchers/Google Services.desktop"
mkdir -p "$stubs" "$launchers"

printf '#!/bin/bash\nexit "${GUM_STATUS:-0}"\n' >"$stubs/gum"
cat >"$stubs/omarchy-webapp-install" <<'STUB'
#!/bin/bash
[[ $1 != "${FAIL_APP:-}" ]] || exit 1
touch "$HOME/.local/share/applications/$1.desktop"
STUB
chmod +x "$stubs"/*

install_google() {
  HOME="$test_tmp/home" PATH="$stubs:$ROOT/bin:$PATH" OMARCHY_PATH="$ROOT" "$ROOT/bin/omarchy-install-service-google" "$@" >/dev/null 2>&1
}

cp "$ROOT/default/applications/Google Services.desktop" "$offer"
GUM_STATUS=1 install_google --ask && status=0 || status=$?
(( status == 130 )) || fail "declining closes the window as a cancellation" "exit status was $status"
[[ $(ls "$launchers") == "Google Services.desktop" ]] || fail "declining installs nothing and keeps the launcher"
pass "declining Google Services installs nothing and keeps the launcher"

FAIL_APP="Google Meet" install_google --ask && fail "a failed app fails the install"
[[ -f $offer ]] || fail "a failed install keeps the launcher to try again"
pass "a failed install keeps the launcher to try again"

install_google --ask || fail "accepting installs the apps"
[[ ! -e $offer ]] || fail "the launcher removes itself once the apps are in"
[[ -f "$launchers/Gmail.desktop" && -f "$launchers/Google Slides.desktop" ]] || fail "accepting installs the apps"
pass "accepting installs the apps and removes the launcher"
