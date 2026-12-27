#!/bin/bash

set -euo pipefail

# omarchy-theme-bg-resolve is the single implementation of background
# resolution: aspect-ratio variant selection per screen, render metadata from
# backgrounds.toml, and per-screen SVG rasterization. These tests drive it
# against a fake HOME so the real user state is never touched.

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"
source "$SHELL_TEST_DIR/theme-core.sh"

require_command magick
require_command rsvg-convert
require_command jq

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

home="$test_tmp/home"
state="$home/.local/state/omarchy/current"
backgrounds="$state/theme/backgrounds"
mkdir -p "$backgrounds"

resolve() {
  HOME="$home" PATH="$ROOT/bin:$PATH" bash "$ROOT/bin/omarchy-theme-bg-resolve" "$@"
}

fields_value() {
  awk -F '\t' -v key="$1" '$1 == key { print $2 }' <<<"$2"
}

# Without a current background there is nothing to resolve.
if resolve --fields >/dev/null 2>&1; then
  fail "the resolver exits nonzero when no current background exists"
fi

pass "the resolver exits nonzero when no current background exists"

# A two-argument option with its value missing must fail fast: the argument
# loop once spun forever because shift 2 shifts nothing when only the flag
# remains (timeout rc 124 means the hang is back).
for flag in --screen --canonical; do
  rc=0
  HOME="$home" timeout 2 bash "$ROOT/bin/omarchy-theme-bg-resolve" "$flag" >/dev/null 2>&1 || rc=$?
  (( rc != 0 && rc != 124 )) || fail "$flag without a value fails fast" "rc=$rc"
done

pass "a two-argument option missing its value exits nonzero without hanging"

# No backgrounds.toml, no variants, no --screen: the canonical file with the
# built-in defaults, and black because no theme palette resolves.
magick -size 160x90 xc:red "$backgrounds/1-base.png"
ln -nsf "$backgrounds/1-base.png" "$state/background"
base=$(realpath "$backgrounds/1-base.png")

output=$(resolve --fields)
[[ $(fields_value path "$output") == "$base" ]] || fail "the canonical file resolves to itself" "$output"
[[ $(fields_value canonical "$output") == "$base" ]] || fail "the canonical field names the canonical file" "$output"
[[ $(fields_value fill "$output") == "crop" ]] || fail "fill defaults to crop" "$output"
[[ $(fields_value backdrop "$output") == "solid" ]] || fail "backdrop defaults to solid" "$output"
[[ $(fields_value fill_color "$output") == "#000000" ]] || fail "fill_color falls back to black without a palette" "$output"
[[ $(fields_value focal_x "$output") == "0.5" ]] || fail "focal_x defaults to 0.5" "$output"
[[ $(fields_value focal_y "$output") == "0.5" ]] || fail "focal_y defaults to 0.5" "$output"

pass "no metadata and no variants resolve to the canonical file with defaults"

# Variant selection: a 32:9 screen picks the ultrawide variant, a 16:9 screen
# keeps the base, and without --screen the canonical file always wins.
magick -size 1600x900 xc:red "$backgrounds/2-scene.png"
magick -size 3200x900 xc:blue "$backgrounds/2-scene@ultrawide.png"
ln -nsf "$backgrounds/2-scene.png" "$state/background"
scene=$(realpath "$backgrounds/2-scene.png")
scene_ultrawide=$(realpath "$backgrounds/2-scene@ultrawide.png")

output=$(resolve --fields --screen 5120x1440)
[[ $(fields_value path "$output") == "$scene_ultrawide" ]] || fail "a 5120x1440 screen picks the ultrawide variant" "$output"
[[ $(fields_value canonical "$output") == "$scene" ]] || fail "the canonical field stays on the base file" "$output"

output=$(resolve --fields --screen 1920x1080)
[[ $(fields_value path "$output") == "$scene" ]] || fail "a 1920x1080 screen keeps the base image" "$output"

output=$(resolve --fields)
[[ $(fields_value path "$output") == "$scene" ]] || fail "without --screen the canonical file is selected" "$output"

pass "the variant closest to the screen aspect is selected per screen"

# backgrounds.toml: [defaults] applies to every image, a quoted per-stem
# section overrides it, and fill_color takes hex or a theme palette key.
cat >"$state/theme/colors.toml" <<'TOML'
accent = "#7aa2f7"

