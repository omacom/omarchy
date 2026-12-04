#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

mise=/home/user/.local/share/mise

# What a shell looks like after `mise activate` with python and go pinned
# globally: mise's installs and shims ahead of /usr/bin, and GOROOT into mise.
# JAVA_HOME points at a system JDK the user chose, which must survive.
env=$(
  MISE_DATA_DIR=$mise \
    PATH="$mise/installs/python/latest/bin:$mise/shims:/usr/local/bin:/usr/bin:$mise/installs/go/latest/bin:/opt/bin" \
    GOROOT=$mise/installs/go/latest GOBIN=$mise/installs/go/latest/bin JAVA_HOME=/usr/lib/jvm/default \
    "$ROOT/bin/omarchy-cmd-system-toolchain" /usr/bin/env
)

path=$(sed -n 's/^PATH=//p' <<<"$env")
[[ $path == "/usr/local/bin:/usr/bin:/opt/bin" ]] ||
  fail "system-toolchain drops every mise entry from PATH and keeps the rest in order" "$path"
pass "system-toolchain drops every mise entry from PATH and keeps the rest in order"

path=$(
  MISE_DATA_DIR=$mise MISE_SHIMS_DIR=/home/user/.local/bin/mise-shims \
    PATH="/home/user/.local/bin/mise-shims:/usr/bin:/home/user/.local/bin" \
    "$ROOT/bin/omarchy-cmd-system-toolchain" printenv PATH
)
[[ $path == "/usr/bin:/home/user/.local/bin" ]] ||
  fail "system-toolchain drops a MISE_SHIMS_DIR outside mise's data dir" "$path"
pass "system-toolchain drops a MISE_SHIMS_DIR outside mise's data dir"

if grep -qE '^(GOROOT|GOBIN)=' <<<"$env"; then
  fail "system-toolchain unsets GOROOT and GOBIN that point into mise" "$env"
fi
grep -Fxq 'JAVA_HOME=/usr/lib/jvm/default' <<<"$env" ||
  fail "system-toolchain keeps a JAVA_HOME outside mise" "$env"
pass "system-toolchain unsets only the toolchain variables that point into mise"
