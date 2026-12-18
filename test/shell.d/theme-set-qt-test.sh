#!/bin/bash

# omarchy-theme-set-qt points qtengine at Adwaita on light themes and at a
# generated omarchy-dark wrapper theme (Inherits=Adwaita,breeze-dark,hicolor) on
# dark themes so icons Adwaita lacks stay light on dark backgrounds.

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

require_command jq

test_dir=$(mktemp -d)
trap 'rm -rf "$test_dir"' EXIT

theme_dir="$test_dir/.local/state/omarchy/current/theme"
data_home="$test_dir/xdg-data"
config_link="$test_dir/.config/qtengine/config.json"
config_target="$test_dir/dotfiles/qtengine.json"
icon_dir="$data_home/icons/omarchy-dark"
index_file="$icon_dir/index.theme"

IFS= read -r -d '' expected_index <<'EOF' || true
[Icon Theme]
Name=Omarchy Dark
Comment=Adwaita icons with dark Breeze fallback for Qt apps
Inherits=Adwaita,breeze-dark,hicolor
Directories=16x16/actions

[16x16/actions]
Size=16
Context=Actions
Type=Fixed
EOF

run_qt_sync() {
  HOME="$test_dir" \
    XDG_CONFIG_HOME="$test_dir/.config" \
    XDG_DATA_HOME="$data_home" \
    PATH="$ROOT/bin:$PATH" \
    "$ROOT/bin/omarchy-theme-set-qt"
}

mkdir -p "$theme_dir"
cat >"$theme_dir/colors.toml" <<'TOML'
mode = "dark"
background = "#1a1b26"
foreground = "#c0caf5"
TOML

# Without qtengine configured, nothing is written.
run_qt_sync
[[ ! -e $config_link && ! -e $icon_dir ]] ||
  fail "qt sync does nothing when qtengine config is absent"
pass "qt sync does nothing when qtengine config is absent"

# Seed a symlinked qtengine config with user customizations.
mkdir -p "$test_dir/dotfiles" "$test_dir/.config/qtengine"
jq '.theme.font.family = "Inter" | .misc.singleClickActivate = true' \
  "$ROOT/config/qtengine/config.json" >"$config_target"
ln -s "$config_target" "$config_link"

# Dark theme creates omarchy-dark and updates only .theme.iconTheme through the symlink.
run_qt_sync
[[ -L $config_link ]] || fail "qt sync preserves symlinked qtengine config"
[[ -d $icon_dir/16x16/actions ]] || fail "qt sync creates 16x16/actions directory for omarchy-dark"
[[ -f $index_file ]] || fail "qt sync creates omarchy-dark/index.theme"
cmp -s "$index_file" <(printf '%s' "$expected_index") ||
  fail "omarchy-dark/index.theme matches expected freedesktop theme definition" "$(cat "$index_file")"
jq -e '.theme.iconTheme == "omarchy-dark" and .theme.font.family == "Inter" and .misc.singleClickActivate == true' \
  "$config_target" >/dev/null ||
  fail "dark theme sets qtengine iconTheme to omarchy-dark while preserving other keys" "$(cat "$config_target")"
pass "dark theme writes omarchy-dark icon theme and updates symlinked qtengine config"

# Idempotent re-run leaves both config.json and index.theme untouched.
touch -d '2020-01-01 00:00:00 UTC' "$config_target" "$index_file"
config_stamp=$(stat -c '%i:%Y' "$config_target")
index_stamp=$(stat -c '%i:%Y' "$index_file")
run_qt_sync
[[ $(stat -c '%i:%Y' "$config_target") == "$config_stamp" ]] ||
  fail "idempotent dark re-run does not rewrite qtengine config"
[[ $(stat -c '%i:%Y' "$index_file") == "$index_stamp" ]] ||
  fail "idempotent dark re-run does not rewrite omarchy-dark/index.theme"
pass "idempotent dark re-run skips rewriting config and index.theme"

# A stale or edited omarchy-dark/index.theme is repaired without rewriting config.json.
printf '[Icon Theme]\nName=Stale\n' >"$index_file"
run_qt_sync
cmp -s "$index_file" <(printf '%s' "$expected_index") ||
  fail "dark re-run repairs stale omarchy-dark/index.theme" "$(cat "$index_file")"
[[ $(stat -c '%i:%Y' "$config_target") == "$config_stamp" ]] ||
  fail "repairing index.theme does not rewrite matching qtengine config"
pass "dark re-run repairs stale index.theme without rewriting matching config"

# Light theme switches back to Adwaita and preserves other keys and symlink.
cat >"$theme_dir/colors.toml" <<'TOML'
mode = "light"
background = "#eff1f5"
foreground = "#4c4f69"
TOML
run_qt_sync
[[ -L $config_link ]] || fail "light theme preserves symlinked qtengine config"
jq -e '.theme.iconTheme == "Adwaita" and .theme.font.family == "Inter" and .misc.singleClickActivate == true' \
  "$config_target" >/dev/null ||
  fail "light theme sets qtengine iconTheme to Adwaita while preserving other keys" "$(cat "$config_target")"
pass "light theme sets qtengine iconTheme to Adwaita"

# Idempotent re-run on light theme does not rewrite config.json.
touch -d '2020-01-01 00:00:00 UTC' "$config_target"
config_stamp=$(stat -c '%i:%Y' "$config_target")
run_qt_sync
[[ $(stat -c '%i:%Y' "$config_target") == "$config_stamp" ]] ||
  fail "idempotent light re-run does not rewrite qtengine config"
pass "idempotent light re-run skips rewriting config"

# Missing colors.toml defaults to dark and respects default ~/.local/share when XDG_DATA_HOME is unset.
rm -f "$theme_dir/colors.toml"
HOME="$test_dir" XDG_CONFIG_HOME="$test_dir/.config" PATH="$ROOT/bin:$PATH" "$ROOT/bin/omarchy-theme-set-qt"
jq -e '.theme.iconTheme == "omarchy-dark"' "$config_target" >/dev/null ||
  fail "missing colors.toml defaults to dark icon theme" "$(cat "$config_target")"
[[ -f $test_dir/.local/share/icons/omarchy-dark/index.theme && -d $test_dir/.local/share/icons/omarchy-dark/16x16/actions ]] ||
  fail "unset XDG_DATA_HOME writes omarchy-dark under ~/.local/share/icons"
pass "missing colors.toml defaults to dark and honors default XDG_DATA_HOME"

# Legacy light.mode marker selects Adwaita even without colors.toml.
touch "$theme_dir/light.mode"
run_qt_sync
jq -e '.theme.iconTheme == "Adwaita"' "$config_target" >/dev/null ||
  fail "legacy light.mode marker selects Adwaita" "$(cat "$config_target")"
pass "legacy light.mode marker selects Adwaita"
