#!/bin/bash

# Puts this checkout's theme core on PATH, not the installed one. CI builds it beforehand,
# since its VM has no Go.
if command -v go >/dev/null; then
  mkdir -p "$ROOT/cmd/omarchy-theme/build"
  _theme_core_tmp="$ROOT/cmd/omarchy-theme/build/.omarchy-theme-core.$$"
  (cd "$ROOT/cmd/omarchy-theme" && CGO_ENABLED=0 go build -trimpath -o "$_theme_core_tmp" .) || {
    rm -f "$_theme_core_tmp"
    fail "Theme's core builds"
  }
  mv -f "$_theme_core_tmp" "$ROOT/cmd/omarchy-theme/build/omarchy-theme-core"
  unset _theme_core_tmp
elif [[ ! -x $ROOT/cmd/omarchy-theme/build/omarchy-theme-core ]]; then
  fail "Theme's core needs Go to build: install it, or build cmd/omarchy-theme/build/omarchy-theme-core elsewhere"
fi
export PATH="$ROOT/cmd/omarchy-theme/build:$ROOT/bin:$PATH"
