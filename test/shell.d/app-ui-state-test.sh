#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

require_command jq
require_command python3

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

home="$test_tmp/home"
stub_bin="$test_tmp/bin"
mkdir -p "$home" "$stub_bin"

ui_path() {
  printf '%s/omarchy/current/theme/ui.toml' "${1:-$home/.local/state}"
}

run_writer() {
  HOME="$home" OMARCHY_PATH="$ROOT" PATH="$stub_bin:$ROOT/bin:$PATH" \
    "$ROOT/bin/omarchy-theme-write-ui-state" "$@"
}

# 1. Defaults when neither Hyprland nor shell.toml nor prior ui.toml exists.
env -u HYPRLAND_INSTANCE_SIGNATURE HOME="$home" OMARCHY_PATH="$ROOT" PATH="$stub_bin:$ROOT/bin:$PATH" \
  "$ROOT/bin/omarchy-theme-write-ui-state"

ui_file=$(ui_path)
[[ -f $ui_file ]] || fail "omarchy-theme-write-ui-state creates ui.toml"
[[ $(<"$ui_file") == $'rounding = 0\ntext_size = 12' ]] ||
  fail "omarchy-theme-write-ui-state writes default rounding and text_size" "$(<"$ui_file")"
[[ -z $(find "$(dirname "$ui_file")" -maxdepth 1 -name '.ui.toml.*' -print) ]] ||
  fail "omarchy-theme-write-ui-state leaves no temp files behind"
pass "omarchy-theme-write-ui-state writes default ui.toml cleanly"

# 2. Reads rounding from hyprctl when HYPRLAND_INSTANCE_SIGNATURE is set, and
#    reads [font] base-size from shell.toml while ignoring other sections.
cat >"$stub_bin/hyprctl" <<'SH'
#!/bin/bash
printf '%s\n' "$*" >>"$HYPRCTL_LOG"
printf '%s\n' "${HYPRCTL_OUT:-{\"int\": 6}}"
exit "${HYPRCTL_EXIT:-0}"
SH
chmod +x "$stub_bin/hyprctl"

mkdir -p "$home/.config/omarchy"
cat >"$home/.config/omarchy/shell.toml" <<'TOML'
[bar]
base-size = 99

[font] # user override
base-size = 15 # larger desktop text
TOML

hypr_log="$test_tmp/hyprctl.log"
: >"$hypr_log"
inode_before=$(stat -c '%i' "$ui_file")

HYPRLAND_INSTANCE_SIGNATURE="test_sig" HYPRCTL_LOG="$hypr_log" HYPRCTL_OUT='{"int": 6}' \
  run_writer

inode_after=$(stat -c '%i' "$ui_file")
[[ $inode_before != "$inode_after" ]] || fail "omarchy-theme-write-ui-state replaces ui.toml atomically via rename"
[[ $(<"$ui_file") == $'rounding = 6\ntext_size = 15' ]] ||
  fail "omarchy-theme-write-ui-state reads Hyprland rounding and shell.toml text size" "$(<"$ui_file")"
grep -qx -- '-j getoption decoration:rounding' "$hypr_log" ||
  fail "omarchy-theme-write-ui-state queries Hyprland rounding when signature is set" "$(<"$hypr_log")"
pass "omarchy-theme-write-ui-state reads Hyprland rounding, parses shell.toml, and writes atomically"

# 3. Preserves existing rounding when HYPRLAND_INSTANCE_SIGNATURE is unset or hyprctl fails.
: >"$hypr_log"
cat >"$home/.config/omarchy/shell.toml" <<'TOML'
[font]
base-size = 18
TOML

env -u HYPRLAND_INSTANCE_SIGNATURE HYPRCTL_LOG="$hypr_log" \
  HOME="$home" OMARCHY_PATH="$ROOT" PATH="$stub_bin:$ROOT/bin:$PATH" \
  "$ROOT/bin/omarchy-theme-write-ui-state"

[[ ! -s $hypr_log ]] || fail "omarchy-theme-write-ui-state does not invoke hyprctl without HYPRLAND_INSTANCE_SIGNATURE"
[[ $(<"$ui_file") == $'rounding = 6\ntext_size = 18' ]] ||
  fail "omarchy-theme-write-ui-state preserves existing rounding when HYPRLAND_INSTANCE_SIGNATURE is unset" "$(<"$ui_file")"

HYPRLAND_INSTANCE_SIGNATURE="test_sig" HYPRCTL_LOG="$hypr_log" HYPRCTL_EXIT=1 HYPRCTL_OUT="" \
  run_writer
