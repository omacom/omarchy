#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT
export HOME="$test_tmp" HERMES_HOME="$test_tmp/.hermes" PATH="$test_tmp:$PATH"
theme="$HOME/.local/state/omarchy/current/theme"
profile="$HERMES_HOME/profiles/work"
skin="$profile/skins/omarchy.yaml"
mkdir -p "$theme" "$profile"
ln -s /usr/bin/false "$test_tmp/omarchy-install-hermes-cli"
printf 'name: omarchy\ncolors:\n  accent: "#112233"\n' >"$theme/hermes.yaml"
echo work >"$HERMES_HOME/active_profile"
printf 'display:\n  skin: omarchy\n' >"$profile/config.yaml"

"$ROOT/bin/omarchy-theme-set-hermes" --activate
cmp "$theme/hermes.yaml" "$skin" || fail "Hermes publishes to an active profile without a root config"
pass "Hermes publishes to an active profile without a root config"

mkdir -p "$HERMES_HOME/hermes-agent"
touch "$HERMES_HOME/hermes-agent/.hermes-bootstrap-complete"
ln -s /usr/bin/false "$test_tmp/sleep"
rm "$skin"
"$ROOT/bin/omarchy-theme-set-hermes" --wait || fail "Hermes waits despite a ready active profile"
cmp "$theme/hermes.yaml" "$skin" || fail "Hermes publishes after bootstrap"

mkdir -p "$HERMES_HOME/profiles/archive"
touch "$HERMES_HOME/profiles/archive/skins"
rm "$skin"
"$ROOT/bin/omarchy-theme-set-hermes" --activate || fail "an inactive profile blocked activation"
cmp "$theme/hermes.yaml" "$skin" || fail "Hermes skipped the writable profile"
pass "an unwritable inactive profile does not block activation"

rm "$skin" "$HERMES_HOME/skins/omarchy.yaml"
rmdir "$HERMES_HOME/skins"
touch "$HERMES_HOME/skins"
"$ROOT/bin/omarchy-theme-set-hermes" --activate || fail "an unconfigured root blocked profile activation"
cmp "$theme/hermes.yaml" "$skin" || fail "Hermes skipped the only configured profile"

rm "$skin"
touch "$HERMES_HOME/config.yaml"
if "$ROOT/bin/omarchy-theme-set-hermes" --activate; then
  fail "Hermes reports a blocked root skin directory"
fi
cmp "$theme/hermes.yaml" "$skin" || fail "a root skin failure skips no writable profile"
pass "Hermes updates profiles even when the root skin cannot be written"
