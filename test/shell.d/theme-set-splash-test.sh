#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/theme-core.sh"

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
    PATH="$test_tmp/bin:$PATH" \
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
  PATH="$test_tmp/bin:$PATH" \
  OMARCHY_SPLASH_COLORS_PATH="$system_copy" \
  TEST_CALL_LOG="$call_log" \
  "$ROOT/bin/omarchy-theme-set-splash"
assert_args "matching system colors without shutdown.png still call omarchy-theme-set-splash-colors" "1a1b26 c0caf5 a8cd76 f7768e"

# Already-matching system copy and shutdown icon skip the privileged write.
touch "$test_tmp/shutdown.png"
: >"$call_log"
HOME="$test_tmp/home" \
  PATH="$test_tmp/bin:$PATH" \
  OMARCHY_SPLASH_COLORS_PATH="$system_copy" \
  TEST_CALL_LOG="$call_log" \
  "$ROOT/bin/omarchy-theme-set-splash"
assert_args "matching system colors and shutdown.png skip calling omarchy-theme-set-splash-colors" ""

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
  cat >"$qml_fixture/tst_splash_logo.qml" <<EOF
import QtQuick
import QtTest

Item {
  width: 810
  height: 190

  Rectangle {
    id: canvas
    anchors.fill: parent
    color: "#1a1b26"

    Logo {
      id: logo
      anchors.fill: parent
      color: "#e68e0d"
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
    fail "Logo.qml renders the same five bands as omarchy-theme-set-splash-icon" "$qml_out"
  pass "Logo.qml renders the same five bands as omarchy-theme-set-splash-icon"
else
  skip "Qt6 qmltestrunner not found; skipping Logo.qml five-band check"
fi

# Exercise the real omarchy-theme-set-splash-colors in an isolated mount
# namespace so we verify shutdown.png publishing, permissions, and atomic
# symlink replacement without touching /var/lib/omarchy/login or the ESP.
if (( EUID == 0 )) || unshare --user --map-root-user --mount true 2>/dev/null; then
  ns_dir="$test_tmp/ns-login"
  ns_boot="$test_tmp/ns-boot"
  ns_bin="$test_tmp/ns-local-bin"
  ns_untrusted="$test_tmp/ns-untrusted-bin"
  ns_decoy="$test_tmp/decoy-target"
  mkdir -p "$ns_dir" "$ns_boot" "$ns_bin" "$ns_untrusted"
  ln -s "$ROOT/cmd/omarchy-theme/build/omarchy-theme-core" "$ns_bin/omarchy-theme-core"
  ln -s "$ROOT/bin/omarchy-theme-set-splash-icon" "$ns_bin/omarchy-theme-set-splash-icon"
  printf '#!/bin/bash\nexit 99\n' >"$ns_untrusted/omarchy-theme-core"
  chmod +x "$ns_untrusted/omarchy-theme-core"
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
    PATH="$ns_untrusted:$PATH" "${unshare_cmd[@]}" bash -euo pipefail -c '
      mount --bind "$1" /var/lib/omarchy/login
      mount --bind "$2" "$3"
      mount --bind "$4" /usr/local/bin
      "$5" "$6" "$7" "$8" "$9"
    ' _ "$ns_dir" "$ns_boot" "$ns_esp" "$ns_bin" "$ROOT/bin/omarchy-theme-set-splash-colors" "$bg" "$fg" "$accent" "$err"
  }

  if [[ -d /var/lib/omarchy/login && -d $ns_esp && -d /usr/local/bin ]]; then
    # An initrd that Type 1 entries load the credentials from, still holding the
    # last theme's.
    ln -s "$ROOT/bin/omarchy-boot-splash-initrd" "$ns_bin/omarchy-boot-splash-initrd"
    mkdir -p "$ns_boot/loader/credentials"
    echo 'accent=#445566' >"$ns_boot/loader/credentials/omarchy-splash.cred"
    "$ns_bin/omarchy-boot-splash-initrd" "$ns_boot"
    run_in_ns 1a1b26 c0caf5 e68e0d f7768e

    bsdtar -xOf "$ns_boot/loader/credentials/omarchy-colors.cpio" .extra/global_credentials/omarchy-splash.cred | grep -qx 'accent=#e68e0d' ||
      fail "omarchy-theme-set-splash-colors packs the new colors into the splash initrd"
    pass "omarchy-theme-set-splash-colors packs the new colors into the splash initrd"
    [[ -f $ns_dir/shutdown.png && ! -L $ns_dir/shutdown.png ]] || fail "shutdown.png is a regular file replacing any symlink"
    [[ $(cat "$ns_decoy") == "untouched" ]] || fail "symlink target at shutdown.png is not overwritten"
    [[ $(stat -c %a "$ns_dir/shutdown.png") == "644" ]] || fail "shutdown.png is mode 0644"
    cmp -s "$icon_amber" "$ns_dir/shutdown.png" || fail "omarchy-theme-set-splash-colors writes the icon from omarchy-theme-set-splash-icon"
    pass "omarchy-theme-set-splash-colors atomically publishes mode 0644 shutdown.png without following symlinks"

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

# ESP resolution (resolveESPWith) and multi-backend credential publishing
# (writeESPCredentials) now live in cmd/omarchy-theme/apps.go and are
# unit-tested in cmd/omarchy-theme/theme_test.go.

# Type 1 entries load the boot splash's credentials from an initrd, which the
# writer has packed again after each theme change (theme_test.go).
initrd_boot=$test_tmp/boot
initrd_creds=$initrd_boot/loader/credentials
mkdir -p "$initrd_creds"
pack_initrd() { "$ROOT/bin/omarchy-boot-splash-initrd" "$initrd_boot"; }
packed_files() { bsdtar -tf "$initrd_creds/omarchy-colors.cpio" | xargs; }
packed() { bsdtar -xOf "$initrd_creds/omarchy-colors.cpio" ".extra/global_credentials/$1" | cmp -s - "$initrd_creds/$1"; }

pack_initrd || fail "the splash initrd is packed without a credential"
[[ $(packed_files) == ".extra .extra/global_credentials" ]] ||
  fail "without a credential the splash initrd holds the directory alone" "$(packed_files)"
[[ $(head -c 6 "$initrd_creds/omarchy-colors.cpio") == 070701 ]] || fail "the splash initrd is a newc archive, which the kernel unpacks"

echo 'accent=#445566' >"$initrd_creds/omarchy-splash.cred"
printf '\0\1\0\1\xff\0grid' >"$initrd_creds/omarchy-splash-picture.cred"
pack_initrd || fail "the splash initrd is packed again"
packed omarchy-splash.cred && packed omarchy-splash-picture.cred ||
  fail "the splash initrd holds the theme's colors and picture" "$(packed_files)"

rm "$initrd_creds/omarchy-splash-picture.cred"
pack_initrd || fail "the splash initrd is packed without a picture"
packed omarchy-splash.cred || fail "the splash initrd keeps the colors of a theme without a picture"
[[ $(packed_files) != *picture* ]] || fail "the last theme's picture stays in the splash initrd" "$(packed_files)"

# A theme change can land while omarchy-boot-sync packs the first archive, when
# its writer finds none to pack again: the run that was packing picks it up.
rm "$initrd_creds/omarchy-colors.cpio"
mkdir "$test_tmp/theme-change"
printf '#!/bin/bash\n[[ $1 != .omarchy-colors.cpio.* ]] || echo "accent=#778899" >omarchy-splash.cred\n' >"$test_tmp/theme-change/sync"
chmod +x "$test_tmp/theme-change/sync"
PATH="$test_tmp/theme-change:$PATH" pack_initrd || fail "the splash initrd is packed while the theme changes"
grep -qx 'accent=#778899' "$initrd_creds/omarchy-splash.cred" && packed omarchy-splash.cred ||
  fail "the splash initrd holds a theme change that landed while it was packed"
pass "omarchy-boot-splash-initrd packs the theme's colors and picture as they are now"
