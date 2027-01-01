#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/theme-core.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT
mkdir -p "$test_tmp/bin" "$test_tmp/login"
set_picture="$ROOT/bin/omarchy-theme-set-splash-picture"
picture="$test_tmp/login/shutdown-picture.png"

# The user's half: pixel art (<=320x200, <=16 colors) becomes a legacy grid;
# larger or full-color images become opaque RGB QOI (<=512 KiB).
printf '#!/bin/bash\ncat >"%s/payload"\n' "$test_tmp" >"$test_tmp/bin/sudo"
chmod +x "$test_tmp/bin/sudo"
magick -size 320x160 xc:red -fill blue -draw "rectangle 0,80 319,159" "png:$test_tmp/pixel.png"
PATH="$test_tmp/bin:$PATH" "$set_picture" shutdown "$test_tmp/pixel.png" black
cp "$test_tmp/payload" "$test_tmp/grid"
[[ $(stat -c %s "$test_tmp/grid") == $((4 + 48 + 320 * 160)) ]] || fail "pixel art stays a compact 16-color grid"

magick -size 1000x500 gradient:red-blue -set comment "a comment" "png:$test_tmp/big.png"
PATH="$test_tmp/bin:$PATH" "$set_picture" shutdown "$test_tmp/big.png" black
cp "$test_tmp/payload" "$test_tmp/shutdown-qoi"
[[ $(head -c 4 "$test_tmp/shutdown-qoi") == "qoif" ]] || fail "a high-res shutdown image becomes QOI"
PATH="$test_tmp/bin:$PATH" "$set_picture" unlock "$test_tmp/big.png" "#112233"
cp "$test_tmp/payload" "$test_tmp/unlock-qoi"
[[ $(head -c 4 "$test_tmp/unlock-qoi") == "qoif" ]] || fail "a high-res unlock image becomes QOI"

cp "$test_tmp/pixel.png" "$test_tmp/moving.png"
magick "$test_tmp/pixel.png" -flip "png:$test_tmp/moving-2.png"
cp "$test_tmp/pixel.png" "$test_tmp/moving-4.png"
PATH="$test_tmp/bin:$PATH" "$set_picture" shutdown "$test_tmp/moving.png" black
cp "$test_tmp/payload" "$test_tmp/frames"
[[ $(stat -c %s "$test_tmp/frames") == $((2 * $(stat -c %s "$test_tmp/grid"))) ]] || fail "a picture's numbered frames follow it, up to the first gap"
magick -size 960x540 xc: +noise Random "png:$test_tmp/noisy.png"
for i in {2..16}; do cp "$test_tmp/noisy.png" "$test_tmp/noisy-$i.png"; done
PATH="$test_tmp/bin:$PATH" "$set_picture" shutdown "$test_tmp/noisy.png" black
(( $(stat -c %s "$test_tmp/payload") > 0 && $(stat -c %s "$test_tmp/payload") <= 512 * 1024 )) || fail "frames that take too much are made smaller until they fit"
magick -size 100x100 xc:red "png:$test_tmp/moving-2.png"
! PATH="$test_tmp/bin:$PATH" "$set_picture" shutdown "$test_tmp/moving.png" black 2>/dev/null || fail "frames that differ in size are refused"

printf 'not an image' >"$test_tmp/bad.png"
! PATH="$test_tmp/bin:$PATH" "$set_picture" shutdown "$test_tmp/bad.png" black 2>/dev/null || fail "what isn't a PNG is refused"
pass "pixel art becomes a grid and high-res images become QOI"