background = "#1a1b26"
foreground = "#a9b1d6"

color0 = "#1a1b26"
color1 = "#f7768e"
color2 = "#9ece6a"
color3 = "#e0af68"
color4 = "#7aa2f7"
color5 = "#bb9af7"
color6 = "#7dcfff"
color7 = "#a9b1d6"
TOML

cat >"$backgrounds/backgrounds.toml" <<'TOML'
[defaults]
fill = "fit"
backdrop = "blur"
fill_color = "#123456"

["3-meadow"]
fill = "center"
backdrop = "solid"
fill_color = "accent"
focal = "0.65 0.4"
TOML

magick -size 160x90 xc:green "$backgrounds/3-meadow.png"
magick -size 160x90 xc:gray "$backgrounds/4-plain.png"
ln -nsf "$backgrounds/3-meadow.png" "$state/background"

output=$(resolve --fields)
[[ $(fields_value fill "$output") == "center" ]] || fail "a per-stem section overrides the default fill" "$output"
[[ $(fields_value backdrop "$output") == "solid" ]] || fail "a per-stem section overrides the default backdrop" "$output"
[[ $(fields_value fill_color "$output") == "#7aa2f7" ]] || fail "a palette-key fill_color resolves through the theme palette" "$output"
[[ $(fields_value focal_x "$output") == "0.65" ]] || fail "a per-stem focal_x is honored" "$output"
[[ $(fields_value focal_y "$output") == "0.4" ]] || fail "a per-stem focal_y is honored" "$output"

output=$(resolve --fields --canonical "$backgrounds/4-plain.png")
[[ $(fields_value path "$output") == "$(realpath "$backgrounds/4-plain.png")" ]] || fail "--canonical overrides the state symlink" "$output"
[[ $(fields_value fill "$output") == "fit" ]] || fail "an image without a section gets the [defaults] fill" "$output"
[[ $(fields_value backdrop "$output") == "blur" ]] || fail "an image without a section gets the [defaults] backdrop" "$output"
[[ $(fields_value fill_color "$output") == "#123456" ]] || fail "a hex fill_color passes through unresolved" "$output"
[[ $(fields_value focal_x "$output") == "0.5" ]] || fail "focal stays at the default without an override" "$output"

pass "backgrounds.toml defaults and per-stem overrides resolve fill, backdrop, fill_color, and focal"

# An SVG selected for a known screen rasterizes to a cached PNG covering the
# screen; the same request reuses the cache, and no --screen keeps the SVG.
cat >>"$backgrounds/backgrounds.toml" <<'TOML'

["5-art"]
fill = "crop"
TOML

cat >"$backgrounds/5-art.svg" <<'SVG'
<svg xmlns="http://www.w3.org/2000/svg" width="100" height="50"><rect width="100" height="50" fill="#ff0000"/></svg>
SVG
ln -nsf "$backgrounds/5-art.svg" "$state/background"
art=$(realpath "$backgrounds/5-art.svg")

output=$(resolve --fields --screen 200x200)
rendered=$(fields_value path "$output")
[[ $rendered == "$home/.cache/omarchy/background-renders/"*.png ]] || fail "an SVG resolves to a cached PNG render" "$output"
[[ -f $rendered ]] || fail "the rasterized PNG exists" "$output"
[[ $(fields_value canonical "$output") == "$art" ]] || fail "the canonical field stays on the SVG" "$output"

dims=$(magick identify -ping -format '%wx%h' "$rendered")
[[ $dims == "400x200" ]] || fail "the crop render covers a 200x200 screen from a 100x50 SVG" "got $dims"

output=$(resolve --fields --screen 200x200)
[[ $(fields_value path "$output") == "$rendered" ]] || fail "an identical request reuses the cached render" "$output"

output=$(resolve --fields)
[[ $(fields_value path "$output") == "$art" ]] || fail "without --screen the SVG path is returned unchanged" "$output"

pass "SVG backgrounds rasterize to cached cover-sized PNGs per screen"

cp "$art" "$home/wallpaper.svg"
loose_render=$(fields_value path "$(resolve --fields --screen 200x200 --canonical "$home/wallpaper.svg")")
[[ -f $loose_render && $loose_render == *.png ]] || fail "a loose SVG did not render"
echo "unrelated" >"$home/notes.txt"
[[ $(fields_value path "$(resolve --fields --screen 200x200 --canonical "$home/wallpaper.svg")") == "$loose_render" ]] || fail "a loose SVG included unrelated files in its cache key"
pass "an SVG in the home directory ignores unrelated files and its own cached PNG"

