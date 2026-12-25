#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

script="$ROOT/bin/omarchy-install-apple-chromium-gpu"
test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

stub_bin="$test_tmp/bin"
test_home="$test_tmp/home"
mkdir -p "$stub_bin" "$test_home/.config"

cat >"$stub_bin/omarchy-hw-aarch64-apple" <<'SH'
#!/bin/bash
[[ ${MOCK_APPLE:-0} == 1 ]]
SH
chmod +x "$stub_bin/omarchy-hw-aarch64-apple"

run_helper() {
  HOME="$test_home" PATH="$stub_bin:$ROOT/bin:$PATH" "$script"
}

chromium_conf="$test_home/.config/chromium-flags.conf"
chrome_conf="$test_home/.config/chrome-flags.conf"

# Missing chromium-flags.conf is a clean no-op on Apple Silicon.
MOCK_APPLE=1 run_helper
[[ ! -e $chromium_conf ]] || fail "missing chromium-flags.conf must not be created"
pass "missing chromium-flags.conf is left alone"

# Non-Apple hosts do nothing.
printf '# comment\n--enable-features=TouchpadOverscrollHistoryNavigation\n' >"$chromium_conf"
printf -- '--enable-features=TouchpadOverscrollHistoryNavigation\n' >"$chrome_conf"
chrome_before=$(cat "$chrome_conf")

MOCK_APPLE=0 run_helper
! grep -Fq 'SkiaGraphite' "$chromium_conf" ||
  fail "non-Apple host must not add SkiaGraphite"
! grep -Fq -- '--use-angle=vulkan' "$chromium_conf" ||
  fail "non-Apple host must not add --use-angle=vulkan"
! grep -Fq -- '--skia-graphite-backend=dawn-vulkan' "$chromium_conf" ||
  fail "non-Apple host must not add --skia-graphite-backend=dawn-vulkan"
[[ $(cat "$chrome_conf") == "$chrome_before" ]] ||
  fail "non-Apple host must not modify chrome-flags.conf"
pass "non-Apple hosts skip Apple Silicon Chromium GPU flags"

# Apple Silicon enables GraphiteDawnVulkan + ANGLE Vulkan in chromium-flags.conf
# only, never touching chrome-flags.conf.
MOCK_APPLE=1 run_helper
grep -Fqx -- '--use-angle=vulkan' "$chromium_conf" ||
  fail "Apple Silicon adds --use-angle=vulkan" "$(cat "$chromium_conf")"
grep -Fqx -- '--skia-graphite-backend=dawn-vulkan' "$chromium_conf" ||
  fail "Apple Silicon adds --skia-graphite-backend=dawn-vulkan" "$(cat "$chromium_conf")"
grep -Fqx -- '--enable-features=TouchpadOverscrollHistoryNavigation,SkiaGraphite' "$chromium_conf" ||
  fail "Apple Silicon appends SkiaGraphite to --enable-features" "$(cat "$chromium_conf")"
[[ $(cat "$chrome_conf") == "$chrome_before" ]] ||
  fail "Apple Silicon must leave chrome-flags.conf untouched" "$(cat "$chrome_conf")"
pass "Apple Silicon configures GraphiteDawnVulkan and ANGLE Vulkan for Chromium only"

# Running a second time is idempotent.
before=$(cat "$chromium_conf")
MOCK_APPLE=1 run_helper
[[ $(cat "$chromium_conf") == "$before" ]] ||
  fail "omarchy-install-apple-chromium-gpu must be idempotent" "$(cat "$chromium_conf")"
pass "Apple Silicon Chromium GPU setup is idempotent"

# Explicit user --use-angle and --skia-graphite-backend overrides are preserved,
# and files without a trailing newline or --enable-features get a clean line.
printf -- '--use-angle=gles-egl\n--skia-graphite-backend=dawn-metal' >"$chromium_conf"
MOCK_APPLE=1 run_helper
grep -Fqx -- '--use-angle=gles-egl' "$chromium_conf" &&
  ! grep -Fq -- '--use-angle=vulkan' "$chromium_conf" ||
  fail "user --use-angle override must be preserved" "$(cat "$chromium_conf")"
