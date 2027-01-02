#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

require_command magick
require_quickshell "app icon test"

TMPDIR=$(mktemp -d)
qml_fixture_scratch
trap 'qml_fixture_cleanup; rm -rf "$TMPDIR"' EXIT

# One-pixel black stripes, across the top half and down the bottom one, for each
# size a 40-pixel icon covers at the scale the test compositor happens to run.
for size in 40 50 60 80; do
  {
    printf '<svg xmlns="http://www.w3.org/2000/svg" width="%d" height="%d" viewBox="0 0 %d %d"><rect width="100%%" height="100%%" fill="#fff"/>' "$size" "$size" "$size" "$size"
    for (( at = 0; at < size; at += 2 )); do
      printf '<rect x="%d" width="1" height="%d"/>' "$at" "$(( size / 2 ))"
    done
    for (( at = size / 2; at < size; at += 2 )); do
      printf '<rect y="%d" width="%d" height="1"/>' "$at" "$size"
    done
    printf '</svg>'
  } >"$TMPDIR/$size.svg"
done

export ICONS="$TMPDIR" GRAB="$TMPDIR/grab.png"
run_qml_fixture app-icon-image "an app icon loads and draws" Ui Commons

size=$(jq .pixels "$QML_FIXTURE_TMP/result.json")
black=$(( 3 * (size / 2 * (size / 2) + (size / 2 + 1) / 2 * size) ))
drawn=$(magick "$GRAB" -alpha off -depth 8 -format %c histogram:info:-)
if (( $(wc -l <<<"$drawn") != 2 )) || ! grep -Eq "^ *$black: .*#000000" <<<"$drawn"; then
  fail "an app icon starting partway into a pixel keeps its pixels unblended" "$drawn"
fi
pass "an app icon starting partway into a pixel keeps its pixels unblended"
