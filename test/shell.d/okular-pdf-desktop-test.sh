#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

src_dir="$test_tmp/usr/share/applications"
mkdir -p "$src_dir" "$test_tmp/home/.local/share/applications"
cat >"$src_dir/okularApplication_pdf.desktop" <<'EOF'
[Desktop Entry]
Name=Okular
Exec=okular %U
MimeType=application/pdf;
NoDisplay=true
EOF

# The helper reads the system applications directory. Point it at the fixture
# by rewriting those paths.
sed "s|/usr/local/share/applications|$src_dir|g; s|/usr/share/applications|$src_dir|g" \
  "$ROOT/bin/omarchy-okular-pdf-desktop" >"$test_tmp/omarchy-okular-pdf-desktop"
chmod +x "$test_tmp/omarchy-okular-pdf-desktop"

HOME="$test_tmp/home" XDG_DATA_HOME="$test_tmp/home/.local/share" \
  "$test_tmp/omarchy-okular-pdf-desktop"

dest="$test_tmp/home/.local/share/applications/okularApplication_pdf.desktop"
[[ -f $dest ]] || fail "the Okular PDF launcher override was not written"
grep -q '^NoDisplay=' "$dest" && fail "the Okular PDF launcher is still hidden from Opens with" "$(cat "$dest")"
grep -qx 'MimeType=application/pdf;' "$dest" || fail "the Okular PDF launcher lost its PDF type" "$(cat "$dest")"
pass "Okular's PDF launcher is visible in Opens with"

printf '[Desktop Entry]\nExec=okular --presentation %%U\nNoDisplay=true\n' >"$dest"
HOME="$test_tmp/home" XDG_DATA_HOME="$test_tmp/home/.local/share" \
  "$test_tmp/omarchy-okular-pdf-desktop"
grep -qx 'Exec=okular --presentation %U' "$dest" || fail "a customized Okular launcher was replaced" "$(cat "$dest")"
grep -q '^NoDisplay=' "$dest" && fail "a customized Okular launcher is still hidden" "$(cat "$dest")"
pass "a customized Okular launcher keeps its settings"

# Installs after the migration must still unhide the launcher.
grep -q 'omarchy-okular-pdf-desktop' "$ROOT/bin/omarchy-pkg-add" ||
  fail "omarchy pkg add does not unhide Okular's PDF launcher"
grep -q 'omarchy-okular-pdf-desktop' "$ROOT/bin/omarchy-pkg-install" ||
  fail "the package picker does not unhide Okular's PDF launcher"
grep -q 'omarchy-okular-pdf-desktop' "$ROOT/bin/omarchy-refresh-applications" ||
  fail "omarchy-refresh-applications does not unhide Okular's PDF launcher"
pass "later installs and fresh setups unhide Okular's PDF launcher"