# What a theme without a picture has to take away.
theme="$test_tmp/home/.local/state/omarchy/current/theme"
login="$test_tmp/last"
mkdir -p "$theme/splash" "$login"
printf 'background = "#1a1b26"\n' >"$theme/colors.toml"
printf '#!/bin/bash\necho wheel\n' >"$test_tmp/bin/id"
printf '#!/bin/bash\n' >"$test_tmp/bin/omarchy-theme-set-splash-colors"
printf '#!/bin/bash\necho "${1##*/} $2 $(wc -c)" >>"%s/calls"\n[[ ! -e %s/broken ]]\n' "$test_tmp" "$test_tmp" >"$test_tmp/bin/sudo"
chmod +x "$test_tmp/bin/"*
set_splash() {
  : >"$test_tmp/calls"
  HOME="$test_tmp/home" OMARCHY_SPLASH_COLORS_PATH="$login/colors" PATH="$test_tmp/bin:$PATH" "$ROOT/bin/omarchy-theme-set-splash" 2>/dev/null
}
if (( EUID != 0 )); then
  set_splash
  [[ ! -s $test_tmp/calls ]] || fail "without pictures there is nothing to do"
  touch "$login/unlock-picture"
  set_splash
  [[ $(<"$test_tmp/calls") == "omarchy-theme-set-splash-picture unlock 0" ]] || fail "a grid left without its PNG is taken away"
  touch "$test_tmp/broken"
  ! set_splash || fail "a picture that can't be taken away is reported"
  rm "$test_tmp/broken"
  cp "$test_tmp/bad.png" "$theme/splash/unlock.png"
  ! set_splash || fail "a picture that can't be shown is reported"
  [[ $(<"$test_tmp/calls") == "omarchy-theme-set-splash-picture unlock 0" ]] || fail "a picture that can't be shown takes the last one away"
  pass "a theme without a picture that works takes the last one away, and says what failed"

  user_branding="$test_tmp/home/.config/omarchy/branding/splash.png"
  mkdir -p "$(dirname "$user_branding")"
  magick -size 40x20 xc:red "png:$test_tmp/user.png"
  magick -size 60x30 xc:blue "png:$test_tmp/theme.png"
  user_grid_bytes=$((4 + 48 + 40 * 20))
  theme_grid_bytes=$((4 + 48 + 60 * 30))

  cp "$test_tmp/user.png" "$user_branding"
  cp "$test_tmp/theme.png" "$theme/splash/unlock.png"
  set_splash
  [[ $(<"$test_tmp/calls") == "omarchy-theme-set-splash-picture unlock $user_grid_bytes" ]] || fail "user splash branding overrides theme unlock picture"

  rm -f "$theme/splash/unlock.png"
  set_splash
  [[ $(<"$test_tmp/calls") == "omarchy-theme-set-splash-picture unlock $user_grid_bytes" ]] || fail "user splash branding works when theme has no unlock picture"
  pass "user splash branding overrides the theme unlock picture and works without one"

  cp "$test_tmp/bad.png" "$user_branding"
  cp "$test_tmp/theme.png" "$theme/splash/unlock.png"
  ! set_splash || fail "corrupt user splash branding is reported"
  [[ $(<"$test_tmp/calls") == "omarchy-theme-set-splash-picture unlock $theme_grid_bytes" ]] || fail "corrupt user splash branding falls back to theme unlock picture"

  rm -f "$theme/splash/unlock.png"
  touch "$login/unlock-picture"
  ! set_splash || fail "corrupt user splash branding without theme fallback is reported"
  [[ $(<"$test_tmp/calls") == "omarchy-theme-set-splash-picture unlock 0" ]] || fail "corrupt user splash branding without theme fallback removes last picture"
  rm -f "$user_branding"
  pass "corrupt user splash branding reports failure and falls back to theme picture or removes last picture"
fi

# omarchy-branding-splash CLI: image (PNG/SVG/invalid/canceled) and reset.
brand_tmp="$test_tmp/branding"
brand_home="$brand_tmp/home"
brand_bin="$brand_tmp/bin"
brand_target="$brand_home/.config/omarchy/branding/splash.png"
mkdir -p "$brand_home" "$brand_bin"
cat >"$brand_bin/omarchy-theme-set-splash" <<SH
#!/bin/bash
echo "called" >>"$brand_tmp/splash-calls"
[[ ! -e "$brand_tmp/fail-set-splash" ]]
SH
cat >"$brand_bin/omarchy-file-select" <<'SH'
#!/bin/bash
[[ -n ${TEST_FILE_SELECT_OUT:-} ]] && printf '%s\n' "$TEST_FILE_SELECT_OUT"
exit "${TEST_FILE_SELECT_STATUS:-1}"
SH
chmod +x "$brand_bin/omarchy-theme-set-splash" "$brand_bin/omarchy-file-select"
run_branding() {
  : >"$brand_tmp/splash-calls"
  HOME="$brand_home" PATH="$brand_bin:$PATH" "$ROOT/bin/omarchy-branding-splash" "$@"
}

