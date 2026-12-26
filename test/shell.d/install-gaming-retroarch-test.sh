#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_dir=$(mktemp -d)
trap 'rm -rf "$test_dir"' EXIT

# Reinstalling must not replace a shader the player picked.
mkdir -p "$test_dir/bin" "$test_dir/.config/retroarch/config"
for cmd in omarchy-hw-x86 omarchy-pkg-add-curated omarchy-theme-set-retroarch omarchy-install-note hyprctl setsid; do
  ln -s /usr/bin/true "$test_dir/bin/$cmd"
done
preset="$test_dir/.config/retroarch/config/global.slangp"

install_retroarch() {
  HOME="$test_dir" PATH="$test_dir/bin:$PATH" "$ROOT/bin/omarchy-install-gaming-retroarch" >/dev/null
}

install_retroarch
grep -q '^#reference ".*/crt-royale\.slangp"$' "$preset" || fail "a fresh install seeds CRT Royale"
pass "a fresh install seeds CRT Royale"

echo '#reference "custom.slangp"' >"$preset"
install_retroarch
[[ $(<"$preset") == '#reference "custom.slangp"' ]] || fail "RetroArch reinstall preserves the global shader"
pass "RetroArch reinstall preserves the global shader"

mv "$preset" "$test_dir/custom"
ln -s "$test_dir/custom" "$preset"
install_retroarch
[[ -L $preset && $(<"$preset") == '#reference "custom.slangp"' ]] || fail "reinstall preserves a linked shader"
rm "$test_dir/custom"
install_retroarch
[[ -L $preset && ! -e $preset ]] || fail "reinstall leaves a dangling shader link alone"
pass "RetroArch reinstall preserves linked shaders and missing targets"
