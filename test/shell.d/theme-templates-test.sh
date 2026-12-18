#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

home="$test_tmp/home"
next="$home/.local/state/omarchy/current/next-theme"
themed="$home/.config/omarchy/themed"
mkdir -p "$next" "$themed"

cat >"$next/colors.toml" <<'EOF'
accent = "#ff0000"
foreground = "#e0e0e0"
background = "#000000"
red = "#ff0000"
blue = "#0000ff"
hyprland_active_border = "0xffa8b0c0 rgb(10,20,300,0.5) accent -12.5deg"
EOF

cat >"$themed/probe.txt.tpl" <<'EOF'
plain={{ accent }} {{ accent_strip }} {{ accent_rgb }}
round={{ mix background accent 30% }} {{ mix background accent 0.3 }} {{ mix background accent 12.5% }} {{ mix background accent 150 }}
variants={{ mix_strip background accent 30% }} {{ mix_rgb red blue 50% }}
spacing={{  mix   background   accent   30%  }} {{accent}}
untouched={{ mix nope accent 30% }} {{ mix background accent }} {{ unknown_key }} {{{ accent }}}
hypr={{ hypr_gradient hyprland_active_border accent }} {{ hypr_gradient missing_border rgba(00000000) }} {{ hypr_gradient missing_border }}
start={{ gradient_start hyprland_active_border accent }} {{ gradient_start missing_border 0xff112233 }}
shell={{ shell_gradient hyprland_active_border accent }}
button={{ button_background }} {{ button_foreground }}
EOF

# A user template shadows the built-in of the same name, a file the theme ships
# is never overwritten, and an empty template still leaves its file behind.
printf 'user {{ accent }}\n' >"$themed/kitty.conf.tpl"
printf 'shipped\n' >"$next/foot.ini"
: >"$themed/empty.txt.tpl"
printf 'no newline {{ accent }}' >"$themed/tail.txt.tpl"
# Function arguments may be separated by any whitespace, tabs included.
printf '{{ mix\tbackground accent 30%% }} {{\tmix_rgb red\tblue 50%%\t}} {{ gradient_start\thyprland_active_border accent }}\n' >"$themed/tabs.txt.tpl"

HOME="$home" XDG_STATE_HOME="$home/.local/state" OMARCHY_PATH="$ROOT" PATH="$ROOT/bin:$PATH" "$ROOT/bin/omarchy-theme-set-templates"

