#!/bin/bash

# use_core <name> puts this checkout's cmd/<name> on PATH, not the installed one, and its commands. CI builds it beforehand,
# since its VM has no Go. With --tests, its test program is there too, as <name>.test.
use_core() {
  local build="$ROOT/cmd/$1/build" part
  if command -v go >/dev/null; then
    mkdir -p "$build"
    part="$build/.$1.$$"
    if (cd "$build/.." && MISE_SHIMS_FALLBACK_TO_INSTALLED="${MISE_SHIMS_FALLBACK_TO_INSTALLED:-1}" CGO_ENABLED=0 go build -trimpath -o "$part" .); then
      mv -f "$part" "$build/$1-core"
    else
      rm -f "$part"
      fail "$1-core builds"
    fi
    if [[ ${2:-} == "--tests" ]]; then
      (cd "$build/.." && MISE_SHIMS_FALLBACK_TO_INSTALLED="${MISE_SHIMS_FALLBACK_TO_INSTALLED:-1}" go test -c -o "$part" . && mv -f "$part" "$build/$1.test") || fail "The test program of $1 builds"
    fi
  elif [[ ! -x $build/$1-core ]]; then
    fail "$1-core needs Go to build: install it, or build cmd/$1/build/$1-core elsewhere"
  fi
  export PATH="$build:$ROOT/bin:$PATH"
}
