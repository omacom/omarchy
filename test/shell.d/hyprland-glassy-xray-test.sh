#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

# Cached blur is the path Hyprland uses once a surface asks for xray.
grep -q 'xray = true' "$ROOT/default/hypr/glass.lua" ||
  fail "Glassy windows sample the cached blur"
pass "Glassy windows sample the cached blur"

grep -q 'xray = true' "$ROOT/default/hypr/toggles/bar-glassy.lua" ||
  fail "the Glassy bar samples the cached blur"
pass "the Glassy bar samples the cached blur"

grep -q 'xray = true' "$ROOT/default/hypr/toggles/dock-glassy.lua" ||
  fail "the Glassy dock samples the cached blur"
pass "the Glassy dock samples the cached blur"

grep -q 'omarchy-(bar|dock|notifications)' "$ROOT/default/hypr/toggles/window-glassy.lua" ||
  fail "always-mapped Glassy shell layers sample the cached blur"
grep -q 'xray = true' "$ROOT/default/hypr/toggles/window-glassy.lua" ||
  fail "always-mapped Glassy shell layers ask for xray"
pass "always-mapped Glassy shell layers sample the cached blur"