# Expected values were produced by the sed-based renderer this replaced, so
# every theme keeps rendering byte for byte the same.
expected=$(cat <<'EOF'
plain=#ff0000 ff0000 255,0,0
round=#4d0000 #4d0000 #200000 #ff0000
variants=4d0000 128,0,128
spacing=#4d0000 {{accent}}
untouched={{ mix nope accent 30% }} {{ mix background accent }} {{ unknown_key }} {#ff0000}
hypr={ colors = { "0xffa8b0c0", "rgb(10,20,300,0.5)", "#ff0000" }, angle = -12.5 } "rgba(00000000)" "missing_border"
start=#a8b0c0 #112233
shell=0xffa8b0c0 rgb(10,20,300,0.5) #ff0000 -12.5deg
button=#222222 #e0e0e0
EOF
)

[[ $(<"$next/probe.txt") == "$expected" ]] ||
  fail "theme templates render values, mixes and gradients as before: $(diff <(printf '%s\n' "$expected") "$next/probe.txt")"
pass "theme templates render values, mixes and gradients as before"

rgba_home="$test_tmp/rgba-home"
rgba_next="$rgba_home/.local/state/omarchy/current/next-theme"
rgba_themed="$rgba_home/.config/omarchy/themed"
mkdir -p "$rgba_next" "$rgba_themed"
cat >"$rgba_next/colors.toml" <<'EOF'
mode = "dark"
accent = "rgba(50, 100, 235, 0.5)"
background = "0XFF202020"
foreground = " #f0f0f0 "
red = "rgb(255, 68, 68)"
green = "#44cc88aa"
blue = "0xFF3264EB"
yellow = "rgb(220, 200, 80)"
magenta = "rgba(200, 100, 200, 1)"
cyan = "0xFF44CCCC"
button_background = "rgba(48,48,48,1)"
hyprland_inactive_border = "rgba(584e51aa)"
custom_rgb = "rgb(50, 100, 235)"
custom_hex = "0XFF112233"
custom_gradient = "custom_rgb custom_hex 45deg"
EOF
huge_digits=$(printf '9%.0s' {1..309})
printf 'accent={{ accent }} background={{ background }} foreground={{ foreground }} red={{ red }} green={{ green }} blue={{ blue }} yellow={{ yellow }} magenta={{ magenta }} cyan={{ cyan }} dark={{ dark_background }} bright={{ bright_red }} button={{ button_background }} hypr={{ hypr_gradient hyprland_inactive_border rgba(595959aa) }} start={{ gradient_start missing_border rgba(18446744073709551616,2,3,1) }} {{ gradient_start missing_border rgb(08,09,010) }} {{ gradient_start missing_border rgba(1,2,3,1.2.3) }} custom={{ gradient_start custom_rgb accent }} {{ gradient_start custom_hex accent }} {{ gradient_start custom_gradient accent }} huge={{ gradient_start missing_border rgba(%s,2,3,1) }}\n' "$huge_digits" >"$rgba_themed/probe.txt.tpl"
HOME="$rgba_home" XDG_STATE_HOME="$rgba_home/.local/state" OMARCHY_PATH="$ROOT" PATH="$ROOT/bin:$PATH" "$ROOT/bin/omarchy-theme-set-templates"
rgba_expected='accent=#3264eb background=#202020 foreground=#f0f0f0 red=#ff4444 green=#44cc88 blue=#3264EB yellow=#dcc850 magenta=#c864c8 cyan=#44CCCC dark=#181818 bright=#ff6969 button=#303030 hypr="rgba(584e51aa)" start=#ff0203 #08090a rgba(1,2,3,1.2.3) custom=#3264eb #112233 #3264eb huge=#ff0203'
[[ $(<"$rgba_next/probe.txt") == "$rgba_expected" ]] ||
  fail "non-hex palette colors render normalized template values: $(<"$rgba_next/probe.txt")"
if unresolved=$(grep -R -l '{{' "$rgba_next"); then
  fail "non-hex palette colors leave no unresolved template placeholders: $unresolved"
fi
pass "theme templates render non-hex palette colors as normalized hex"

run_node_test <<'JS'
const fs = require('fs')
const os = require('os')
const { spawnSync } = require('child_process')
const scratch = fs.mkdtempSync(path.join(os.tmpdir(), 'button-colors-'))
process.on('exit', () => fs.rmSync(scratch, { recursive: true, force: true }))

function channels(hex) {
  return [1, 3, 5].map(i => parseInt(hex.slice(i, i + 2), 16) / 255)
}
function luminance(hex) {
  const [r, g, b] = channels(hex).map(c => c <= 0.04045 ? c / 12.92 : ((c + 0.055) / 1.055) ** 2.4)
  return 0.2126 * r + 0.7152 * g + 0.0722 * b
}
function contrast(a, b) {
  const [high, low] = [luminance(a), luminance(b)].sort((x, y) => y - x)
  return (high + 0.05) / (low + 0.05)
}
function resolve(toml) {
  const file = path.join(scratch, `${toml.length}-colors.toml`)
  fs.writeFileSync(file, toml)
  const result = spawnSync(path.join(root, 'bin/omarchy-theme-color'), ['--file', file, '--all'], { encoding: 'utf8' })
  assertEqual(result.status, 0, 'the theme resolver reads the button fixture', result.stderr)
  return Object.fromEntries(result.stdout.trim().split('\n').map(line => line.split('\t')))
}
const buttonRoles = ['button_foreground', 'button_inactive', 'button_active', 'button_link', 'button_visited', 'button_negative', 'button_neutral', 'button_positive']
function assertSurfaces(name, colors, surfaces) {
  for (const role of buttonRoles) {
    for (const [category, surface] of Object.entries(surfaces)) {
      assert(contrast(colors[role], surface) >= 4.5, `${name} ${role} keeps 4.5:1 on Fusion's ${category} surface ${surface}`, colors[role])
    }
  }
}
const colors = resolve('mode = "dark"\naccent = "#ff0000"\nbackground = "#000000"\nforeground = "#e0e0e0"\nred = "#ff0000"\nblue = "#0000ff"\n')
for (const role of buttonRoles) {
  for (const surface of ['button_background', 'button_alternate_background']) {
    assert(contrast(colors[role], colors[surface]) >= 4.5, `${role} keeps 4.5:1 on ${surface}`, colors[role])
  }
}
// Surfaces Qt Fusion paints for these fixtures: checked, gradient ends,
// hover gradient ends, and default-button highlight merges, measured from
// each fixture's resolved button background. Raw foreground and accents miss
// these even when the palette stops pass. The background assertions keep
// these measurements from going stale.
const rendered = [
  {
    name: 'dark',
    background: '#44494b',
    surfaces: {
      background: '#44494b',
      alternate: '#4f5456',
      hover: '#656b6d',
      checked: '#4a4e50',
      defaultHover: '#6b7778',
      defaultChecked: '#4e5758'
    },
    colors: resolve('mode = "dark"\naccent = "#7fbbb3"\nbackground = "#2d353b"\nforeground = "#d3c6aa"\nred = "#e67e80"\nyellow = "#dbbc7f"\ngreen = "#a7c080"\nblue = "#7fbbb3"\nmagenta = "#d699b6"\n')
  },
  {
    name: 'light',
    background: '#fafafa',
    surfaces: {
      background: '#fafafa',
      alternate: '#ededed',
      hover: '#ffffff',
      checked: '#e5e5e5',
      defaultHover: '#ffffff',
      defaultChecked: '#dadde4'
    },
    colors: resolve('mode = "light"\naccent = "#3264eb"\nbackground = "#fafafa"\nforeground = "#212121"\nred = "#c900c4"\nyellow = "#026fde"\ngreen = "#4a2fd0"\nblue = "#3264eb"\nmagenta = "#8a4ad7"\n')
  }
]
for (const fixture of rendered) {
  assertEqual(fixture.colors.button_background, fixture.background, `${fixture.name} fixture keeps its measured button background`)
  assertSurfaces(fixture.name, fixture.colors, fixture.surfaces)
}
const gray = resolve('mode = "dark"\naccent = "#ff0000"\nbackground = "#707070"\nforeground = "#ffffff"\nred = "#ff0000"\n')
assert(gray.button_foreground === '#000000' && contrast(gray.button_foreground, gray.button_background) >= 4.5, 'a mid-gray lifted button picks a label that stays readable')
assertSurfaces('mid-gray', gray, {
  background: '#858585',
  alternate: '#7d7d7d',
  hover: '#b0b0b0',
  checked: '#818181',
  defaultHover: '#bcafaf',
  defaultChecked: '#8a8080'
})
const midGray = resolve('mode = "dark"\naccent = "#ff0000"\nbackground = "#4b4b4b"\nforeground = "#ffffff"\nred = "#ff0000"\n')
assertEqual(midGray.button_background, '#4b4b4b', 'a mid-dark button skips the lift when no label stays readable')
assertEqual(midGray.button_foreground, '#ffffff', 'a mid-dark button keeps its readable light label')
assertSurfaces('mid-dark', midGray, {
  background: '#4b4b4b',
  alternate: '#565656',
  hover: '#6d6d6d',
  checked: '#505050',
  defaultHover: '#817373',
  defaultChecked: '#5f5555'
})
const unlitGray = resolve('mode = "dark"\naccent = "#82aaff"\nbackground = "#555555"\nforeground = "#ffffff"\nred = "#ff5555"\n')
assertEqual(unlitGray.button_background, '#555555', 'a dark mid-gray button skips an unreadable lift')
assertEqual(unlitGray.button_foreground, '#ffffff', 'a dark mid-gray button keeps its readable light label')
assert(contrast(unlitGray.button_foreground, unlitGray.button_background) >= 4.5, 'a dark mid-gray button keeps normal label contrast')
const vivid = resolve('mode = "dark"\naccent = "#5ebd79"\nbackground = "#4931b2"\nforeground = "#faf8f4"\n')
assertEqual(vivid.button_background, '#4931b2', 'a vivid palette with no readable lifted surface keeps its button background')
assertEqual(vivid.button_foreground, '#ffffff', 'a vivid palette picks its higher-contrast label when no lifted surface can carry 4.5:1')
assert(contrast('#ffffff', vivid.button_background) > contrast('#000000', vivid.button_background), 'the vivid fallback label is the higher-contrast one')
const overrideToml = 'mode = "dark"\naccent = "#ff0000"\nbackground = "#2d353b"\nforeground = "#d3c6aa"\nbutton_alternate_background = "#ffffff"\n'
const override = resolve(overrideToml)
assertEqual(override.button_alternate_background, '#ffffff', 'an explicit alternate button background is preserved')
assert(contrast(override.button_foreground, override.button_background) >= 4.5, 'an explicit alternate background keeps the normal button label readable')
const explicitWhiteAlt = resolve('mode = "dark"\naccent = "#ff0000"\nbackground = "#000000"\nforeground = "#e0e0e0"\nbutton_alternate_background = "#ffffff"\n')
assertEqual(explicitWhiteAlt.button_alternate_background, '#ffffff', 'a white explicit alternate background is preserved')
assertEqual(explicitWhiteAlt.button_foreground, '#e0e0e0', 'a conflicting alternate override does not replace the readable normal label')
assert(contrast(explicitWhiteAlt.button_foreground, explicitWhiteAlt.button_background) >= 4.5, 'a conflicting alternate override keeps normal label contrast')
const baselineButton = resolve('mode = "dark"\naccent = "#ff0000"\nbackground = "#000000"\nforeground = "#e0e0e0"\n')
const invalidOverrides = resolve('mode = "dark"\naccent = "#ff0000"\nbackground = "#000000"\nforeground = "#e0e0e0"\nbutton_background = "nope"\nbutton_foreground = "not-a-color"\nbutton_alternate_background = "var(--bg)"\nbutton_negative = "var(--red)"\nbutton_positive = "#12"\n')
for (const key of ['button_background', 'button_foreground', 'button_alternate_background', 'button_negative', 'button_positive']) {
  assertEqual(invalidOverrides[key], baselineButton[key], `an unsupported ${key} override falls back to its derived color`)
}
const explicitOverrides = resolve('mode = "dark"\naccent = "#ff0000"\nbackground = "#000000"\nforeground = "#e0e0e0"\nbutton_background = "#303030"\nbutton_foreground = "#e0e0e0"\nbutton_alternate_background = "#ffffff"\nbutton_negative = "#ff2222"\n')
for (const [key, expected] of Object.entries({ button_background: '#303030', button_foreground: '#e0e0e0', button_alternate_background: '#ffffff', button_negative: '#ff2222' })) {
  assertEqual(explicitOverrides[key], expected, `an explicit ${key} override is preserved`)
}
const invalidLight = resolve('mode = "light"\naccent = "#3264eb"\nbackground = "rgba(250,250,250,1)"\nforeground = "#212121"\n')
assertEqual(invalidLight.button_background, '#fafafa', 'a light rgba background normalizes to its hex surface instead of inverting dark')
for (const key of ['button_background', ...buttonRoles]) {
  assert(/^#[0-9a-f]{6}$/.test(invalidLight[key]), `a light theme with a non-hex background derives a hex ${key}`, invalidLight[key])
}
for (const key of buttonRoles) {
  assert(contrast(invalidLight[key], invalidLight.button_background) >= 4.5, `a light normalized background keeps ${key} readable`, invalidLight[key])
}
const altOverrideForms = resolve('mode = "dark"\naccent = "#ff0000"\nbackground = "#000000"\nforeground = "#e0e0e0"\nbutton_background = "rgba(48,48,48,1)"\nbutton_foreground = "rgb(224, 224, 224)"\nbutton_alternate_background = "0xFF303030"\nbutton_negative = "rgba(255,34,34,1)"\n')
assertEqual(altOverrideForms.button_background, '#303030', 'an rgba button background override is normalized and honored')
assertEqual(altOverrideForms.button_foreground, '#e0e0e0', 'an rgb button foreground override is normalized and honored')
assertEqual(altOverrideForms.button_alternate_background, '#303030', 'a 0xAARRGGBB alternate background override is normalized and honored')
assertEqual(altOverrideForms.button_negative, '#ff2222', 'an rgba derived button role override is normalized and honored')
const alphaOverrideForms = resolve('mode = "dark"\naccent = "#ff0000"\nbackground = "#000000"\nforeground = "#e0e0e0"\nbutton_background = "#303030ff"\nbutton_foreground = "#e0e0e080"\nbutton_alternate_background = "#ffffff00"\nbutton_negative = "#ff2222aa"\n')
for (const [key, expected] of Object.entries({ button_background: '#303030', button_foreground: '#e0e0e0', button_alternate_background: '#ffffff', button_negative: '#ff2222' })) {
  assertEqual(alphaOverrideForms[key], expected, `an #rrggbbaa ${key} override is normalized with alpha ignored`)
}
const paletteForms = resolve('mode = "dark"\naccent = "rgb(50, 100, 235)"\nbackground = "0XFF202020"\nforeground = " #f0f0f0 "\nred = "rgba(255, 68, 68, 1)"\ngreen = "#44cc88aa"\nblue = "0xFF3264EB"\ncyan = "rgba(18446744073709551616, 2, 3, 1)"\norange = "rgba(0000000005, 00255, 0000, 1)"\nhyprland_active_border = "rgba(33ccffee) rgba(00ff99ee) 45deg"\nhyprland_inactive_border = "rgba(584e51aa)"\n')
for (const [key, expected] of Object.entries({ accent: '#3264eb', background: '#202020', foreground: '#f0f0f0', red: '#ff4444', green: '#44cc88', blue: '#3264EB', cyan: '#ff0203', orange: '#05ff00' })) {
  assertEqual(paletteForms[key], expected, `a supported ${key} palette form is normalized to #rrggbb`)
}
assertEqual(paletteForms.hyprland_active_border, 'rgba(33ccffee) rgba(00ff99ee) 45deg', 'a gradient border spec keeps its raw colors')
assertEqual(paletteForms.hyprland_inactive_border, 'rgba(584e51aa)', 'a single-stop border keeps its alpha')
const malformedAlpha = resolve('mode = "dark"\naccent = "rgba(1,2,3,.)"\nbackground = "#000000"\nforeground = "#ffffff"\n')
assertEqual(malformedAlpha.accent, 'rgba(1,2,3,.)', 'a malformed rgba alpha is not accepted as a color')
const vm = require('vm')
const borderContext = {}
vm.createContext(borderContext)
vm.runInContext(fs.readFileSync(path.join(root, 'shell/Commons/BorderGeometry.js'), 'utf8').replace(/^\.pragma library\s*/, ''), borderContext)
assertEqual(borderContext.canonicalColor('rgba(18446744073709551616,2,3,1)'), '#ff0203', 'BorderGeometry clamps oversized RGB channels')
assertEqual(borderContext.canonicalColor('rgba(08,09,010,1)'), '#08090a', 'BorderGeometry reads leading-zero channels as decimal')
assertEqual(borderContext.canonicalColor('rgba(1,2,3,1.2.3)'), 'rgba(1,2,3,1.2.3)', 'BorderGeometry rejects a malformed alpha decimal')
const hugeDigits = '9'.repeat(309)
assertEqual(borderContext.canonicalColor(`rgba(${hugeDigits},0,0,1)`), '#ff0000', 'BorderGeometry saturates an overflowing RGB channel')
assertEqual(borderContext.canonicalColor(`rgba(1,2,3,${hugeDigits})`), '#010203', 'BorderGeometry saturates an overflowing alpha')
const paletteHex = resolve('mode = "dark"\naccent = "#3264eb"\nbackground = "#202020"\nforeground = "#f0f0f0"\nred = "#ff4444"\ngreen = "#44cc88"\nblue = "#3264EB"\n')
for (const key of ['dark_background', 'bright_red', 'button_background', 'button_foreground', 'button_negative', 'button_active']) {
  assertEqual(paletteForms[key], paletteHex[key], `${key} derives from the normalized palette rather than raw non-hex input`)
}
const autoLight = resolve('accent = "#3264eb"\nbackground = "rgba(250,250,250,1)"\nforeground = "#212121"\n')
assertEqual(autoLight.mode, 'light', 'a non-hex light background resolves to light mode')
assertEqual(autoLight.button_background, '#fafafa', 'a non-hex light background drives automatic light mode')
for (const key of buttonRoles) {
  assert(contrast(autoLight[key], autoLight.button_background) >= 4.5, `automatic light mode keeps ${key} readable`, autoLight[key])
}
const queryFile = path.join(scratch, 'query-colors.toml')
const queryToml = 'mode = "dark"\naccent = "#ff0000"\nbackground = "#000000"\nforeground = "#e0e0e0"\nred = "#ff0000"\n'
fs.writeFileSync(queryFile, queryToml)
const query = spawnSync(path.join(root, 'bin/omarchy-theme-color'), ['--file', queryFile, 'button_foreground'], { encoding: 'utf8' })
assertEqual(query.status, 0, 'the theme resolver reads a direct button key query', query.stderr)
assertEqual(query.stdout, `${resolve(queryToml).button_foreground}\n`, 'a direct button key query matches the derived palette')
const fallbackFile = path.join(scratch, 'fallback-colors.toml')
fs.writeFileSync(fallbackFile, 'mode = "dark"\naccent = "#ff0000"\nbackground = "#000000"\nforeground = "#e0e0e0"\n')
for (const key of ['button_foreground', 'button_negative']) {
  const result = spawnSync(path.join(root, 'bin/omarchy-theme-color'), ['--file', fallbackFile, 'missing', key], { encoding: 'utf8' })
  assertEqual(result.status, 0, `a missing key resolves a derived ${key} fallback`)
  assert(/^#[0-9a-f]{6}\n$/.test(result.stdout), `the ${key} fallback is a color rather than a key name`, result.stdout)
}
JS

[[ $(<"$next/tabs.txt") == "#4d0000 128,0,128 #a8b0c0" ]] || fail "theme templates resolve function tokens separated by tabs"
pass "theme templates resolve function tokens separated by tabs"

[[ $(<"$next/kitty.conf") == "user #ff0000" ]] || fail "a user template shadows the built-in of the same name"
[[ $(<"$next/foot.ini") == "shipped" ]] || fail "a file the theme ships is not overwritten"
[[ -f $next/empty.txt && ! -s $next/empty.txt ]] || fail "an empty template still produces its file"
[[ $(od -An -c "$next/tail.txt" | tr -d ' \n') == *"#ff0000" ]] || fail "a template without a final newline renders without one"
pass "theme templates keep user, theme and file-ending precedence"

for tpl in "$ROOT"/default/themed/*.tpl; do
  name=${tpl##*/}
  name=${name%.tpl}
  [[ -f $next/$name ]] || fail "every built-in template renders ($name)"
done
pass "theme templates render every built-in template"

[[ ! -e $next/icons ]] || fail "theme templates leave app icons to the retints after the switch"
pass "theme templates leave app icons to the retints after the switch"

icon_role() {
  local colors="$1" role="$2"
  { "$ROOT/bin/omarchy-theme-color" --file "$colors" --all; "$ROOT/bin/omarchy-theme-color" --file "$colors" --raw | sed 's/^/raw_/'; } | "$ROOT/bin/omarchy-theme-icon-palette" | awk -F '\t' -v role="$role" '$1 == role { print $2 }'
}

# Magenta is Tokyo Night's violet but Gruvbox's pink, which the icons pass over
# for its amber; Kanagawa's accent is its foreground, so its blue stands in.
[[ $(icon_role "$ROOT/themes/tokyo-night/colors.toml" icon_mark) == "#bb9af7" ]] || fail "app icons take a theme's violet for their highlight"
[[ $(icon_role "$ROOT/themes/gruvbox/colors.toml" icon_mark) == "#d8a657" ]] || fail "app icons skip a pink magenta for the theme's amber"
[[ $(icon_role "$ROOT/themes/kanagawa/colors.toml" icon_main) == "#7e9cd8" ]] || fail "app icons replace an accent that matches the paper with blue"
[[ $(icon_role "$ROOT/themes/rose-pine/colors.toml" icon_paper) == "#faf4ed" ]] || fail "app icons draw paper from a light theme's background"
pass "app icon colors fit each theme's palette"

printf 'accent = "#7aa2f7"\nbackground = "#1a1b26"\nforeground = "#a9b1d6"\nicon_mark = "#123456"\nred = "rgba(247,118,142,1)"\n' >"$test_tmp/chosen.toml"
printf 'accent = "#7aa2f7"\nbackground = "#1a1b26"\nforeground = "#a9b1d6"\n' >"$test_tmp/bad-alpha-bare.toml"
[[ $(icon_role "$test_tmp/chosen.toml" icon_mark) == "#123456" ]] || fail "a theme chooses its own app icon color"
[[ $(icon_role "$test_tmp/chosen.toml" icon_red) == "#f7768e" ]] || fail "app icons read a color written as rgba()"
printf 'accent = "#7aa2f7"\nbackground = "#1a1b26"\nforeground = "#a9b1d6"\nred = "rgba(18446744073709551616, 2, 3, 1)"\n' >"$test_tmp/clamped.toml"
[[ $(icon_role "$test_tmp/clamped.toml" icon_red) == "#ff0203" ]] || fail "app icons clamp oversized rgba channels"
printf 'accent = "#7aa2f7"\nbackground = "#1a1b26"\nforeground = "#a9b1d6"\nred = "rgba(247,118,142,1.2.3)"\n' >"$test_tmp/bad-alpha.toml"
[[ $(icon_role "$test_tmp/bad-alpha.toml" icon_red) == "$(icon_role "$test_tmp/bad-alpha-bare.toml" icon_red)" ]] || fail "app icons reject a malformed rgba alpha"
printf 'accent = "0xff7aa2f7"\nbackground = "#1a1b26"\nforeground = "#a9b1d6"\n' >"$test_tmp/argb.toml"
[[ $(icon_role "$test_tmp/argb.toml" icon_main) == "#7aa2f7" ]] || fail "app icons read a color written as 0xAARRGGBB"
printf 'accent = "nope"\nbackground = "#1a1b26"\nforeground = "#a9b1d6"\n' >"$test_tmp/unreadable.toml"
[[ -z $("$ROOT/bin/omarchy-theme-color" --file "$test_tmp/unreadable.toml" --all | "$ROOT/bin/omarchy-theme-icon-palette") ]] || fail "app icons are skipped when the accent can't be read as a color"
printf 'accent = "#7aa2f7"\nbackground = "#1a1b26"\nforeground = "#a9b1d6"\nicon_red = " #ff0000 "\nicon_orange = "0XFFffaa00"\nicon_body = "rgb( 10 , 20 , 30 )"\n' >"$test_tmp/icon-overrides.toml"
[[ $(icon_role "$test_tmp/icon-overrides.toml" icon_red) == "#ff0000" ]] || fail "app icons trim and normalize a padded color override"
[[ $(icon_role "$test_tmp/icon-overrides.toml" icon_orange) == "#ffaa00" ]] || fail "app icons normalize an uppercase 0X override"
[[ $(icon_role "$test_tmp/icon-overrides.toml" icon_body) == "#0a141e" ]] || fail "app icons normalize rgb() override whitespace"

# A theme that sets only its accent, background and foreground still gets
# paper, text and a highlight that stand apart.
printf 'accent = "#e06c75"\nbackground = "#1e2127"\nforeground = "#abb2bf"\n' >"$test_tmp/bare.toml"
[[ $(icon_role "$test_tmp/bare.toml" icon_ink) != "$(icon_role "$test_tmp/bare.toml" icon_paper)" ]] || fail "a bare theme's app icons get text that shows on their paper"
[[ $(icon_role "$test_tmp/bare.toml" icon_mark) != "#abb2bf" ]] || fail "a bare theme's app icons get a highlight with a hue"
[[ $(icon_role "$test_tmp/bare.toml" icon_red) != "#abb2bf" ]] || fail "a bare theme's app icons get a red"
printf 'accent = "#e06c75"\nbackground = "#1e2127"\nforeground = "#abb2bf"\nred = "#abb2bf"\n' >"$test_tmp/grey.toml"
[[ $(icon_role "$test_tmp/grey.toml" icon_red) == "#abb2bf" ]] || fail "a theme that names its red grey keeps it"
printf 'accent = "#e06c75"\ncolor0 = "#1e2127"\ncolor7 = "#abb2bf"\n' >"$test_tmp/ansi.toml"
[[ $(icon_role "$test_tmp/ansi.toml" icon_mark) == "$(icon_role "$test_tmp/bare.toml" icon_mark)" ]] || fail "a theme naming only its neutral ANSI slots gets the same highlight as a bare one"
pass "app icon colors honor the theme and skip palettes they cannot draw"

# App icons are an icon set, drawn in the current theme's colors after the
# switch into a dir the links point at. The set is picked apart from the theme,
# which supplies colors and no icons. A user's set of the same name lies over
# the built-in one; a user's own icon stays; and a theme that can't draw them
# takes the icons and their links away again.
state="$home/.local/state/omarchy/current"
apps="$home/.local/share/icons/hicolor/scalable/apps"
sets="$home/.config/omarchy/icons"
mkdir -p "$state" "$apps"
mv "$next" "$state/theme"
mkdir -p "$state/theme/icons"
printf 'shipped\n' >"$state/theme/icons/hype.svg"
printf 'spoof\n' >"$state/theme/icons/custom-app.svg"
printf 'mine\n' >"$apps/omacut.svg"
mkdir -p "$sets/papercraft"
printf '<svg>{{ icon_main }}</svg>\n' >"$sets/papercraft/plain.svg.tpl"
printf 'drawn\n' >"$sets/papercraft/gliff.svg"
ln -s "$test_tmp/gone/omacalc.svg" "$apps/omacalc.svg"
mkdir -p "$test_tmp/stubs"
printf '#!/bin/bash\nexit 0\n' >"$test_tmp/stubs/omarchy-notification-send"
chmod +x "$test_tmp/stubs/omarchy-notification-send"
icons() { HOME="$home" XDG_DATA_HOME="$home/.local/share" OMARCHY_PATH="$ROOT" PATH="$test_tmp/stubs:$ROOT/bin:$PATH" "$ROOT/bin/omarchy-$1" "${@:2}"; }
set_icons() { icons theme-set-icons; }
set_icons
for tpl in "$ROOT"/icons/papercraft/*.tpl; do
  name=${tpl##*/}
  name=${name%.tpl}
  [[ -f $state/icons/$name ]] || fail "every app icon template renders ($name)"
  [[ $(<"$state/icons/$name") != *"{{"* ]] || fail "every app icon template resolves all its colors ($name)"
done
[[ $(<"$state/icons/hype.svg") != "shipped" && ! -e $apps/custom-app.svg ]] || fail "a theme supplies the icons' colors and no icons of its own"
[[ $(<"$state/icons/plain.svg") == "<svg>#"* && -L $apps/plain.svg ]] || fail "a user's icon template lies over the built-in set's"
[[ $(<"$state/icons/gliff.svg") == "drawn" ]] || fail "a user's finished icon replaces the built-in set's template"
[[ $(readlink "$apps/omawrite.svg") == "$state/icons/omawrite.svg" ]] || fail "app icons link over the packaged ones"
[[ $(<"$apps/omacut.svg") == "mine" ]] || fail "app icons leave an icon the user put there"
[[ $(readlink "$apps/omacalc.svg") == "$state/icons/omacalc.svg" ]] || fail "app icons replace a dangling link at their name"
[[ -s $state/icons.revision ]] || fail "app icons tell the shell they changed"
pass "the icon set renders after the switch and links into the user's icon theme"

# A set of the user's own may draw any app, in the theme's colors or as it is,
# and draws only what it holds. Switching sets takes the last one's icons away.
mkdir -p "$sets/mine"
printf '<svg>{{ icon_mark }}</svg>\n' >"$sets/mine/custom-app.svg.tpl"
printf 'fixed\n' >"$sets/mine/mpv.svg"
[[ $(icons icons-current) == "Papercraft" ]] || fail "the default icon set is in use until another is picked"
for listed in Papercraft Mine Original; do
  icons icons-list | grep -Fxq "$listed" || fail "icon sets list the built-in ones, the user's and Original ($listed)"
done
icons icons-set Mine
[[ $(icons icons-current) == "Mine" && $(icons icons-current --id) == "mine" ]] || fail "an icon set is picked by the name it is listed under"
[[ $(<"$apps/custom-app.svg") == "<svg>#"* && $(<"$apps/mpv.svg") == "fixed" ]] || fail "a user's icon set draws any app, themed or as it is"
[[ ! -e $state/icons/omawrite.svg && ! -L $apps/omawrite.svg ]] || fail "switching icon sets takes the last set's icons away"
[[ $(<"$apps/omacut.svg") == "mine" ]] || fail "switching icon sets leaves an icon the user put there"
pass "an icon set is picked apart from the theme and draws any app"

# A set cloned from a git repo holds whatever its author pushed, so its
# symlinks are left out; a set the user wrote themselves keeps its own.
printf 'elsewhere\n' >"$test_tmp/elsewhere.svg"
ln -s "$test_tmp/elsewhere.svg" "$sets/mine/imv.svg"
set_icons
[[ $(<"$apps/imv.svg") == "elsewhere" ]] || fail "a user's own icon set may link to its icons"
mkdir "$sets/mine/.git"
set_icons
[[ ! -e $apps/imv.svg && $(<"$apps/mpv.svg") == "fixed" ]] || fail "a cloned icon set's symlinks are left out"
rmdir "$sets/mine/.git"
pass "a cloned icon set contributes only its own icon files"

# Original is the set with nothing in it, so every app shows its own icon.
icons icons-set Original
[[ -z $(ls "$state/icons") && ! -e $apps/custom-app.svg && ! -e $apps/mpv.svg ]] || fail "the Original icon set brings every app's own icon back"
[[ $(<"$apps/omacut.svg") == "mine" ]] || fail "the Original icon set leaves an icon the user put there"
! icons icons-set "No Such Set" >/dev/null 2>&1 || fail "an icon set that isn't there is refused"
! icons icons-set "../themes" >/dev/null 2>&1 || fail "an icon set name can't climb out of the sets dir"
[[ $(icons icons-current --id) == "original" ]] || fail "a refused icon set leaves the current one in use"
pass "the Original icon set shows every app's own icon"

# Local-model fallback links are replaced by a set that draws the vendor and
# restored when switching to Original.
mkdir -p "$home/.local/state/omarchy/agent-local/icons"
printf '<svg>fallback-qwen</svg>\n' >"$home/.local/state/omarchy/agent-local/icons/omarchy-models-qwen.svg"
ln -sfn "$home/.local/state/omarchy/agent-local/icons/omarchy-models-qwen.svg" "$apps/omarchy-models-qwen.svg"
icons icons-set Papercraft
[[ $(readlink "$apps/omarchy-models-qwen.svg") == "$state/icons/omarchy-models-qwen.svg" ]] || fail "the active icon set replaces a local-model fallback link"
icons icons-set Original
[[ $(readlink "$apps/omarchy-models-qwen.svg") == "$home/.local/state/omarchy/agent-local/icons/omarchy-models-qwen.svg" ]] || fail "switching to Original restores a local-model fallback link"
rm -rf "$home/.local/state/omarchy/agent-local" "$apps/omarchy-models-qwen.svg"
pass "icon switches swap local-model icons between the active set and fallback"

# Every set Omarchy ships draws its own icons with all of their colors resolved.
for set in "$ROOT"/icons/*/; do
  set=${set%/}
  icons icons-set "${set##*/}"
  for tpl in "$set"/*.tpl; do
    # Original holds a preview and no icons.
    [[ -e $tpl ]] || continue
    name=${tpl##*/}
    name=${name%.tpl}
    [[ -f $state/icons/$name && $(<"$state/icons/$name") != *"{{"* ]] || fail "the ${set##*/} icon set resolves all its colors ($name)"
  done
