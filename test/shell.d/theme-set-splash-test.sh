#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

# omarchy-theme-set-splash hands the theme's boot splash, login screen, and
# shutdown icon colors to omarchy-theme-set-splash-colors, letting splash_* keys
# take precedence over the desktop palette and falling through to Tokyo Night's
# splash defaults.

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

mkdir -p "$test_tmp/bin" "$test_tmp/home/.local/state/omarchy/current/theme"
colors_file="$test_tmp/home/.local/state/omarchy/current/theme/colors.toml"
system_copy="$test_tmp/system-colors"
call_log="$test_tmp/splash-colors.log"

cat >"$test_tmp/bin/omarchy-theme-set-splash-colors" <<'SH'
#!/bin/bash
printf '%s\n' "$*" >>"$TEST_CALL_LOG"
SH
chmod +x "$test_tmp/bin/omarchy-theme-set-splash-colors"

cat >"$test_tmp/bin/id" <<'SH'
#!/bin/bash
if [[ ${1:-} == "-Gn" ]]; then
  echo "wheel"
else
  exec /usr/bin/id "$@"
fi
SH
chmod +x "$test_tmp/bin/id"

run_set_splash() {
  : >"$call_log"
  rm -f "$system_copy"
  HOME="$test_tmp/home" \
    PATH="$test_tmp/bin:$ROOT/bin:$PATH" \
    OMARCHY_SPLASH_COLORS_PATH="$system_copy" \
    TEST_CALL_LOG="$call_log" \
    "$ROOT/bin/omarchy-theme-set-splash"
}

assert_args() {
  local description=$1 expected=$2 actual
  actual=$(cat "$call_log")
  [[ $actual == "$expected" ]] || fail "$description" "expected: '$expected', got: '$actual'"
  pass "$description"
}

# Tokyo Night's stock colors.toml matches the old Plymouth palette.
cp "$ROOT/themes/tokyo-night/colors.toml" "$colors_file"
run_set_splash
assert_args "Tokyo Night resolves to its Plymouth splash colors" "1a1b26 c0caf5 a8cd76 f7768e"

# A theme with no splash_* keys falls through to its standard palette.
cp "$ROOT/themes/catppuccin/colors.toml" "$colors_file"
run_set_splash
assert_args "themes without splash_* fall through to their standard palette" "1e1e2e cdd6f4 89b4fa f38ba8"

# Partial splash_* overrides only replace the keys they set.
cat >"$colors_file" <<'EOF'
background = "#101112"
foreground = "#d0d1d2"
accent = "#304050"
red = "#aa1122"
splash_background = "#010203"
splash_error = "#ff0055"
EOF
run_set_splash
assert_args "partial splash_* overrides leave other roles falling through" "010203 d0d1d2 304050 ff0055"

# An invalid or overlong splash_* value falls through to the regular key.
cat >"$colors_file" <<'EOF'
background = "#101112"
foreground = "#d0d1d2"
accent = "#304050"
red = "#aa1122"
splash_accent = "not-a-color"
splash_foreground = "#11223344"
EOF
run_set_splash
assert_args "invalid and overlong splash_* values fall through to the standard key" "101112 d0d1d2 304050 aa1122"

# Missing keys fall back to the same defaults the real SplashColors.qml loads.
printf 'mode = "dark"\n' >"$colors_file"
run_set_splash
helper_defaults=$(cat "$call_log")
assert_args "omitted colors fall back to Tokyo Night splash defaults" "1a1b26 c0caf5 a8cd76 f7768e"

qml_test_runner=""
for candidate in /usr/lib/qt6/bin/qmltestrunner /usr/lib/qt6/qmltestrunner; do
  if [[ -x $candidate ]]; then
    qml_test_runner=$candidate
    break
  fi
done

if [[ -n $qml_test_runner ]]; then
  qml_fixture="$test_tmp/qml"
  mkdir -p "$qml_fixture/Quickshell/Io"
  cat >"$qml_fixture/Quickshell/qmldir" <<'EOF'
module Quickshell
Scope 1.0 Scope.qml
EOF
  cat >"$qml_fixture/Quickshell/Scope.qml" <<'EOF'
