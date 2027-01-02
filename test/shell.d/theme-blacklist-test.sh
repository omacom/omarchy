#!/bin/bash

set -euo pipefail

# omarchy-theme-blacklist offers the themes the picker can show, no more. The
# list comes from omarchy-theme-list --all --folders, so a theme made for other
# hardware or a directory with no palette of its own (which the backgrounds
# package can create) is never offered: restoring it would leave the picker
# unchanged. Hidden themes stay offered, preselected, so they can be restored.
# The theme browser reads the same --all list to tell installed themes apart
# from installable ones; theme-browser-installed-test.sh pins that contract
# against the real browser.

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

mock_bin="$test_tmp/bin"
mkdir -p "$mock_bin"

# Stand-in for the picker: record the entries it was offered (the arguments
# between the title and --) and the full call, then answer with the JSON array
# in OMARCHY_TEST_SELECTION_FILE. No file means the user cancelled.
cat >"$mock_bin/omarchy-menu-select" <<'SH'
#!/bin/bash
printf '%s\n' "$@" >"$OMARCHY_TEST_MENU_CALLS"
entries=()
while (( $# > 1 )); do
  shift
  [[ $1 == "--" ]] && break
  entries+=("$1")
done
if (( ${#entries[@]} > 0 )); then
  printf '%s\n' "${entries[@]}" >"$OMARCHY_TEST_MENU_ENTRIES"
fi
[[ -f $OMARCHY_TEST_SELECTION_FILE ]] || exit 1
cat "$OMARCHY_TEST_SELECTION_FILE"
SH
chmod +x "$mock_bin/omarchy-menu-select"

# A fixture omarchy: a theme for every machine and a directory with no palette
# of its own, the way the backgrounds package can leave one behind.
fixture="$test_tmp/omarchy"
mkdir -p "$fixture/themes/tokyo-night" "$fixture/themes/stray-backgrounds/backgrounds"
touch "$fixture/themes/tokyo-night/colors.toml"

home="$test_tmp/home"
mkdir -p "$home/.config/omarchy/themes"

menu_calls="$test_tmp/menu-calls"
menu_entries="$test_tmp/menu-entries"
selection_file="$test_tmp/selection"

run_blacklist() {
  rm -f "$menu_calls" "$menu_entries"
  HOME="$home" OMARCHY_PATH="$1" PATH="$mock_bin:$ROOT/bin:$PATH" \
    OMARCHY_TEST_MENU_CALLS="$menu_calls" OMARCHY_TEST_MENU_ENTRIES="$menu_entries" \
    OMARCHY_TEST_SELECTION_FILE="$selection_file" \
    bash "$ROOT/bin/omarchy-theme-blacklist" >"$test_tmp/out" 2>&1
}

echo '[]' >"$selection_file"

run_blacklist "$fixture" || fail "the menu runs" "$(cat "$test_tmp/out")"
grep -qx "tokyo-night" "$menu_entries" || fail "the menu offers an installed theme" "$(cat "$menu_entries")"
if grep -qx "stray-backgrounds" "$menu_entries"; then
  fail "the menu does not offer a directory with no palette" "$(cat "$menu_entries")"
fi
pass "the menu offers only themes the picker can show"

# A hidden theme is still offered, preselected, and leaving it unselected
# restores it; selecting one hides it.
mkdir -p "$home/.config/omarchy/hidden-themes"
touch "$home/.config/omarchy/hidden-themes/tokyo-night"

run_blacklist "$fixture" || fail "the menu runs with a hidden theme" "$(cat "$test_tmp/out")"
grep -qx "tokyo-night" "$menu_entries" || fail "a hidden theme is still offered so it can be restored" "$(cat "$menu_entries")"
grep -qx -- "--selected" "$menu_calls" || fail "a hidden theme comes preselected" "$(cat "$menu_calls")"
[[ ! -f $home/.config/omarchy/hidden-themes/tokyo-night ]] || fail "leaving a theme unselected restores it"
pass "a hidden theme is offered preselected and restores when unselected"

echo '["tokyo-night"]' >"$selection_file"
run_blacklist "$fixture" || fail "the menu runs when hiding a theme" "$(cat "$test_tmp/out")"
[[ -f $home/.config/omarchy/hidden-themes/tokyo-night ]] || fail "a selected theme is hidden"
pass "a selected theme is hidden"

# The list binary keeps a hidden theme with --all, which is what lets the
# browser count it as installed rather than offering to install a second copy.
# theme-browser-installed-test.sh opens the real browser against a hidden
# theme and checks that its installed list actually contains it.
visible=$(HOME="$home" OMARCHY_PATH="$fixture" PATH="$ROOT/bin:$PATH" bash "$ROOT/bin/omarchy-theme-list" --folders)
all=$(HOME="$home" OMARCHY_PATH="$fixture" PATH="$ROOT/bin:$PATH" bash "$ROOT/bin/omarchy-theme-list" --all --folders)
[[ $visible != *"tokyo-night"* ]] || fail "--folders omits a hidden theme" "$visible"
[[ $all == *"tokyo-night"* ]] || fail "--all --folders keeps a hidden theme" "$all"
pass "the list binary keeps a hidden theme with --all"

# With no theme installed at all the menu does not open on a blank entry.
empty_fixture="$test_tmp/empty-omarchy"
empty_home="$test_tmp/empty-home"
mkdir -p "$empty_fixture/themes" "$empty_home"
rm -f "$menu_calls" "$menu_entries"
if HOME="$empty_home" OMARCHY_PATH="$empty_fixture" PATH="$mock_bin:$ROOT/bin:$PATH" \
  OMARCHY_TEST_MENU_CALLS="$menu_calls" OMARCHY_TEST_MENU_ENTRIES="$menu_entries" \
  OMARCHY_TEST_SELECTION_FILE="$selection_file" \
  bash "$ROOT/bin/omarchy-theme-blacklist" >"$test_tmp/out" 2>&1; then
  fail "no theme installed refuses the menu" "$(cat "$test_tmp/out")"
fi
grep -q "No themes found." "$test_tmp/out" || fail "no theme installed says so" "$(cat "$test_tmp/out")"
[[ ! -f $menu_calls ]] || fail "no theme installed never opens the menu" "$(cat "$menu_calls")"
pass "no theme installed refuses the menu"

# A theme with a `hardware` file is offered only on the machine it names; the
# device-tree fixtures are read only by an unprivileged user.
require_platform_fixtures "the hardware theme scenarios"

mkdir -p "$fixture/themes/anduril-bluechip"
touch "$fixture/themes/anduril-bluechip/colors.toml"
printf 'anduril,bluechip\n' >"$fixture/themes/anduril-bluechip/hardware"

bluechip="$test_tmp/bluechip"
surface="$test_tmp/surface"
mkdir -p "$bluechip/proc/device-tree" "$surface/proc/device-tree"
printf '%s\0' anduril,bluechip qcom,glymur >"$bluechip/proc/device-tree/compatible"
printf '%s\0' microsoft,denali-oled qcom,x1e80100 >"$surface/proc/device-tree/compatible"

run_blacklist_on() {
  rm -f "$menu_calls" "$menu_entries"
  HOME="$home" OMARCHY_PATH="$fixture" OMARCHY_PROC_ROOT="$1/proc" PATH="$mock_bin:$ROOT/bin:$PATH" \
    OMARCHY_TEST_MENU_CALLS="$menu_calls" OMARCHY_TEST_MENU_ENTRIES="$menu_entries" \
    OMARCHY_TEST_SELECTION_FILE="$selection_file" \
    bash "$ROOT/bin/omarchy-theme-blacklist" >"$test_tmp/out" 2>&1
}

echo '[]' >"$selection_file"
rm -f "$home/.config/omarchy/hidden-themes/tokyo-night"

run_blacklist_on "$surface" || fail "the menu runs on a machine the hardware theme does not name" "$(cat "$test_tmp/out")"
if grep -qx "anduril-bluechip" "$menu_entries"; then
  fail "the menu does not offer a theme made for other hardware" "$(cat "$menu_entries")"
fi
pass "a theme made for other hardware is not offered"

run_blacklist_on "$bluechip" || fail "the menu runs on the machine the hardware theme names" "$(cat "$test_tmp/out")"
grep -qx "anduril-bluechip" "$menu_entries" || fail "the menu offers the hardware theme where it can be shown" "$(cat "$menu_entries")"
pass "a theme made for one machine is offered there"
