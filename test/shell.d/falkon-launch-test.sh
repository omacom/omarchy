#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

stub_bin="$test_tmp/bin"
system_apps="$test_tmp/share/applications"
mkdir -p "$stub_bin" "$system_apps" "$test_tmp/home/.local/share/applications"

# Keep the host out of the test: omarchy-falkon-desktop searches XDG_DATA_DIRS,
# so point it at an empty directory instead of /usr/share/applications.
run_falkon_desktop() {
  HOME="$test_tmp/home" XDG_DATA_HOME="$test_tmp/home/.local/share" \
    XDG_DATA_DIRS="$test_tmp/share" \
    PATH="$stub_bin:$ROOT/bin:$PATH" omarchy-falkon-desktop
}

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

run_falkon_desktop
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
run_falkon_desktop
grep -qx 'Exec=omarchy-launch-falkon --private-window %U' "$test_tmp/home/.local/share/applications/org.kde.falkon.desktop" ||
  fail "the Falkon launcher rewrite keeps custom arguments" "$(cat "$test_tmp/home/.local/share/applications/org.kde.falkon.desktop")"
grep -qx 'Hidden=true' "$test_tmp/home/.local/share/applications/org.kde.falkon.desktop" ||
  fail "the Falkon launcher rewrite keeps custom visibility" "$(cat "$test_tmp/home/.local/share/applications/org.kde.falkon.desktop")"
pass "the Falkon launcher rewrite keeps custom settings"

# Rewriting an already-wrapped entry is a no-op.
run_falkon_desktop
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
run_falkon_desktop
grep -qx 'Exec=omarchy-launch-falkon --new-tab %U' "$test_tmp/home/.local/share/applications/org.kde.falkon.desktop" ||
  fail "the Falkon launcher rewrite handles a full command path" "$(cat "$test_tmp/home/.local/share/applications/org.kde.falkon.desktop")"
pass "the Falkon launcher rewrite handles a full command path"

# Desktop Action sections must also go through the wrapper, or New Tab and
# friends still start a bare falkon under qtengine.
cat >"$system_apps/org.kde.falkon.desktop" <<'EOF'
[Desktop Entry]
Name=Falkon
Exec=falkon %u
Type=Application

[Desktop Action NewTab]
Name=New Tab
Exec=falkon --new-tab

[Desktop Action NewWindow]
Name=New Window
Exec=falkon --new-window

[Desktop Action PrivateBrowsing]
Name=Private Browsing
Exec=falkon --private-browsing
EOF
rm -f "$test_tmp/home/.local/share/applications/org.kde.falkon.desktop"
run_falkon_desktop
wrapped="$test_tmp/home/.local/share/applications/org.kde.falkon.desktop"
grep -qx 'Exec=omarchy-launch-falkon %u' "$wrapped" ||
  fail "the packaged Falkon launcher is wrapped" "$(cat "$wrapped")"
grep -qx 'Exec=omarchy-launch-falkon --new-tab' "$wrapped" ||
  fail "the New Tab action is wrapped" "$(cat "$wrapped")"
grep -qx 'Exec=omarchy-launch-falkon --new-window' "$wrapped" ||
  fail "the New Window action is wrapped" "$(cat "$wrapped")"
grep -qx 'Exec=omarchy-launch-falkon --private-browsing' "$wrapped" ||
  fail "the Private Browsing action is wrapped" "$(cat "$wrapped")"
pass "the Falkon launcher actions use the Fusion wrapper"

# No Falkon installed and no desktop entry means no launcher gets written.
rm -f "$stub_bin/falkon" "$system_apps/org.kde.falkon.desktop" "$test_tmp/home/.local/share/applications/org.kde.falkon.desktop"
no_falkon_bin="$test_tmp/no-falkon-bin"
mkdir -p "$no_falkon_bin"
cat >"$no_falkon_bin/omarchy-cmd-present" <<'SH'
#!/bin/bash
[[ ${1-} == falkon ]] && exit 1
command -v "$1" >/dev/null 2>&1
SH
chmod +x "$no_falkon_bin/omarchy-cmd-present"
HOME="$test_tmp/home" XDG_DATA_HOME="$test_tmp/home/.local/share" XDG_DATA_DIRS="$test_tmp/share" PATH="$no_falkon_bin:$stub_bin:$ROOT/bin:/usr/bin:/bin" omarchy-falkon-desktop
[[ -z $(find "$test_tmp/home/.local/share/applications" -name '*falkon*') ]] ||
  fail "no Falkon launcher is written when Falkon is missing" "$(find "$test_tmp/home/.local/share/applications" -name '*falkon*')"
pass "no Falkon launcher is written when Falkon is missing"
