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
  env -u XDG_STATE_HOME -u XDG_CONFIG_HOME \
    HOME="$home" XDG_RUNTIME_DIR="$test_tmp" OMARCHY_PATH="$ROOT" PATH="$stub_bin:$ROOT/bin:$PATH" \
    "$ROOT/bin/omarchy-theme-write-ui-state" "$@"
}

# 1. Defaults when neither Hyprland nor shell.toml nor prior ui.toml exists.
env -u HYPRLAND_INSTANCE_SIGNATURE -u XDG_STATE_HOME -u XDG_CONFIG_HOME \
  HOME="$home" XDG_RUNTIME_DIR="$test_tmp" OMARCHY_PATH="$ROOT" PATH="$stub_bin:$ROOT/bin:$PATH" \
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
default_out='{"int": 6}'
printf '%s\n' "${HYPRCTL_OUT-$default_out}"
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

# Identical values skip unnecessary rewrites so watchers are not woken up.
HYPRLAND_INSTANCE_SIGNATURE="test_sig" HYPRCTL_LOG="$hypr_log" HYPRCTL_OUT='{"int": 6}' \
  run_writer
inode_same=$(stat -c '%i' "$ui_file")
[[ $inode_after == "$inode_same" ]] || fail "omarchy-theme-write-ui-state skips rewriting identical ui.toml"
pass "omarchy-theme-write-ui-state reads Hyprland rounding, parses shell.toml, and writes atomically"

# 3. Preserves existing rounding when HYPRLAND_INSTANCE_SIGNATURE is unset or
#    when hyprctl exits non-zero (even if stdout emitted valid JSON).
: >"$hypr_log"
cat >"$home/.config/omarchy/shell.toml" <<'TOML'
[font]
base-size = 18
TOML

env -u HYPRLAND_INSTANCE_SIGNATURE -u XDG_STATE_HOME -u XDG_CONFIG_HOME \
  HYPRCTL_LOG="$hypr_log" HOME="$home" XDG_RUNTIME_DIR="$test_tmp" \
  OMARCHY_PATH="$ROOT" PATH="$stub_bin:$ROOT/bin:$PATH" \
  "$ROOT/bin/omarchy-theme-write-ui-state"

[[ ! -s $hypr_log ]] || fail "omarchy-theme-write-ui-state does not invoke hyprctl without HYPRLAND_INSTANCE_SIGNATURE"
[[ $(<"$ui_file") == $'rounding = 6\ntext_size = 18' ]] ||
  fail "omarchy-theme-write-ui-state preserves existing rounding when HYPRLAND_INSTANCE_SIGNATURE is unset" "$(<"$ui_file")"

HYPRLAND_INSTANCE_SIGNATURE="test_sig" HYPRCTL_LOG="$hypr_log" HYPRCTL_EXIT=1 HYPRCTL_OUT='{"int": 99}' \
  run_writer
[[ $(<"$ui_file") == $'rounding = 6\ntext_size = 18' ]] ||
  fail "omarchy-theme-write-ui-state ignores stdout and preserves rounding when hyprctl fails" "$(<"$ui_file")"
pass "omarchy-theme-write-ui-state preserves existing rounding when hyprctl is absent or fails"

# 4. Explicit flags override detection, normalize leading zeros, and reject overflow/invalid input.
: >"$hypr_log"
HYPRLAND_INSTANCE_SIGNATURE="test_sig" HYPRCTL_LOG="$hypr_log" \
  run_writer --rounding 08 --text-size=014

[[ ! -s $hypr_log ]] || fail "explicit --rounding skips invoking hyprctl"
[[ $(<"$ui_file") == $'rounding = 8\ntext_size = 14' ]] ||
  fail "explicit --rounding and --text-size normalize and write exact integers" "$(<"$ui_file")"

for bad_args in \
  "--rounding -1" \
  "--rounding abc" \
  "--rounding 257" \
  "--rounding 9223372036854775808" \
  "--rounding" \
  "--rounding=" \
  "--text-size 0" \
  "--text-size 257" \
  "--text-size 18446744073709551630" \
  "--text-size abc" \
  "--text-size" \
  "--text-size=" \
  "--output-dir" \
  "--output-dir=" \
  "--unknown"; do
  # shellcheck disable=SC2086
  if run_writer $bad_args >/dev/null 2>&1; then
    fail "omarchy-theme-write-ui-state rejects invalid arguments: $bad_args"
  fi
done
pass "omarchy-theme-write-ui-state honors explicit overrides and rejects overflow and invalid flags"