[[ $(<"$ui_file") == $'rounding = 6\ntext_size = 18' ]] ||
  fail "omarchy-theme-write-ui-state preserves existing rounding when hyprctl fails" "$(<"$ui_file")"
pass "omarchy-theme-write-ui-state preserves existing rounding when hyprctl is absent or fails"

# 4. Explicit flags override detection, normalize leading zeros, and validate input.
: >"$hypr_log"
HYPRLAND_INSTANCE_SIGNATURE="test_sig" HYPRCTL_LOG="$hypr_log" \
  run_writer --rounding 08 --text-size=014

[[ ! -s $hypr_log ]] || fail "explicit --rounding skips invoking hyprctl"
[[ $(<"$ui_file") == $'rounding = 8\ntext_size = 14' ]] ||
  fail "explicit --rounding and --text-size normalize and write exact integers" "$(<"$ui_file")"

for bad_args in "--rounding -1" "--rounding abc" "--rounding" "--rounding=" "--text-size 0" "--text-size abc" "--text-size" "--unknown"; do
  # shellcheck disable=SC2086
  if run_writer $bad_args >/dev/null 2>&1; then
    fail "omarchy-theme-write-ui-state rejects invalid arguments: $bad_args"
  fi
done
pass "omarchy-theme-write-ui-state honors explicit overrides and rejects invalid flags"

# 5. Respects XDG_STATE_HOME / XDG_CONFIG_HOME and does not follow a symlink at ui.toml.
custom_state="$test_tmp/xdg-state"
custom_config="$test_tmp/xdg-config"
mkdir -p "$custom_state/omarchy/current/theme" "$custom_config/omarchy"
printf '[font]\nbase-size = 16\n' >"$custom_config/omarchy/shell.toml"
printf 'keep-me\n' >"$test_tmp/target.txt"
ln -s "$test_tmp/target.txt" "$custom_state/omarchy/current/theme/ui.toml"

env -u HYPRLAND_INSTANCE_SIGNATURE \
  HOME="$home" XDG_STATE_HOME="$custom_state" XDG_CONFIG_HOME="$custom_config" \
  OMARCHY_PATH="$ROOT" PATH="$stub_bin:$ROOT/bin:$PATH" \
  "$ROOT/bin/omarchy-theme-write-ui-state" --rounding 4

[[ ! -L $custom_state/omarchy/current/theme/ui.toml ]] ||
  fail "omarchy-theme-write-ui-state replaces a symlink instead of writing through it"
[[ $(<"$test_tmp/target.txt") == "keep-me" ]] ||
  fail "omarchy-theme-write-ui-state leaves symlink target untouched"
[[ $(<"$custom_state/omarchy/current/theme/ui.toml") == $'rounding = 4\ntext_size = 16' ]] ||
  fail "omarchy-theme-write-ui-state respects XDG_STATE_HOME and XDG_CONFIG_HOME"
pass "omarchy-theme-write-ui-state respects XDG paths and resists symlink clobber"

# 6. Wired into omarchy-theme-set and omarchy-display-text-size.
printf '#!/bin/bash\nexit 0\n' >"$stub_bin/gsettings"
printf '#!/bin/bash\nexit 1\n' >"$stub_bin/pgrep"
chmod +x "$stub_bin/gsettings" "$stub_bin/pgrep"

env -u HYPRLAND_INSTANCE_SIGNATURE HOME="$home" XDG_RUNTIME_DIR="$test_tmp" \
  OMARCHY_PATH="$ROOT" PATH="$stub_bin:$ROOT/bin:$PATH" \
  "$ROOT/bin/omarchy-display-text-size" 16 >/dev/null
[[ $(<"$ui_file") == $'rounding = 8\ntext_size = 16' ]] ||
  fail "omarchy-display-text-size updates text_size in ui.toml while preserving rounding" "$(<"$ui_file")"

env -u HYPRLAND_INSTANCE_SIGNATURE HOME="$home" XDG_RUNTIME_DIR="$test_tmp" \
  OMARCHY_PATH="$ROOT" PATH="$stub_bin:$ROOT/bin:$PATH" \
  "$ROOT/bin/omarchy-display-text-size" reset >/dev/null
[[ $(<"$ui_file") == $'rounding = 8\ntext_size = 12' ]] ||
  fail "omarchy-display-text-size reset returns text_size to 12 while preserving rounding" "$(<"$ui_file")"
pass "omarchy-display-text-size keeps ui.toml in sync on set and reset"

env -u HYPRLAND_INSTANCE_SIGNATURE HOME="$home" XDG_RUNTIME_DIR="$test_tmp" \
  OMARCHY_PATH="$ROOT" PATH="$stub_bin:$ROOT/bin:$PATH" \
  OMARCHY_THEME_HEADLESS=1 OMARCHY_THEME_SKIP_BACKGROUND=1 \
  "$ROOT/bin/omarchy-theme-set" "Tokyo Night" >/dev/null 2>&1
