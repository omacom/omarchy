#!/bin/bash

set -euo pipefail
source "$(dirname "$0")/base-test.sh"

scratch=$(mktemp -d)
trap 'rm -rf "$scratch"' EXIT
mkdir -p "$scratch/bin" "$scratch/home/Work/omarchy/omarchy-installer" "$scratch/recipes"
for package in omarchy-settings-dev omarchy-dev; do
  mkdir -p "$scratch/recipes/$package"
  printf 'pkgname=%s\npkgver=1\n' "$package" >"$scratch/recipes/$package/PKGBUILD"
done
cat >"$scratch/bin/makepkg" <<'STUB'
#!/bin/bash
set -euo pipefail
source PKGBUILD
printf 'build %s %s\n' "$pkgname" "$*" >>"$TEST_LOG"
[[ ${FAIL_BUILD:-} != "$pkgname" ]] || exit 1
# On a fresh machine omarchy-settings-dev is neither installed nor published
# as a dev.<sha> build yet, so makepkg -s cannot resolve it before the
# sibling archive below exists. -d skips that check.
has_syncdeps=0
has_nodeps=0
for arg in "$@"; do
  [[ $arg == "-s" ]] && has_syncdeps=1
  [[ $arg == "-d" ]] && has_nodeps=1
done
if [[ $pkgname == "omarchy-dev" && ${OMARCHY_TEST_FRESH:-} == "1" && $has_syncdeps == 1 && $has_nodeps == 0 ]]; then
  echo "error: failed to resolve omarchy-settings-dev" >&2
  exit 1
fi
: >"$pkgname-$pkgver-1-any.pkg.tar.zst"
STUB
cat >"$scratch/bin/sudo" <<'STUB'
#!/bin/bash
set -euo pipefail
[[ $1 == "pacman" && $2 == "-U" && $3 == "--noconfirm" && $4 == "--overwrite=*" ]]
shift 4
printf 'install' >>"$TEST_LOG"
for archive in "$@"; do
  [[ -f $archive ]]
  printf ' %s' "$(basename "$archive")" >>"$TEST_LOG"
done
printf '\n' >>"$TEST_LOG"
STUB
chmod +x "$scratch/bin/"*
export PATH="$scratch/bin:$PATH" HOME="$scratch/home" OMARCHY_PKGBUILDS_DIR="$scratch/recipes" TEST_LOG="$scratch/log"

OMARCHY_TEST_FRESH=1 "$ROOT/bin/omarchy-dev-pkg-test" >"$scratch/output" 2>&1 || fail 'default package pair builds and installs on a fresh machine' "$(cat "$scratch/output")"
[[ $(wc -l <"$TEST_LOG") == 3 ]] || fail 'one install follows both builds' "$(cat "$TEST_LOG")"
sed -n '1p' "$TEST_LOG" | rg -q '^build omarchy-settings-dev -s ' || fail 'settings builds first with synced deps' "$(cat "$TEST_LOG")"
sed -n '2p' "$TEST_LOG" | rg -q '^build omarchy-dev -d -s ' || fail 'runtime skips the settings dependency check' "$(cat "$TEST_LOG")"
sed -n '3p' "$TEST_LOG" | rg -q '^install omarchy-settings-dev-.* omarchy-dev-' || fail 'the pair installs in one pacman transaction'
pass 'pkg-test installs both packages together after building both'

: >"$TEST_LOG"
if FAIL_BUILD=omarchy-dev "$ROOT/bin/omarchy-dev-pkg-test" >"$scratch/output" 2>&1; then
  fail 'a failed second build stops pkg-test'
fi
! rg -q '^install' "$TEST_LOG" || fail 'a failed second build must not install settings alone'
pass 'a failed second build leaves the installed pair untouched'

: >"$TEST_LOG"
"$ROOT/bin/omarchy-dev-pkg-test" omarchy "$scratch/home/Work/omarchy/omarchy-installer" >"$scratch/output" 2>&1 || fail 'explicit single package builds' "$(cat "$scratch/output")"
[[ $(wc -l <"$TEST_LOG") == 2 ]] || fail 'explicit package has one build and one install'
sed -n '2p' "$TEST_LOG" | rg -q '^install omarchy-dev-[^ ]+$' || fail 'explicit package installs only its archive'
pass 'pkg-test retains single-package aliases and installation'