grep -Fqx -- '--skia-graphite-backend=dawn-metal' "$chromium_conf" &&
  ! grep -Fq -- '--skia-graphite-backend=dawn-vulkan' "$chromium_conf" ||
  fail "user --skia-graphite-backend override must be preserved" "$(cat "$chromium_conf")"
grep -Fqx -- '--enable-features=SkiaGraphite' "$chromium_conf" ||
  fail "missing --enable-features line gets --enable-features=SkiaGraphite" "$(cat "$chromium_conf")"
pass "explicit user ANGLE/Graphite backend overrides and missing trailing newline are handled cleanly"

# Explicit user --disable-features=SkiaGraphite opt-out is respected.
printf -- '--enable-features=OverlayScrollbar\n--disable-features=Foo,SkiaGraphite,Bar\n' >"$chromium_conf"
MOCK_APPLE=1 run_helper
grep -Fqx -- '--use-angle=vulkan' "$chromium_conf" ||
  fail "ANGLE Vulkan is still enabled when only SkiaGraphite is opted out" "$(cat "$chromium_conf")"
! grep -Fq -- '--skia-graphite-backend=' "$chromium_conf" ||
  fail "Graphite backend must not be added when user disabled SkiaGraphite" "$(cat "$chromium_conf")"
grep -Fqx -- '--enable-features=OverlayScrollbar' "$chromium_conf" ||
  fail "SkiaGraphite must not be re-enabled when user disabled it" "$(cat "$chromium_conf")"
pass "user --disable-features=SkiaGraphite opt-out is respected"

# Commented-out flags do not suppress setup.
printf '# --use-angle=gles-egl\n# --skia-graphite-backend=dawn-metal\n# --enable-features=SkiaGraphite\n--ozone-platform=wayland\n' >"$chromium_conf"
MOCK_APPLE=1 run_helper
grep -Fqx -- '--use-angle=vulkan' "$chromium_conf" &&
  grep -Fqx -- '--skia-graphite-backend=dawn-vulkan' "$chromium_conf" &&
  grep -Fqx -- '--enable-features=SkiaGraphite' "$chromium_conf" ||
  fail "commented-out flags must not suppress setup" "$(cat "$chromium_conf")"
pass "commented-out flags do not suppress Apple Silicon Chromium GPU setup"

# Shared target with chrome-flags.conf (symlink or hardlink) is left untouched
# so Google Chrome never receives Chromium-only Graphite flags.
printf -- '--enable-features=TouchpadOverscrollHistoryNavigation\n' >"$chrome_conf"
rm -f "$chromium_conf"
ln -s "$chrome_conf" "$chromium_conf"
MOCK_APPLE=1 run_helper
! grep -Fq 'SkiaGraphite' "$chrome_conf" &&
  ! grep -Fq -- '--skia-graphite-backend=' "$chrome_conf" &&
  ! grep -Fq -- '--use-angle=vulkan' "$chrome_conf" ||
  fail "symlinked chromium-flags.conf -> chrome-flags.conf must not be modified" "$(cat "$chrome_conf")"
rm -f "$chromium_conf"
ln "$chrome_conf" "$chromium_conf"
MOCK_APPLE=1 run_helper
! grep -Fq 'SkiaGraphite' "$chrome_conf" &&
  ! grep -Fq -- '--skia-graphite-backend=' "$chrome_conf" &&
  ! grep -Fq -- '--use-angle=vulkan' "$chrome_conf" ||
  fail "hardlinked chromium-flags.conf -> chrome-flags.conf must not be modified" "$(cat "$chrome_conf")"
rm -f "$chromium_conf"
pass "chromium-flags.conf sharing a target with chrome-flags.conf is never modified"

