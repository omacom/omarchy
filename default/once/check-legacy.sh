#!/bin/bash

# Run before either installing ONCE or moving the Docker store it may manage.
# Exit 75 leaves the transfer pending; a failed package query is a real error.
set -euo pipefail

legacy_once() {
  echo "An existing rootful ONCE package or service needs an explicit, verified backup/restore migration." >&2
  echo "Its package, service and Docker data were left unchanged. Run omarchy-migrate after retiring the old deployment." >&2
  exit 75
}

if systemctl is-active --quiet once-background.service || systemctl is-enabled --quiet once-background.service; then
  legacy_once
fi

# -Qq lists concrete names; -T also finds foreign providers of the old names.
# Only once-rootless is known to provide our patched `once` executable.
if ! packages=$(pacman -Qq); then
  echo "Cannot verify the installed ONCE package; no changes were made." >&2
  exit 1
fi
if grep -Fxq -e once -e once-bin <<<"$packages"; then
  legacy_once
fi
for dependency in once-bin once; do
  if [[ $dependency == "once" ]] && grep -Fxq once-rootless <<<"$packages"; then
    continue
  fi
  if pacman -T "$dependency" >/dev/null; then
    legacy_once
  elif (( $? != 127 )); then
    echo "Cannot verify the installed ONCE provider; no changes were made." >&2
    exit 1
  fi
done
