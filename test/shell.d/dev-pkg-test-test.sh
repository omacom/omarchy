#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
export HOME="$work/home" OMARCHY_PKGBUILDS_DIR="$work/pkgbuilds" TEST_OUT="$work/out" PATH="$work/bin:$PATH"
mkdir -p "$HOME" "$work/bin" "$OMARCHY_PKGBUILDS_DIR/omarchy-dev" "$TEST_OUT"

git init -q "$work/main"
git -C "$work/main" -c user.email=test@example.com -c user.name=Test commit -q --allow-empty -m init
git -C "$work/main" worktree add -q --detach "$work/linked checkout"
cd "$work/linked checkout"
touch untracked.txt

cat >"$OMARCHY_PKGBUILDS_DIR/omarchy-dev/PKGBUILD" <<'EOF'
pkgname=omarchy-dev
pkgver=0.1.0
pkgrel=1
pkgver() {
  echo "9.9.9"
}
EOF

cat >"$work/bin/makepkg" <<'EOF'
#!/bin/bash
set -euo pipefail
printf '%s\n' "$OMARCHY_SRC" >"$TEST_OUT/omarchy_src"
source PKGBUILD
printf '%s\n' "$pkgver" >"$TEST_OUT/version"
if [[ ${DEBUG_ONLY:-} != "1" ]]; then
  touch -d @1 "omarchy-dev-$pkgver-1-x86_64.pkg.tar.zst"
fi
touch "omarchy-dev-debug-$pkgver-1-x86_64.pkg.tar.zst" "omarchy-dev-$pkgver-1-x86_64.pkg.tar.zst.sig"
EOF

cat >"$work/bin/sudo" <<'EOF'
#!/bin/bash
for arg in "$@"; do
  [[ $arg == *.pkg.tar.* ]] && printf '%s\n' "${arg##*/}"
done >"$TEST_OUT/installed"
EOF
chmod +x "$work/bin/"*

"$ROOT/bin/omarchy-dev-pkg-test" omarchy . >/dev/null
version="dev.$(git rev-parse --short HEAD).dirty"
[[ $(<"$TEST_OUT/omarchy_src") == "$(pwd -P)" ]] || fail "relative checkout resolves to absolute OMARCHY_SRC"
[[ $(<"$TEST_OUT/version") == "$version" ]] || fail "dirty linked worktree tags pkgver with .dirty"
[[ $(<"$TEST_OUT/installed") == "omarchy-dev-$version-1-x86_64.pkg.tar.zst" ]] || fail "installs the main archive"
pass "omarchy-dev-pkg-test resolves relative worktrees, detects dirty worktrees, and skips -debug- packages"

rm "$TEST_OUT/installed"
if DEBUG_ONLY=1 "$ROOT/bin/omarchy-dev-pkg-test" omarchy . >/dev/null 2>"$TEST_OUT/error"; then
  fail "rejects a build with only debug and signature files"
fi
[[ ! -e $TEST_OUT/installed ]] && grep -qF "no built package found" "$TEST_OUT/error" ||
  fail "reports the missing package without installing anything" "$(<"$TEST_OUT/error")"
pass "omarchy-dev-pkg-test reports a missing main archive"
