#!/bin/bash

# Puts this checkout's Circle core on PATH, not the installed one. CI builds it beforehand,
# since its VM has no Go.
if command -v go >/dev/null; then
  (cd "$ROOT/circle" && CGO_ENABLED=0 go build -trimpath -o build/omarchy-circle-core .) || fail "Circle's core builds"
elif [[ ! -x $ROOT/circle/build/omarchy-circle-core ]]; then
  fail "Circle's core needs Go to build: install it, or build circle/build/omarchy-circle-core elsewhere"
fi
export PATH="$ROOT/circle/build:$PATH"
