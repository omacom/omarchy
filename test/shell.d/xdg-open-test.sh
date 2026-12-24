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
(( $# == 2 )) || exit 1
printf '%s %s\n' "$1" "$2" >>"$TEST_GIO_LOG"
SH
chmod +x "$stub_bin/gio"

# install/config/xdg-open.sh writes an executable wrapper and leaves an existing one alone.
OMARCHY_XDG_OPEN_WRAPPER="$wrapper" bash -euo pipefail -c "source '$ROOT/install/config/xdg-open.sh'"
[[ -x $wrapper ]] || fail "install/config/xdg-open.sh installs an executable wrapper"
pass "install/config/xdg-open.sh installs an executable wrapper"

touch -d @1 "$wrapper"
OMARCHY_XDG_OPEN_WRAPPER="$wrapper" bash -euo pipefail -c "source '$ROOT/install/config/xdg-open.sh'"
[[ $(stat -c %Y "$wrapper") == "1" ]] || fail "an unchanged wrapper was reinstalled"
pass "an unchanged wrapper is left in place"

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

# Existing relative files (including scheme-like names like "Re: plan.txt") are
# prefixed with ./ so gio open does not parse them as URIs.
: >"$gio_log"
relative_dir="$test_tmp/rel"
mkdir -p "$relative_dir"
: >"$relative_dir/Re: plan.txt"
: >"$relative_dir/notes.txt"
(
  cd "$relative_dir"
  env -i PATH="$stub_bin:/usr/bin" WAYLAND_DISPLAY=wayland-1 TEST_GIO_LOG="$gio_log" \
    "$wrapper" "Re: plan.txt"
  env -i PATH="$stub_bin:/usr/bin" WAYLAND_DISPLAY=wayland-1 TEST_GIO_LOG="$gio_log" \
    "$wrapper" "./notes.txt"
)
[[ $(sed -n '1p' "$gio_log") == "open ./Re: plan.txt" ]] ||
  fail "scheme-like relative file is prefixed with ./" "$(cat "$gio_log")"
[[ $(sed -n '2p' "$gio_log") == "open ./notes.txt" ]] ||
  fail "already ./-prefixed relative file is passed through" "$(cat "$gio_log")"
pass "existing relative files are prefixed with ./ for gio open"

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

# Wrappers owned by Omarchy are refreshed on re-run.
printf '#!/bin/bash\n# Omarchy: delegate graphical xdg-open calls to gio open\necho old\n' >"$wrapper"
OMARCHY_XDG_OPEN_WRAPPER="$wrapper" bash -euo pipefail -c "source '$ROOT/install/config/xdg-open.sh'"
: >"$gio_log"
env -i PATH="$stub_bin:/usr/bin" WAYLAND_DISPLAY=wayland-1 TEST_GIO_LOG="$gio_log" \
  "$wrapper" "/tmp/refreshed.md"
[[ $(<"$gio_log") == "open /tmp/refreshed.md" ]] || fail "refreshed wrapper delegates to gio"
pass "Omarchy-managed wrappers are refreshed"

# Existing custom wrappers are preserved untouched.
printf '#!/bin/bash\necho custom\n' >"$wrapper"
OMARCHY_XDG_OPEN_WRAPPER="$wrapper" bash -euo pipefail -c "source '$ROOT/install/config/xdg-open.sh'"
grep -qxF 'echo custom' "$wrapper" || fail "install/config/xdg-open.sh preserves an existing custom wrapper"
pass "install/config/xdg-open.sh preserves an existing custom wrapper"

# Symlinks at the wrapper path are never overwritten, even if the target has the Omarchy header.
symlink_target="$test_tmp/symlink-target"
printf '#!/bin/bash\n# Omarchy: delegate graphical xdg-open calls to gio open\necho symlinked\n' >"$symlink_target"
rm -f "$wrapper"
ln -s "$symlink_target" "$wrapper"
OMARCHY_XDG_OPEN_WRAPPER="$wrapper" bash -euo pipefail -c "source '$ROOT/install/config/xdg-open.sh'"
[[ -L $wrapper ]] || fail "install/config/xdg-open.sh preserves a symlink at the wrapper path"
grep -qxF 'echo symlinked' "$symlink_target" || fail "install/config/xdg-open.sh does not overwrite symlink target"
pass "install/config/xdg-open.sh preserves a symlink at the wrapper path"
