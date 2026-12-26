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

plymouth_omarchy_conf="$test_tmp/plymouth-fastpath-omarchy.conf"
plymouth_custom_conf="$test_tmp/plymouth-fastpath-custom.conf"
printf '[Daemon]\nTheme=omarchy\n' >"$plymouth_omarchy_conf"
printf '[Daemon]\nTheme=cyberpunk-shutdown\n' >"$plymouth_custom_conf"

# Matching system colors still invoke the writer when shutdown.png is missing
# and Plymouth uses the omarchy theme.
cp "$ROOT/themes/tokyo-night/colors.toml" "$colors_file"
printf 'background=#1a1b26\nforeground=#c0caf5\naccent=#a8cd76\nerror=#f7768e\n' >"$system_copy"
rm -f "$test_tmp/shutdown.png"
: >"$call_log"
HOME="$test_tmp/home" \
  PATH="$test_tmp/bin:$ROOT/bin:$PATH" \
  OMARCHY_SPLASH_COLORS_PATH="$system_copy" \
  OMARCHY_PLYMOUTH_CONF="$plymouth_omarchy_conf" \
  TEST_CALL_LOG="$call_log" \
  "$ROOT/bin/omarchy-theme-set-splash"
assert_args "matching system colors without shutdown.png still call omarchy-theme-set-splash-colors" "1a1b26 c0caf5 a8cd76 f7768e"

# Already-matching system copy and shutdown icon skip the privileged write.
touch "$test_tmp/shutdown.png"
: >"$call_log"
HOME="$test_tmp/home" \
  PATH="$test_tmp/bin:$ROOT/bin:$PATH" \
  OMARCHY_SPLASH_COLORS_PATH="$system_copy" \
  OMARCHY_PLYMOUTH_CONF="$plymouth_omarchy_conf" \
  TEST_CALL_LOG="$call_log" \
  "$ROOT/bin/omarchy-theme-set-splash"
assert_args "matching system colors and shutdown.png skip calling omarchy-theme-set-splash-colors" ""

# With a custom Plymouth theme, matching system colors carrying the skipped-icon
# marker skip the privileged write even when shutdown.png is absent.
printf 'background=#1a1b26\nforeground=#c0caf5\naccent=#a8cd76\nerror=#f7768e\n# Shutdown icon skipped for custom Plymouth theme.\n' >"$system_copy"
rm -f "$test_tmp/shutdown.png"
: >"$call_log"
HOME="$test_tmp/home" \
  PATH="$test_tmp/bin:$ROOT/bin:$PATH" \
  OMARCHY_SPLASH_COLORS_PATH="$system_copy" \
  OMARCHY_PLYMOUTH_CONF="$plymouth_custom_conf" \
  TEST_CALL_LOG="$call_log" \
  "$ROOT/bin/omarchy-theme-set-splash"
assert_args "matching system colors with skipped-icon marker skip calling omarchy-theme-set-splash-colors for custom Plymouth theme" ""

# Restoring Theme=omarchy while colors carry the skipped-icon marker still
# invokes the writer even when an older shutdown.png already exists.
touch "$test_tmp/shutdown.png"
: >"$call_log"
HOME="$test_tmp/home" \
  PATH="$test_tmp/bin:$ROOT/bin:$PATH" \
  OMARCHY_SPLASH_COLORS_PATH="$system_copy" \
  OMARCHY_PLYMOUTH_CONF="$plymouth_omarchy_conf" \
  TEST_CALL_LOG="$call_log" \
  "$ROOT/bin/omarchy-theme-set-splash"
