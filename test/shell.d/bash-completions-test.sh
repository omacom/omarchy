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

COMP_WORDS=(omarchy system tiny "")
COMP_CWORD=$((${#COMP_WORDS[@]} - 1))
_omarchy_complete
[[ " ${COMPREPLY[*]} " == *" on "* && " ${COMPREPLY[*]} " == *" off "* && " ${COMPREPLY[*]} " == *" status "* ]] ||
  fail "omarchy system tiny completes on, off, and status" "${COMPREPLY[*]}"
pass "an optional choice of subcommands completes without its brackets"

COMP_WORDS=(omarchy theme set tokyo)
COMP_CWORD=3
_omarchy_complete
[[ " ${COMPREPLY[*]} " == *" tokyo-night "* ]] || fail "omarchy theme set completes theme names" "${COMPREPLY[*]}"
pass "omarchy theme set completes theme names"

COMP_WORDS=(omarchy theme set '"tok')
COMPREPLY=()
_omarchy_complete
[[ " ${COMPREPLY[*]} " == *" tokyo-night "* ]] || fail "omarchy theme set completes after an opening quote" "${COMPREPLY[*]}"
pass "omarchy theme set completes after an opening quote"

# Tiny's launcher asks omarchy-cmd-complete for what Tab offers after the words
# typed so far, the last one the word being completed.
[[ $'\n'$("$ROOT/bin/omarchy-cmd-complete" theme set "")$'\n' == *$'\n'tokyo-night$'\n'* ]] ||
  fail "omarchy-cmd-complete offers what Tab offers"
pass "omarchy-cmd-complete offers what Tab offers"
