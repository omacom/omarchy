#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT
export HOME="$test_tmp" PATH="$test_tmp:$PATH" GIT_CONFIG_GLOBAL="$test_tmp/.gitconfig"
ln -s /usr/bin/true "$test_tmp/omarchy-restart-xcompose"
echo 'include "%L"' >"$HOME/.XCompose"
echo draft >"$HOME/.XCompose.new"

"$ROOT/bin/omarchy-setup-git" --name Pat
grep -Fxq '<Multi_key> <space> <n> : "Pat"' "$HOME/.XCompose" || fail "Git setup updates the Compose shortcut"
[[ -f $HOME/.XCompose.new && $(<"$HOME/.XCompose.new") == "draft" ]] || fail "Git setup preserves a Compose draft"
pass "Git setup updates the Compose shortcut without overwriting a draft"

ln -s /usr/bin/false "$test_tmp/awk"
if "$ROOT/bin/omarchy-setup-git" --name Lee; then
  fail "Git setup reports a failed Compose rewrite"
fi
shopt -s nullglob
siblings=("$HOME"/.XCompose.*)
(( ${#siblings[@]} == 1 )) && [[ ${siblings[0]} == "$HOME/.XCompose.new" ]] || fail "a failed rewrite leaves only the draft beside Compose"
pass "a failed Compose rewrite cleans up its temporary file"