done
pass "every built-in icon set draws its icons with all their colors resolved"

# A draw that waits its turn draws the set that is current when its turn
# comes, so an older pick never lands after a newer one.
icons icons-set Papercraft
exec 8>"$state/.icons.lock"
flock 8
set_icons 8>&- &
waiting=$!
sleep 0.3
printf 'arcade\n' >"$state/icons.name"
exec 8>&-
wait "$waiting"
[[ $(<"$state/icons/folio.svg") == *crispEdges* ]] || fail "a waiting draw reads the icon set once it holds the lock"
pass "a draw that waited its turn draws the icon set that is current"

# Only a set cloned from a git repo is pulled on update: not one the user wrote
# or a working copy linked in.
mkdir -p "$sets/cloned/.git" "$test_tmp/working/.git"
ln -s "$test_tmp/working" "$sets/linked"
[[ $(icons icons-extras) == "$sets/cloned" ]] || fail "only cloned icon sets are listed as extras"
printf '#!/bin/bash\nprintf "%%s\\n" "$*" >>"%s"\n' "$test_tmp/git-calls" >"$test_tmp/stubs/git"
chmod +x "$test_tmp/stubs/git"
icons icons-update >/dev/null
[[ $(<"$test_tmp/git-calls") == "-C $sets/cloned pull" ]] || fail "updating icon sets pulls the cloned ones only"
rm -r "$sets/cloned" "$sets/linked" "$test_tmp/stubs/git"
pass "updating icon sets pulls only the ones cloned from git"

