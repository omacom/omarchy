#!/bin/bash

# The patched package and the vendor package both provide 'once'. Only the
# concrete once-rootless package is safe to use with the new user service.
set -euo pipefail

legacy_once() {
  echo "Legacy ONCE is installed or enabled. Export and verify its applications before migrating engines." >&2
  echo "An existing ONCE deployment needs an explicit backup/restore migration. Its service and Docker data were left unchanged." >&2
  exit 69
}

query_failed() {
  echo "Cannot verify the installed ONCE package; no changes were made." >&2
  exit 1
}

if systemctl is-active --quiet once-background.service || systemctl is-enabled --quiet once-background.service; then
  legacy_once
fi

installed=$(pacman -Qq) || query_failed
for dependency in once-bin once; do
  if [[ $dependency == "once" ]] && grep -Fxq once-rootless <<<"$installed"; then
    continue
  fi
  # -T reports an unsatisfied dependency with 127, not a database failure.
  if pacman -T "$dependency" >/dev/null; then
    legacy_once
  elif (( $? != 127 )); then
    query_failed
  fi
done