mkdir -p "$home/images"
printf '%s\n' '<svg xmlns="http://www.w3.org/2000/svg" width="8" height="8"><image width="8" height="8" href="images/photo.png"/></svg>' >"$home/wallpaper.svg"
magick -size 8x8 xc:red "$home/images/photo.png"
before=$(fields_value path "$(resolve --fields --screen 8x8 --canonical "$home/wallpaper.svg")")
magick -size 8x8 xc:blue "$home/images/photo.png"
after=$(fields_value path "$(resolve --fields --screen 8x8 --canonical "$home/wallpaper.svg")")
[[ $before != "$after" && $(magick "$after" -format '%[pixel:p{4,4}]' info:) == "srgb(0,0,255)" ]] || fail "the loose SVG missed an updated image"
pass "a loose SVG still follows changes to relative images"

# An SVG may reference a sibling asset, so the raster cache key folds in the
# sibling files' content: changing a sibling re-rasterizes even when the SVG's
# own mtime is unchanged.
magick -size 8x8 xc:'#00ff00' "$backgrounds/5-asset.png"
touch -d '2020-01-01 00:00:00' "$backgrounds/5-asset.png"
render_before=$(fields_value path "$(resolve --fields --screen 200x200)")
[[ $render_before == "$home/.cache/omarchy/background-renders/"*.png ]] || fail "the SVG resolves to a cached render before the sibling changes" "$render_before"

magick -size 8x8 xc:blue "$backgrounds/5-asset.png"
touch -d '2020-01-01 00:00:00' "$backgrounds/5-asset.png"
render_after=$(fields_value path "$(resolve --fields --screen 200x200)")
[[ $render_after == "$home/.cache/omarchy/background-renders/"*.png ]] || fail "the SVG still resolves to a cached render after the sibling changes" "$render_after"
[[ $render_before != "$render_after" ]] || fail "a changed sibling asset invalidates the SVG raster cache" "both resolved to $render_after"
[[ $(fields_value path "$(resolve --fields --screen 200x200)") == "$render_after" ]] || fail "an unchanged sibling reuses the cached render"

rm -f "$backgrounds/5-asset.png"
pass "a changed sibling asset invalidates the cached SVG render"

# A downloaded theme controls an SVG's intrinsic dimensions. An extreme aspect
# ratio must be bounded before rsvg-convert reaches Cairo instead of requesting
# a multi-gigabyte surface (or falling back to Qt with the hostile SVG).
cat >>"$backgrounds/backgrounds.toml" <<'TOML'

["5-hostile-size"]
fill = "crop"
TOML

cat >"$backgrounds/5-hostile-size.svg" <<'SVG'
<svg xmlns="http://www.w3.org/2000/svg" width="10000" height="1" viewBox="0 0 10000 1">
  <rect width="10000" height="1" fill="#ff0000"/>
</svg>
SVG

