#!/bin/bash

set -euo pipefail

source "$(dirname "$0")/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

test_home="$test_tmp/home"
runtime_dir="$test_tmp/runtime"
themes_dir="$test_home/.config/omarchy/themes"
current_state="$test_home/.local/state/omarchy/current"
remotes_dir="$test_tmp/remotes"
mkdir -p "$themes_dir" "$runtime_dir" "$remotes_dir"

init_theme_repo() {
  local name="$1" bg1="$2" bg2="$3"
  local remote="$remotes_dir/$name.git"
  local work="$test_tmp/work-$name"

  git init --bare -q "$remote"
  git clone -q "$remote" "$work"
  git -C "$work" config user.name "Test"
  git -C "$work" config user.email "test@example.com"
  mkdir -p "$work/backgrounds"
  cat >"$work/colors.toml" <<'EOF'
accent = "#d47a32"
cursor = "#ebe3d2"
foreground = "#ebe3d2"
background = "#0d100d"
selection_foreground = "#0d100d"
selection_background = "#ebe3d2"
color0 = "#0d100d"
color1 = "#b8472e"
color2 = "#638556"
color3 = "#d9a44e"
color4 = "#5e7a84"
color5 = "#a85644"
color6 = "#4f7a73"
color7 = "#ebe3d2"
color8 = "#8b8f7f"
color9 = "#b8472e"
color10 = "#638556"
color11 = "#d9a44e"
color12 = "#5e7a84"
color13 = "#a85644"
color14 = "#4f7a73"
color15 = "#ebe3d2"
EOF
  printf '%s' "$bg1" >"$work/backgrounds/0-first.webp"
  printf '%s' "$bg2" >"$work/backgrounds/1-second.webp"
  git -C "$work" add .
  git -C "$work" commit -q -m "initial"
  git -C "$work" push -q origin HEAD:main
  git -C "$remote" symbolic-ref HEAD refs/heads/main

  git clone -q "$remote" "$themes_dir/$name"
}

run_set() {
  HOME="$test_home" XDG_RUNTIME_DIR="$runtime_dir" OMARCHY_PATH="$ROOT" PATH="$ROOT/bin:$PATH" \
    OMARCHY_THEME_HEADLESS=1 "$ROOT/bin/omarchy-theme-set" "$1" >/dev/null
}

run_update() {
  HOME="$test_home" XDG_RUNTIME_DIR="$runtime_dir" OMARCHY_PATH="$ROOT" PATH="$ROOT/bin:$PATH" \
    OMARCHY_THEME_HEADLESS=1 "$ROOT/bin/omarchy-theme-update"
}

init_theme_repo "alpha" "alpha-v1-first" "alpha-v1-second"
init_theme_repo "beta" "beta-v1-first" "beta-v1-second"

# Activate alpha and select its second background
run_set "alpha"
ln -nsf "$current_state/theme/backgrounds/1-second.webp" "$current_state/background"
gen_before=$(<"$current_state/theme.generation")

# 1. Updating when nothing changed does not reapply the active theme
output=$(run_update)
[[ $output != *"Reapplying active theme"* ]] || fail "no-op update should not reapply active theme"
[[ $(<"$current_state/theme.generation") == "$gen_before" ]] || fail "no-op update should not bump theme generation"
pass "omarchy-theme-update skips reapply when already up to date"

# 2. Updating only an inactive theme (beta) pulls it without switching away from alpha
printf 'beta-v2-first' >"$test_tmp/work-beta/backgrounds/0-first.webp"
git -C "$test_tmp/work-beta" add .
git -C "$test_tmp/work-beta" commit -q -m "update beta"
git -C "$test_tmp/work-beta" push -q origin HEAD:main

output=$(run_update)
[[ $(<"$themes_dir/beta/backgrounds/0-first.webp") == "beta-v2-first" ]] || fail "inactive theme should be pulled"
[[ $output != *"Reapplying active theme"* ]] || fail "updating inactive theme should not reapply active theme"
[[ $(<"$current_state/theme.name") == "alpha" ]] || fail "active theme should remain alpha"
[[ $(<"$current_state/theme.generation") == "$gen_before" ]] || fail "inactive update should not bump theme generation"
pass "omarchy-theme-update pulls inactive themes without switching active theme"

# 3. Updating the active theme (alpha) pulls, re-stages updated backgrounds, and keeps the selected background
printf 'alpha-v2-second' >"$test_tmp/work-alpha/backgrounds/1-second.webp"
git -C "$test_tmp/work-alpha" add .
git -C "$test_tmp/work-alpha" commit -q -m "update alpha"
git -C "$test_tmp/work-alpha" push -q origin HEAD:main

output=$(run_update)
[[ $output == *"Reapplying active theme: alpha"* ]] || fail "active theme update should report reapplying"
[[ $(<"$current_state/theme.name") == "alpha" ]] || fail "active theme should still be alpha"
[[ $(<"$current_state/theme.generation") != "$gen_before" ]] || fail "active theme update should bump theme generation"
[[ $(basename "$(readlink "$current_state/background")") == "1-second.webp" ]] || fail "active theme update should keep the selected background"
[[ $(<"$current_state/theme/backgrounds/1-second.webp") == "alpha-v2-second" ]] || fail "staged background should contain updated artwork"
pass "omarchy-theme-update reapplies active theme with updated backgrounds while keeping current background"

