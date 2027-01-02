#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

tmp_dir=$(mktemp -d)
trap 'rm -rf "$tmp_dir"' EXIT
export OMARCHY_PCI_DEVICES_PATH="$tmp_dir/devices" OMARCHY_DRM_PATH="$tmp_dir/drm" OMARCHY_PATH="$ROOT" PATH="$ROOT/bin:$PATH"

# Build fake sysfs GPUs from vendor:device:driver:connector:boot_vga specs. An empty
# driver means unbound; an empty connector means the card has no connector.
set_devices() {
  rm -rf "$tmp_dir/devices" "$tmp_dir/drivers" "$tmp_dir/drm"
  mkdir -p "$tmp_dir/devices" "$tmp_dir/drm"
  local slot=0 spec vendor device driver connector boot_vga
  for spec in "$@"; do
    IFS=: read -r vendor device driver connector boot_vga <<<"$spec"
    mkdir -p "$tmp_dir/devices/$slot" "$tmp_dir/drm/card$slot"
    printf '%s\n' "$vendor" >"$tmp_dir/devices/$slot/vendor"
    printf '%s\n' "$device" >"$tmp_dir/devices/$slot/device"
    printf '%s\n' "${boot_vga:-0}" >"$tmp_dir/devices/$slot/boot_vga"
    ln -s "$tmp_dir/devices/$slot" "$tmp_dir/drm/card$slot/device"
    if [[ -n $driver ]]; then
      mkdir -p "$tmp_dir/drivers/$driver"
      ln -s "$tmp_dir/drivers/$driver" "$tmp_dir/devices/$slot/driver"
    fi
    if [[ -n $connector ]]; then
      mkdir -p "$tmp_dir/drm/card$slot-eDP-1"
      printf '%s\n' "$connector" >"$tmp_dir/drm/card$slot-eDP-1/status"
    fi
    slot=$((slot + 1))
  done
}

while IFS='|' read -r description expected devices; do
  set_devices $devices
  status=0
  omarchy-hw-radeon || status=$?
  [[ $status == "$expected" ]] || fail "hw-radeon: $description" "expected $expected, got $status"
  pass "hw-radeon: $description"
done <<'CASES'
iMac12,2: HD 6770M drives the panel, Intel HD 3000 idle|0|0x1002:0x6741:radeon:connected:1 0x8086:0x0116:i915::0
TeraScale only|0|0x1002:0x6741:radeon:connected:1
MacBookPro11,5: panel on Intel, Venus XT idle on radeon|1|0x8086:0x0d26:i915:connected:1 0x1002:0x6821:radeon::0
Venus XT (GCN 1.0) forced onto radeon, driving the panel|1|0x1002:0x6821:radeon:connected:1
Turks 0x6840 (TeraScale inside the Pitcairn span) driving the panel|0|0x1002:0x6840:radeon:connected:1
Pitcairn 0x684c on radeon driving the panel|1|0x1002:0x684c:radeon:connected:1
TeraScale dGPU on an external monitor, Intel on the panel|0|0x8086:0x0116:i915:connected:1 0x1002:0x6741:radeon:connected:0
GCN on amdgpu|1|0x1002:0x6821:amdgpu:connected:1
Intel only|1|0x8086:0x0116:i915:connected:1
Nothing connected, TeraScale is boot VGA|0|0x8086:0x0116:i915:disconnected:0 0x1002:0x6741:radeon:disconnected:1
Nothing connected, TeraScale is not boot VGA|1|0x8086:0x0116:i915:disconnected:1 0x1002:0x6741:radeon:disconnected:0
Unbound display device|1|0x1002:0x6741::connected:1
No GPUs|1|
CASES

flags="$tmp_dir/chromium-flags.conf"
printf '%s\n' '--ozone-platform=wayland' >"$flags"

