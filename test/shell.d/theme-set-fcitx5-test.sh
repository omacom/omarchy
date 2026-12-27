#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

export HOME
HOME=$(mktemp -d)
trap 'rm -rf "$HOME"' EXIT
theme="$HOME/.local/state/omarchy/current/theme"
conf="$HOME/.config/fcitx5/conf/classicui.conf"
target="$HOME/.local/share/fcitx5/themes/omarchy/theme.conf"
export OMARCHY_FCITX5_PACKAGED_THEME="$HOME/packaged" PATH="$HOME/bin:$PATH"
mkdir -p "$theme" "$HOME/bin" "${conf%/*}"
ln -s /usr/bin/true "$HOME/bin/busctl"
echo '[Metadata]' >"$theme/fcitx5-theme.conf"
echo 'draft' >"$conf.omarchy-tmp"
sync_theme="$ROOT/bin/omarchy-theme-set-fcitx5"
"$sync_theme" --activate
grep -qx 'Theme=omarchy' "$conf"
[[ $(<"$conf.omarchy-tmp") == draft ]] || fail "Fcitx activation replaced an unrelated draft"
echo 'Font=Sans 12' >"$conf"
ln -s /usr/bin/false "$HOME/bin/cat"
"$sync_theme" --activate || fail "an unreadable Fcitx config blocked activation"
[[ $(<"$conf") == 'Font=Sans 12' ]] || fail "activation erased the existing font"
rm "$HOME/bin/cat"
for file in "$target" "$conf"; do
  rm "$file"
  mkdir "$file"
  "$sync_theme" --activate 2>"$HOME/warning" || fail "a directory blocked Fcitx activation"
  grep -Fq "$file" "$HOME/warning" || fail "no warning for $file"
  if [[ $file == "$target" ]]; then
    [[ $(<"$conf") == 'Font=Sans 12' ]] || fail "selected an unpublished theme"
    if "$sync_theme"; then fail "Fcitx published into a directory"; fi
  fi
  rmdir "$file"
done
pass "Fcitx theme sync preserves drafts, skips unreadable settings and rejects directory targets"
