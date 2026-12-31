#!/bin/bash
# Prints what the overlay needs to know about the machine, one per line:
#   1. `nmcli networking connectivity` (full, limited, portal, none, or empty)
#   2. `omarchy default browser`
#   3. the Wi-Fi network in use, or empty (wired, or offline)
#   4. where the bar is: top, bottom, left or right
#   5. the default coding agent's id, "none" when none is chosen, or empty
#      when this Omarchy has no `omarchy default agent`
#   6. what is setting an agent up, if anything: "installing" for a terminal
#      that installs one or signs in to it (it lasts as long as that
#      terminal) and for a sign-in the Agents panel started, "busy" while a
#      default is being set, else empty
#   7. the dock's visibility (always, first-app, hidden or off), or empty
#   8. "updating" while the checklist's update terminal is open, else empty
# `facts.sh live` leaves 2, 4 and 7 empty: they are only read as onboarding opens.
exec </dev/null
live=${1:-}

# Every fact keeps its line, empty or not: a wired machine has no network name,
# and a line that went missing would shift all the ones after it.
echo "$(nmcli networking connectivity 2>/dev/null)"
if [[ $live == "live" ]]; then echo; else echo "$(omarchy default browser 2>/dev/null)"; fi
# Terse output escapes colons in names as "\:"; the active row starts "yes:".
echo "$(nmcli -t -f active,ssid device wifi 2>/dev/null | sed -n 's/^yes://p' | sed 's/\\:/:/g' | head -n1)"
if [[ $live == "live" ]]; then echo; else jq -r '.bar.position // "top"' "$HOME/.config/omarchy/shell.json" 2>/dev/null || echo top; fi

if command -v omarchy-default-agent >/dev/null 2>&1; then
  agent=$(omarchy-default-agent 2>/dev/null) || agent=""
  echo "${agent:-none}"
else
  echo
fi
# Anchored, so only the scripts themselves match and not a shell or an editor
# that happens to name one: the presentation wrapper runs an install as
# `bash -c "omarchy-show-logo; <command>; ..."`, and the Agents panel runs its
# sign-in script directly.
name=omarchy-default-agent
if pgrep -f "^bash -c omarchy-show-logo; (omarchy-install-ai-cli|$name --install) " >/dev/null 2>&1 \
  || pgrep -f "^(/usr/bin/|/bin/)?bash [^ ]*omarchy-agent-account-add( |\$)" >/dev/null 2>&1; then
  echo installing
elif pgrep -f "^(/usr/bin/|/bin/)?bash [^ ]*$name " >/dev/null 2>&1; then
  echo busy
else
  echo
fi
# Super + M has nowhere to put a window when the dock is off.
if [[ $live == "live" ]]; then echo; else echo "$(omarchy-dock visibility 2>/dev/null)"; fi
# An update restarts the shell before its terminal is done, so onboarding can
# come back to one it no longer has a process for.
if pgrep -f "^bash -c omarchy-show-logo; omarchy-update; " >/dev/null 2>&1; then
  echo updating
else
  echo
fi