magick -size 1600x1000 xc:green "png:$brand_tmp/logo.png"
run_branding image "$brand_tmp/logo.png"
[[ -f $brand_target ]] || fail "omarchy-branding-splash image <png> writes splash.png"
[[ $(magick identify -format '%m %wx%h' "$brand_target") == "PNG 1600x1000" ]] || fail "omarchy-branding-splash image <png> preserves high-res detail within 1920x1200"
[[ $(<"$brand_tmp/splash-calls") == "called" ]] || fail "omarchy-branding-splash image <png> invokes omarchy-theme-set-splash"

magick -size 2400x1600 xc:green "png:$brand_tmp/oversized.png"
run_branding image "$brand_tmp/oversized.png"
[[ $(magick identify -format '%m %wx%h' "$brand_target") == "PNG 1800x1200" ]] || fail "omarchy-branding-splash image <png> caps oversized PNGs to fit 1920x1200"

cat >"$brand_tmp/logo.svg" <<'SVG'
<svg xmlns="http://www.w3.org/2000/svg" width="100" height="50" viewBox="0 0 100 50">
  <rect width="100" height="50" fill="#7aa2f7"/>
</svg>
SVG
run_branding image "$brand_tmp/logo.svg"
[[ -f $brand_target ]] || fail "omarchy-branding-splash image <svg> writes splash.png"
[[ $(magick identify -format '%m %wx%h' "$brand_target") == "PNG 1920x960" ]] || fail "omarchy-branding-splash image <svg> rasterizes small SVGs at high resolution"
[[ $(<"$brand_tmp/splash-calls") == "called" ]] || fail "omarchy-branding-splash image <svg> invokes omarchy-theme-set-splash"
pass "omarchy-branding-splash image accepts PNG and SVG and runs omarchy-theme-set-splash"

before=$(sha256sum <"$brand_target")
! run_branding image "$test_tmp/bad.png" 2>/dev/null || fail "omarchy-branding-splash image rejects an invalid image"
[[ $(sha256sum <"$brand_target") == "$before" ]] || fail "invalid image leaves existing splash.png untouched"
[[ ! -s $brand_tmp/splash-calls ]] || fail "invalid image does not invoke omarchy-theme-set-splash"

touch "$brand_tmp/fail-set-splash"
! run_branding image "$brand_tmp/logo.png" 2>/dev/null || fail "omarchy-branding-splash propagates omarchy-theme-set-splash failure"
[[ $(sha256sum <"$brand_target") == "$before" ]] || fail "failed omarchy-theme-set-splash restores previous splash.png"
rm -f "$brand_tmp/fail-set-splash"
pass "omarchy-branding-splash leaves existing splash.png intact on invalid image or apply failure"

TEST_FILE_SELECT_STATUS=1 run_branding image
[[ $(sha256sum <"$brand_target") == "$before" ]] || fail "canceled file selection leaves splash.png untouched"
[[ ! -s $brand_tmp/splash-calls ]] || fail "canceled file selection does not invoke omarchy-theme-set-splash"
pass "canceled omarchy-file-select exits cleanly without changing splash.png"

run_branding reset
[[ ! -e $brand_target ]] || fail "omarchy-branding-splash reset removes splash.png"
[[ $(<"$brand_tmp/splash-calls") == "called" ]] || fail "omarchy-branding-splash reset invokes omarchy-theme-set-splash"
pass "omarchy-branding-splash reset removes splash.png and runs omarchy-theme-set-splash"

if ! unshare --user --map-root-user --mount true 2>/dev/null || [[ ! -d /var/lib/omarchy/login || ! -d /usr/local/bin ]]; then
  skip "unshare or /var/lib/omarchy/login unavailable; skipping the root half"
  exit
fi

as_root() {
  unshare --user --map-root-user --mount bash -c 'mount --bind "$1" /var/lib/omarchy/login && mount --bind "$2" /usr/local/bin && "${@:3}"' \
    _ "$test_tmp/login" "$ROOT/cmd/omarchy-theme/build" "$set_picture" "${@:-shutdown}"
}

