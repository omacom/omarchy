#!/bin/bash

# Puts this checkout's idle core on PATH, not the installed one. CI builds it beforehand,
# since its VM has no Rust.
if command -v cargo >/dev/null; then
  (cd "$ROOT/cmd/omarchy-idle" && cargo build --quiet --release --locked --target-dir build/target) ||
    fail "Idle's core builds"
  # Tests that run at the same time build it too.
  _idle_core_tmp="$ROOT/cmd/omarchy-idle/build/.omarchy-idle-core.$$"
  install -m755 "$ROOT/cmd/omarchy-idle/build/target/release/omarchy-idle-core" "$_idle_core_tmp"
  mv -f "$_idle_core_tmp" "$ROOT/cmd/omarchy-idle/build/omarchy-idle-core"
  unset _idle_core_tmp
elif [[ ! -x $ROOT/cmd/omarchy-idle/build/omarchy-idle-core ]]; then
  fail "Idle's core needs Rust to build: install it, or build cmd/omarchy-idle/build/omarchy-idle-core elsewhere"
fi
export PATH="$ROOT/cmd/omarchy-idle/build:$PATH"
