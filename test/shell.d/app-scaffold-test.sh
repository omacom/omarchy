#!/bin/bash

set -euo pipefail
test_file=$(realpath -e -- "${BASH_SOURCE[0]}")
source "${test_file%/*}/base-test.sh"

tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
scaffold=$ROOT/default/agents/skills/omarchy-make-app/scaffold

reject() {
  local dir
  dir=$(mktemp -d "$tmp/XXXXXX")
  if (cd "$dir" && python3 "$scaffold" "$@" --no-build); then
    fail "scaffold accepted $*"
  fi
  [[ -z $(ls -A "$dir") ]] || fail "scaffold left files after rejecting $*"
}

reject test
reject preinstall
reject cards "   "
reject cards Flash Cards
reject cards --no-buid
reject cards "--no-build "
(cd "$tmp" && mkdir valid && cd valid && python3 "$scaffold" flash-cards "Flash Cards" --no-build)
[[ -x $tmp/valid/bin/test && -f $tmp/valid/share/flash-cards.desktop ]] || fail "missing starter files"
for label in "-40°C" "-h"; do
  dir=$(mktemp -d "$tmp/XXXXXX")
  (cd "$dir" && python3 "$scaffold" temp-converter "$label" --no-build)
  grep -Fxq "Name=$label" "$dir/share/temp-converter.desktop" || fail "lost display name $label"
done
pass "app scaffolding validates arguments before writing a project"