# Removing the set in use falls back to the default one.
icons icons-set Mine
icons icons-remove Mine >/dev/null
[[ ! -d $sets/mine && $(icons icons-current --id) == "papercraft" && -L $apps/omawrite.svg && ! -e $apps/custom-app.svg ]] || fail "removing the icon set in use falls back to the default"
! icons icons-remove "../themes" >/dev/null 2>&1 || fail "removing an icon set can't climb out of the sets dir"
pass "removing the icon set in use falls back to the default"

# The icon switcher is the theme switcher's picker over one preview per set: a
# set's own preview.png, the user's ahead of the built-in set of its name, and
# for a set that came without one a sheet of its icons drawn in the theme. It
# opens on the set in use.
printf '#!/bin/bash\nprintf "%%s\\n" "$@" >"%s"\nls "${@: -1}" >"%s"\necho arcade\n' "$test_tmp/picker-args" "$test_tmp/picker-previews" >"$test_tmp/stubs/omarchy-menu-images"
chmod +x "$test_tmp/stubs/omarchy-menu-images"
mkdir -p "$sets/papercraft" "$sets/drawn"
printf 'mine\n' >"$sets/papercraft/preview.png"
printf '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 8 8"><rect width="8" height="8" fill="{{ icon_main }}"/></svg>\n' >"$sets/drawn/mpv.svg.tpl"
icons icons-set Papercraft
picked=$(XDG_CACHE_HOME="$test_tmp/cache" icons icons-switcher)
previews="$test_tmp/cache/omarchy/icons-selector/previews"
[[ $picked == "arcade" ]] || fail "the icon switcher prints the set that was picked"
[[ $(readlink "$previews/arcade.png") == "$ROOT/icons/arcade/preview.png" && $(readlink "$previews/original.png") == "$ROOT/icons/original/preview.png" ]] || fail "the icon switcher shows each built-in set's preview"
[[ $(<"$previews/papercraft.png") == "mine" ]] || fail "a user's preview goes ahead of the built-in set's"
grep -Fxq -- "$previews/papercraft.png" "$test_tmp/picker-args" && grep -Fxq -- "--print-name" "$test_tmp/picker-args" || fail "the icon switcher opens the picker on the set in use"
if command -v rsvg-convert >/dev/null && command -v magick >/dev/null; then
  switcher() { XDG_CACHE_HOME="$test_tmp/cache" icons icons-switcher >/dev/null; }
  drawn=$(readlink -f "$previews/drawn.png")
  [[ $(file -b --mime-type "$drawn") == "image/png" ]] || fail "a set without a preview gets one drawn from its icons"

  # The drawn preview is kept while nothing it was made from changes, and drawn
  # again when an icon is edited in place or the theme's colors change under
  # the same name.
  cp "$drawn" "$test_tmp/drawn-first.png"
  touch -d '2001-01-01' "$drawn"
  switcher
  [[ $(stat -c '%Y' "$drawn") == "$(date -d '2001-01-01' +%s)" ]] || fail "a drawn preview is kept while its set and theme are as they were"
  # Writing over an icon leaves its directory's time as it was.
  set_time=$(stat -c '%Y' "$sets/drawn")
  printf '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 8 8"><circle cx="4" cy="4" r="4" fill="{{ icon_main }}"/></svg>\n' >"$sets/drawn/mpv.svg.tpl"
  [[ $(stat -c '%Y' "$sets/drawn") == "$set_time" ]] || fail "the test edits an icon in place"
  switcher
  ! cmp -s "$drawn" "$test_tmp/drawn-first.png" || fail "a drawn preview is drawn again when an icon is edited in place"
  cp "$drawn" "$test_tmp/drawn-second.png"
  sed -i 's/^accent = .*/accent = "#00ff00"/' "$state/theme/colors.toml"
  switcher
  ! cmp -s "$drawn" "$test_tmp/drawn-second.png" || fail "a drawn preview is drawn again when the theme's colors change"
  sed -i 's/^accent = .*/accent = "#ff0000"/' "$state/theme/colors.toml"

  # A set the user wrote may link to its icons, as it may when it is drawn.
  mkdir -p "$sets/linked-icons"
  printf '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 8 8"><rect width="8" height="8" fill="#123456"/></svg>\n' >"$test_tmp/linked-target.svg"
  ln -s "$test_tmp/linked-target.svg" "$sets/linked-icons/mpv.svg"
  switcher
  [[ $(file -b --mime-type "$(readlink -f "$previews/linked-icons.png")") == "image/png" ]] || fail "a set of linked icons still gets a preview and shows in the picker"
  rm -r "$sets/linked-icons"
  pass "the icon switcher draws a preview for a set that came without one"
