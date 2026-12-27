#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT

home_dir="$work/home"
stub_bin="$work/bin"
pkgbuilds="$work/pkgbuilds"
main_repo="$work/main-repo"
wt_repo="$work/wt-repo"
mkdir -p "$home_dir" "$stub_bin" "$pkgbuilds/omarchy-dev" "$main_repo"

git -C "$main_repo" init -q
git -C "$main_repo" config user.email test@example.com
git -C "$main_repo" config user.name Test
echo "hello" >"$main_repo/file.txt"
git -C "$main_repo" add file.txt
git -C "$main_repo" commit -q -m "init"
git -C "$main_repo" worktree add -q -b dev-wt "$wt_repo"
echo "dirty" >"$wt_repo/untracked.txt"

cat >"$pkgbuilds/omarchy-dev/PKGBUILD" <<'EOF'
pkgname=omarchy-dev
pkgver=0.1.0
pkgrel=1
pkgver() {
  echo "9.9.9"
}
EOF

cat >"$stub_bin/makepkg" <<'EOF'
#!/bin/bash
set -euo pipefail
printf '%s\n' "$OMARCHY_SRC" >"$TEST_OUT/omarchy_src"
cp PKGBUILD "$TEST_OUT/PKGBUILD.used"
ver=$(sed -n 's/^pkgver=//p' PKGBUILD)
touch "omarchy-dev-${ver}-1-x86_64.pkg.tar.zst"
sleep 0.05
touch "omarchy-dev-debug-${ver}-1-x86_64.pkg.tar.zst"
touch "omarchy-dev-${ver}-1-x86_64.pkg.tar.zst.sig"
EOF

cat >"$stub_bin/sudo" <<'EOF'
#!/bin/bash
set -euo pipefail
printf '%s\n' "$*" >"$TEST_OUT/sudo.args"
EOF
chmod +x "$stub_bin"/*

mkdir -p "$work/out"
(
  cd "$wt_repo"
  HOME="$home_dir" \
    OMARCHY_PKGBUILDS_DIR="$pkgbuilds" \
    TEST_OUT="$work/out" \
    PATH="$stub_bin:$PATH" \
    "$ROOT/bin/omarchy-dev-pkg-test" omarchy . >/dev/null
)

expected_sha=$(git -C "$wt_repo" rev-parse --short HEAD)
[[ $(<"$work/out/omarchy_src") == "$(realpath -- "$wt_repo")" ]] ||
  fail "relative checkout path resolves to absolute OMARCHY_SRC" "got $(<"$work/out/omarchy_src")"
grep -qxF "pkgver=dev.${expected_sha}.dirty" "$work/out/PKGBUILD.used" ||
  fail "dirty git worktree tags pkgver with .dirty" "$(<"$work/out/PKGBUILD.used")"
installed_args=$(<"$work/out/sudo.args")
[[ $installed_args == *"omarchy-dev-dev.${expected_sha}.dirty-1-x86_64.pkg.tar.zst" && $installed_args != *"-debug-"* ]] ||
  fail "installs the built package instead of the newer -debug- package" "$installed_args"
pass "omarchy-dev-pkg-test resolves relative worktrees, detects dirty worktrees, and skips -debug- packages"