set_devices 0x1002:0x6741:radeon:connected:1
omarchy-install-chromium-legacy-gpu "$flags" >/dev/null
grep -qxF -- '--disable-gpu-compositing' "$flags" || fail "legacy radeon disables Chromium GPU compositing"
pass "legacy radeon disables Chromium GPU compositing"

omarchy-install-chromium-legacy-gpu "$flags" >/dev/null
(( $(grep -cxF -- '--disable-gpu-compositing' "$flags") == 1 )) || fail "legacy GPU flag is added once"
pass "legacy GPU flag is added once"

printf '%s' '--ozone-platform=wayland' >"$flags"
omarchy-install-chromium-legacy-gpu "$flags" >/dev/null
[[ $(<"$flags") == $'--ozone-platform=wayland\n--disable-gpu-compositing' ]] ||
  fail "legacy GPU flag goes on its own line when the file lacks a final newline" "$(cat "$flags")"
pass "legacy GPU flag goes on its own line when the file lacks a final newline"

HOME="$tmp_dir/home" omarchy-install-chromium-legacy-gpu >/dev/null
[[ ! -e $tmp_dir/home/.config/chromium-flags.conf ]] || fail "legacy GPU setup does not create a missing flags file"
pass "legacy GPU setup does not create a missing flags file"

printf '%s\n' '--ozone-platform=wayland' >"$flags"
set_devices 0x1002:0x6821:amdgpu:connected:1
omarchy-install-chromium-legacy-gpu "$flags" >/dev/null
if grep -q -- '--disable-gpu-compositing' "$flags"; then
  fail "legacy GPU setup leaves other drivers on GPU compositing"
fi
pass "legacy GPU setup leaves other drivers on GPU compositing"

browser_home="$tmp_dir/browser-home"
mkdir -p "$browser_home/.config"
for browser in chromium chrome brave; do
  printf '%s\n' '--ozone-platform=wayland' >"$browser_home/.config/$browser-flags.conf"
done
managed_flags="$tmp_dir/managed-flags.conf"
printf '%s\n' '--ozone-platform=wayland' >"$managed_flags"
chmod a-w "$managed_flags"
ln -s "$managed_flags" "$browser_home/.config/microsoft-edge-stable-flags.conf"
set_devices 0x1002:0x6741:radeon:connected:1
HOME="$browser_home" omarchy-install-chromium-legacy-gpu >/dev/null
for browser in chromium chrome brave; do
  grep -qxF -- '--disable-gpu-compositing' "$browser_home/.config/$browser-flags.conf" ||
    fail "legacy GPU setup covers $browser-flags.conf"
done
[[ ! -e $browser_home/.config/brave-origin-flags.conf ]] || fail "legacy GPU setup does not create missing flags files"
[[ $(<"$managed_flags") == "--ozone-platform=wayland" ]] || fail "legacy GPU setup preserves read-only flags"
pass "legacy GPU setup updates writable flags and leaves missing or read-only files alone"

mock_bin="$tmp_dir/mock-bin"
mkdir -p "$mock_bin"
cat >"$mock_bin/cp" <<'SH'
#!/bin/bash
mkdir -p "$HOME/.config"
/usr/bin/cp "$OMARCHY_PATH/config/"{chromium,chrome}-flags.conf "$HOME/.config/"
SH
for command in omarchy-refresh-limine omarchy-install-camera omarchy-install-video-decode; do
  printf '#!/bin/bash\nexit 0\n' >"$mock_bin/$command"
done
printf '#!/bin/bash\nexit 1\n' >"$mock_bin/omarchy-cmd-present"
chmod +x "$mock_bin"/*
reset_home="$tmp_dir/reset-home"
HOME="$reset_home" PATH="$mock_bin:$PATH" omarchy-reinstall-configs >/dev/null
for browser in chromium chrome; do
  grep -qxF -- '--disable-gpu-compositing' "$reset_home/.config/$browser-flags.conf" ||
    fail "resetting configs reapplies the legacy GPU flag to $browser"
done
pass "resetting configs reapplies the legacy GPU flag to Chrome and Chromium"
