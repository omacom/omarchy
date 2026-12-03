#!/bin/bash

set -euo pipefail

source "$(dirname "$0")/base-test.sh"
source "$ROOT/default/bash/completions"
export PATH="$ROOT/bin:$PATH"

shopt -s nullglob
COMP_WORDS=(omarchy th)
COMP_CWORD=1
_omarchy_complete
(( ${#COMPREPLY[@]} > 0 )) || fail "_omarchy_complete exercised completion candidates"
shopt -q nullglob || fail "_omarchy_complete preserves enabled nullglob"
pass "_omarchy_complete preserves enabled nullglob"

shopt -u nullglob
COMP_WORDS=(omarchy th)
COMP_CWORD=1
_omarchy_complete
(( ${#COMPREPLY[@]} > 0 )) || fail "_omarchy_complete exercised completion candidates"
! shopt -q nullglob || fail "_omarchy_complete keeps disabled nullglob unset"
pass "_omarchy_complete keeps disabled nullglob unset"

COMP_WORDS=(omarchy system reboot tiny "")
COMP_CWORD=$((${#COMP_WORDS[@]} - 1))
_omarchy_complete
[[ " ${COMPREPLY[*]} " == *" off "* && " ${COMPREPLY[*]} " == *" status "* ]] ||
  fail "omarchy system reboot tiny completes off and status" "${COMPREPLY[*]}"
pass "an optional choice of subcommands completes without its brackets"

complete_words() {
  COMP_WORDS=("$@")
  COMP_CWORD=$(($# - 1))
  _omarchy_complete
  printf '%s\n' "${COMPREPLY[@]}"
}

# omarchy-models declares subcommands and has hidden omarchy-models-* helpers
candidates=$(complete_words omarchy models "")
grep -qx "use" <<<"$candidates" || fail "_omarchy_complete offers a command's declared subcommands"
! grep -qx "warmup" <<<"$candidates" || fail "_omarchy_complete leaves out hidden commands"
pass "_omarchy_complete offers declared subcommands and leaves out hidden commands"

candidates=$(complete_words omarchy models use best "")
grep -qx "image" <<<"$candidates" || fail "_omarchy_complete offers a subcommand's own arguments"
pass "_omarchy_complete offers a subcommand's own arguments"

# omarchy-bluetooth declares "on|off|toggle [--json]" and "trust|untrust <device>"
candidates=$(complete_words omarchy bluetooth "")
grep -qx "off" <<<"$candidates" || fail "_omarchy_complete splits a bare choice of subcommands" "$candidates"
pass "_omarchy_complete splits a bare choice of subcommands"
