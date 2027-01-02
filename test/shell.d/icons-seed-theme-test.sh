#!/bin/bash

set -euo pipefail

# omarchy-icons-seed-theme writes the Omarchy icon theme into the user's icon
# directory, but a theme path a dotfile manager owns through a symlink (Home
# Manager linking into a read-only /nix/store, say) is left to its owner: the
# write there would fail, and a migration that fails stays pending and holds
# back every later one.

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'chmod -R u+w "$test_tmp" 2>/dev/null; rm -rf "$test_tmp"' EXIT

run_seed() {
  local home="$1"
  HOME="$home" XDG_DATA_HOME="$home/.local/share" \
    "$ROOT/bin/omarchy-icons-seed-theme"
}

# A plain writable home gets the index and the built-in icons.
home="$test_tmp/plain"
mkdir -p "$home"
run_seed "$home" >"$test_tmp/out"
icon_theme_dir="$home/.local/share/icons/Omarchy"
grep -Fq 'Directories=scalable/apps,scalable/places,scalable/mimetypes' "$icon_theme_dir/index.theme" ||
  fail "seeding writes the Omarchy index.theme" "$(cat "$test_tmp/out")"
[[ -f $icon_theme_dir/scalable/places/folder.svg ]] || fail "seeding installs the built-in folder icon"
[[ -f $icon_theme_dir/scalable/mimetypes/application-pdf.svg ]] || fail "seeding installs the built-in file-type icons"
pass "a writable home gets the index and the built-in icons"

# Icons already in the theme, including ones the user added, are kept, and the
# index is rewritten.
printf 'mine\n' >"$icon_theme_dir/scalable/places/folder.svg"
printf 'stale\n' >"$icon_theme_dir/index.theme"
run_seed "$home" >/dev/null
[[ $(<"$icon_theme_dir/scalable/places/folder.svg") == "mine" ]] || fail "seeding keeps an icon already in the theme"
grep -Fq 'Directories=scalable/apps,scalable/places,scalable/mimetypes' "$icon_theme_dir/index.theme" ||
  fail "seeding rewrites the index"
pass "seeding keeps existing icons and rewrites the index"

# A theme directory linked into a read-only store, as Home Manager does, is
# left alone: the write there would fail and hold back every later migration.
store="$test_tmp/store-dir"
mkdir -p "$store"
chmod 555 "$store"
home="$test_tmp/linked-dir"
mkdir -p "$home/.local/share/icons"
ln -s "$store" "$home/.local/share/icons/Omarchy"
run_seed "$home" >"$test_tmp/out"
grep -Fq "Preserving symlink-managed Omarchy icon theme" "$test_tmp/out" ||
  fail "a symlink-managed theme dir is reported" "$(cat "$test_tmp/out")"
[[ -z $(find "$store" -mindepth 1 -print -quit) ]] || fail "a symlink-managed theme dir is not written through"
[[ -L $home/.local/share/icons/Omarchy ]] || fail "a symlink-managed theme dir keeps its link"
pass "a theme dir symlinked into a read-only store is left to its owner"

# The same holds when a parent directory is the link.
store="$test_tmp/store-parent"
mkdir -p "$store/icons"
chmod 555 "$store/icons"
home="$test_tmp/linked-parent"
mkdir -p "$home/.local/share"
ln -s "$store/icons" "$home/.local/share/icons"
run_seed "$home" >"$test_tmp/out"
grep -Fq "Preserving symlink-managed Omarchy icon theme" "$test_tmp/out" ||
  fail "a theme under a symlinked parent is reported" "$(cat "$test_tmp/out")"
[[ -z $(find "$store/icons" -mindepth 1 -print -quit) ]] || fail "a theme under a symlinked parent is not written through"
pass "a theme under a symlinked parent directory is left to its owner"

# And when the index itself is the link, as xdg.dataFile entries create.
store="$test_tmp/store-index"
mkdir -p "$store"
printf 'managed\n' >"$store/index.theme"
chmod 444 "$store/index.theme"
home="$test_tmp/linked-index"
mkdir -p "$home/.local/share/icons/Omarchy"
ln -s "$store/index.theme" "$home/.local/share/icons/Omarchy/index.theme"
run_seed "$home" >"$test_tmp/out"
grep -Fq "Preserving symlink-managed Omarchy icon theme" "$test_tmp/out" ||
  fail "a symlink-managed index is reported" "$(cat "$test_tmp/out")"
[[ -L $home/.local/share/icons/Omarchy/index.theme ]] || fail "a symlink-managed index keeps its link"
[[ $(<"$store/index.theme") == "managed" ]] || fail "a symlink-managed index is not rewritten"
pass "a symlinked index.theme is left to its owner"

# A relative XDG_DATA_HOME is invalid per the XDG base directory spec and is
# ignored in favor of the default. The symlink walk needs an absolute path:
# dirname on a relative one bottoms out at ".", never reaches $HOME or /, and
# used to spin forever, hanging provisioning and every migration queued behind
# it. The timeout turns a regression into a test failure instead of a hang, and
# running from a different working directory shows the relative value is not
# used as-is either.
home="$test_tmp/relative-xdg-home"
cwd="$test_tmp/relative-xdg-cwd"
mkdir -p "$home" "$cwd"
(
  cd "$cwd"
  HOME="$home" XDG_DATA_HOME=.local/share timeout 10 "$ROOT/bin/omarchy-icons-seed-theme"
) >"$test_tmp/out" 2>&1 ||
  fail "a relative XDG_DATA_HOME does not hang the seed" "$(cat "$test_tmp/out")"
grep -Fq 'Directories=scalable/apps,scalable/places,scalable/mimetypes' "$home/.local/share/icons/Omarchy/index.theme" ||
  fail "a relative XDG_DATA_HOME falls back to the default data home" "$(cat "$test_tmp/out")"
[[ ! -e $cwd/.local/share/icons/Omarchy ]] ||
  fail "a relative XDG_DATA_HOME is not used relative to the working directory"
pass "a relative XDG_DATA_HOME is ignored and cannot hang the walk"

# A failure that is not about a managed directory still fails: only the
# dotfile-manager case is excused, so a real error keeps a migration pending
# instead of silently skipping the seed.
home="$test_tmp/broken"
mkdir -p "$home"
if HOME="$home" XDG_DATA_HOME="$home/.local/share" OMARCHY_PATH="$test_tmp/empty" \
  "$ROOT/bin/omarchy-icons-seed-theme" >"$test_tmp/out" 2>&1; then
  fail "seeding from a tree without the icon theme fails" "$(cat "$test_tmp/out")"
fi
pass "a real seeding failure still exits non-zero"