as_root <"$test_tmp/grid"
[[ $(magick identify -format '%wx%h' "$picture") == 960x480 && $(stat -c %a "$picture") == 644 ]] || fail "root writes pixel art enlarged in whole steps"
[[ $(magick "$test_tmp/pixel.png" -format '%[fx:p{160,10}.r>0.8]' info:)$(magick "$picture" -format '%[fx:p{480,30}.r>0.8]' info:) == 11 ]] || fail "the pixel-art picture keeps its colors"
pass "root writes the pixel-art grid as a PNG of its own"

as_root <"$test_tmp/shutdown-qoi"
[[ $(magick identify -format '%wx%h' "$picture") == 960x480 && $(stat -c %a "$picture") == 644 ]] || fail "root writes high-res shutdown QOI at its fitted resolution"
[[ $(magick "$test_tmp/big.png" -format '%[fx:p{500,10}.r>0.8]' info:)$(magick "$picture" -format '%[fx:p{480,10}.r>0.8]' info:) == 11 ]] || fail "the high-res shutdown picture keeps its colors"
pass "root writes the high-res QOI shutdown picture as a PNG of its own"

! as_root shutdown "$test_tmp/big.png" black </dev/null 2>/dev/null || fail "root takes no image"
pass "root takes no image"

before=$(sha256sum <"$picture")
for bad in "$(printf 'short')" "$(tail -c +5 "$test_tmp/grid" | head -c 100 | base64)"; do
  ! as_root <<<"$bad" 2>/dev/null || fail "a grid that is off is refused"
done
! { cat "$test_tmp/grid"; printf 'x'; } | as_root 2>/dev/null || fail "a grid with more after it is refused"
! { cat "$test_tmp/shutdown-qoi"; printf 'x'; } | as_root 2>/dev/null || fail "a QOI stream with trailing bytes is refused"
! head -c 32 "$test_tmp/shutdown-qoi" | as_root 2>/dev/null || fail "a truncated QOI stream is refused"
! as_root shutdown <"$test_tmp/unlock-qoi" 2>/dev/null || fail "an unlock-sized QOI stream is refused for shutdown"
[[ $(sha256sum <"$picture") == "$before" ]] || fail "a refused payload leaves the picture there is"
pass "malformed grids and QOI payloads are refused"

as_root <"$test_tmp/frames"
[[ $(magick "$picture" -format '%[fx:p{480,30}.r>0.8]' info:)$(magick "${picture%.png}-2.png" -format '%[fx:p{480,30}.r>0.8]' info:) == 10 ]] || fail "root writes each frame as a PNG"
as_root <"$test_tmp/grid"
[[ -e $picture && ! -e ${picture%.png}-2.png ]] || fail "a still picture takes the last one's frames away"
pass "root writes a moving picture's frames and takes them away"

as_root </dev/null
[[ ! -e $picture ]] || fail "an empty payload takes the picture away"
pass "an empty payload takes the picture away"

printf 'background=#112233\n' >"$test_tmp/login/colors"
as_root unlock <"$test_tmp/grid"
as_root unlock <"$test_tmp/grid"
[[ $(grep -c '^#' "$test_tmp/login/colors") == 1 && $(head -n1 "$test_tmp/login/colors") == "background=#112233" ]] || fail "the colors say once that the ESP is behind"
[[ $(magick identify -format '%wx%h' "$test_tmp/login/unlock-picture.png") == 320x160 ]] || fail "the pixel-art unlock picture keeps its size"
cmp -s "$test_tmp/grid" "$test_tmp/login/unlock-picture" || fail "the boot splash gets the checked grid"
pass "the pixel-art unlock picture is kept as a PNG and as the grid the boot splash reads"

as_root unlock <"$test_tmp/unlock-qoi"
[[ $(magick identify -format '%wx%h' "$test_tmp/login/unlock-picture.png") == 1000x500 ]] || fail "the high-res unlock picture keeps its native size"
cmp -s "$test_tmp/unlock-qoi" "$test_tmp/login/unlock-picture" || fail "the boot splash gets the checked QOI payload"
pass "the high-res unlock picture is kept as a PNG and as the QOI payload the boot splash reads"

as_root unlock </dev/null
[[ ! -e $test_tmp/login/unlock-picture.png && ! -e $test_tmp/login/unlock-picture ]] || fail "an empty payload takes both copies away"
pass "an empty payload takes both copies of the unlock picture away"
