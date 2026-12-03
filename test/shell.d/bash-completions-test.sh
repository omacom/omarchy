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

COMP_WORDS=(omarchy theme set "")
COMP_CWORD=$((${#COMP_WORDS[@]} - 1))
_omarchy_complete
[[ " ${COMPREPLY[*]} " == *" tokyo-night "* && " ${COMPREPLY[*]} " != *" tmux "* ]] ||
  fail "omarchy theme set completes theme folders, not its hidden helpers" "${COMPREPLY[*]}"
pass "an open argument completes from omarchy:complete, past hidden subcommands"
