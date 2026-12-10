#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

tmp_dir=$(mktemp -d)
trap 'rm -rf "$tmp_dir"' EXIT

mkdir -p "$tmp_dir/stub-bin" "$tmp_dir/runtime" "$tmp_dir/home"
cat >"$tmp_dir/stub-bin/systemd-cat" <<'STUB'
#!/bin/bash
printf "%s\n" "${MESA_GLES_VERSION_OVERRIDE:--}"
STUB
chmod +x "$tmp_dir/stub-bin/systemd-cat"

# Point uwsm env and greeter at the checkout under test instead of /usr/share/omarchy.
sed "s|/usr/share/omarchy/default/bash/env-bootstrap|/dev/null|g" \
  "$ROOT/default/uwsm/env.d/10-omarchy" >"$tmp_dir/10-omarchy"
sed "s|/usr/share/omarchy|$ROOT|g" "$ROOT/default/splash/greeter" >"$tmp_dir/greeter"
chmod +x "$tmp_dir/greeter"

export OMARCHY_PCI_DEVICES_PATH="$tmp_dir/devices" OMARCHY_PATH="$ROOT"

# Exit status, expected MESA_GLES_VERSION_OVERRIDE, then vendor:device:class:boot_vga
# (empty boot_vga omits the file).
while IFS='|' read -r description expected_status expected_env devices; do
  rm -rf "$tmp_dir/devices"
  mkdir -p "$tmp_dir/devices"
  slot=0
  for spec in $devices; do
    IFS=: read -r vendor device class boot_vga <<<"$spec"
    device_dir="$tmp_dir/devices/$slot"
    mkdir -p "$device_dir"
    [[ -n $vendor ]] && printf '%s\n' "$vendor" >"$device_dir/vendor"
    [[ -n $device ]] && printf '%s\n' "$device" >"$device_dir/device"
    [[ -n $class ]] && printf '%s\n' "$class" >"$device_dir/class"
    [[ -n $boot_vga ]] && printf '%s\n' "$boot_vga" >"$device_dir/boot_vga"
    slot=$((slot + 1))
  done

  status=0
  "$ROOT/bin/omarchy-hw-intel-gles2" || status=$?
  (( status == expected_status )) ||
    fail "$description: omarchy-hw-intel-gles2" "expected $expected_status, got $status"

  uwsm_env=$(env -u MESA_GLES_VERSION_OVERRIDE \
    HOME="$tmp_dir/home" OMARCHY_PATH="$ROOT" OMARCHY_PCI_DEVICES_PATH="$tmp_dir/devices" \
    sh -c '. "$1"; printf "%s\n" "${MESA_GLES_VERSION_OVERRIDE:--}"' sh "$tmp_dir/10-omarchy")
  [[ $uwsm_env == "$expected_env" ]] ||
    fail "$description: uwsm env" "expected $expected_env, got $uwsm_env"

  # Run greeter under greetd's minimal PATH (without $ROOT/bin) to verify absolute lookup.
  greeter_env=$(env -u MESA_GLES_VERSION_OVERRIDE \
    PATH="$tmp_dir/stub-bin:/usr/bin:/bin" XDG_RUNTIME_DIR="$tmp_dir/runtime" \
    OMARCHY_PCI_DEVICES_PATH="$tmp_dir/devices" \
    "$tmp_dir/greeter" root)
  [[ $greeter_env == "$expected_env" ]] ||
    fail "$description: greeter env" "expected $expected_env, got $greeter_env"

  pass "$description"
done <<'CASES'
GM45|0|3.0|0x8086:0x2a42:0x030000:1
GM45 without boot_vga|0|3.0|0x8086:0x2a42:0x030000:
GM45 uppercase hex|0|3.0|0x8086:0x2A42:0x030000:1
GM45 with secondary display function|0|3.0|0x8086:0x2a42:0x030000:1 0x8086:0x2a43:0x038000:
GM45 primary with secondary discrete GPU|0|3.0|0x8086:0x2a42:0x030000:1 0x1002:0x95c4:0x030000:0
G45 onboard with discrete primary GPU|1|-|0x8086:0x2e22:0x030000:0 0x1002:0x67df:0x030000:1
Ironlake|0|3.0|0x8086:0x0046:0x030000:1
i965|0|3.0|0x8086:0x29a2:0x030000:1
G41|0|3.0|0x8086:0x2e32:0x030000:1
Sandy Bridge|1|-|0x8086:0x0116:0x030000:1
Modern Intel|1|-|0x8086:0x46a6:0x030000:1
Non-display Intel function reusing a listed ID|1|-|0x8086:0x2a42:0x060000:
AMD only|1|-|0x1002:0x15e7:0x030000:1
Mobility Radeon X1600 (RV530)|0|3.0|0x1002:0x71c5:0x030000:1
Radeon X1300 (RV515) with secondary function|0|3.0|0x1002:0x7187:0x030000:1 0x1002:0x71a7:0x038000:
Radeon X1950 (R580)|0|3.0|0x1002:0x7249:0x030000:1
Radeon HD 2400 (R600 family)|1|-|0x1002:0x94c3:0x030000:1
Radeon 9600 (R300 family, untested)|1|-|0x1002:0x4150:0x030000:1
Incomplete sysfs node|1|-|0x8086::0x030000:
No PCI devices|1|-|
Non-Intel vendor with a colliding ID|1|-|0x10de:0x0042:0x030000:1
CASES

# Pre-existing user overrides survive 10-omarchy on matching hardware.
rm -rf "$tmp_dir/devices"
mkdir -p "$tmp_dir/devices/0"
printf "0x8086\n" >"$tmp_dir/devices/0/vendor"
printf "0x2a42\n" >"$tmp_dir/devices/0/device"
printf "0x030000\n" >"$tmp_dir/devices/0/class"
printf "1\n" >"$tmp_dir/devices/0/boot_vga"

custom_env=$(MESA_GLES_VERSION_OVERRIDE=3.1 \
  HOME="$tmp_dir/home" OMARCHY_PATH="$ROOT" OMARCHY_PCI_DEVICES_PATH="$tmp_dir/devices" \
  sh -c '. "$1"; printf "%s\n" "${MESA_GLES_VERSION_OVERRIDE:--}"' sh "$tmp_dir/10-omarchy")
[[ $custom_env == "3.1" ]] ||
  fail "uwsm env preserves user GLES override" "expected 3.1, got $custom_env"
pass "uwsm env preserves user GLES override"
