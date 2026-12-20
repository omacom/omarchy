#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

hyphenated=$(find "$ROOT/shell/plugins" -type d -name '*-*' -print)
[[ -z $hyphenated ]] || fail "first-party plugin directories use QML module names without hyphens" "$hyphenated"
pass "first-party plugin directories use QML module names without hyphens"

[[ -f $ROOT/shell/plugins/image_picker/manifest.json ]] || fail "the image picker plugin stays discoverable"
[[ -f $ROOT/shell/plugins/local_models/manifest.json ]] || fail "the local models plugin stays discoverable"
[[ -f $ROOT/shell/plugins/services/remote_session/manifest.json ]] || fail "the remote session plugin stays discoverable"
pass "renamed first-party plugins keep their manifests"