else
  skip "no rsvg-convert or magick; skipping the drawn icon set preview"
fi
rm -r "$sets/drawn" "$sets/papercraft/preview.png"
pass "the icon switcher shows one preview per set and opens on the set in use"

# A set picked while another is being removed is kept. The stand-in for
# omarchy-icons-current answers with the set being removed and, as a second
# command would at that moment, picks Arcade under the lock: at once if the lock
# is free, or as soon as it is. A removal that holds the lock from its check to
# its clear makes that pick wait, so it lands after the clear and stands.
mkdir -p "$sets/going" "$test_tmp/racing"
printf 'going\n' >"$state/icons.name"
cat >"$test_tmp/racing/omarchy-icons-current" <<SH
#!/bin/bash
# Only the removal's own question is answered this way; the draw after it asks
# the real command.
[[ ! -e $test_tmp/racing/asked ]] || exec "$ROOT/bin/omarchy-icons-current" "\$@"
touch "$test_tmp/racing/asked"
if flock -n 9; then
  printf 'arcade\\n' >"$state/icons.name"
else
  ( exec 7>&-; flock 9; printf 'arcade\\n' >"$state/icons.name" ) >/dev/null 2>&1 &
fi 9>"$state/.icons.lock"
echo going
SH
chmod +x "$test_tmp/racing/omarchy-icons-current"
HOME="$home" XDG_DATA_HOME="$home/.local/share" OMARCHY_PATH="$ROOT" PATH="$test_tmp/racing:$test_tmp/stubs:$ROOT/bin:$PATH" "$ROOT/bin/omarchy-icons-remove" Going >/dev/null
for _ in {1..40}; do
  [[ $(cat "$state/icons.name" 2>/dev/null) == "arcade" ]] && break
  sleep 0.05
