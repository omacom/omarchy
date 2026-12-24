#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

# The active session runs this as root without a password, so the names it takes
# are the boundary. A user namespace gives it EUID 0 without the powers.
if ! unshare -r true 2>/dev/null; then
  skip "the root half needs a user namespace"
  exit 0
fi

setup() { unshare -r bash "$ROOT/bin/omarchy-apply-app-setup" "$@" 2>&1; }

for args in "" "nope" "../chromium" "/etc/passwd" "chromium /etc" "mysql --privileged" "nordvpn docker"; do
  read -ra list <<<"$args"
  if output=$(setup "${list[@]}"); then
    fail "app setup takes one known name" "$args: $output"
  fi
  [[ $output == Usage:* || $output == *"has no system setup" ]] || fail "app setup refuses before doing anything" "$args: $output"
done
pass "app setup takes one known name and refuses the rest before doing anything"

# Every name an installer passes exists.
while read -r name; do
  grep -Eq "^(.* \\| )?$name( \\| .*)?\\)" "$ROOT/bin/omarchy-apply-app-setup" || fail "every installer names a known setup" "$name"
done < <(grep -hoP '^\s*omarchy-apply-app-setup \K[a-z0-9-]+' "$ROOT"/bin/omarchy-install-*
  sed -n 's/^options=(\(.*\))/\1/p' "$ROOT/bin/omarchy-install-docker-dbs" | tr -d '"' | tr ' A-Z' '\na-z')
pass "every installer names a known setup"

# An administrator's Firefox policies survive a setup nobody typed a password for.
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
printf '{"policies":{"BlockAboutConfig":true,"DontCheckDefaultBrowser":false}}\n' >"$tmp/policies.json"
unshare -r bash -c '
  source "$1/install/helpers/browser-policy.sh"
  source <(sed -n "/^setup_firefox_policies()/,/^}/p" "$1/bin/omarchy-apply-app-setup")
  OMARCHY_PATH=$1 setup_firefox_policies "$2"
' _ "$ROOT" "$tmp"
[[ $(jq -c '.policies | [.BlockAboutConfig, .DontCheckDefaultBrowser, .DisableAppUpdate]' "$tmp/policies.json") == "[true,false,true]" ]] ||
  fail "Omarchy's Firefox policies go in beside an administrator's" "$(cat "$tmp/policies.json")"
pass "Omarchy's Firefox policies go in beside an administrator's"
