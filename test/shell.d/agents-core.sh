#!/bin/bash

source "$(dirname -- "${BASH_SOURCE[0]}")/core.sh"
use_core omarchy-agents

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
