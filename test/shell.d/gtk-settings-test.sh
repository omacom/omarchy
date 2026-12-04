#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

export HOME="$test_tmp/home"
export XDG_CONFIG_HOME="$HOME/.config"
mkdir -p "$XDG_CONFIG_HOME/gtk-3.0" "$test_tmp/bin"
printf '[Settings]\ngtk-theme-name=Adwaita\n\n[Other]\nkeep=yes\n' >"$XDG_CONFIG_HOME/gtk-3.0/settings.ini"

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