[[ -f $ui_file && -f $home/.local/state/omarchy/current/theme/colors.toml ]] ||
  fail "omarchy-theme-set writes ui.toml beside colors.toml"
[[ $(<"$ui_file") == $'rounding = 8\ntext_size = 12' ]] ||
  fail "omarchy-theme-set preserves rounding in headless mode and writes ui.toml" "$(<"$ui_file")"

# A third-party theme cannot spoof ui.toml or block it with a directory.
spoof_theme="$home/.config/omarchy/themes/spoof-ui"
mkdir -p "$spoof_theme/.git" "$spoof_theme/ui.toml"
cp "$ROOT/themes/tokyo-night/colors.toml" "$spoof_theme/colors.toml"
env -u HYPRLAND_INSTANCE_SIGNATURE HOME="$home" XDG_RUNTIME_DIR="$test_tmp" \
  OMARCHY_PATH="$ROOT" PATH="$stub_bin:$ROOT/bin:$PATH" \
  OMARCHY_THEME_HEADLESS=1 OMARCHY_THEME_SKIP_BACKGROUND=1 \
  "$ROOT/bin/omarchy-theme-set" spoof-ui >/dev/null 2>&1
[[ -f $ui_file && $(<"$ui_file") == $'rounding = 8\ntext_size = 12' ]] ||
  fail "omarchy-theme-set ignores theme-supplied ui.toml entries" "$(ls -la "$home/.local/state/omarchy/current/theme")"
pass "omarchy-theme-set stages ui.toml beside colors.toml"

# 7. Scaffold emits valid omarchy-app.toml and builds + passes bin/test with ui.toml and NO HYPRLAND_INSTANCE_SIGNATURE.
app_dir="$test_tmp/tally"
app_home="$test_tmp/app-home"
mkdir -p "$app_dir" "$app_home/.local/state/omarchy/current/theme"
printf 'rounding = 6\ntext_size = 14\n' >"$app_home/.local/state/omarchy/current/theme/ui.toml"

(
  cd "$app_dir"
  env -u HYPRLAND_INSTANCE_SIGNATURE HOME="$app_home" OMARCHY_PATH="$ROOT" \
    "$ROOT/default/agents/skills/omarchy-make-app/scaffold" tally "Tally Counter" --no-build >/dev/null
) || fail "scaffold creates starter app without HYPRLAND_INSTANCE_SIGNATURE"

[[ -f $app_dir/omarchy-app.toml ]] || fail "scaffold emits omarchy-app.toml"
python3 - "$app_dir/omarchy-app.toml" <<'PY' || fail "omarchy-app.toml matches the app manifest contract"
import sys, tomllib
with open(sys.argv[1], "rb") as fh:
    data = tomllib.load(fh)
assert data == {
    "name": "tally",
    "display_name": "Tally Counter",
    "version": "0.1.0",
    "description": "",
    "permissions": [],
}, f"unexpected manifest: {data!r}"
PY
pass "scaffold emits a valid omarchy-app.toml manifest"

if command -v cmake >/dev/null 2>&1 && command -v c++ >/dev/null 2>&1; then
  (
    cd "$app_dir"
    env -u HYPRLAND_INSTANCE_SIGNATURE HOME="$app_home" OMARCHY_PATH="$ROOT" \
      ./bin/test -V
  ) >"$test_tmp/app-build-test.log" 2>&1 ||
    fail "scaffolded app builds and passes bin/test without HYPRLAND_INSTANCE_SIGNATURE" "$(cat "$test_tmp/app-build-test.log")"
  grep -q 'themeFollowsUiStateWithoutHyprland' "$test_tmp/app-build-test.log" ||
    fail "scaffolded app tests cover ui.toml live updates" "$(cat "$test_tmp/app-build-test.log")"
  grep -q 'themePrefersUiStateOverHyprland' "$test_tmp/app-build-test.log" ||
    fail "scaffolded app tests verify ui.toml takes precedence over hyprctl" "$(cat "$test_tmp/app-build-test.log")"
  grep -q 'themeAsksHyprlandAgainOnlyWhenItReloads' "$test_tmp/app-build-test.log" ||
    fail "scaffolded app tests cover Hyprland fallback path" "$(cat "$test_tmp/app-build-test.log")"
  pass "scaffolded app builds and passes bin/test with ui.toml and no HYPRLAND_INSTANCE_SIGNATURE"
else
  skip "cmake or c++ not installed; skipping scaffold build test"
fi
