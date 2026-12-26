#!/bin/bash

# Puts this checkout's agents core on PATH, not the installed one. CI builds it beforehand,
# since its VM has no Go.
if command -v go >/dev/null; then
  mkdir -p "$ROOT/cmd/omarchy-agents/build"
  if ! (
    exec 9>"$ROOT/cmd/omarchy-agents/build/.build.lock"
    flock 9
    cd "$ROOT/cmd/omarchy-agents" &&
      tmp="build/.omarchy-agents-core.$$" &&
      CGO_ENABLED=0 go build -trimpath -o "$tmp" . &&
      mv -f "$tmp" build/omarchy-agents-core
  ); then
    fail "agents core builds"
  fi
elif [[ ! -x $ROOT/cmd/omarchy-agents/build/omarchy-agents-core ]]; then
  fail "agents core needs Go to build: install it, or build cmd/omarchy-agents/build/omarchy-agents-core elsewhere"
fi
export PATH="$ROOT/cmd/omarchy-agents/build:$PATH"

run_agents_go_test() {
  local pkg="$1" pattern="$2" description="$3"
  if ! command -v go >/dev/null; then
    skip "$description (Go unit tests run before VM boot)"
    return 0
  fi
  if output=$(cd "$ROOT/cmd/omarchy-agents" && go test -count=1 "$pkg" -run "$pattern" 2>&1); then
    pass "$description"
  else
    fail "$description" "$output"
  fi
}
