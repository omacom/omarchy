#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

export HOME="$test_tmp/home"
export XDG_CONFIG_HOME="$HOME/.config"
mkdir -p "$XDG_CONFIG_HOME/gtk-3.0" "$test_tmp/bin"
printf '[Settings]\ngtk-theme-name=Adwaita\n\n[Other]\nkeep=yes\n' >"$XDG_CONFIG_HOME/gtk-3.0/settings.ini"
mkdir -p "$XDG_CONFIG_HOME/gtk-4.0"
printf '[Settings]\ngtk-font-name=Example Serif 16\n' >"$XDG_CONFIG_HOME/gtk-4.0/settings.ini"

export OMARCHY_TEST_REAL_AWK="$(command -v awk)"
cat >"$test_tmp/bin/awk" <<'SH'
#!/bin/bash
"$OMARCHY_TEST_REAL_AWK" "$@"
sleep 0.3
SH
chmod +x "$test_tmp/bin/awk"
export PATH="$test_tmp/bin:$ROOT/bin:$PATH"

omarchy-gtk-settings gtk-3.0 gtk-theme-name=Adwaita-dark &
theme_pid=$!
omarchy-gtk-settings gtk-3.0 'gtk-font-name=Example Sans 12' &
font_pid=$!
wait "$theme_pid"
wait "$font_pid"

settings="$XDG_CONFIG_HOME/gtk-3.0/settings.ini"
grep -Fxq 'gtk-theme-name=Adwaita-dark' "$settings" || fail "concurrent theme update is preserved" "$(cat "$settings")"
grep -Fxq 'gtk-font-name=Example Sans 12' "$settings" || fail "concurrent font update is preserved" "$(cat "$settings")"
grep -Fxq 'keep=yes' "$settings" || fail "unrelated GTK settings are preserved" "$(cat "$settings")"

pass "concurrent GTK settings updates keep both changes"

omarchy-gtk-settings scale-font 0.95
grep -Fxq 'gtk-font-name=Example Sans 11' "$XDG_CONFIG_HOME/gtk-3.0/settings.ini" ||
  fail "GTK 3 font scales without changing its family" "$(cat "$XDG_CONFIG_HOME/gtk-3.0/settings.ini")"
grep -Fxq 'gtk-font-name=Example Serif 15' "$XDG_CONFIG_HOME/gtk-4.0/settings.ini" ||
  fail "GTK 4 font scales independently" "$(cat "$XDG_CONFIG_HOME/gtk-4.0/settings.ini")"
pass "GTK 3 and GTK 4 font settings scale independently"