# 4. A conflicting rebase pull on the active theme exits non-zero and leaves the live theme untouched
gen_before=$(<"$current_state/theme.generation")
git -C "$themes_dir/alpha" config user.name "Test"
git -C "$themes_dir/alpha" config user.email "test@example.com"
git -C "$themes_dir/alpha" config pull.rebase true
sed -i 's/background = "#0d100d"/background = "#111111"/' "$themes_dir/alpha/colors.toml"
git -C "$themes_dir/alpha" add colors.toml
git -C "$themes_dir/alpha" commit -q -m "local color tweak"

sed -i 's/background = "#0d100d"/background = "#222222"/' "$test_tmp/work-alpha/colors.toml"
git -C "$test_tmp/work-alpha" add colors.toml
git -C "$test_tmp/work-alpha" commit -q -m "upstream color change"
git -C "$test_tmp/work-alpha" push -q origin HEAD:main

rc=0
output=$(run_update 2>&1) || rc=$?
(( rc != 0 )) || fail "conflicting pull on active theme should exit non-zero"
[[ $output != *"Reapplying active theme"* ]] || fail "conflicting pull should not reapply active theme"
[[ $(<"$current_state/theme.generation") == "$gen_before" ]] || fail "conflicting pull should not bump theme generation"
! grep -q '<<<<<<<' "$current_state/theme/colors.toml" || fail "live colors.toml should not contain conflict markers"
grep -q 'background = "#0d100d"' "$current_state/theme/colors.toml" || fail "live colors.toml should preserve working color"
pass "omarchy-theme-update exits non-zero and preserves live theme on conflicting rebase pull"

# Abort the in-progress rebase so alpha is clean again, then test an unreachable remote failure
git -C "$themes_dir/alpha" rebase --abort
git -C "$themes_dir/alpha" remote set-url origin "$test_tmp/nonexistent-remote.git"

# 5. A failed pull (e.g., unreachable remote) on the active theme exits non-zero
rc=0
output=$(run_update 2>&1) || rc=$?
(( rc != 0 )) || fail "unreachable remote pull should exit non-zero"
[[ $output != *"Reapplying active theme"* ]] || fail "failed pull should not reapply active theme"
pass "omarchy-theme-update exits non-zero when a theme pull fails"

# 6. OMARCHY_THEME_ONLY_IF_CURRENT=1 does not undo a concurrent theme switch
run_set "beta"
gen_beta=$(<"$current_state/theme.generation")
HOME="$test_home" XDG_RUNTIME_DIR="$runtime_dir" OMARCHY_PATH="$ROOT" PATH="$ROOT/bin:$PATH" \
  OMARCHY_THEME_HEADLESS=1 OMARCHY_THEME_KEEP_BACKGROUND=1 OMARCHY_THEME_ONLY_IF_CURRENT=1 \
  "$ROOT/bin/omarchy-theme-set" "alpha" >/dev/null
[[ $(<"$current_state/theme.name") == "beta" ]] || fail "OMARCHY_THEME_ONLY_IF_CURRENT=1 should not switch away from beta"
[[ $(<"$current_state/theme.generation") == "$gen_beta" ]] || fail "OMARCHY_THEME_ONLY_IF_CURRENT=1 should not bump theme generation"
pass "OMARCHY_THEME_ONLY_IF_CURRENT=1 skips reapply when another theme is now active"

# 7. Non-headless reapply does not leak OMARCHY_THEME_ONLY_IF_CURRENT or OMARCHY_THEME_KEEP_BACKGROUND into theme-set hooks
run_set "alpha"
stub_bin="$test_tmp/stub-bin"
mkdir -p "$stub_bin" "$test_home/.config/omarchy/hooks"
cat >"$stub_bin/noop" <<'STUB'
#!/bin/bash
exit 0
STUB
chmod +x "$stub_bin/noop"
for command in "$ROOT"/bin/omarchy-restart-* "$ROOT"/bin/omarchy-theme-set-* omarchy-theme-bg-cache omarchy-shell omarchy-notification-send hyprctl owe; do
  ln -sf noop "$stub_bin/${command##*/}"
done

cat >"$test_home/.config/omarchy/hooks/theme-set" <<HOOK
#!/bin/bash
if [[ -n \${OMARCHY_THEME_ONLY_IF_CURRENT:-} || -n \${OMARCHY_THEME_KEEP_BACKGROUND:-} ]]; then
  echo "leaked" >"$test_tmp/leaked"
fi
if [[ \$1 == "alpha" ]]; then
  OMARCHY_THEME_WAIT=1 "$ROOT/bin/omarchy-theme-set" beta </dev/null >/dev/null 2>&1
fi
HOOK
chmod +x "$test_home/.config/omarchy/hooks/theme-set"

HOME="$test_home" XDG_RUNTIME_DIR="$runtime_dir" OMARCHY_PATH="$ROOT" PATH="$stub_bin:$ROOT/bin:$PATH" \
  OMARCHY_THEME_WAIT=1 OMARCHY_THEME_KEEP_BACKGROUND=1 OMARCHY_THEME_ONLY_IF_CURRENT=1 \
  "$ROOT/bin/omarchy-theme-set" "alpha" </dev/null >/dev/null

[[ ! -f "$test_tmp/leaked" ]] || fail "update flags should not leak into theme-set hooks"
[[ $(<"$current_state/theme.name") == "beta" ]] || fail "theme-set hook should be able to switch themes during update reapply"
pass "non-headless update reapply unsets update flags before running theme-set hooks"