done
[[ $(cat "$state/icons.name" 2>/dev/null) == "arcade" ]] || fail "a set picked while another is removed is kept"
[[ ! -d $sets/going ]] || fail "the icon set is still removed when another is picked meanwhile"
icons icons-set Papercraft
pass "removing an icon set never wipes one picked at the same moment"

printf 'accent = "nope"\nbackground = "#1a1b26"\nforeground = "#a9b1d6"\n' >"$state/theme/colors.toml"
set_icons
[[ ! -e $state/icons/omawrite.svg && ! -L $apps/omawrite.svg ]] || fail "a theme that can't draw app icons brings the packaged ones back"
[[ $(<"$state/icons/gliff.svg") == "drawn" ]] || fail "an icon that needs no colors stays under a theme that can't draw the rest"
pass "a theme that can't draw app icons brings the packaged ones back"

# Explicitly empty palette keys fall back instead of resolving to empty strings.
empty_home="$test_tmp/empty-home"
empty_next="$empty_home/.local/state/omarchy/current/next-theme"
empty_themed="$empty_home/.config/omarchy/themed"
mkdir -p "$empty_next" "$empty_themed"
cat >"$empty_next/colors.toml" <<'EOF'
background = "#111111"
foreground = "#eeeeee"
accent = ""
blue = "#336699"
hyprland_active_border = ""
EOF
cat >"$empty_themed/empty-fallback.txt.tpl" <<'EOF'
hypr={{ hypr_gradient hyprland_active_border blue }}
shell={{ shell_gradient hyprland_active_border blue }}
start={{ gradient_start hyprland_active_border blue }}
literal={{ gradient_start hyprland_active_border 0xff112233 }}
EOF
HOME="$empty_home" XDG_STATE_HOME="$empty_home/.local/state" OMARCHY_PATH="$ROOT" PATH="$ROOT/bin:$PATH" \
  "$ROOT/bin/omarchy-theme-set-templates" 2>"$test_tmp/empty.err"