assert_args "restoring Theme=omarchy with skipped-icon marker calls omarchy-theme-set-splash-colors even if shutdown.png exists" "1a1b26 c0caf5 a8cd76 f7768e"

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
  ns_decoy="$test_tmp/decoy-target"
  mkdir -p "$ns_dir" "$ns_boot" "$ns_bin"
  ln -s "$ROOT/bin/omarchy-theme-set-splash-icon" "$ns_bin/omarchy-theme-set-splash-icon"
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
    local bg=$1 fg=$2 accent=$3 err=$4 plymouth_conf=${5:-}
    local -a unshare_cmd=(unshare --mount)
    if (( EUID != 0 )); then
      unshare_cmd=(unshare --user --map-root-user --mount)
    fi
    "${unshare_cmd[@]}" bash -euo pipefail -c '
      mount --bind "$1" /var/lib/omarchy/login
      mount --bind "$2" "$3"
      mount --bind "$4" /usr/local/bin
      if [[ -n $5 ]]; then
        mount --bind "$5" /etc/plymouth/plymouthd.conf
      fi
      "$6" "$7" "$8" "$9" "${10}"
    ' _ "$ns_dir" "$ns_boot" "$ns_esp" "$ns_bin" "$plymouth_conf" "$ROOT/bin/omarchy-theme-set-splash-colors" "$bg" "$fg" "$accent" "$err"
  }

  if [[ -d /var/lib/omarchy/login && -d $ns_esp && -d /usr/local/bin ]]; then
    ns_omarchy_plymouth=""
    if [[ -f /etc/plymouth/plymouthd.conf ]]; then
      ns_omarchy_plymouth="$test_tmp/ns-plymouth-omarchy.conf"
      printf '[Daemon]\nTheme=omarchy\n' >"$ns_omarchy_plymouth"
    fi

    run_in_ns 1a1b26 c0caf5 e68e0d f7768e "$ns_omarchy_plymouth"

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
    if run_in_ns 1a1b26 c0caf5 e68e0d f7768e "$ns_omarchy_plymouth" 2>/dev/null; then
      fail "omarchy-theme-set-splash-colors fails when icon rendering fails"
    fi
    [[ -z $(find "$ns_dir" -maxdepth 1 -name '.shutdown.png.*') ]] || fail "failed icon render removes its staged temp file"
    grep -q '^# ' "$ns_dir/colors" || fail "failed icon render adds a retry comment to colors"
    pass "failed icon render returns non-zero, cleans up staged temp file, and marks colors for retry"

    # A custom Plymouth theme skips shutdown.png without failing, records the
    # skipped-icon marker in login colors, and keeps ESP credentials clean.
    if [[ -f /etc/plymouth/plymouthd.conf ]]; then
      ns_custom_plymouth="$test_tmp/ns-plymouth-custom.conf"
      printf '[Daemon]\nTheme=cyberpunk-shutdown\n' >"$ns_custom_plymouth"
      printf 'custom-shutdown-sentinel' >"$ns_dir/shutdown.png"
      run_in_ns 112233 ddeeff 445566 ff0055 "$ns_custom_plymouth" ||
        fail "omarchy-theme-set-splash-colors succeeds when a custom Plymouth theme is configured"
      [[ $(cat "$ns_dir/shutdown.png") == "custom-shutdown-sentinel" ]] ||
        fail "custom Plymouth theme leaves shutdown.png untouched"
      expected_custom_colors=$(printf 'background=#112233\nforeground=#ddeeff\naccent=#445566\nerror=#ff0055\n# Shutdown icon skipped for custom Plymouth theme.')
      [[ $(<"$ns_dir/colors") == "$expected_custom_colors" ]] ||
        fail "custom Plymouth theme updates login colors with skipped-icon marker" "$(cat "$ns_dir/colors")"
      expected_custom_esp=$(printf 'background=#112233\nforeground=#ddeeff\naccent=#445566\nerror=#ff0055')
      [[ $(<"$ns_boot/loader/credentials/omarchy-splash.cred") == "$expected_custom_esp" ]] ||
        fail "custom Plymouth theme writes clean ESP credentials" "$(cat "$ns_boot/loader/credentials/omarchy-splash.cred")"
      pass "omarchy-theme-set-splash-colors skips shutdown.png and records the skipped-icon marker for custom Plymouth themes"

      # Restoring Theme=omarchy after changing accents under a custom Plymouth
      # theme must regenerate shutdown.png even when reapplying the same theme.
      rm -f "$ns_bin/omarchy-theme-set-splash-icon"
      ln -s "$ROOT/bin/omarchy-theme-set-splash-icon" "$ns_bin/omarchy-theme-set-splash-icon"

      ns_wrapper_bin="$test_tmp/ns-wrapper-bin"
      mkdir -p "$ns_wrapper_bin"
      cat >"$ns_wrapper_bin/omarchy-theme-set-splash-colors" <<'SH'
#!/bin/bash
set -euo pipefail
printf '%s\n' "$*" >>"$TEST_CALL_LOG"
unshare_cmd=(unshare --mount)
if (( EUID != 0 )); then
  unshare_cmd=(unshare --user --map-root-user --mount)
