#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

stub_bin="$test_tmp/bin"
mkdir -p "$stub_bin" "$test_tmp/home/.local/share/applications"

cat >"$stub_bin/falkon" <<'SH'
#!/bin/bash
printf 'QT_STYLE_OVERRIDE=%s\n' "${QT_STYLE_OVERRIDE-}"
printf 'ARGS=%s\n' "$*"
SH
chmod +x "$stub_bin/falkon" "$ROOT/bin/omarchy-launch-falkon" "$ROOT/bin/omarchy-falkon-desktop"

out=$(HOME="$test_tmp/home" PATH="$stub_bin:$ROOT/bin:$PATH" omarchy-launch-falkon https://example.test)
[[ $out == $'QT_STYLE_OVERRIDE=Fusion\nARGS=https://example.test' ]] ||
  fail "Falkon launches with Fusion instead of qtengine" "$out"
pass "Falkon launches with Fusion instead of qtengine"

HOME="$test_tmp/home" PATH="$stub_bin:$ROOT/bin:$PATH" omarchy-falkon-desktop
desktop=$(find "$test_tmp/home/.local/share/applications" -name '*falkon*.desktop' | head -1)
[[ -n $desktop ]] || fail "the Falkon launcher override is written"
grep -qx 'Exec=omarchy-launch-falkon %U' "$desktop" ||
  fail "the Falkon launcher uses the Fusion wrapper" "$(cat "$desktop")"
pass "the Falkon launcher uses the Fusion wrapper"

cat >"$test_tmp/home/.local/share/applications/org.kde.falkon.desktop" <<'EOF'
[Desktop Entry]
Name=Falkon
Exec=falkon --private-window %U
Hidden=true
EOF
HOME="$test_tmp/home" PATH="$stub_bin:$ROOT/bin:$PATH" omarchy-falkon-desktop
grep -qx 'Exec=omarchy-launch-falkon --private-window %U' "$test_tmp/home/.local/share/applications/org.kde.falkon.desktop" ||
  fail "the Falkon launcher rewrite keeps custom arguments" "$(cat "$test_tmp/home/.local/share/applications/org.kde.falkon.desktop")"
grep -qx 'Hidden=true' "$test_tmp/home/.local/share/applications/org.kde.falkon.desktop" ||
  fail "the Falkon launcher rewrite keeps custom visibility" "$(cat "$test_tmp/home/.local/share/applications/org.kde.falkon.desktop")"
pass "the Falkon launcher rewrite keeps custom settings"

# Rewriting an already-wrapped entry is a no-op.
HOME="$test_tmp/home" PATH="$stub_bin:$ROOT/bin:$PATH" omarchy-falkon-desktop
grep -qx 'Exec=omarchy-launch-falkon --private-window %U' "$test_tmp/home/.local/share/applications/org.kde.falkon.desktop" ||
  fail "the Falkon launcher rewrite is idempotent" "$(cat "$test_tmp/home/.local/share/applications/org.kde.falkon.desktop")"
pass "the Falkon launcher rewrite is idempotent"

# An entry using a full command path keeps its arguments too.
cat >"$test_tmp/home/.local/share/applications/org.kde.falkon.desktop" <<'EOF'
[Desktop Entry]
Name=Falkon
Exec=/usr/bin/falkon --new-tab %U
Type=Application
EOF
HOME="$test_tmp/home" PATH="$stub_bin:$ROOT/bin:$PATH" omarchy-falkon-desktop
grep -qx 'Exec=omarchy-launch-falkon --new-tab %U' "$test_tmp/home/.local/share/applications/org.kde.falkon.desktop" ||
  fail "the Falkon launcher rewrite handles a full command path" "$(cat "$test_tmp/home/.local/share/applications/org.kde.falkon.desktop")"
pass "the Falkon launcher rewrite handles a full command path"