import QtQuick
QtObject {
  default property list<QtObject> data
}
EOF
  cat >"$qml_fixture/Quickshell/Io/qmldir" <<'EOF'
module Quickshell.Io
FileView 1.0 FileView.qml
EOF
  cat >"$qml_fixture/Quickshell/Io/FileView.qml" <<'EOF'
import QtQuick
QtObject {
  property string path: ""
  property bool blockLoading: false
  property bool printErrors: false
  function text() { return "" }
}
EOF
  cp "$ROOT/default/splash/ui/SplashColors.qml" "$qml_fixture/"
  cat >"$qml_fixture/tst_splash_defaults.qml" <<EOF
import QtQuick
import QtTest

TestCase {
  name: "SplashColorsDefaults"

  SplashColors {
    id: splash
    path: "/nonexistent/colors"
  }

  function test_defaults_match_splash_helper() {
    const actual = [
      splash.colors.background,
      splash.colors.foreground,
      splash.colors.accent,
      splash.colors.error
    ].map(c => c.replace(/^#/, "").toLowerCase()).join(" ")
    compare(actual, "${helper_defaults}")
  }
}
EOF
  qml_out=$(QT_QPA_PLATFORM=offscreen QT_QPA_PLATFORMTHEME= QT_QUICK_BACKEND=software \
    "$qml_test_runner" -import "$qml_fixture" -input "$qml_fixture/tst_splash_defaults.qml" -o -,txt 2>&1) ||
    fail "SplashColors.qml defaults match omarchy-theme-set-splash" "$qml_out"
  pass "SplashColors.qml defaults match omarchy-theme-set-splash"
else
  skip "Qt6 qmltestrunner not found; skipping SplashColors.qml default check"
fi

# Matching system colors still invoke the writer when shutdown.png is missing.
cp "$ROOT/themes/tokyo-night/colors.toml" "$colors_file"
printf 'background=#1a1b26\nforeground=#c0caf5\naccent=#a8cd76\nerror=#f7768e\n' >"$system_copy"
rm -f "$test_tmp/shutdown.png"
: >"$call_log"
HOME="$test_tmp/home" \
  PATH="$test_tmp/bin:$ROOT/bin:$PATH" \
  OMARCHY_SPLASH_COLORS_PATH="$system_copy" \
  TEST_CALL_LOG="$call_log" \
  "$ROOT/bin/omarchy-theme-set-splash"
assert_args "matching system colors without shutdown.png still call omarchy-theme-set-splash-colors" "1a1b26 c0caf5 a8cd76 f7768e"

# So do they without the Plymouth images.
touch "$test_tmp/shutdown.png"
: >"$call_log"
HOME="$test_tmp/home" \
  PATH="$test_tmp/bin:$ROOT/bin:$PATH" \
  OMARCHY_SPLASH_COLORS_PATH="$system_copy" \
  TEST_CALL_LOG="$call_log" \
  "$ROOT/bin/omarchy-theme-set-splash"
assert_args "matching system colors without the Plymouth images still call omarchy-theme-set-splash-colors" "1a1b26 c0caf5 a8cd76 f7768e"

# Already-matching system copy, shutdown icon and Plymouth images skip the
# privileged write.
mkdir -p "$test_tmp/plymouth"
touch "$test_tmp/plymouth/logo.png"
: >"$call_log"
HOME="$test_tmp/home" \
  PATH="$test_tmp/bin:$ROOT/bin:$PATH" \
  OMARCHY_SPLASH_COLORS_PATH="$system_copy" \
  TEST_CALL_LOG="$call_log" \
  "$ROOT/bin/omarchy-theme-set-splash"
assert_args "matching system colors, shutdown.png and Plymouth images skip calling omarchy-theme-set-splash-colors" ""

# Direct tests of omarchy-theme-set-splash-icon.
icon_amber="$test_tmp/amber.png"
icon_blue="$test_tmp/blue.png"
"$ROOT/bin/omarchy-theme-set-splash-icon" e68e0d "$icon_amber"
"$ROOT/bin/omarchy-theme-set-splash-icon" "#205EA6" "$icon_blue"
if "$ROOT/bin/omarchy-theme-set-splash-icon" not-hex "$test_tmp/bad.png" 2>/dev/null; then
  fail "omarchy-theme-set-splash-icon rejects invalid hex input"
fi
pass "omarchy-theme-set-splash-icon rejects invalid hex input"

amber_bands=$(python3 - "$icon_amber" "$icon_blue" <<'PY'
import struct, sys, zlib

def decode_rgb(path):
    with open(path, "rb") as fh:
        assert fh.read(8) == b"\x89PNG\r\n\x1a\n"
        idat = bytearray()
        ihdr = None
        while hdr := fh.read(8):
            ln, tag = struct.unpack(">I4s", hdr)
            data = fh.read(ln)
            fh.read(4)
            if tag == b"IHDR":
                ihdr = struct.unpack(">IIBB", data[:10])
            elif tag == b"IDAT":
                idat.extend(data)
    assert ihdr == (180, 180, 8, 2), f"unexpected IHDR: {ihdr}"
    return zlib.decompress(bytes(idat))

def pixel(raw, x, y):
    off = y * (1 + 180 * 3) + 1 + x * 3
    return tuple(raw[off:off + 3])

amber = decode_rgb(sys.argv[1])
bands = [pixel(amber, 6, y) for y in (6, 54, 78, 114, 138)]
lumas = [0.299 * r + 0.587 * g + 0.114 * b for r, g, b in bands]
assert all(lumas[i] > lumas[i + 1] for i in range(4)), f"bands not monotonic: {bands}"
assert lumas[-1] > 30 and all(r > g > b for r, g, b in bands), bands
assert pixel(amber, 90, 90) == (0, 0, 0)

blue = decode_rgb(sys.argv[2])
assert amber != blue
r, g, b = pixel(blue, 6, 138)
assert b > r and b >= 50, f"dark accent bottom band too dim: {(r, g, b)}"

print(" ".join(f"#{r:02x}{g:02x}{b:02x}" for r, g, b in bands))
PY
) || fail "omarchy-theme-set-splash-icon output check failed"
pass "omarchy-theme-set-splash-icon renders a crisp 180x180 five-band PNG and keeps dark accents legible"

# Logo.qml shades the login/boot wordmark into the same five bands as the
# shutdown icon, and handles achromatic accents (where hslHue is -1).
if [[ -n $qml_test_runner ]]; then
  cp "$ROOT/default/splash/ui/Logo.qml" "$qml_fixture/"
  plymouth_render="$test_tmp/plymouth-render"
  mkdir -p "$plymouth_render"
  "$ROOT/bin/omarchy-theme-set-splash-plymouth" 1a1b26 c0caf5 e68e0d "$plymouth_render"
  cat >"$qml_fixture/tst_splash_logo.qml" <<EOF
import QtQuick
import QtTest

Item {
  width: 810
  height: 380

  Rectangle {
    id: canvas
    width: 810
    height: 190
    color: "#1a1b26"

    Logo {
      id: logo
      anchors.fill: parent
      color: "#e68e0d"
    }
  }

  // The logo Plymouth draws where it still asks for the drive's password.
  Rectangle {
    id: plymouthCanvas
    y: 190
    width: 810
    height: 190
    color: "#1a1b26"

    Image {
      source: "file://${plymouth_render}/logo.png"
      smooth: false
    }
  }

  TestCase {
    name: "SplashLogoBands"
    when: windowShown

    function sampleBands() {
      waitForRendering(canvas)
      const img = grabImage(canvas)
      // Left vertical stem of 'O' (x=15) across the five band rows.
      return [25, 55, 85, 125, 155].map(y => String(img.pixel(15, y)).toLowerCase())
    }

    function test_matches_shutdown_icon_bands() {
      logo.color = "#e68e0d"
      compare(sampleBands().join(" "), "${amber_bands}")
    }

    function test_plymouth_logo_matches_cell_for_cell() {
      logo.color = "#e68e0d"
      waitForRendering(canvas)
      const drawn = grabImage(canvas)
      const rendered = grabImage(plymouthCanvas)
      const differing = []
      for (let row = 0; row < 19; row++) {
        for (let column = 0; column < 81; column++) {
          const x = column * 10 + 5
          const y = row * 10 + 5
          if (String(drawn.pixel(x, y)) !== String(rendered.pixel(x, y))) differing.push(column + "," + row)
        }
      }
      compare(differing.join(" "), "")
    }

    function test_achromatic_accent_shades_monotonically() {
      logo.color = "#6e6e6e"
      const bands = sampleBands()
      for (let i = 0; i < bands.length; i++) {
        const c = Qt.color(bands[i])
        verify(Math.abs(c.r - c.g) < 0.02 && Math.abs(c.g - c.b) < 0.02, "expected neutral gray, got " + bands[i])
        if (i > 0) verify(Qt.color(bands[i - 1]).r > c.r, "expected monotonic bands: " + bands.join(" "))
      }
    }
  }
}
EOF
  qml_out=$(QT_QPA_PLATFORM=offscreen QT_QPA_PLATFORMTHEME= QT_QUICK_BACKEND=software \
    "$qml_test_runner" -import "$qml_fixture" -input "$qml_fixture/tst_splash_logo.qml" -o -,txt 2>&1) ||
    fail "Logo.qml renders the same five bands as omarchy-theme-set-splash-icon, and Plymouth's logo the same wordmark" "$qml_out"
  pass "Logo.qml renders the same five bands as omarchy-theme-set-splash-icon, and Plymouth's logo the same wordmark"
else
  skip "Qt6 qmltestrunner not found; skipping Logo.qml five-band check"
fi

# A Plymouth script reads no numbers from a file, so the renderer hands it the
# foreground for its text as two images' sizes: white, as its messages were, is
# lost on a light theme's background.
foreground_render="$test_tmp/foreground-render"
mkdir -p "$foreground_render"
"$ROOT/bin/omarchy-theme-set-splash-plymouth" ffffff 0a141e 798186 "$foreground_render"
foreground_sizes=$(python3 -I - "$foreground_render" <<'PY'
import struct
import sys

for name in ("foreground.png", "foreground_blue.png"):
  with open(f"{sys.argv[1]}/{name}", "rb") as fh:
    print(*struct.unpack(">II", fh.read(24)[16:24]))
PY
)
[[ $foreground_sizes == $'11 21\n31 1' ]] ||
  fail "omarchy-theme-set-splash-plymouth renders the foreground as (red + 1) by (green + 1) and (blue + 1) wide" "$foreground_sizes"
pass "omarchy-theme-set-splash-plymouth hands Plymouth the theme's foreground as the images' sizes"

# The renderer's Logo.qml, lock and bullet come from OMARCHY_PATH, which sudo
# and pkexec leave unset for the writer, so root reads the packaged ones.
mkdir -p "$test_tmp/no-assets" "$test_tmp/no-assets-render"
if OMARCHY_PATH="$test_tmp/no-assets" "$ROOT/bin/omarchy-theme-set-splash-plymouth" 1a1b26 c0caf5 e68e0d "$test_tmp/no-assets-render" 2>/dev/null; then
  fail "omarchy-theme-set-splash-plymouth reads its assets from OMARCHY_PATH"
fi
pass "omarchy-theme-set-splash-plymouth reads its assets from OMARCHY_PATH"

# Exercise the real omarchy-theme-set-splash-colors in an isolated mount
# namespace so we verify shutdown.png publishing, permissions, and atomic
# symlink replacement without touching /var/lib/omarchy/login or the ESP.
if (( EUID == 0 )) || unshare --user --map-root-user --mount true 2>/dev/null; then
  ns_dir="$test_tmp/ns-login"
  ns_boot="$test_tmp/ns-boot"
  ns_bin="$test_tmp/ns-local-bin"
  ns_decoy="$test_tmp/decoy-target"
  mkdir -p "$ns_dir" "$ns_boot" "$ns_bin"
  ln -s "$ROOT/bin/omarchy-theme-set-splash-icon" "$ns_bin/omarchy-theme-set-splash-icon"
  ln -s "$ROOT/bin/omarchy-theme-set-splash-plymouth" "$ns_bin/omarchy-theme-set-splash-plymouth"
  ns_rebuild_log="$test_tmp/ns-rebuild.log"
  printf '#!/bin/bash\nprintf "%%s\\n" "$*" >>"%s"\n' "$ns_rebuild_log" >"$ns_bin/systemd-run"
  chmod +x "$ns_bin/systemd-run"
  printf 'untouched' >"$ns_decoy"
  ln -s "$ns_decoy" "$ns_dir/shutdown.png"

  ns_esp=/boot
  if [[ -f /etc/default/limine ]]; then
    configured_esp=$(sed -n \
      -e 's/^ESP_PATH="\([^"]*\)".*/\1/p' \
      -e "s/^ESP_PATH='\([^']*\)'.*/\1/p" \
      -e 's/^ESP_PATH=\([^"'\''#[:space:]]*\).*/\1/p' \
      /etc/default/limine | tail -n 1)
    ns_esp=${configured_esp:-$ns_esp}
  fi

  # Keep the namespace isolated from any host systemd-boot /efi mount and let
  # the bind-mounted scratch ESP satisfy the msdos filesystem check.
  printf '#!/bin/bash\necho limine\n' >"$ns_bin/omarchy-boot-backend"
  cat >"$ns_bin/stat" <<EOF
#!/bin/bash
if [[ "\$*" == "-f -c %T $ns_esp" ]]; then
  echo msdos
  exit 0
fi
exec /usr/bin/stat "\$@"
EOF
  chmod +x "$ns_bin/omarchy-boot-backend" "$ns_bin/stat"

  run_in_ns() {
    local bg=$1 fg=$2 accent=$3 err=$4
    local -a unshare_cmd=(unshare --mount)
    if (( EUID != 0 )); then
      unshare_cmd=(unshare --user --map-root-user --mount)
    fi
    "${unshare_cmd[@]}" bash -euo pipefail -c '
      mount --bind "$1" /var/lib/omarchy/login
      mount --bind "$2" "$3"
      mount --bind "$4" /usr/local/bin
      "$5" "$6" "$7" "$8" "$9"
    ' _ "$ns_dir" "$ns_boot" "$ns_esp" "$ns_bin" "$ROOT/bin/omarchy-theme-set-splash-colors" "$bg" "$fg" "$accent" "$err"
  }

  if [[ -d /var/lib/omarchy/login && -d $ns_esp && -d /usr/local/bin ]]; then
    run_in_ns 1a1b26 c0caf5 e68e0d f7768e

    [[ -f $ns_dir/shutdown.png && ! -L $ns_dir/shutdown.png ]] || fail "shutdown.png is a regular file replacing any symlink"
    [[ $(cat "$ns_decoy") == "untouched" ]] || fail "symlink target at shutdown.png is not overwritten"
    [[ $(stat -c %a "$ns_dir/shutdown.png") == "644" ]] || fail "shutdown.png is mode 0644"
    cmp -s "$icon_amber" "$ns_dir/shutdown.png" || fail "omarchy-theme-set-splash-colors writes the icon from omarchy-theme-set-splash-icon"
    pass "omarchy-theme-set-splash-colors atomically publishes mode 0644 shutdown.png without following symlinks"

    # The Plymouth images, replaced whole on the next theme, each followed by
    # a background rebuild of the boot image where it runs Plymouth.
    run_in_ns 101315 cacccc 798186 565d60
    for image in background logo entry lock bullet foreground foreground_blue; do
      [[ -f $ns_dir/plymouth/$image.png && $(stat -c %a "$ns_dir/plymouth/$image.png") == "644" ]] ||
        fail "omarchy-theme-set-splash-colors publishes the Plymouth images" "$image.png: $(ls -l "$ns_dir/plymouth" 2>&1)"
    done
    [[ $(stat -c %a "$ns_dir/plymouth") == "755" ]] || fail "the Plymouth images' directory is mode 0755"
    [[ -z $(find "$ns_dir" -maxdepth 1 -name '.plymouth.*') ]] || fail "publishing the Plymouth images leaves no staged set behind"
    mkdir -p "$test_tmp/expected-plymouth"
    "$ROOT/bin/omarchy-theme-set-splash-plymouth" 101315 cacccc 798186 "$test_tmp/expected-plymouth"
    diff -r "$test_tmp/expected-plymouth" "$ns_dir/plymouth" >/dev/null ||
      fail "the next theme's Plymouth images replace the last's"
    [[ $(grep -c -- '--unit=omarchy-boot-splash-theme .*/usr/bin/omarchy-update-boot-splash --theme$' "$ns_rebuild_log") == 2 ]] ||
      fail "each theme asks for the boot image's rebuild" "$(cat "$ns_rebuild_log")"
    pass "omarchy-theme-set-splash-colors replaces the Plymouth images whole and asks for the boot image's rebuild"

    # A failing icon render must return non-zero, remove its temp file, and mark
    # colors for retry so the next theme switch tries again.
    rm -f "$ns_bin/omarchy-theme-set-splash-icon"
    printf '#!/bin/bash\nexit 1\n' >"$ns_bin/omarchy-theme-set-splash-icon"
    chmod +x "$ns_bin/omarchy-theme-set-splash-icon"
    if run_in_ns 1a1b26 c0caf5 e68e0d f7768e 2>/dev/null; then
      fail "omarchy-theme-set-splash-colors fails when icon rendering fails"
    fi
    [[ -z $(find "$ns_dir" -maxdepth 1 -name '.shutdown.png.*') ]] || fail "failed icon render removes its staged temp file"
    grep -q '^# ' "$ns_dir/colors" || fail "failed icon render adds a retry comment to colors"
    pass "failed icon render returns non-zero, cleans up staged temp file, and marks colors for retry"
  else
    skip "/var/lib/omarchy/login or $ns_esp missing; skipping real shutdown.png publishing test"
  fi
else
  skip "unshare mount namespace unavailable; skipping real shutdown.png publishing test"
fi

# omarchy-theme-set-splash-colors resolves the ESP on both Limine and
# systemd-boot, including free-space /efi mounts and varied ESP_PATH syntax.
awk '
  /^resolve_esp\(\) \{/ { copying = 1 }
  copying { print }
  /^}/ { copying = 0 }
' "$ROOT/bin/omarchy-theme-set-splash-colors" >"$test_tmp/resolve_esp.sh"

resolve_esp_case() {
  bash -c '
    set -euo pipefail
    source "$1"
    fstype=$2
    findmnt() { echo "$fstype"; }
    resolve_esp "$3" "$4"
  ' _ "$test_tmp/resolve_esp.sh" "$1" "$2" "$3"
}

printf 'ESP_PATH="/efi"\n' >"$test_tmp/limine-quoted.conf"
printf "ESP_PATH='/boot/efi' # comment\n" >"$test_tmp/limine-single.conf"
printf 'ESP_PATH="/boot/My #1 ESP" # trailing\n' >"$test_tmp/limine-spaces.conf"
printf 'ESP_PATH=/boot/unquoted # trailing\n' >"$test_tmp/limine-unquoted.conf"
printf 'ESP_PATH=/first\nESP_PATH=/second\n' >"$test_tmp/limine-dup.conf"

[[ $(resolve_esp_case "" limine "$test_tmp/limine-quoted.conf") == /efi ]] || fail "limine honors double-quoted ESP_PATH"
[[ $(resolve_esp_case "" limine "$test_tmp/limine-single.conf") == /boot/efi ]] || fail "limine honors single-quoted ESP_PATH with trailing comment"
[[ $(resolve_esp_case "" limine "$test_tmp/limine-spaces.conf") == "/boot/My #1 ESP" ]] || fail "limine preserves spaces and # inside quoted ESP_PATH"
[[ $(resolve_esp_case "" limine "$test_tmp/limine-unquoted.conf") == /boot/unquoted ]] || fail "limine strips trailing comments on unquoted ESP_PATH"
[[ $(resolve_esp_case "" limine "$test_tmp/limine-dup.conf") == /second ]] || fail "limine uses the last ESP_PATH entry"
[[ $(resolve_esp_case vfat limine "$test_tmp/missing") == /boot ]] || fail "limine without config defaults ESP to /boot"
[[ $(resolve_esp_case vfat none "$test_tmp/missing") == /boot ]] || fail "backend none without config defaults ESP to /boot"
# On systemd-boot, $BOOT as omarchy-boot-partitions names it, and nothing where
# it refuses: never a guess at /efi, which may be Windows' ESP.
systemd_boot_esp() {
  bash -c 'source "$1"; partitions=$2; omarchy-boot-partitions() { [[ -n $partitions ]] && printf "%s\n" "$partitions"; }; resolve_esp systemd-boot "$3"' \
    _ "$test_tmp/resolve_esp.sh" "$1" "$test_tmp/missing"
}
[[ $(systemd_boot_esp $'/boot\t/boot') == /boot ]] || fail "systemd-boot writes to its ESP at /boot"
[[ $(systemd_boot_esp $'/efi\t/efi') == /efi ]] || fail "systemd-boot writes to its ESP at /efi"
[[ $(systemd_boot_esp $'/efi\t/boot') == /boot ]] || fail "systemd-boot writes beside the images on an XBOOTLDR partition next to Windows' ESP"
[[ -z $(systemd_boot_esp "") ]] || fail "systemd-boot writes nowhere when the partitions can't be told"
pass "omarchy-theme-set-splash-colors resolves the ESP on both Limine and systemd-boot"

# Exercise the actual ESP writer loop: two managed backends pointing at distinct
# ESPs both receive the credential, duplicate ESPs write once, and non-FAT
# targets are rejected without writing.
awk '
  /^(publish|resolve_esp|write_esp_credentials)\(\) \{/ { copying = 1 }
  copying { print }
  /^}/ { copying = 0 }
' "$ROOT/bin/omarchy-theme-set-splash-colors" >"$test_tmp/esp_writer.sh"

run_writer() {
  bash -c '
    set -euo pipefail
    source "$1"
    SYSTEM_DIR=$2/system CREDENTIAL=loader/credentials/omarchy-splash.cred
    colors=$(printf "background=#112233\nforeground=#aabbcc\naccent=#445566\nerror=#ff0011")
    staged=""
    eval "$3"
  ' _ "$test_tmp/esp_writer.sh" "$test_tmp" "$1"
}

mkdir -p "$test_tmp/esp-limine" "$test_tmp/esp-sboot" "$test_tmp/esp-nonfat"
printf 'ESP_PATH="%s/esp-limine"\n' "$test_tmp" >"$test_tmp/limine-multi.conf"
run_writer '
  eval "$(declare -f resolve_esp | sed "1s/resolve_esp/real_resolve_esp/")"
  resolve_esp() { [[ $1 == systemd-boot ]] && echo "'"$test_tmp"'/esp-sboot" || real_resolve_esp "$@"; }
  stat() { echo msdos; }
  write_esp_credentials "'"$test_tmp"'/limine-multi.conf" limine systemd-boot
' || fail "two managed backends with distinct ESPs write both"
grep -qx 'background=#112233' "$test_tmp/esp-limine/loader/credentials/omarchy-splash.cred" ||
  fail "limine ESP received splash credential"
grep -qx 'background=#112233' "$test_tmp/esp-sboot/loader/credentials/omarchy-splash.cred" ||
  fail "systemd-boot ESP received splash credential"

: >"$test_tmp/write-count.log"
run_writer '
  resolve_esp() { echo "'"$test_tmp"'/esp-sboot"; }
  stat() { echo msdos; }
  publish() { echo "$1" >>"'"$test_tmp"'/write-count.log"; }
  write_esp_credentials "'"$test_tmp"'/missing" limine systemd-boot
' || fail "duplicate ESP paths succeed"
[[ $(wc -l <"$test_tmp/write-count.log") -eq 1 ]] ||
  fail "duplicate ESP paths are written only once" "$(cat "$test_tmp/write-count.log")"

if writer_err=$(run_writer '
  resolve_esp() { echo "'"$test_tmp"'/esp-nonfat"; }
  write_esp_credentials "'"$test_tmp"'/missing" systemd-boot
' 2>&1); then
  fail "non-FAT ESP must be rejected"
fi
[[ $writer_err == *"is not mounted"* && ! -e $test_tmp/esp-nonfat/loader/credentials/omarchy-splash.cred ]] ||
  fail "non-FAT ESP fails with not-mounted error and writes nothing" "$writer_err"
pass "omarchy-theme-set-splash-colors writes every distinct vfat ESP and rejects non-FAT targets"
