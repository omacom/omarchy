#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

if (( EUID == 0 )); then
  skip "omarchy-pkg-quarantine-legacy-cursor ignores OMARCHY_CURSOR_QUARANTINE_ROOT as root"
  exit 0
fi

script="$ROOT/bin/omarchy-pkg-quarantine-legacy-cursor"
test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

stub_bin="$test_tmp/bin"
fake_root="$test_tmp/root"
mkdir -p "$stub_bin"

cat >"$stub_bin/omarchy-hw-aarch64-apple" <<'SH'
#!/bin/bash
[[ ${TEST_APPLE:-0} == "1" ]]
SH

cat >"$stub_bin/pacman" <<'SH'
#!/bin/bash
target=${@: -1}
[[ -n ${TEST_OWNED:-} ]] && grep -Fxq "$target" <<<"$TEST_OWNED"
SH

chmod +x "$stub_bin/"*

setup_root() {
  rm -rf "$fake_root"
  mkdir -p "$fake_root/opt/cursor" \
    "$fake_root/usr/local/bin" \
    "$fake_root/usr/share/applications" \
    "$fake_root/usr/share/icons/hicolor/256x256/apps" \
    "$fake_root/usr/share/icons/hicolor/scalable/apps"
  printf 'appimage\n' >"$fake_root/opt/cursor/cursor.AppImage"
  printf '#!/bin/sh\n' >"$fake_root/usr/local/bin/cursor"
  printf '[Desktop Entry]\n' >"$fake_root/usr/share/applications/cursor.desktop"
  printf '[Desktop Entry]\n' >"$fake_root/usr/share/applications/cursor-url-handler.desktop"
  printf 'png\n' >"$fake_root/usr/share/icons/hicolor/256x256/apps/cursor.png"
  printf 'svg\n' >"$fake_root/usr/share/icons/hicolor/scalable/apps/cursor.svg"
}

run_quarantine() {
  OMARCHY_CURSOR_QUARANTINE_ROOT="$fake_root" \
    OMARCHY_CURSOR_QUARANTINE_DATE="20261203" \
    PATH="$stub_bin:$PATH" \
    bash "$script"
}

# Non-Apple machine leaves /opt/cursor alone.
setup_root
TEST_APPLE=0 run_quarantine || fail "non-Apple machine exits 0"
[[ -d $fake_root/opt/cursor ]] || fail "non-Apple machine does not move /opt/cursor"
pass "non-Apple machines leave /opt/cursor untouched"

# Package-owned files are left alone.
setup_root
all_owned=$(printf '%s\n' \
  "$fake_root/opt/cursor" \
  "$fake_root/usr/local/bin/cursor" \
  "$fake_root/usr/share/applications/cursor.desktop" \
  "$fake_root/usr/share/applications/cursor-url-handler.desktop" \
  "$fake_root/usr/share/icons/hicolor/256x256/apps/cursor.png" \
  "$fake_root/usr/share/icons/hicolor/scalable/apps/cursor.svg")
TEST_APPLE=1 TEST_OWNED="$all_owned" run_quarantine || fail "package-owned Cursor files exit 0"
[[ -d $fake_root/opt/cursor && ! -e $fake_root/opt/cursor.legacy-20261203 ]] ||
  fail "package-owned Cursor files are never quarantined"
pass "package-owned Cursor files are left untouched"

# Unowned /opt/cursor and unowned /usr/share and /usr/local leftovers are moved aside while owned ones stay.
setup_root
TEST_APPLE=1 TEST_OWNED="$fake_root/usr/share/applications/cursor.desktop" run_quarantine >/dev/null ||
  fail "unowned /opt/cursor quarantine succeeds"
[[ ! -e $fake_root/opt/cursor &&
   -f $fake_root/opt/cursor.legacy-20261203/cursor.AppImage &&
   ! -e $fake_root/usr/local/bin/cursor &&
   -f $fake_root/opt/cursor.legacy-20261203/unowned/usr/local/bin/cursor &&
   ! -e $fake_root/usr/share/applications/cursor-url-handler.desktop &&
   -f $fake_root/opt/cursor.legacy-20261203/unowned/usr/share/applications/cursor-url-handler.desktop &&
   ! -e $fake_root/usr/share/icons/hicolor/256x256/apps/cursor.png &&
   -f $fake_root/opt/cursor.legacy-20261203/unowned/usr/share/icons/hicolor/256x256/apps/cursor.png &&
   ! -e $fake_root/usr/share/icons/hicolor/scalable/apps/cursor.svg &&
   -f $fake_root/opt/cursor.legacy-20261203/unowned/usr/share/icons/hicolor/scalable/apps/cursor.svg &&
   -f $fake_root/usr/share/applications/cursor.desktop ]] ||
  fail "unowned legacy Cursor files are quarantined without touching package-owned files"
pass "unowned legacy /opt/cursor, /usr/share, and /usr/local leftovers are quarantined safely"

# Leftover unowned /usr/share files are still quarantined even when /opt/cursor is already absent.
setup_root
rm -rf "$fake_root/opt/cursor"
TEST_APPLE=1 run_quarantine >/dev/null || fail "quarantine without /opt/cursor succeeds"
[[ ! -e $fake_root/usr/share/applications/cursor-url-handler.desktop &&
   -f $fake_root/opt/cursor.legacy-20261203/unowned/usr/share/applications/cursor-url-handler.desktop ]] ||
  fail "leftover unowned files are quarantined even without /opt/cursor"
pass "leftover unowned Cursor files are quarantined even when /opt/cursor is already gone"
