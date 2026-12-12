#!/bin/bash

# Greet a new user with Welcome, once. It holds back the toasts that follow
# until it is closed, so the first screen is Welcome and not a stack of notices
# over it. Closing it is an answer, whether or not anything was picked.
#
# A tour that could not be shown is left unmarked and is not a failed step:
# failing would run all of first run again at the next login, toasts included,
# for the sake of something the Setup menu still offers.

set -e

wait_for_active_welcome() {
  local state silent=0
  while true; do
    state=$(OMARCHY_SHELL_IPC_TIMEOUT=1s omarchy-shell shell call omarchy.welcome state "" 2>/dev/null || true)
    if [[ $state == "opening" || $state == "shown" ]]; then
      silent=0
    elif [[ $state == "other" || $state == "unknown" ]] || (( ++silent >= 5 )); then
      break
    fi
    sleep 2
  done
}

if ! omarchy-done check welcome-tour; then
  if reply=$(omarchy-launch-welcome --wait); then
    # If a second Welcome opening replaced the first-run request, hold off until
    # the replacement Welcome closes so first-run toasts do not land over it.
    if grep -qx 'replaced' <<<"$reply"; then
      wait_for_active_welcome
    fi

    omarchy-done mark welcome-tour

    # Suppress duplicate fallback toasts only for screens the user actually saw;
    # skipping on Splash leaves theme, keybindings, and agent toasts eligible.
    if grep -qx 'seen-keys' <<<"$reply"; then
      omarchy-done mark welcome-keybindings
    fi
    if grep -qx 'seen-theme' <<<"$reply"; then
      omarchy-done mark welcome-theme
    fi
    if grep -qx 'seen-agent' <<<"$reply"; then
      omarchy-done mark agent-setup-invitation
    fi
  else
    # A pre-reveal replacement leaves another Welcome active even though this
    # wait failed; wait for it to close before releasing first-run toasts, but
    # skip waiting if nothing is open (e.g. a plain summon failure).
    active_state=$(OMARCHY_SHELL_IPC_TIMEOUT=1s omarchy-shell shell call omarchy.welcome state "" 2>/dev/null || true)
    if [[ $active_state == "opening" || $active_state == "shown" ]]; then
      wait_for_active_welcome
    fi
  fi
fi
