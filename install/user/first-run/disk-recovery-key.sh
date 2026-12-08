#!/bin/bash

set -e

# Show the sticky recovery-key notification whenever a newly enrolled recovery
# key is waiting to be saved in the user's password manager. Mark it transient
# so the notification server does not restore a duplicate across logins while
# omarchy-provision-first-run re-sends it, and dismiss any existing copy first.
key_file="${XDG_STATE_HOME:-$HOME/.local/state}/omarchy/disk-recovery-key"
if [[ -f $key_file && ! -L $key_file && -s $key_file ]]; then
  title=$(omarchy-i18n firstRun.recoveryKeyTitle)
  omarchy-shell notifications dismiss "$title" >/dev/null 2>&1 || true
  omarchy-notification-send -u critical --sticky --transient -g 󰒃 \
    "$title" \
    "$(omarchy-i18n firstRun.recoveryKeyBody)" \
    --exec omarchy-shell shell summon omarchy.recoverykey
fi