# 5. Symlink and directory hardening + XDG path support.
custom_state="$test_tmp/xdg-state"
custom_config="$test_tmp/xdg-config"
mkdir -p "$custom_state/omarchy/current/theme" "$custom_config/omarchy"
printf '[font]\nbase-size = 16\n' >"$custom_config/omarchy/shell.toml"
printf 'keep-me\n' >"$test_tmp/target.txt"
ln -s "$test_tmp/target.txt" "$custom_state/omarchy/current/theme/ui.toml"

env -u HYPRLAND_INSTANCE_SIGNATURE \
  HOME="$home" XDG_STATE_HOME="$custom_state" XDG_CONFIG_HOME="$custom_config" XDG_RUNTIME_DIR="$test_tmp" \
  OMARCHY_PATH="$ROOT" PATH="$stub_bin:$ROOT/bin:$PATH" \
  "$ROOT/bin/omarchy-theme-write-ui-state" --rounding 4

[[ ! -L $custom_state/omarchy/current/theme/ui.toml ]] ||
  fail "omarchy-theme-write-ui-state replaces a file symlink instead of writing through it"
[[ $(<"$test_tmp/target.txt") == "keep-me" ]] ||
  fail "omarchy-theme-write-ui-state leaves symlink target untouched"
[[ $(<"$custom_state/omarchy/current/theme/ui.toml") == $'rounding = 4\ntext_size = 16' ]] ||
  fail "omarchy-theme-write-ui-state respects XDG_STATE_HOME and XDG_CONFIG_HOME"

# Symlink-to-directory at ui.toml is atomically replaced without writing inside target dir.
dir_target="$test_tmp/dir-target"
mkdir -p "$dir_target"
rm -f "$custom_state/omarchy/current/theme/ui.toml"
ln -s "$dir_target" "$custom_state/omarchy/current/theme/ui.toml"
env -u HYPRLAND_INSTANCE_SIGNATURE \
  HOME="$home" XDG_STATE_HOME="$custom_state" XDG_CONFIG_HOME="$custom_config" XDG_RUNTIME_DIR="$test_tmp" \
  OMARCHY_PATH="$ROOT" PATH="$stub_bin:$ROOT/bin:$PATH" \
  "$ROOT/bin/omarchy-theme-write-ui-state" --rounding 5
[[ ! -L $custom_state/omarchy/current/theme/ui.toml && -f $custom_state/omarchy/current/theme/ui.toml ]] ||
  fail "omarchy-theme-write-ui-state atomically replaces a symlink-to-directory at ui.toml"
[[ -z $(ls -A "$dir_target") ]] ||
  fail "omarchy-theme-write-ui-state does not move temp files into a symlinked target directory"

# Real directory at ui.toml is refused cleanly.
rm -f "$custom_state/omarchy/current/theme/ui.toml"
mkdir -p "$custom_state/omarchy/current/theme/ui.toml"
if env -u HYPRLAND_INSTANCE_SIGNATURE \
  HOME="$home" XDG_STATE_HOME="$custom_state" XDG_CONFIG_HOME="$custom_config" XDG_RUNTIME_DIR="$test_tmp" \
  OMARCHY_PATH="$ROOT" PATH="$stub_bin:$ROOT/bin:$PATH" \
  "$ROOT/bin/omarchy-theme-write-ui-state" --rounding 5 >/dev/null 2>&1; then
  fail "omarchy-theme-write-ui-state refuses a real directory at ui.toml"
fi
rmdir "$custom_state/omarchy/current/theme/ui.toml"

# Symlinked theme_dir is refused cleanly (including with trailing slash or /. via --output-dir).
bad_state="$test_tmp/bad-state"
mkdir -p "$bad_state/omarchy/current" "$test_tmp/outside"
ln -s "$test_tmp/outside" "$bad_state/omarchy/current/theme"
if env -u HYPRLAND_INSTANCE_SIGNATURE \
  HOME="$home" XDG_STATE_HOME="$bad_state" XDG_CONFIG_HOME="$custom_config" XDG_RUNTIME_DIR="$test_tmp" \
  OMARCHY_PATH="$ROOT" PATH="$stub_bin:$ROOT/bin:$PATH" \
  "$ROOT/bin/omarchy-theme-write-ui-state" --rounding 5 >/dev/null 2>&1; then
  fail "omarchy-theme-write-ui-state refuses a symlinked theme directory"
