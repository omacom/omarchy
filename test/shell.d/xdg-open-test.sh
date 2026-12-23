#!/bin/bash

set -euo pipefail

source "$(dirname "$0")/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

wrapper="$test_tmp/xdg-open"
stub_bin="$test_tmp/bin"
gio_log="$test_tmp/gio.log"
mkdir -p "$stub_bin"

cat >"$stub_bin/gio" <<'SH'
#!/bin/bash
printf '%s\n' "$*" >>"$TEST_GIO_LOG"
case ${2:-} in
  *does-not-exist* | *bad.example*) exit 1 ;;
esac
SH
chmod +x "$stub_bin/gio"

# install/config/xdg-open.sh writes an executable wrapper and leaves an existing one alone.
OMARCHY_XDG_OPEN_WRAPPER="$wrapper" bash -euo pipefail -c "source '$ROOT/install/config/xdg-open.sh'"
[[ -x $wrapper ]] || fail "install/config/xdg-open.sh installs an executable wrapper"
pass "install/config/xdg-open.sh installs an executable wrapper"

# Graphical single-target calls delegate to gio open, preserving spaces and URLs.
: >"$gio_log"
env -i PATH="$stub_bin:/usr/bin" WAYLAND_DISPLAY=wayland-1 TEST_GIO_LOG="$gio_log" \
  "$wrapper" "/tmp/my notes.md"
env -i PATH="$stub_bin:/usr/bin" DISPLAY=:0 TEST_GIO_LOG="$gio_log" \
  "$wrapper" "https://example.com/a?b=1"
[[ $(sed -n '1p' "$gio_log") == "open /tmp/my notes.md" ]] ||
  fail "graphical Wayland xdg-open delegates to gio open" "$(cat "$gio_log")"
[[ $(sed -n '2p' "$gio_log") == "open https://example.com/a?b=1" ]] ||
  fail "graphical X11 xdg-open delegates URLs to gio open" "$(cat "$gio_log")"
pass "graphical xdg-open delegates files and URLs to gio open"

# Flags fall through to /usr/bin/xdg-open instead of gio open.
: >"$gio_log"
version_out=$(env -i PATH="$stub_bin:/usr/bin" WAYLAND_DISPLAY=wayland-1 TEST_GIO_LOG="$gio_log" \
  "$wrapper" --version)
[[ $version_out == xdg-open* ]] || fail "xdg-open --version delegates to /usr/bin/xdg-open" "$version_out"
[[ ! -s $gio_log ]] || fail "xdg-open --version does not call gio" "$(cat "$gio_log")"
pass "xdg-open flags fall through to /usr/bin/xdg-open"

# Headless sessions (no DISPLAY or WAYLAND_DISPLAY) fall through to /usr/bin/xdg-open.
: >"$gio_log"
set +e
env -i PATH="$stub_bin:/usr/bin" TEST_GIO_LOG="$gio_log" \
  "$wrapper" "/nonexistent/headless.txt" >/dev/null 2>&1
headless_status=$?
set -e
(( headless_status != 0 )) || fail "headless xdg-open falls through to /usr/bin/xdg-open"
[[ ! -s $gio_log ]] || fail "headless xdg-open does not call gio" "$(cat "$gio_log")"
pass "headless xdg-open falls through to /usr/bin/xdg-open"

# Flatpak sandboxes fall through to /usr/bin/xdg-open's portal handler.
flatpak_runtime="$test_tmp/runtime"
mkdir -p "$flatpak_runtime"
: >"$flatpak_runtime/flatpak-info"
: >"$gio_log"
set +e
env -i PATH="$stub_bin:/usr/bin" WAYLAND_DISPLAY=wayland-1 XDG_RUNTIME_DIR="$flatpak_runtime" TEST_GIO_LOG="$gio_log" \
  "$wrapper" "/nonexistent/flatpak.txt" >/dev/null 2>&1
flatpak_status=$?
set -e
(( flatpak_status != 0 )) || fail "flatpak xdg-open falls through to /usr/bin/xdg-open"
[[ ! -s $gio_log ]] || fail "flatpak xdg-open does not call gio" "$(cat "$gio_log")"
pass "flatpak xdg-open falls through to /usr/bin/xdg-open"

# gio reports 1 for missing files; the wrapper translates that to xdg-open's
# documented status 2, while other gio failures keep their status.
set +e
env -i PATH="$stub_bin:/usr/bin" WAYLAND_DISPLAY=wayland-1 TEST_GIO_LOG="$gio_log" \
  "$wrapper" "$test_tmp/does-not-exist.txt" >/dev/null 2>&1
missing_status=$?
env -i PATH="$stub_bin:/usr/bin" WAYLAND_DISPLAY=wayland-1 TEST_GIO_LOG="$gio_log" \
  "$wrapper" "file://$test_tmp/does-not-exist.txt" >/dev/null 2>&1
missing_url_status=$?
env -i PATH="$stub_bin:/usr/bin" WAYLAND_DISPLAY=wayland-1 TEST_GIO_LOG="$gio_log" \
  "$wrapper" "https://bad.example/" >/dev/null 2>&1
bad_url_status=$?
set -e
(( missing_status == 2 )) || fail "missing file returns xdg-open status 2" "status=$missing_status"
(( missing_url_status == 2 )) || fail "missing file:// URL returns xdg-open status 2" "status=$missing_url_status"
(( bad_url_status == 1 )) || fail "gio URL failures keep their status" "status=$bad_url_status"
pass "missing files return status 2 and other gio failures keep their status"

# Wrappers installed by the earlier version of this script are refreshed.
printf '#!/bin/bash\n  exec gio open "$1"\n' >"$wrapper"
OMARCHY_XDG_OPEN_WRAPPER="$wrapper" bash -euo pipefail -c "source '$ROOT/install/config/xdg-open.sh'"
set +e
env -i PATH="$stub_bin:/usr/bin" WAYLAND_DISPLAY=wayland-1 TEST_GIO_LOG="$gio_log" \
  "$wrapper" "$test_tmp/does-not-exist.txt" >/dev/null 2>&1
refreshed_status=$?
set -e
(( refreshed_status == 2 )) || fail "earlier Omarchy wrapper is refreshed" "status=$refreshed_status"
pass "earlier Omarchy wrappers are refreshed"

# Existing custom wrappers are preserved untouched.
printf '#!/bin/bash\necho custom\n' >"$wrapper"
OMARCHY_XDG_OPEN_WRAPPER="$wrapper" bash -euo pipefail -c "source '$ROOT/install/config/xdg-open.sh'"
grep -qxF 'echo custom' "$wrapper" || fail "install/config/xdg-open.sh preserves an existing custom wrapper"
pass "install/config/xdg-open.sh preserves an existing custom wrapper"