[[ ! -s $test_tmp/empty.err ]] ||
  fail "empty theme colors render without errors" "$(cat "$test_tmp/empty.err")"
expected_empty=$(cat <<'EOF'
hypr="#336699"
shell=#336699
start=#336699
literal=#112233
EOF
)
[[ $(<"$empty_next/empty-fallback.txt") == "$expected_empty" ]] ||
  fail "empty theme colors use their gradient fallbacks: $(diff <(printf '%s\n' "$expected_empty") "$empty_next/empty-fallback.txt")"
pass "empty theme colors fall back cleanly in gradient helpers"

# An empty fallback alias keeps the literal name, as a missing fallback does.
printf 'background = "#111111"\nforeground = "#eeeeee"\n' >"$empty_next/colors.toml"
printf '{{ gradient_start missing_border accent }}\n' >"$empty_themed/empty-alias.txt.tpl"
HOME="$empty_home" XDG_STATE_HOME="$empty_home/.local/state" OMARCHY_PATH="$ROOT" PATH="$ROOT/bin:$PATH" \
  "$ROOT/bin/omarchy-theme-set-templates" 2>"$test_tmp/empty-alias.err"
[[ ! -s $test_tmp/empty-alias.err ]] || fail "an empty fallback alias renders without errors" "$(cat "$test_tmp/empty-alias.err")"
[[ $(<"$empty_next/empty-alias.txt") == "accent" ]] || fail "an empty fallback alias keeps its literal name"
pass "an empty fallback alias keeps its literal name"

if timeout 2s "$ROOT/bin/omarchy-theme-color" --file >/dev/null 2>&1; then
  fail "omarchy-theme-color rejects --file without a value"
else
  status=$?
  (( status != 124 )) || fail "omarchy-theme-color hangs when --file has no value"
fi
pass "omarchy-theme-color fails cleanly when --file lacks a value"
