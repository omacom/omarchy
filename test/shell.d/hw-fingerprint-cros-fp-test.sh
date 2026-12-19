#!/bin/bash
#
# omarchy-hw-fingerprint detects the ChromeOS FPMCU (/dev/cros_fp) strictly on
# exact DT compatible "google,mica" without nagging unsupported x86 Chromebooks
# or other Googlebooks, and without altering platform-readers or USB precedence.

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

scratch=$(mktemp -d)
trap 'rm -rf "$scratch"' EXIT

mkdir -p "$scratch/usb"
script="$scratch/omarchy-hw-fingerprint"
modalias="$scratch/cros-fp-modalias"
dt_compat="$scratch/dt-compatible"
dt_fallback="$scratch/dt-compatible-fallback"
platform_file="$scratch/platform-readers"

sed \
  -e "s|^platform_readers=.*|platform_readers=$platform_file|" \
  -e "s|^cros_fp_modalias=.*|cros_fp_modalias=$modalias|" \
  -e "s|^dt_compatible_path=.*|dt_compatible_path=$dt_compat|" \
  -e "s|^dt_compatible_fallback=.*|dt_compatible_fallback=$dt_fallback|" \
  "$ROOT/bin/omarchy-hw-fingerprint" > "$script"
chmod +x "$script"

# 1. Missing modalias even on google,mica -> not detected.
printf 'google,mica\0qcom,x1e80100\0' > "$dt_compat"
if OMARCHY_USB_DEVICES_PATH="$scratch/usb" "$script"; then
  fail "expected exit 1 when cros_fp modalias is absent"
fi

# 2. Unrelated modalias on google,mica -> not detected.
printf 'platform:some-other-device\n' > "$modalias"
if OMARCHY_USB_DEVICES_PATH="$scratch/usb" "$script"; then
  fail "expected exit 1 for unrelated modalias"
fi

# 3. Valid cros-ec-dev modalias with NO device tree (e.g. x86 Chromebook) -> not detected.
rm -f "$dt_compat" "$dt_fallback"
printf 'platform:cros-ec-dev\n' > "$modalias"
if OMARCHY_USB_DEVICES_PATH="$scratch/usb" "$script"; then
  fail "expected exit 1 on non-DT host (x86 Chromebook must not be nagged)"
fi

# 4. Valid cros-ec-dev modalias on another Googlebook (google,quartz) -> not detected.
printf 'google,quartz\0qcom,x1e80100\0' > "$dt_compat"
if OMARCHY_USB_DEVICES_PATH="$scratch/usb" "$script"; then
  fail "expected exit 1 on non-Mica Googlebook (no broad Googlebook enablement)"
fi

# 5. Prefix-only DT compatible (google,mica-rev2) -> not detected (exact NUL record required).
printf 'google,mica-rev2\0qcom,x1e80100\0' > "$dt_compat"
if OMARCHY_USB_DEVICES_PATH="$scratch/usb" "$script"; then
  fail "expected exit 1 for prefix-only DT compatible"
fi

# 6. Exact google,mica NUL record + platform:cros-ec-dev -> detected.
printf 'google,mica\0qcom,x1e80100\0' > "$dt_compat"
if ! OMARCHY_USB_DEVICES_PATH="$scratch/usb" "$script"; then
  fail "expected exit 0 for exact google,mica + platform:cros-ec-dev"
fi

# 7. Fallback DT compatible path (/sys/firmware/devicetree/base/compatible) also works.
rm -f "$dt_compat"
printf 'qcom,x1e80100\0google,mica\0' > "$dt_fallback"
if ! OMARCHY_USB_DEVICES_PATH="$scratch/usb" "$script"; then
  fail "expected exit 0 when google,mica is in fallback DT compatible path"
fi

# 8. Platform readers (e.g. Apple Touch ID) and USB precedence remain intact.
rm -f "$dt_compat" "$dt_fallback" "$modalias"
printf 'ready\n' > "$scratch/touchid"
printf '%s ready\n' "$scratch/touchid" > "$platform_file"
if ! OMARCHY_USB_DEVICES_PATH="$scratch/usb" "$script"; then
  fail "expected exit 0 when platform_readers matches"
fi
rm -f "$platform_file"
mkdir -p "$scratch/usb/1-1"
printf 'Goodix Fingerprint USB Device\n' > "$scratch/usb/1-1/product"
if ! OMARCHY_USB_DEVICES_PATH="$scratch/usb" "$script"; then
  fail "expected exit 0 when USB product string matches"
fi