fi
for bad_out in \
  "$bad_state/omarchy/current/theme/" \
  "$bad_state/omarchy/current/theme/." \
  "$bad_state/omarchy/current/theme/../outside"; do
  if env -u HYPRLAND_INSTANCE_SIGNATURE \
    HOME="$home" XDG_STATE_HOME="$custom_state" XDG_CONFIG_HOME="$custom_config" XDG_RUNTIME_DIR="$test_tmp" \
    OMARCHY_PATH="$ROOT" PATH="$stub_bin:$ROOT/bin:$PATH" \
    "$ROOT/bin/omarchy-theme-write-ui-state" --rounding 5 --output-dir "$bad_out" >/dev/null 2>&1; then
    fail "omarchy-theme-write-ui-state refuses symlink/dot-segment --output-dir: $bad_out"
  fi
done
[[ ! -e $test_tmp/outside/ui.toml ]] || fail "symlinked theme directory does not receive ui.toml"

# Lock file lives under state_home (not XDG_RUNTIME_DIR) and applies even when
# --output-dir points at current/theme with a trailing slash.
[[ -f $custom_state/omarchy/.ui-state.lock ]] || fail "ui-state lock file is created under XDG_STATE_HOME/omarchy"
lock_state="$test_tmp/lock-state"
mkdir -p "$lock_state/omarchy/current/theme"
ln -s "$test_tmp/target.txt" "$lock_state/omarchy/.ui-state.lock"
if env -u HYPRLAND_INSTANCE_SIGNATURE -u XDG_RUNTIME_DIR \
  HOME="$home" XDG_STATE_HOME="$lock_state" XDG_CONFIG_HOME="$custom_config" \
  OMARCHY_PATH="$ROOT" PATH="$stub_bin:$ROOT/bin:$PATH" \
  "$ROOT/bin/omarchy-theme-write-ui-state" --rounding 5 --output-dir "$lock_state/omarchy/current/theme/" >/dev/null 2>&1; then
  fail "omarchy-theme-write-ui-state takes the state-local lock when --output-dir targets current/theme/"
fi
pass "omarchy-theme-write-ui-state respects XDG paths and resists symlink and directory traps"

# 6. Effective text_size falls back from user shell.toml -> theme shell.toml -> 12,
#    ignores malformed/unmatched quotes, and omarchy-display-text-size reset follows it.
printf '#!/bin/bash\nexit 0\n' >"$stub_bin/gsettings"
printf '#!/bin/bash\nexit 1\n' >"$stub_bin/pgrep"
chmod +x "$stub_bin/gsettings" "$stub_bin/pgrep"

# Unmatched quote in user shell.toml is ignored; theme shell.toml provides 17.
printf '[font]\nbase-size = "19\n' >"$home/.config/omarchy/shell.toml"
printf '[font]\nbase-size = 17\n' >"$home/.local/state/omarchy/current/theme/shell.toml"
env -u HYPRLAND_INSTANCE_SIGNATURE -u XDG_STATE_HOME -u XDG_CONFIG_HOME \
  HOME="$home" XDG_RUNTIME_DIR="$test_tmp" OMARCHY_PATH="$ROOT" PATH="$stub_bin:$ROOT/bin:$PATH" \
  "$ROOT/bin/omarchy-theme-write-ui-state"
[[ $(<"$ui_file") == $'rounding = 8\ntext_size = 17' ]] ||
  fail "omarchy-theme-write-ui-state falls back to theme shell.toml and ignores unmatched quotes" "$(<"$ui_file")"

env -u HYPRLAND_INSTANCE_SIGNATURE -u XDG_STATE_HOME -u XDG_CONFIG_HOME \
  HOME="$home" XDG_RUNTIME_DIR="$test_tmp" OMARCHY_PATH="$ROOT" PATH="$stub_bin:$ROOT/bin:$PATH" \
  "$ROOT/bin/omarchy-display-text-size" 16 >/dev/null
[[ $(<"$ui_file") == $'rounding = 8\ntext_size = 16' ]] ||
  fail "omarchy-display-text-size updates text_size in ui.toml while preserving rounding" "$(<"$ui_file")"

env -u HYPRLAND_INSTANCE_SIGNATURE -u XDG_STATE_HOME -u XDG_CONFIG_HOME \
  HOME="$home" XDG_RUNTIME_DIR="$test_tmp" OMARCHY_PATH="$ROOT" PATH="$stub_bin:$ROOT/bin:$PATH" \
  "$ROOT/bin/omarchy-display-text-size" reset >/dev/null
[[ $(<"$ui_file") == $'rounding = 8\ntext_size = 17' ]] ||
  fail "omarchy-display-text-size reset falls back to active theme shell.toml base-size" "$(<"$ui_file")"

