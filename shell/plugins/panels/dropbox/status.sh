#!/bin/bash

set -euo pipefail

core=""
if [[ ${OMARCHY_DROPBOX_STATUS_DISABLE_RUST:-0} != "1" ]]; then
  if [[ -n ${OMARCHY_PATH:-} ]]; then
    for candidate in \
      "$OMARCHY_PATH/bin/omarchy-dropbox-status-core" \
      "$OMARCHY_PATH/cmd/omarchy-dropbox-status/build/omarchy-dropbox-status-core" \
      "$OMARCHY_PATH/cmd/omarchy-dropbox-status/target/release/omarchy-dropbox-status-core"; do
      if [[ -x $candidate ]]; then
        core="$candidate"
        break
      fi
    done
  fi
  if [[ -z $core ]]; then
    core=$(command -v omarchy-dropbox-status-core 2>/dev/null || true)
  fi
fi

if [[ -n $core && -x $core ]]; then
  exec "$core" "$@"
else
  script_path=$(readlink -f -- "${BASH_SOURCE[0]}")
  exec python3 "${script_path%/*}/status.py" "$@"
fi
