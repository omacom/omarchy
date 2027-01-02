#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT

bin_dir="$work/bin"
mkdir -p "$bin_dir"
pkg_log="$work/pkg.log"

cat >"$bin_dir/omarchy-hw-aarch64-qualcomm" <<'SH'
#!/bin/bash
[[ ${FAKE_QUALCOMM:-1} == 1 ]]
SH
cat >"$bin_dir/omarchy-hw-match-device-tree" <<'SH'
#!/bin/bash
for arg in "$@"; do
  [[ ${FAKE_DT:-} == "$arg" ]] && exit 0
done
exit 1
SH
cat >"$bin_dir/omarchy-pkg-add" <<SH
#!/bin/bash
printf '%s %s\n' "\${OMARCHY_PKG_DEFER:-0}" "\$*" >>"$pkg_log"
SH
chmod +x "$bin_dir"/*

export PATH="$bin_dir:$PATH"
export OMARCHY_PATH="$ROOT"

# Non-matching board is a no-op
wp_dir="$work/wp-other"
FAKE_DT="microsoft,romulus13" OMARCHY_DELL_XPS13_9345_WIREPLUMBER_DIR="$wp_dir" \
  bash "$ROOT/install/hardware/dell/fix-dell-xps13-9345-camera.sh"
[[ ! -e "$wp_dir/50-dell-xps13-9345-camera.conf" ]] || fail "non-matching board wrote WirePlumber rule"
[[ ! -s "$pkg_log" ]] || fail "non-matching board installed packages"

# Matching Dell XPS 13 9345 writes WirePlumber libcamera hide rule and defers qualcomm-camera-relay
wp_dir="$work/wp-xps"
FAKE_DT="dell,xps13-9345" OMARCHY_DELL_XPS13_9345_WIREPLUMBER_DIR="$wp_dir" \
  bash "$ROOT/install/hardware/dell/fix-dell-xps13-9345-camera.sh"
grep -Fq '/base/soc@0/cci@ac16000/i2c-bus@1/camera@36' "$wp_dir/50-dell-xps13-9345-camera.conf" ||
  fail "missing OV02C10 libcamera hide path"
grep -Fqx '1 qualcomm-camera-relay' "$pkg_log" ||
  fail "expected deferred qualcomm-camera-relay install, got: $(cat "$pkg_log")"

# Audio and camera tunings match dell,xps13-9345
audio_match="$(FAKE_DT="dell,xps13-9345" "$ROOT/bin/omarchy-audio-tuning" match)"
[[ "$audio_match" == "$ROOT/default/audio/tunings/dell-xps-13-9345" ]] || fail "unexpected audio match: $audio_match"

camera_match="$(FAKE_DT="dell,xps13-9345" "$ROOT/bin/omarchy-camera-tuning" match)"
[[ "$camera_match" == "$ROOT/default/camera/tunings/dell-xps-13-9345" ]] || fail "unexpected camera match: $camera_match"

echo "PASS: dell-xps13-9345-test"