rm -f "$home/.local/state/omarchy/current/theme/shell.toml"
env -u HYPRLAND_INSTANCE_SIGNATURE -u XDG_STATE_HOME -u XDG_CONFIG_HOME \
  HOME="$home" XDG_RUNTIME_DIR="$test_tmp" OMARCHY_PATH="$ROOT" PATH="$stub_bin:$ROOT/bin:$PATH" \
  "$ROOT/bin/omarchy-display-text-size" reset >/dev/null
[[ $(<"$ui_file") == $'rounding = 8\ntext_size = 12' ]] ||
  fail "omarchy-display-text-size reset defaults to 12 when theme shell.toml has no base-size" "$(<"$ui_file")"
pass "omarchy-display-text-size and ui.toml resolve user -> theme -> default text size"

# 7. omarchy-theme-set stages ui.toml beside colors.toml, ignores spoofed ui.toml,
#    aligns with custom XDG roots, and refreshes rounding after Hyprland reload.
env -u HYPRLAND_INSTANCE_SIGNATURE -u XDG_STATE_HOME -u XDG_CONFIG_HOME \
  HOME="$home" XDG_RUNTIME_DIR="$test_tmp" OMARCHY_PATH="$ROOT" PATH="$stub_bin:$ROOT/bin:$PATH" \
  OMARCHY_THEME_HEADLESS=1 OMARCHY_THEME_SKIP_BACKGROUND=1 \
  "$ROOT/bin/omarchy-theme-set" "Tokyo Night" >/dev/null 2>&1
[[ -f $ui_file && -f $home/.local/state/omarchy/current/theme/colors.toml ]] ||
  fail "omarchy-theme-set writes ui.toml beside colors.toml"
[[ $(<"$ui_file") == $'rounding = 8\ntext_size = 12' ]] ||
  fail "omarchy-theme-set preserves rounding in headless mode and writes ui.toml" "$(<"$ui_file")"

spoof_theme="$home/.config/omarchy/themes/spoof-ui"
mkdir -p "$spoof_theme/.git" "$spoof_theme/ui.toml"
cp "$ROOT/themes/tokyo-night/colors.toml" "$spoof_theme/colors.toml"
env -u HYPRLAND_INSTANCE_SIGNATURE -u XDG_STATE_HOME -u XDG_CONFIG_HOME \
  HOME="$home" XDG_RUNTIME_DIR="$test_tmp" OMARCHY_PATH="$ROOT" PATH="$stub_bin:$ROOT/bin:$PATH" \
  OMARCHY_THEME_HEADLESS=1 OMARCHY_THEME_SKIP_BACKGROUND=1 \
  "$ROOT/bin/omarchy-theme-set" spoof-ui >/dev/null 2>&1
[[ -f $ui_file && $(<"$ui_file") == $'rounding = 8\ntext_size = 12' ]] ||
  fail "omarchy-theme-set ignores theme-supplied ui.toml entries" "$(ls -la "$home/.local/state/omarchy/current/theme")"

# Custom XDG_STATE_HOME + XDG_CONFIG_HOME stay aligned across theme-set & display-text-size.
xdg_state="$test_tmp/aligned-state"
xdg_config="$test_tmp/aligned-config"
mkdir -p "$xdg_state" "$xdg_config"
env -u HYPRLAND_INSTANCE_SIGNATURE \
  HOME="$home" XDG_STATE_HOME="$xdg_state" XDG_CONFIG_HOME="$xdg_config" XDG_RUNTIME_DIR="$test_tmp" \
  OMARCHY_PATH="$ROOT" PATH="$stub_bin:$ROOT/bin:$PATH" \
  OMARCHY_THEME_HEADLESS=1 OMARCHY_THEME_SKIP_BACKGROUND=1 \
  "$ROOT/bin/omarchy-theme-set" "Tokyo Night" >/dev/null 2>&1
[[ -f $xdg_state/omarchy/current/theme/colors.toml && -f $xdg_state/omarchy/current/theme/ui.toml ]] ||
  fail "omarchy-theme-set writes colors.toml and ui.toml into the same custom XDG_STATE_HOME"
env -u HYPRLAND_INSTANCE_SIGNATURE \
  HOME="$home" XDG_STATE_HOME="$xdg_state" XDG_CONFIG_HOME="$xdg_config" XDG_RUNTIME_DIR="$test_tmp" \
  OMARCHY_PATH="$ROOT" PATH="$stub_bin:$ROOT/bin:$PATH" \
  "$ROOT/bin/omarchy-display-text-size" 15 >/dev/null