output=$(resolve --fields --screen 200x200 --canonical "$backgrounds/5-hostile-size.svg")
rendered=$(fields_value path "$output")
[[ $rendered == "$home/.cache/omarchy/background-renders/"*.png ]] || fail "an extreme SVG still resolves through a bounded cached raster" "$output"
dims=$(magick identify -ping -format '%wx%h' "$rendered")
render_w=${dims%x*}
render_h=${dims#*x}
(( render_w <= 16384 && render_h <= 16384 && render_w * render_h <= 33554432 )) || fail "an extreme SVG raster is capped before conversion" "got $dims"

pass "hostile SVG dimensions are bounded before rasterization"

# A responsive SVG receives the exact screen as its viewport instead of being
# rendered at a fixed intrinsic aspect. Relative sibling assets remain usable
# from the temporary responsive source.
cat >>"$backgrounds/backgrounds.toml" <<'TOML'

["5-responsive"]
svg_layout = "responsive"
TOML

magick -size 20x20 xc:blue "$backgrounds/responsive-asset.png"
cat >"$backgrounds/5-responsive.svg" <<'SVG'
<svg xmlns="http://www.w3.org/2000/svg" width="100" height="50" viewBox="0 0 100 50">
  <rect width="100%" height="100%" fill="red"/>
  <image x="25%" y="25%" width="50%" height="50%" href="responsive-asset.png"/>
</svg>
SVG
ln -nsf "$backgrounds/5-responsive.svg" "$state/background"
# Even the copy fallback must render the readable image, not fall back to a
# solid color because another asset or subdirectory cannot be opened.
touch "$backgrounds/private.txt"
chmod 000 "$backgrounds/private.txt"

output=$(resolve --fields --screen 200x200)
rendered=$(fields_value path "$output")
dims=$(magick identify -ping -format '%wx%h' "$rendered")
[[ $dims == "200x200" ]] || fail "a responsive SVG render matches the exact screen viewport" "got $dims"

center=$(magick "$rendered" -format '%[pixel:p{100,100}]' info:)
[[ $center == "srgb(0,0,255)" ]] || fail "a responsive SVG keeps relative sibling assets available" "got $center"

HOME="$home" "$ROOT/bin/omarchy-theme-bg-resolve" --screen 200x200 --canonical "$backgrounds/5-responsive.svg" |
  jq -e '.responsive_raster == true' >/dev/null || fail "responsive raster output identifies its physical size"
pass "responsive SVG backgrounds render against the exact screen viewport"

mkdir -p "$backgrounds/assets/textures"
cp "$backgrounds/responsive-asset.png" "$backgrounds/assets/textures/texture.png"
sed -i 's|href="responsive-asset.png"|href="assets/textures/texture.png"|' "$backgrounds/5-responsive.svg"
first=$(fields_value path "$(resolve --fields --screen 200x200)")
[[ $(magick "$first" -format '%[pixel:p{100,100}]' info:) == "srgb(0,0,255)" ]] || fail "responsive SVGs retain nested image assets"
magick -size 20x20 xc:lime "$backgrounds/assets/textures/texture.png"
second=$(fields_value path "$(resolve --fields --screen 200x200)")
[[ $first != "$second" && $(magick "$second" -format '%[pixel:p{100,100}]' info:) == "srgb(0,255,0)" ]] || fail "nested asset edits invalidate rendered pixels"
[[ $(fields_value path "$(resolve --fields --screen 200x200)") == "$second" ]] || fail "unchanged nested assets reuse their render"
pass "nested SVG image assets render, invalidate on edits and reuse unchanged caches"

for video in clip.mp4 reel.m4v cut.mov assets/clip.WeBM film.mkv clip.avi; do
  printf 'changed video\n' >"$backgrounds/$video"
done
[[ $(fields_value path "$(resolve --fields --screen 200x200)") == "$second" ]] || fail "video wallpapers must not invalidate a cached SVG render"
pass "videos beside an SVG or in its asset tree do not invalidate its render"

# Force the same fallback as a theme on a different filesystem from the cache.
mkdir -p "$test_tmp/no-hardlinks"
printf '#!/bin/bash\nexit 1\n' >"$test_tmp/no-hardlinks/ln"
chmod +x "$test_tmp/no-hardlinks/ln"
ln -s textures "$backgrounds/assets/linked"
ln -s missing.png "$backgrounds/assets/dangling.png"
sed -i 's|assets/textures/texture.png|assets/linked/texture.png|' "$backgrounds/5-responsive.svg"
output=$(HOME="$home" PATH="$test_tmp/no-hardlinks:$ROOT/bin:$PATH" bash "$ROOT/bin/omarchy-theme-bg-resolve" --fields --screen 200x200)
rendered=$(fields_value path "$output")
[[ $(magick "$rendered" -format '%[pixel:p{100,100}]' info:) == "srgb(0,255,0)" ]] || fail "copy fallback preserves directory and unrelated dangling symlinks"
pass "cross-filesystem SVG staging preserves links without following them"

# Equivalent XML spellings must reflow identically. Absolute child geometry
# exposes accidental viewport scaling, and a nested SVG must stay untouched.
cat >"$backgrounds/backgrounds.toml" <<'TOML'
[defaults]
svg_layout = "responsive"
TOML
for spelling in double single spaced missing; do
  case "$spelling" in
    double) attributes='width="100" height="50" viewBox="0 0 100 50"' ;;
    single) attributes="width='100' height='50' viewBox='0 0 100 50'" ;;
    spaced) attributes=$'width = "100"\n height = \'50\' viewBox = "0 0 100 50"' ;;
    missing) attributes='' ;;
  esac
  cat >"$backgrounds/xml-$spelling.svg" <<SVG
