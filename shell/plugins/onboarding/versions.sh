#!/bin/bash
# Prints the versions the welcome checklist shows, one per line:
#   1. Omarchy's, as `omarchy version` has it without the package release
#      ("4.6.0", or "dev (abc1234)" on a development checkout), or empty
#   2. the coding agent's named in $1, or empty when it can't be told
# The agent's is that of the command on PATH: its package's when pacman owns
# it, else what the command says for itself (an install of the user's own).
# That can take a second, so the overlay asks only when the agent changes.
exec </dev/null

version=$(omarchy version 2>/dev/null) || version=""
[[ $version == dev* ]] || version=${version%-*}
echo "$version"

agent=${1:-}
# The first thing that looks like a version: "2.4.5" in "opencode v2.4.5".
number() { grep -oEm1 '[0-9]+(\.[0-9]+)+' | head -n1; }

found=""
if [[ $agent =~ ^[a-z][a-z0-9-]*$ && $agent != "local" ]]; then
  # Not Omarchy's account dispatcher, which starts a session.
  command=$(type -aP "$agent" 2>/dev/null | grep -vFm1 /omarchy/agent-accounts/bin/)
  if [[ -n $command ]]; then
    found=$(pacman -Qo "$command" 2>/dev/null | awk '{ print $NF }' | number)
    [[ -n $found ]] || found=$(timeout 3 "$command" --version 2>/dev/null | number)
  fi
fi
echo "$found"
