#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

if ! unshare -Ur true 2>/dev/null; then
  skip "T3 Code root checks need unprivileged user namespaces"
  exit 0
fi

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

# An empty PATH keeps a missing guard from reaching the installed helper or package manager.
for installer in omarchy-install-ai-t3-code omarchy-install-t3code-app; do
  status=0
  output=$(unshare -Ur env -i HOME="$test_tmp" PATH="$test_tmp" /bin/bash "$ROOT/bin/$installer" stable 2>&1) || status=$?
  if (( status != 1 )) || [[ $output != "Run this command as your desktop user, without sudo." ]]; then
    fail "$installer refuses root at its entrypoint" "exit $status, output: $output"
  fi
  pass "$installer refuses root before package or vendor work"
done
