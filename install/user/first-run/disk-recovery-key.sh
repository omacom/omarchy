#!/bin/bash

set -e

# Show the sticky recovery-key notification whenever a newly enrolled recovery
# key is waiting to be saved in the user's password manager.
key_file="${XDG_STATE_HOME:-$HOME/.local/state}/omarchy/disk-recovery-key"
if [[ -f $key_file && ! -L $key_file && -s $key_file ]]; then
  title=$(omarchy-i18n firstRun.recoveryKeyTitle)
  omarchy-notification-dismiss "$title" || true
  omarchy-notification-send -u critical --sticky -g 󰒃 \
    "$title" \
    "$(omarchy-i18n firstRun.recoveryKeyBody)" \
    --exec omarchy-shell shell summon omarchy.recoverykey
fi