fi
"${unshare_cmd[@]}" bash -euo pipefail -c '
  mount --bind "$1" /var/lib/omarchy/login
  mount --bind "$2" "$3"
  mount --bind "$4" /usr/local/bin
  mount --bind "$5" /etc/plymouth/plymouthd.conf
  "$6" "$7" "$8" "$9" "${10}"
' _ "$NS_DIR" "$NS_BOOT" "$NS_ESP" "$NS_BIN" "$NS_PLYMOUTH_CONF" "$NS_WRITER" "$1" "$2" "$3" "$4"
SH
      chmod +x "$ns_wrapper_bin/omarchy-theme-set-splash-colors"

      run_set_splash_ns() {
        local plymouth_conf=$1
        : >"$call_log"
        HOME="$test_tmp/home" \
          PATH="$ns_wrapper_bin:$test_tmp/bin:$ROOT/bin:$PATH" \
          OMARCHY_SPLASH_COLORS_PATH="$ns_dir/colors" \
          OMARCHY_PLYMOUTH_CONF="$plymouth_conf" \
          TEST_CALL_LOG="$call_log" \
          NS_DIR="$ns_dir" \
          NS_BOOT="$ns_boot" \
          NS_ESP="$ns_esp" \
          NS_BIN="$ns_bin" \
          NS_PLYMOUTH_CONF="$plymouth_conf" \
          NS_WRITER="$ROOT/bin/omarchy-theme-set-splash-colors" \
          "$ROOT/bin/omarchy-theme-set-splash"
      }

      cp "$icon_amber" "$ns_dir/shutdown.png"
      printf 'background=#1a1b26\nforeground=#c0caf5\naccent=#e68e0d\nerror=#f7768e\n' >"$ns_dir/colors"
      cat >"$colors_file" <<'EOF'
background = "#101112"
foreground = "#d0d1d2"
accent = "#205ea6"
red = "#aa1122"
EOF

      run_set_splash_ns "$ns_custom_plymouth" ||
        fail "applying a new accent under a custom Plymouth theme succeeds"
      [[ $(cat "$call_log") == "101112 d0d1d2 205ea6 aa1122" ]] ||
        fail "changing accent under a custom Plymouth theme runs the writer" "$(cat "$call_log")"
      cmp -s "$icon_amber" "$ns_dir/shutdown.png" ||
        fail "changing accent under a custom Plymouth theme leaves existing shutdown.png untouched"
      expected_skipped_colors=$(printf 'background=#101112\nforeground=#d0d1d2\naccent=#205ea6\nerror=#aa1122\n# Shutdown icon skipped for custom Plymouth theme.')
      [[ $(<"$ns_dir/colors") == "$expected_skipped_colors" ]] ||
        fail "changing accent under a custom Plymouth theme writes the skipped-icon marker" "$(cat "$ns_dir/colors")"

      run_set_splash_ns "$ns_custom_plymouth" ||
        fail "repeating the same theme under a custom Plymouth theme succeeds"
      [[ -z $(cat "$call_log") ]] ||
        fail "repeating the same theme under a custom Plymouth theme skips the writer" "$(cat "$call_log")"
      cmp -s "$icon_amber" "$ns_dir/shutdown.png" ||
        fail "repeating the same theme under a custom Plymouth theme keeps shutdown.png untouched"

      run_set_splash_ns "$ns_omarchy_plymouth" ||
        fail "reapplying the same theme after restoring Theme=omarchy succeeds"
      [[ $(cat "$call_log") == "101112 d0d1d2 205ea6 aa1122" ]] ||
        fail "restoring Theme=omarchy re-runs the writer even for the same desktop theme" "$(cat "$call_log")"
      cmp -s "$icon_blue" "$ns_dir/shutdown.png" ||
        fail "restoring Theme=omarchy regenerates shutdown.png with the new accent"
      expected_restored_colors=$(printf 'background=#101112\nforeground=#d0d1d2\naccent=#205ea6\nerror=#aa1122')
      [[ $(<"$ns_dir/colors") == "$expected_restored_colors" ]] ||
        fail "restoring Theme=omarchy clears the skipped-icon marker from colors" "$(cat "$ns_dir/colors")"

      run_set_splash_ns "$ns_omarchy_plymouth" ||
        fail "repeating the same theme after restoring Theme=omarchy succeeds"
      [[ -z $(cat "$call_log") ]] ||
        fail "repeating the same theme after restoring Theme=omarchy skips the writer again" "$(cat "$call_log")"
      pass "restoring Theme=omarchy regenerates shutdown.png with the new accent and clears the skipped-icon marker"
    else
      skip "/etc/plymouth/plymouthd.conf missing; skipping custom Plymouth theme publishing test"
    fi
  else
    skip "/var/lib/omarchy/login or $ns_esp missing; skipping real shutdown.png publishing test"
  fi
