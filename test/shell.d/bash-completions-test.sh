#!/bin/bash

set -euo pipefail

source "$(dirname "$0")/base-test.sh"

# Completes the words given, with the last one being typed, against this
# checkout's commands, and prints the candidates one per line.
complete_words() {
  PATH="$ROOT/bin:$PATH" bash -c '
    source "$1"
    shift
    COMP_WORDS=("$@")
    COMP_CWORD=$(( $# - 1 ))
    _omarchy_complete
    printf "%s\n" "${COMPREPLY[@]}"
  ' bash "$ROOT/default/bash/completions" "$@"
}

# omarchy system has subcommands of its own (lock, stats, ...) and also takes
# suspend, hibernate, logout, reboot, firmware, and shutdown as arguments.
system=$(complete_words omarchy system "")
for word in lock suspend hibernate logout reboot firmware shutdown; do
  grep -qx "$word" <<<"$system" || fail "omarchy system completes $word" "$system"
done
[[ -z $(complete_words omarchy reboot "") && -z $(complete_words omarchy suspend "") ]] ||
  fail "top-level system action aliases do not re-offer system actions"
pass "omarchy system completes its arguments beside its subcommands"

hybrid=$(complete_words omarchy toggle hybrid "")
[[ -z $hybrid ]] || fail "hidden nested commands exclude both their name and parent choices" "$hybrid"
pass "hidden nested commands exclude both their name and parent choices"

flag=$(complete_words omarchy toggle test-feature "")
for word in toggle on off; do
  grep -qx "$word" <<<"$flag" || fail "feature flags still complete the $word action" "$flag"
done
pass "feature flags still complete their actions"

# omarchy reboot is an alias route with no binary of its own.
re=$(complete_words omarchy re)
grep -qx reboot <<<"$re" || fail "omarchy re completes the reboot alias" "$re"
grep -qx restart <<<"$re" || fail "omarchy re still completes restart" "$re"
# Some commands spell a single route as omarchy:alias=.
plugin=$(complete_words omarchy plugin "")
for word in install rm; do
  grep -qx "$word" <<<"$plugin" || fail "omarchy plugin completes the $word alias" "$plugin"
done
pass "alias routes complete like commands"

models=$(complete_words omarchy models "")
grep -qx "use" <<<"$models" || fail "omarchy models completes declared subcommands" "$models"
! grep -qxE 'launchers|warmup' <<<"$models" || fail "omarchy models hides internal subcommands" "$models"
pass "declared subcommands complete and hidden commands are omitted"

recipe=$(complete_words omarchy models use best "")
grep -qx "image" <<<"$recipe" || fail "omarchy models use best completes model types" "$recipe"
pass "declared subcommands complete their own arguments"

peer=$(complete_words omarchy models link setup "")
camera=$(complete_words omarchy camera set "")
camera_more=$(complete_words omarchy camera set brightness=0 "")
tuning=$(complete_words omarchy camera tuning set "")
[[ -z $peer && -z $camera && -z $camera_more && -z $tuning ]] ||
  fail "free-form placeholders are not offered as completions" "$peer $camera $camera_more $tuning"
pass "free-form placeholders are not offered as completions"

local_model=$(complete_words omarchy agent resume set --agent pi --local-model "")
[[ -z $local_model ]] || fail "a pipe joining options does not complete a placeholder or another option" "$local_model"
pass "a pipe joining options does not complete a placeholder or another option"

formats=$(complete_words omarchy region formats "" | sort)
[[ $formats == $'default\nlist' ]] ||
  fail "a choice group completes literals and skips placeholders" "$formats"
pass "a choice group completes literals and skips placeholders"

language=$(complete_words omarchy language "")
grep -qx list <<<"$language" && grep -qx locale <<<"$language" ||
  fail "a choice group that goes on past its first word still completes its literals" "$language"
pass "a choice group that goes on past its first word still completes its literals"

font=$(complete_words omarchy dev font list --font "")
font_codepoint=$(complete_words omarchy dev font add mark mark.svg --codepoint "")
[[ -z $font && -z $font_codepoint ]] ||
  fail "font options leave paths and codepoints to default completion" "$font $font_codepoint"
pass "font options leave paths and codepoints to default completion"

ethernet=$(complete_words omarchy network ethernet connect "")
eth_profile=$(complete_words omarchy network ethernet forget "")
wifi_profile=$(complete_words omarchy network wifi forget "")
[[ -z $ethernet && -z $eth_profile && -z $wifi_profile ]] ||
  fail "network commands omit placeholder names" "$ethernet $eth_profile $wifi_profile"
pass "network commands omit placeholder names"

bluetooth=$(complete_words omarchy bluetooth "")
for word in on off toggle; do
  grep -qx "$word" <<<"$bluetooth" || fail "omarchy bluetooth completes $word" "$bluetooth"
done
pass "bare choices complete separately"

# Commands moved via omarchy:group= and alias routes complete both their routes
# and their own arguments.
top=$(complete_words omarchy "")
grep -qx "share" <<<"$top" || fail "top-level completion includes group-moved share" "$top"
share=$(complete_words omarchy share "")
for word in clipboard file folder; do
  grep -qx "$word" <<<"$share" || fail "omarchy share completes $word" "$share"
done
grep -qx "factory" <<<"$(complete_words omarchy setup "")" || fail "omarchy setup completes group-moved factory"
grep -qx "reset" <<<"$(complete_words omarchy setup factory "")" || fail "omarchy setup factory completes reset"
grep -qx "region" <<<"$(complete_words omarchy screenshot "")" || fail "omarchy screenshot alias completes its arguments"
grep -qx "copy" <<<"$(complete_words omarchy screenshot region "")" || fail "omarchy screenshot alias completes second arguments"
pass "group-moved commands and aliases complete their routes and arguments"

# Optional leading flags do not hide positional choices, and value-taking flags
# consume their value before positional completion resumes.
kbd=$(complete_words omarchy brightness keyboard "")
for word in mute up down cycle off restore; do
  grep -qx "$word" <<<"$kbd" || fail "omarchy brightness keyboard completes $word" "$kbd"
done
kbd_no_osd=$(complete_words omarchy brightness keyboard --no-osd "")
grep -qx "up" <<<"$kbd_no_osd" && ! grep -qx "mute" <<<"$kbd_no_osd" ||
  fail "omarchy brightness keyboard --no-osd completes positional choices without sibling commands" "$kbd_no_osd"
grep -qx "theme" <<<"$(complete_words omarchy studio "")" || fail "omarchy studio completes positional choices past optional flags"
[[ -z $(complete_words omarchy studio --agent "") ]] || fail "value-taking flag leaves its value to default completion"
grep -qx "theme" <<<"$(complete_words omarchy studio --agent claude "")" || fail "positional choices resume after a flag value"
grep -qx "90" <<<"$(complete_words omarchy hyprland monitor rotate --monitor DP-1 "")" || fail "rotate completes angles after --monitor value"
grep -qx "on" <<<"$(complete_words omarchy crash mute hyprland "")" || fail "crash mute completes actions past optional [--]"
boot_flags=$(complete_words omarchy boot switch -)
grep -qx -- "--available" <<<"$boot_flags" && ! grep -qx -- "--prefer" <<<"$boot_flags" ||
  fail "flag completion only offers flags valid at the current subcommand" "$boot_flags"
grep -qx -- "--prefer" <<<"$(complete_words omarchy boot switch install -)" ||
  fail "subcommand flags complete after typing the subcommand"
pass "optional leading flags preserve positional and scoped flag completion"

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

# Compiled Go core binaries (omarchy-*-core) live alongside commands in bin/
# and /usr/bin, but bin/omarchy excludes them as internal helpers. Completions
# must omit them rather than offering bogus routes or scanning binary payloads.
core_tmp=$(mktemp -d)
trap 'rm -rf "$core_tmp"' EXIT
core_bin="$core_tmp/bin"
mkdir -p "$core_bin"
cp "$ROOT/bin/omarchy" "$core_bin/omarchy"
for cmd in "$ROOT/bin"/omarchy-*; do
  [[ ${cmd##*/} == omarchy-*-core ]] && continue
  ln -s "$cmd" "$core_bin/${cmd##*/}"
done
for core in omarchy-agents-core omarchy-computer-core omarchy-theme-core omarchy-boot-core; do
  printf '\x7fELF\x00\n# omarchy:alias=omarchy ghost-core\n# omarchy:args=bogus | fake\n# omarchy:complete=echo oops\n' >"$core_bin/$core"
  chmod +x "$core_bin/$core"
done
cat >"$core_bin/omarchy-sample" <<'EOF'
#!/bin/bash
# omarchy:summary=Sample command with a sibling core binary
# omarchy:args=alpha | beta
EOF
chmod +x "$core_bin/omarchy-sample"
printf '\x7fELF\x00\n' >"$core_bin/omarchy-sample-core"
chmod +x "$core_bin/omarchy-sample-core"
printf '\x7fELF\x00\n# omarchy:alias=omarchy binary-ghost\n' >"$core_bin/omarchy-binary-helper"
chmod +x "$core_bin/omarchy-binary-helper"

complete_words_in() {
  local bin_dir="$1"
  shift
  PATH="$bin_dir:$PATH" bash -c '
    source "$1"
    shift
    COMP_WORDS=("$@")
    COMP_CWORD=$(( $# - 1 ))
    _omarchy_complete
    printf "%s\n" "${COMPREPLY[@]}"
  ' bash "$ROOT/default/bash/completions" "$@"
}

core_top=$(complete_words_in "$core_bin" omarchy "")
! grep -qxE 'agents|computer|ghost-core|binary-ghost' <<<"$core_top" ||
  fail "top-level completion omits compiled Go cores and binary metadata" "$core_top"
! grep -qx "core" <<<"$(complete_words_in "$core_bin" omarchy theme "")" ||
  fail "omarchy theme omits omarchy-theme-core"
! grep -qx "core" <<<"$(complete_words_in "$core_bin" omarchy boot "")" ||
  fail "omarchy boot omits omarchy-boot-core"
[[ -z $(complete_words_in "$core_bin" omarchy theme core "") ]] ||
  fail "omarchy theme core does not parse binary payload as usage or dynamic completions"
sample_args=$(complete_words_in "$core_bin" omarchy sample "")
grep -qx "alpha" <<<"$sample_args" && grep -qx "beta" <<<"$sample_args" && ! grep -qx "core" <<<"$sample_args" ||
  fail "a sibling *-core binary does not hide a command's own argument completions" "$sample_args"
pass "compiled Go cores and binary files are skipped in bash completions"
