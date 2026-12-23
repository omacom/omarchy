#!/bin/bash

set -euo pipefail

repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
config_file="$repo_root/config/owe/config.toml"

fail() {
  echo "FAIL: $1" >&2
  exit 1
}

[[ -f $config_file ]] || fail "missing $config_file"
grep -qxF '[pause]' "$config_file" || fail "config/owe/config.toml missing [pause] section"
grep -qxF 'occupied_workspace = true' "$config_file" || fail "config/owe/config.toml missing occupied_workspace = true"

echo "PASS: owe-config-test"