# Quoted switches/values and switch-like text inside quoted arguments are
# parsed consistently with /usr/bin/chromium.
printf '"--use-angle=gles-egl"\n"--skia-graphite-backend=dawn-gl"\n--disable-features="SkiaGraphite"\n' >"$chromium_conf"
quoted_before=$(cat "$chromium_conf")
MOCK_APPLE=1 run_helper
[[ $(cat "$chromium_conf") == "$quoted_before" ]] ||
  fail "quoted overrides and opt-out must be preserved" "$(cat "$chromium_conf")"

printf -- '--user-agent="test --enable-features=Foo value"\n' >"$chromium_conf"
MOCK_APPLE=1 run_helper
grep -Fqx -- '--user-agent="test --enable-features=Foo value"' "$chromium_conf" &&
  grep -Fqx -- '--use-angle=vulkan' "$chromium_conf" &&
  grep -Fqx -- '--skia-graphite-backend=dawn-vulkan' "$chromium_conf" &&
  grep -Fqx -- '--enable-features=SkiaGraphite' "$chromium_conf" ||
  fail "switch-like text inside quoted value must not be corrupted" "$(cat "$chromium_conf")"

printf -- '--enable-features="Foo,Bar"\n' >"$chromium_conf"
MOCK_APPLE=1 run_helper
grep -Fqx -- '--enable-features=Foo,Bar,SkiaGraphite' "$chromium_conf" ||
  fail "quoted --enable-features preserves existing features when adding SkiaGraphite" "$(cat "$chromium_conf")"
quoted_after=$(cat "$chromium_conf")
MOCK_APPLE=1 run_helper
[[ $(cat "$chromium_conf") == "$quoted_after" ]] ||
  fail "quoted --enable-features update must be idempotent" "$(cat "$chromium_conf")"

# Mixed unquoted and quoted --enable-features lines must not mangle the quoted
# line and must preserve the last effective feature list.
printf -- '--enable-features=TouchpadOverscrollHistoryNavigation\n--enable-features="OverlayScrollbar"\n' >"$chromium_conf"
MOCK_APPLE=1 run_helper
grep -Fqx -- '--enable-features=TouchpadOverscrollHistoryNavigation' "$chromium_conf" &&
  grep -Fqx -- '--enable-features="OverlayScrollbar"' "$chromium_conf" &&
  grep -Fqx -- '--enable-features=OverlayScrollbar,SkiaGraphite' "$chromium_conf" ||
  fail "mixed unquoted/quoted --enable-features lines must not mangle quoted values" "$(cat "$chromium_conf")"
mixed_after=$(cat "$chromium_conf")
MOCK_APPLE=1 run_helper
[[ $(cat "$chromium_conf") == "$mixed_after" ]] ||
  fail "mixed --enable-features update must be idempotent" "$(cat "$chromium_conf")"

# Unmatched quotes must leave the file completely untouched (no partial writes).
printf -- '--user-agent="draft\n' >"$chromium_conf"
broken_before=$(cat "$chromium_conf")
MOCK_APPLE=1 run_helper
[[ $(cat "$chromium_conf") == "$broken_before" ]] ||
  fail "unmatched quotes must leave chromium-flags.conf untouched" "$(cat "$chromium_conf")"

# Empty and comment-only files are valid and receive the defaults.
: >"$chromium_conf"
MOCK_APPLE=1 run_helper
grep -Fqx -- '--use-angle=vulkan' "$chromium_conf" &&
  grep -Fqx -- '--skia-graphite-backend=dawn-vulkan' "$chromium_conf" &&
  grep -Fqx -- '--enable-features=SkiaGraphite' "$chromium_conf" ||
  fail "empty chromium-flags.conf receives Apple Silicon GPU defaults" "$(cat "$chromium_conf")"

