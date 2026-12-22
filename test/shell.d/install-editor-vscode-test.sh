#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
mkdir -p "$work/bin"
for cmd in omarchy-pkg-add omarchy-theme-set-vscode omarchy-launch-app; do
  printf '#!/bin/bash\nexit 0\n' >"$work/bin/$cmd"
done
chmod +x "$work/bin/"*

install_vscode() {
  HOME="$1" PATH="$work/bin:$PATH" "$ROOT/bin/omarchy-install-editor-vscode" >/dev/null 2>&1
}

home="$work/fresh"
mkdir -p "$home"
install_vscode "$home"
grep -q '"update.mode": "none"' "$home/.config/Code/User/settings.json" || fail "a fresh install turns off VS Code updates"
grep -q '"password-store":"gnome-libsecret"' "$home/.vscode/argv.json" || fail "a fresh install sets the password store"
pass "a fresh install writes settings.json and argv.json"

home="$work/existing"
mkdir -p "$home/.config/Code/User" "$home/.vscode"
printf '{\n  // my settings\n  "editor.fontSize": 16,\n  "update.mode": "manual"\n}\n' >"$home/.config/Code/User/settings.json"
printf '// my args\n{\n  "enable-crash-reporter": false\n}\n' >"$home/.vscode/argv.json"
install_vscode "$home"
settings=$(<"$home/.config/Code/User/settings.json")
argv=$(<"$home/.vscode/argv.json")
[[ $settings == *'"editor.fontSize": 16'* && $settings == *'// my settings'* ]] || fail "existing settings survive the install: $settings"
[[ $settings == *'"update.mode": "none"'* && $settings != *'"manual"'* ]] || fail "the install turns off updates in existing settings: $settings"
[[ $argv == *'"enable-crash-reporter": false'* && $argv == *'"password-store": "gnome-libsecret"'* ]] || fail "existing argv.json keeps its keys and gains the password store: $argv"
pass "an install over existing files keeps them and adds only Omarchy's keys"

printf '{\n  "editor.fontSize": 16\n}\n' >"$home/.config/Code/User/settings.json"
install_vscode "$home"
settings=$(<"$home/.config/Code/User/settings.json")
[[ $settings == *'"editor.fontSize": 16'* && $settings == *'"update.mode": "none",'* ]] || fail "update.mode is added to settings without it: $settings"
[[ $(grep -c '"password-store"' "$home/.vscode/argv.json") == 1 ]] || fail "a second install does not repeat the password store"
pass "update.mode is added once to settings that lack it"
