#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

tmpdir=$(mktemp -d)
trap 'rm -rf "$tmpdir"' EXIT
export HOME=$tmpdir GIT_CONFIG_GLOBAL=$tmpdir/.gitconfig
mkdir "$HOME/my dotfiles"
ln -s "my dotfiles/compose" "$HOME/.XCompose"
touch "$HOME/.XCompose"
echo "work in progress" >"$HOME/my dotfiles/compose.new"
ln -s /usr/bin/true "$tmpdir/omarchy-restart-xcompose"

PATH="$tmpdir:$PATH" "$ROOT/bin/omarchy-setup-git" --name "Jane Doe"
[[ -L $HOME/.XCompose ]] && grep -Fxq '<Multi_key> <space> <n> : "Jane Doe"' "$HOME/my dotfiles/compose" ||
  fail "Git setup updates the Compose shortcut through the symlink"
grep -Fxq "work in progress" "$HOME/my dotfiles/compose.new" ||
  fail "Git setup keeps a neighboring .new file"
pass "Git setup writes through the Compose symlink without touching neighboring files"