[[ $(<"$xdg_state/omarchy/current/theme/ui.toml") == $'rounding = 0\ntext_size = 15' ]] ||
  fail "omarchy-display-text-size updates ui.toml under custom XDG roots" "$(<"$xdg_state/omarchy/current/theme/ui.toml")"

# Non-headless switch updates ui.toml with post-reload Hyprland rounding.
reload_bin="$test_tmp/reload-bin"
reload_home="$test_tmp/reload-home"
mkdir -p "$reload_bin" "$reload_home"
reload_marker="$test_tmp/reloaded"
cat >"$reload_bin/hyprctl" <<SH
#!/bin/bash
if [[ \$1 == "reload" ]]; then
  touch "$reload_marker"
  exit 0
fi
if [[ -f "$reload_marker" ]]; then
  printf '{"int": 10}\n'
else
  printf '{"int": 0}\n'
fi
SH
chmod +x "$reload_bin/hyprctl"
for cmd in omarchy-shell omarchy-theme-set-icons omarchy-restart-terminal omarchy-theme-set-foot \
  omarchy-theme-set-tmux omarchy-restart-btop omarchy-restart-opencode omarchy-restart-helix \
  omarchy-theme-set-hunk omarchy-theme-set-gnome omarchy-theme-set-qt omarchy-theme-set-pi \
  omarchy-theme-set-claude omarchy-theme-set-hermes omarchy-theme-set-t3code omarchy-theme-set-herdr-app \
  omarchy-theme-set-browser omarchy-theme-set-splash omarchy-theme-set-vscode omarchy-theme-set-obsidian \
  omarchy-theme-set-keyboard omarchy-theme-set-fcitx5 omarchy-theme-bg-cache omarchy-hook \
  omarchy-theme-set-herdr-machines; do
  printf '#!/bin/bash\nexit 0\n' >"$reload_bin/$cmd"
  chmod +x "$reload_bin/$cmd"
done
env -u XDG_STATE_HOME -u XDG_CONFIG_HOME \
  HYPRLAND_INSTANCE_SIGNATURE="test_sig" HOME="$reload_home" XDG_RUNTIME_DIR="$test_tmp" \
  OMARCHY_PATH="$ROOT" PATH="$reload_bin:$ROOT/bin:$PATH" \
  OMARCHY_THEME_SKIP_BACKGROUND=1 OMARCHY_THEME_WAIT=1 \
  "$ROOT/bin/omarchy-theme-set" "Tokyo Night" >/dev/null 2>&1
[[ $(<"$reload_home/.local/state/omarchy/current/theme/ui.toml") == $'rounding = 10\ntext_size = 12' ]] ||
  fail "omarchy-theme-set refreshes ui.toml after Hyprland reloads" "$(<"$reload_home/.local/state/omarchy/current/theme/ui.toml")"
pass "omarchy-theme-set stages ui.toml, honors XDG roots, and refreshes after Hyprland reload"

# 8. Scaffold validates display names, emits valid omarchy-app.toml, and builds + passes
#    bin/test with ui.toml and NO HYPRLAND_INSTANCE_SIGNATURE.
bad_display_long=$(python3 -c 'print("A" * 129)')
bad_display_del=$(printf 'Bad\x7fName')
for bad_display in "   " " Leading" "Trailing " "$bad_display_long" "$bad_display_del"; do
  bad_dir=$(mktemp -d "$test_tmp/bad-scaffold.XXXXXX")
  if (cd "$bad_dir" && "$ROOT/default/agents/skills/omarchy-make-app/scaffold" demo "$bad_display" --no-build >/dev/null 2>&1); then
    fail "scaffold rejects invalid display name: $(printf '%q' "$bad_display")"
  fi
done
pass "scaffold rejects display names that would fail manifest validation"

app_dir="$test_tmp/tally"
app_home="$test_tmp/app-home"
mkdir -p "$app_dir" "$app_home/.local/state/omarchy/current/theme"
printf 'rounding = 6\ntext_size = 14\n' >"$app_home/.local/state/omarchy/current/theme/ui.toml"

(
  cd "$app_dir"
  env -u HYPRLAND_INSTANCE_SIGNATURE -u XDG_STATE_HOME -u XDG_CONFIG_HOME \
    HOME="$app_home" OMARCHY_PATH="$ROOT" \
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
    env -u HYPRLAND_INSTANCE_SIGNATURE -u XDG_STATE_HOME -u XDG_CONFIG_HOME \
      HOME="$app_home" OMARCHY_PATH="$ROOT" \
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
