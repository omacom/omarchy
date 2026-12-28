#!/bin/bash

# Puts this checkout's idle core on PATH, not the installed one. CI builds it beforehand,
# since its VM has no Go.
if command -v go >/dev/null; then
  mkdir -p "$ROOT/cmd/omarchy-idle/build"
  _idle_core_tmp="$ROOT/cmd/omarchy-idle/build/.omarchy-idle-core.$$"
  (cd "$ROOT/cmd/omarchy-idle" && CGO_ENABLED=0 go build -trimpath -o "$_idle_core_tmp" .) || {
    rm -f "$_idle_core_tmp"
    fail "Idle's core builds"
  }
  mv -f "$_idle_core_tmp" "$ROOT/cmd/omarchy-idle/build/omarchy-idle-core"
  unset _idle_core_tmp
elif [[ ! -x $ROOT/cmd/omarchy-idle/build/omarchy-idle-core ]]; then
  fail "Idle's core needs Go to build: install it, or build cmd/omarchy-idle/build/omarchy-idle-core elsewhere"
fi
export PATH="$ROOT/cmd/omarchy-idle/build:$PATH"