printf '# comment only\n\n' >"$chromium_conf"
MOCK_APPLE=1 run_helper
grep -Fqx -- '--use-angle=vulkan' "$chromium_conf" &&
  grep -Fqx -- '--skia-graphite-backend=dawn-vulkan' "$chromium_conf" &&
  grep -Fqx -- '--enable-features=SkiaGraphite' "$chromium_conf" ||
  fail "comment-only chromium-flags.conf receives Apple Silicon GPU defaults" "$(cat "$chromium_conf")"
pass "quoted flags, mixed feature lines, unmatched quotes, and empty/comment-only files are handled cleanly"

# Read-only chromium-flags.conf (including symlinks to read-only dotfiles)
# must exit 0 without modifying the file so migrations never stall.
ro_target="$test_tmp/ro-chromium-flags.conf"
printf -- '--ozone-platform=wayland\n' >"$ro_target"
chmod 444 "$ro_target"
rm -f "$chromium_conf"
ln -s "$ro_target" "$chromium_conf"
MOCK_APPLE=1 run_helper
[[ $(cat "$ro_target") == '--ozone-platform=wayland' ]] ||
  fail "read-only symlinked chromium-flags.conf must stay untouched and succeed" "$(cat "$ro_target")"
HOME="$test_home" PATH="$stub_bin:$ROOT/bin:$PATH" MOCK_APPLE=1 bash "$ROOT/migrations/1798199960.sh" >/dev/null
[[ $(cat "$ro_target") == '--ozone-platform=wayland' ]] ||
  fail "migration must succeed cleanly on read-only symlinked chromium-flags.conf" "$(cat "$ro_target")"
rm -f "$chromium_conf"
chmod 644 "$ro_target"
pass "read-only chromium-flags.conf symlinks succeed without blocking migrations"

# Custom XDG_CONFIG_HOME is respected for both Chromium flags and Chrome isolation.
xdg_dir="$test_tmp/custom-xdg"
mkdir -p "$xdg_dir"
printf -- '--enable-features=OverlayScrollbar\n' >"$xdg_dir/chromium-flags.conf"
printf -- '--enable-features=OverlayScrollbar\n' >"$xdg_dir/chrome-flags.conf"
HOME="$test_home" XDG_CONFIG_HOME="$xdg_dir" PATH="$stub_bin:$ROOT/bin:$PATH" MOCK_APPLE=1 "$script"
grep -Fqx -- '--enable-features=OverlayScrollbar,SkiaGraphite' "$xdg_dir/chromium-flags.conf" &&
  grep -Fqx -- '--use-angle=vulkan' "$xdg_dir/chromium-flags.conf" &&
  ! grep -Fq 'SkiaGraphite' "$xdg_dir/chrome-flags.conf" ||
  fail "custom XDG_CONFIG_HOME updates only chromium-flags.conf" "$(cat "$xdg_dir/chromium-flags.conf")"

rm -f "$xdg_dir/chromium-flags.conf"
ln -s "$xdg_dir/chrome-flags.conf" "$xdg_dir/chromium-flags.conf"
HOME="$test_home" XDG_CONFIG_HOME="$xdg_dir" PATH="$stub_bin:$ROOT/bin:$PATH" MOCK_APPLE=1 "$script"
! grep -Fq 'SkiaGraphite' "$xdg_dir/chrome-flags.conf" &&
  ! grep -Fq -- '--use-angle=vulkan' "$xdg_dir/chrome-flags.conf" ||
  fail "custom XDG_CONFIG_HOME still enforces Chrome shared-target isolation" "$(cat "$xdg_dir/chrome-flags.conf")"
pass "custom XDG_CONFIG_HOME is respected for both setup and Chrome isolation"

bash -n "$ROOT/install/user/hardware/apple/chromium-gpu.sh" ||
  fail "user hardware hook has valid syntax"
bash -n "$ROOT/migrations/1798199960.sh" ||
  fail "migration has valid syntax"
pass "Apple Silicon Chromium GPU install hook and migration have valid syntax"
