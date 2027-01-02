#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

stub_bin="$test_tmp/bin"
mkdir -p "$stub_bin" "$test_tmp/home/.local/share/applications"

cat >"$stub_bin/hyprctl" <<'SH'
#!/bin/bash
printf '%s\n' "${MONITORS_JSON:-[]}"
SH
cat >"$stub_bin/steam" <<'SH'
#!/bin/bash
printf 'GDK_SCALE=%s\n' "${GDK_SCALE-}"
printf 'ARGS=%s\n' "$*"
SH
chmod +x "$stub_bin"/* "$ROOT/bin/omarchy-launch-steam-scaled" "$ROOT/bin/omarchy-steam-desktop"

run_steam() {
  HOME="$test_tmp/home" PATH="$stub_bin:$ROOT/bin:$PATH" MONITORS_JSON="$1" \
    omarchy-launch-steam-scaled -silent
}

[[ $(run_steam '[{"name":"eDP-1","scale":1,"disabled":false}]') == $'GDK_SCALE=1\nARGS=-silent' ]] ||
  fail "Steam on a 1x display launches at GDK_SCALE=1" "$(run_steam '[{"name":"eDP-1","scale":1,"disabled":false}]')"
pass "Steam on a 1x display launches at GDK_SCALE=1"

[[ $(run_steam '[{"name":"eDP-1","scale":1.6,"disabled":false}]') == $'GDK_SCALE=2\nARGS=-silent' ]] ||
  fail "Steam on a 1.6x display launches at GDK_SCALE=2" "$(run_steam '[{"name":"eDP-1","scale":1.6,"disabled":false}]')"
pass "Steam on a 1.6x display launches at GDK_SCALE=2"

[[ $(run_steam '[{"name":"eDP-1","scale":2,"disabled":false},{"name":"HDMI-A-1","scale":1,"disabled":false}]') == $'GDK_SCALE=1\nARGS=-silent' ]] ||
  fail "Steam follows the lowest connected monitor scale" "$(run_steam '[{"name":"eDP-1","scale":2,"disabled":false},{"name":"HDMI-A-1","scale":1,"disabled":false}]')"
pass "Steam follows the lowest connected monitor scale"

# On a Mac with omarchy-steam-fex the launcher is left to that package.
if "$ROOT/bin/omarchy-cmd-present" omarchy-launch-steam; then
  skip "omarchy-steam-fex owns the Steam launcher here"
  exit 0
fi

HOME="$test_tmp/home" PATH="$stub_bin:$ROOT/bin:$PATH" omarchy-steam-desktop
grep -qx 'Exec=omarchy-launch-steam-scaled %U' "$test_tmp/home/.local/share/applications/steam.desktop" ||
  fail "the Steam launcher uses the scaled wrapper" "$(cat "$test_tmp/home/.local/share/applications/steam.desktop")"
pass "the Steam launcher uses the scaled wrapper"

# The action entries (Library, Big Picture, ...) need the wrapper as well. The
# packaged file is only present on a system with Steam installed.
dest="$test_tmp/home/.local/share/applications/steam.desktop"
printf 'Name=My Steam\nExec=gamemoderun steam -silent %%U\n' >"$dest"
HOME="$test_tmp/home" PATH="$stub_bin:$ROOT/bin:$PATH" omarchy-steam-desktop >/dev/null
grep -qx 'Exec=gamemoderun steam -silent %U' "$dest" ||
  fail "a custom Steam launcher is kept" "$(cat "$dest")"
pass "a custom Steam launcher is kept"
