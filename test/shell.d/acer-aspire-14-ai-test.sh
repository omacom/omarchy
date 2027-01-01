#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

leaf=hardware/acer/fix-acer-aspire-14-ai-speakers.sh

omarchy-hw-aarch64-qualcomm() { [[ $platform == "aarch64-qualcomm" ]]; }
omarchy-hw-match() { [[ $model == *"$1"* ]]; }
omarchy-pkg-add() { printf '%s:%s\n' "${OMARCHY_PKG_DEFER:-0}" "$*"; }

check_audio() {
  local platform=$1 model=$2 expected=$3 actual

  actual=$(source "$ROOT/install/$leaf")
  [[ $actual == "$expected" ]] || fail "audio package for $model on $platform" "$actual"
}

check_audio aarch64-qualcomm "Aspire A14-11M" "1:acer-aspire-14-ai-audio"
check_audio aarch64-qualcomm "Aspire A16-11M" ""
check_audio x86 "Aspire A14-11M" ""
pass "audio leaf defers topology only on Qualcomm Aspire A14-11M"

source "$ROOT/install/helpers/logging.sh"
platform=""
omarchy_leaf_platform "$leaf" platform || fail "$leaf registered in omarchy_leaf_platform"
[[ $platform == "aarch64-qualcomm" ]] || fail "$leaf maps to aarch64-qualcomm" "$platform"
pass "audio leaf maps to aarch64-qualcomm in logging.sh"