else
  skip "unshare mount namespace unavailable; skipping real shutdown.png publishing test"
fi

# uses_omarchy_plymouth_theme inspects [Daemon]'s effective Theme= setting and
# defaults to omarchy when the config or key is absent or empty.
awk '
  /^uses_omarchy_plymouth_theme\(\) \{/ { copying = 1 }
  copying { print }
  /^}/ { copying = 0 }
' "$ROOT/bin/omarchy-theme-set-splash-colors" >"$test_tmp/uses_omarchy_plymouth_theme.sh"

plymouth_theme_is_omarchy() {
  bash -c '
    set -euo pipefail
    source "$1"
    uses_omarchy_plymouth_theme "$2"
  ' _ "$test_tmp/uses_omarchy_plymouth_theme.sh" "$1"
}

plymouth_theme_is_omarchy "$test_tmp/plymouth-missing.conf" ||
  fail "missing plymouthd.conf defaults to omarchy"

printf '[Daemon]\nTheme=omarchy\n' >"$test_tmp/plymouth-omarchy.conf"
plymouth_theme_is_omarchy "$test_tmp/plymouth-omarchy.conf" ||
  fail "Theme=omarchy is recognized as omarchy"

printf '[Daemon]\nTheme=cyberpunk-shutdown\n' >"$test_tmp/plymouth-custom.conf"
if plymouth_theme_is_omarchy "$test_tmp/plymouth-custom.conf"; then
  fail "Theme=cyberpunk-shutdown is recognized as a custom theme"
fi

cat >"$test_tmp/plymouth-whitespace-omarchy.conf" <<'EOF'
# Theme=cyberpunk-shutdown
[Daemon] # section comment
  # Theme=other
  Theme = omarchy   # inline comment
EOF
plymouth_theme_is_omarchy "$test_tmp/plymouth-whitespace-omarchy.conf" ||
  fail "inline comments, whitespace, and commented Theme lines are handled for omarchy"

cat >"$test_tmp/plymouth-whitespace-custom.conf" <<'EOF'
[Daemon]
  Theme =  cyberpunk-shutdown   # custom theme
EOF
if plymouth_theme_is_omarchy "$test_tmp/plymouth-whitespace-custom.conf"; then
  fail "inline comments and surrounding whitespace are trimmed for custom themes"
fi

cat >"$test_tmp/plymouth-empty-theme.conf" <<'EOF'
[Daemon]
Theme =   # cleared
EOF
plymouth_theme_is_omarchy "$test_tmp/plymouth-empty-theme.conf" ||
  fail "empty Theme= in [Daemon] defaults to omarchy"

cat >"$test_tmp/plymouth-other-section.conf" <<'EOF'
Theme=before-any-section
[Other]
Theme=cyberpunk-shutdown
[Daemon]
ShowDelay=0
[Another]
Theme=not-daemon
EOF
plymouth_theme_is_omarchy "$test_tmp/plymouth-other-section.conf" ||
  fail "Theme= keys outside [Daemon] are ignored"

cat >"$test_tmp/plymouth-daemon-then-other.conf" <<'EOF'
[Daemon]
Theme=cyberpunk-shutdown
[Other]
Theme=omarchy
EOF
if plymouth_theme_is_omarchy "$test_tmp/plymouth-daemon-then-other.conf"; then
  fail "Theme=omarchy in another section does not override [Daemon]"
fi

cat >"$test_tmp/plymouth-dup-to-custom.conf" <<'EOF'
[Daemon]
Theme=omarchy
Theme=cyberpunk-shutdown
EOF
if plymouth_theme_is_omarchy "$test_tmp/plymouth-dup-to-custom.conf"; then
  fail "duplicate Theme= entries in [Daemon] use the last value (custom)"
fi

cat >"$test_tmp/plymouth-dup-to-omarchy.conf" <<'EOF'
[Daemon]
Theme=cyberpunk-shutdown
Theme=omarchy
EOF
plymouth_theme_is_omarchy "$test_tmp/plymouth-dup-to-omarchy.conf" ||
  fail "duplicate Theme= entries in [Daemon] use the last value (omarchy)"
pass "uses_omarchy_plymouth_theme parses [Daemon] Theme= settings accurately"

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