<?xml version="1.0"?>
<!-- width="777" height="777" viewBox="0 0 777 777" -->
<svg xmlns="http://www.w3.org/2000/svg" $attributes>
  <rect width="100%" height="100%" fill="red"/>
  <rect x="10" y="10" width="20" height="20" fill="blue"/>
  <svg x="50" y="50" width="20" height="20" viewBox="0 0 10 10">
    <rect width="10" height="10" fill="green"/>
  </svg>
</svg>
SVG
  output=$(resolve --fields --screen 200x200 --canonical "$backgrounds/xml-$spelling.svg")
  rendered=$(fields_value path "$output")
  [[ $rendered == *.png ]] || fail "$spelling XML rasterizes" "$output"
  pixels=$(magick "$rendered" -format '%[pixel:p{15,15}] %[pixel:p{35,15}] %[pixel:p{65,65}] %[pixel:p{75,75}]' info:)
  [[ $pixels == 'srgb(0,0,255) srgb(255,0,0) srgb(0,128,0) srgb(255,0,0)' ]] || fail "$spelling XML rewrites only the root viewport" "$pixels"
done
pass "responsive SVG roots accept XML quoting, whitespace, and omitted viewport attributes"


# Librsvg may load sibling assets, but its base-directory guard must keep a
# downloaded SVG from climbing out of backgrounds/ to read another user file.
magick -size 20x20 xc:blue "$state/theme/private.png"
cat >>"$backgrounds/backgrounds.toml" <<'TOML'

["5-parent-reference"]
svg_layout = "responsive"
TOML

cat >"$backgrounds/5-parent-reference.svg" <<'SVG'
<svg xmlns="http://www.w3.org/2000/svg" width="20" height="20" viewBox="0 0 20 20">
  <rect width="100%" height="100%" fill="red"/>
  <image width="100%" height="100%" href="../private.png"/>
</svg>
SVG

output=$(resolve --fields --screen 20x20 --canonical "$backgrounds/5-parent-reference.svg")
rendered=$(fields_value path "$output")
center=$(magick "$rendered" -format '%[pixel:p{10,10}]' info:)
[[ $center == "srgb(255,0,0)" ]] || fail "an SVG cannot read an image above its background directory" "got $center"

ln -s "$state/theme/private.png" "$backgrounds/assets/escape.png"
sed -i 's|href="../private.png"|href="assets/escape.png"|' "$backgrounds/5-parent-reference.svg"
rendered=$(fields_value path "$(resolve --fields --screen 20x20 --canonical "$backgrounds/5-parent-reference.svg")")
[[ $(magick "$rendered" -format '%[pixel:p{10,10}]' info:) == "srgb(255,0,0)" ]] || fail "nested asset symlinks cannot escape the render tree"
printf '\n' >>"$backgrounds/5-parent-reference.svg"
rendered=$(fields_value path "$(HOME="$home" PATH="$test_tmp/no-hardlinks:$ROOT/bin:$PATH" bash "$ROOT/bin/omarchy-theme-bg-resolve" --fields --screen 20x20 --canonical "$backgrounds/5-parent-reference.svg")")
[[ $(magick "$rendered" -format '%[pixel:p{10,10}]' info:) == "srgb(255,0,0)" ]] || fail "copy fallback cannot follow external asset links"
pass "SVG external resources stay confined to the background directory"

# Edge backdrops sample the dominant perimeter colour from the per-screen
# resolved asset, while blur backdrops leave fill_color as their solid fallback.
cat >"$backgrounds/backgrounds.toml" <<'TOML'
["6-edge"]
fill = "fit"
backdrop = "edge"
fill_color = "#abcdef"

["6-blur"]
fill = "fit"
backdrop = "blur"
fill_color = "accent"
TOML

magick -size 160x90 xc:'#123456' -fill '#fedcba' -draw 'rectangle 24,16 136,74' "$backgrounds/6-edge.png"
magick -size 320x90 xc:'#654321' -fill '#fedcba' -draw 'rectangle 80,16 240,74' "$backgrounds/6-edge@ultrawide.png"
magick -size 160x90 xc:'#654321' "$backgrounds/6-blur.png"

