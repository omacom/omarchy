#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
mkdir -p "$work/bin" "$work/home/.config"

cat >"$work/bin/omarchy-hw-aarch64-qualcomm" <<'SH'
#!/bin/bash
[[ ${MOCK_QUALCOMM:-0} == 1 ]]
SH
chmod +x "$work/bin/omarchy-hw-aarch64-qualcomm"

chromium_conf="$work/home/.config/chromium-flags.conf"
chrome_conf="$work/home/.config/chrome-flags.conf"
printf '# comment\n--enable-features=TouchpadOverscrollHistoryNavigation\n' >"$chromium_conf"
printf -- '--use-angle=vulkan\n' >"$chrome_conf"

# Non-Qualcomm machines leave browser flags untouched.
HOME="$work/home" PATH="$work/bin:$ROOT/bin:$PATH" MOCK_QUALCOMM=0 "$ROOT/bin/omarchy-install-video-decode"
! grep -Fq 'PreferV4L2VideoAcceleration' "$chromium_conf" ||
  fail "non-Qualcomm host must not add V4L2 feature flags"
! grep -Fq -- '--use-angle=gles-egl' "$chromium_conf" ||
  fail "non-Qualcomm host must not add ANGLE flag"
pass "non-Qualcomm hosts leave browser video-decode flags untouched"

# Qualcomm machines add ANGLE GLES-EGL (unless already set) and both V4L2 features.
HOME="$work/home" PATH="$work/bin:$ROOT/bin:$PATH" MOCK_QUALCOMM=1 "$ROOT/bin/omarchy-install-video-decode"
grep -Fqx -- '--use-angle=gles-egl' "$chromium_conf" ||
  fail "Qualcomm host adds --use-angle=gles-egl when unset" "$(cat "$chromium_conf")"
grep -Fqx -- '--enable-features=TouchpadOverscrollHistoryNavigation,AcceleratedVideoDecoder,PreferV4L2VideoAcceleration' "$chromium_conf" ||
  fail "Qualcomm host appends AcceleratedVideoDecoder and PreferV4L2VideoAcceleration" "$(cat "$chromium_conf")"
grep -Fqx -- '--use-angle=vulkan' "$chrome_conf" ||
  fail "existing --use-angle choice is preserved" "$(cat "$chrome_conf")"
! grep -Fq -- '--use-angle=gles-egl' "$chrome_conf" ||
  fail "existing --use-angle choice must not get a second --use-angle flag" "$(cat "$chrome_conf")"
grep -Fqx -- '--enable-features=AcceleratedVideoDecoder,PreferV4L2VideoAcceleration' "$chrome_conf" ||
  fail "chrome-flags.conf gets both video-decode features" "$(cat "$chrome_conf")"
pass "Qualcomm hosts configure ANGLE GLES-EGL and V4L2 video-decode features"

# Re-running is idempotent and does not duplicate flags or features.
before=$(cat "$chromium_conf")
HOME="$work/home" PATH="$work/bin:$ROOT/bin:$PATH" MOCK_QUALCOMM=1 "$ROOT/bin/omarchy-install-video-decode"
[[ $(cat "$chromium_conf") == "$before" ]] ||
  fail "omarchy-install-video-decode must be idempotent" "$(cat "$chromium_conf")"
pass "omarchy-install-video-decode is idempotent"