output=$(resolve --fields --screen 5120x1440 --canonical "$backgrounds/6-edge.png")
[[ $(fields_value backdrop "$output") == "edge" ]] || fail "edge backdrop metadata is published" "$output"
[[ $(fields_value path "$output") == "$(realpath "$backgrounds/6-edge@ultrawide.png")" ]] || fail "edge backdrop samples the selected per-screen variant" "$output"
[[ $(fields_value fill_color "$output") == "#654321" ]] || fail "edge backdrop samples the variant's dominant perimeter colour" "$output"

output=$(resolve --fields --screen 1920x1080 --canonical "$backgrounds/6-edge.png")
[[ $(fields_value path "$output") == "$(realpath "$backgrounds/6-edge.png")" ]] || fail "edge backdrop keeps the canonical image on its matching screen" "$output"
[[ $(fields_value fill_color "$output") == "#123456" ]] || fail "edge backdrop samples the canonical image's dominant perimeter colour" "$output"
[[ $(find "$home/.cache/omarchy/background-edge-colors" -maxdepth 1 -type f | wc -l) == 2 ]] || fail "edge sampling caches one result per resolved asset"

output=$(resolve --fields --screen 5120x1440 --canonical "$backgrounds/6-blur.png")
[[ $(fields_value backdrop "$output") == "blur" ]] || fail "blur backdrop metadata is published" "$output"
[[ $(fields_value fill_color "$output") == "#7aa2f7" ]] || fail "blur backdrop retains the declared solid fallback" "$output"

pass "edge and blur backdrops resolve with sampled and fallback colours"

# Replacing a raster with preserved timestamps must refresh sampled padding.
old_time=$(stat -c %y "$backgrounds/6-edge.png")
magick -size 160x90 xc:'#abcdef' "$backgrounds/6-edge.png"
touch -d "$old_time" "$backgrounds/6-edge.png"
output=$(resolve --fields --screen 1920x1080 --canonical "$backgrounds/6-edge.png")
[[ $(fields_value fill_color "$output") == "#ABCDEF" ]] || fail "same-timestamp raster edits leave stale edge padding" "$output"
pass "same-timestamp raster edits refresh edge padding"

# LRU touches of a content-keyed SVG raster must not repeat edge sampling.
cat >"$backgrounds/warm-edge.svg" <<'SVG'
<svg xmlns="http://www.w3.org/2000/svg" width="160" height="90"><rect width="160" height="90" fill="#345678"/></svg>
SVG
printf '\n["warm-edge"]\nfill = "fit"\nbackdrop = "edge"\n' >>"$backgrounds/backgrounds.toml"
mkdir -p "$test_tmp/edge-bin"
cat >"$test_tmp/edge-bin/magick" <<'STUB'
#!/bin/bash
for arg in "$@"; do
  if [[ $arg == "histogram:info:-" ]]; then printf 'sample\n' >>"$EDGE_SAMPLE_LOG"; fi
done
exec "$REAL_MAGICK" "$@"
STUB
chmod +x "$test_tmp/edge-bin/magick"
real_magick=$(command -v magick)
for request in first warm; do
  HOME="$home" PATH="$test_tmp/edge-bin:$ROOT/bin:$PATH" REAL_MAGICK="$real_magick" EDGE_SAMPLE_LOG="$test_tmp/edge-samples" \
    "$ROOT/bin/omarchy-theme-bg-resolve" --screen 1920x1080 --fields --canonical "$backgrounds/warm-edge.svg" >"$test_tmp/warm-$request"
done
(( $(wc -l <"$test_tmp/edge-samples") == 1 )) || fail "a warm SVG repeats its expensive edge sample"
pass "warm SVG edge colors survive render-cache eviction timestamp touches"



# Malformed metadata never breaks resolution: unparseable lines are ignored
# and invalid values fall back to the defaults (with the theme background
# color backing an unknown palette key).
cat >"$backgrounds/backgrounds.toml" <<'TOML'
this is not toml
]]] broken
[defaults
[defaults]
fill = "diagonal"
backdrop = "mirrors"
focal = "2 9"
fill_color = "not-a-real-key"
TOML
ln -nsf "$backgrounds/4-plain.png" "$state/background"

output=$(resolve --fields)
[[ $(fields_value path "$output") == "$(realpath "$backgrounds/4-plain.png")" ]] || fail "malformed metadata still resolves the canonical file" "$output"
[[ $(fields_value fill "$output") == "crop" ]] || fail "an invalid fill falls back to crop" "$output"
[[ $(fields_value backdrop "$output") == "solid" ]] || fail "an invalid backdrop falls back to solid" "$output"
[[ $(fields_value fill_color "$output") == "#1a1b26" ]] || fail "an unknown palette key falls back to the theme background" "$output"
[[ $(fields_value focal_x "$output") == "0.5" ]] || fail "an out-of-range focal falls back to 0.5" "$output"
[[ $(fields_value focal_y "$output") == "0.5" ]] || fail "an out-of-range focal falls back to 0.5" "$output"

pass "malformed backgrounds.toml falls back to the defaults"

# Both output formats must distinguish native images from physical rasters.
[[ $(fields_value responsive_raster "$(resolve --fields)") == false ]] || fail "ordinary images use logical native sizes"

magick -size 160x90 xc:blue "$backgrounds/6-quo\"te.png"
ln -nsf "$backgrounds/6-quo\"te.png" "$state/background"
quoted=$(realpath "$backgrounds/6-quo\"te.png")

json=$(resolve)
jq -e --arg path "$quoted" '
  .path == $path and .canonical == $path and .fill == "crop" and .backdrop == "solid" and
  .focal_x == 0.5 and .focal_y == 0.5 and (.fill_color | type) == "string"
' <<<"$json" >/dev/null || fail "the JSON output parses and escapes paths" "$json"

pass "--fields and JSON outputs share the same shape"

# A [-led line that fails the section-header pattern still ends the previous
# section: its keys are inert instead of leaking into the section above, and
# the image it meant to configure just gets the defaults.
cat >"$backgrounds/backgrounds.toml" <<'TOML'
["7-alpha"]
fill = "fit"

["br]oken"]
fill = "tile"
focal = "0.9 0.9"

["7-beta"]
fill = "fit"

[[7-array]]
fill = "tile"
focal = "0.9 0.9"

["7-gamma"]
fill = "fit"

[7-gamma] trailing junk
fill = "tile"
focal = "0.9 0.9"
TOML

for stem in 7-alpha 7-beta 7-gamma; do
  magick -size 160x90 xc:red "$backgrounds/$stem.png"
  output=$(resolve --fields --canonical "$backgrounds/$stem.png")
  [[ $(fields_value fill "$output") == "fit" ]] || fail "keys after a broken header do not leak into [$stem]" "$output"
  [[ $(fields_value focal_x "$output") == "0.5" ]] || fail "focal after a broken header does not leak into [$stem]" "$output"
done

magick -size 160x90 xc:red "$backgrounds/7-array.png"
output=$(resolve --fields --canonical "$backgrounds/7-array.png")
[[ $(fields_value fill "$output") == "crop" ]] || fail "an array-of-tables header is inert and its image falls back to the defaults" "$output"

pass "broken section headers end the previous section without leaking keys"

# fill_color hardening: an option-shaped value never reaches omarchy-theme-color
# as an argument, and a malformed hex value is rejected; both fall back to the
# theme background color.
cat >"$backgrounds/backgrounds.toml" <<'TOML'
["8-inject"]
fill_color = "--file"

["8-badhex"]
fill_color = "#zzzzzz"
TOML

magick -size 160x90 xc:red "$backgrounds/8-inject.png"
magick -size 160x90 xc:red "$backgrounds/8-badhex.png"

output=$(resolve --fields --canonical "$backgrounds/8-inject.png")
[[ $(fields_value fill_color "$output") == "#1a1b26" ]] || fail "an option-shaped fill_color falls back to the theme background" "$output"

output=$(resolve --fields --canonical "$backgrounds/8-badhex.png")
[[ $(fields_value fill_color "$output") == "#1a1b26" ]] || fail "a malformed hex fill_color falls back to the theme background" "$output"

pass "unsafe fill_color values fall back to the theme background"

# Control characters in an emitted string cannot corrupt the framing: a path
# with an embedded newline still yields one record per field and valid JSON.
nl_name="$backgrounds/9-line"$'\n'"break.png"
magick -size 160x90 xc:red "$nl_name"

output=$(resolve --fields --canonical "$nl_name")
awk -F '\t' 'NF != 2 { exit 1 }' <<<"$output" || fail "a newline in the path cannot add field lines" "$output"
[[ $(fields_value path "$output") == *"/9-linebreak.png" ]] || fail "the control character is stripped from the emitted path" "$output"

json=$(resolve --canonical "$nl_name")
jq -e '.path | endswith("/9-linebreak.png")' <<<"$json" >/dev/null || fail "JSON output stays parseable with a control character in the path" "$json"

pass "control characters never corrupt the output framing"

# Content can change while staging preserves the same whole-second mtime.
cache_svg="$backgrounds/cache-freshness.svg"
printf '<svg xmlns="http://www.w3.org/2000/svg" width="20" height="20"><rect width="20" height="20" fill="red"/></svg>' >"$cache_svg"
touch -d @1700000000 "$cache_svg"
first=$(resolve --screen 20x20 --canonical "$cache_svg" | jq -r .path)
printf '<svg xmlns="http://www.w3.org/2000/svg" width="20" height="20"><rect width="20" height="20" fill="blue"/></svg>' >"$cache_svg"
touch -d @1700000000 "$cache_svg"
second=$(resolve --screen 20x20 --canonical "$cache_svg" | jq -r .path)
[[ $first != "$second" ]] || fail "SVG edits with identical mtimes invalidate the cached render"
[[ $(magick "$second" -format '%[pixel:p{10,10}]' info:) == *"0,0,255"* ]] || fail "the new cache entry contains the updated artwork"
[[ $(resolve --screen 20x20 --canonical "$cache_svg" | jq -r .path) == "$second" ]] || fail "unchanged artwork reuses its cached render"
pass "same-timestamp SVG changes invalidate cached pixels and unchanged content reuses them"

# Responsive rasterization hardlinks siblings into a temporary directory. That
# changes ctime but must not invalidate the render's own cache entry.
mkdir -p "$backgrounds/stable-responsive"
stable="$backgrounds/stable-responsive"
printf '[defaults]\nsvg_layout = "responsive"\n' >"$stable/backgrounds.toml"
cp "$backgrounds/cache-freshness.svg" "$stable/art.svg"
printf 'unchanged sibling\n' >"$stable/asset.txt"
first=$(resolve --screen 200x100 --canonical "$stable/art.svg" | jq -r .path)
second=$(resolve --screen 200x100 --canonical "$stable/art.svg" | jq -r .path)
[[ $first == "$second" ]] || fail "responsive rendering reuses its cache despite temporary sibling hardlinks"
(( $(find "$home/.cache/omarchy/background-renders" -name '*.png' | wc -l) > 0 )) || fail "responsive cache was written"
pass "temporary sibling hardlinks do not invalidate unchanged responsive artwork"

# Theme staging copies the whole tree anew, including the metadata file.
cp -r "$stable" "$test_tmp/restaged"
restaged=$(resolve --screen 200x100 --canonical "$test_tmp/restaged/art.svg" | jq -r .path)
[[ $restaged == "$first" ]] || fail "identical staged artwork reuses the previous responsive render"
pass "restaging unchanged artwork preserves the SVG cache"

# A failed or killed renderer must never publish its original SVG. Keep the
# declared fallback pixels and metadata, with no incomplete cache entries.
mkdir -p "$test_tmp/stubs"
for code in 1 124 137; do
  printf '#!/bin/bash\nexit %s\n' "$code" >"$test_tmp/stubs/rsvg-convert"
  chmod +x "$test_tmp/stubs/rsvg-convert"
  cp "$backgrounds/5-responsive.svg" "$backgrounds/failed-$code.svg"
  output=$(HOME="$home" PATH="$test_tmp/stubs:$ROOT/bin:$PATH" bash "$ROOT/bin/omarchy-theme-bg-resolve" --screen 200x100 --fields --canonical "$backgrounds/failed-$code.svg")
  rendered=$(fields_value path "$output")
  [[ $rendered == *.png && $(magick identify -format '%wx%h' "$rendered") == "1x1" ]] || fail "renderer exit $code yields bounded fallback pixels" "$output"
  [[ -z $(find "$home/.cache/omarchy/background-renders" -name '.render-*' -o -name '.responsive-*') ]] || fail "failed render removes intermediate files"
done
pass "failed and killed SVG renderers yield a safe solid raster"
