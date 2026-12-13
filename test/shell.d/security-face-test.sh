#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

export PATH="$ROOT/bin:$PATH"
test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

# The gate reads names the kernel publishes, so a fixture directory stands in
# for sysfs. "virtual" (v4l2loopback) and "virtio" contain the letters of "ir"
# and must not read as an infrared camera.
gate_face() {
  local name="$1"
  mkdir -p "$test_tmp/video0"
  printf '%s\n' "$name" >"$test_tmp/video0/name"
  OMARCHY_VIDEO4LINUX_PATH="$test_tmp" omarchy-hw-face
}

for name in "Integrated IR Camera: Integrated" "HD IR Camera" "Infrared Camera"; do
  gate_face "$name" || fail "$name is an infrared camera and has to pass the gate"
done
for name in "HD Pro Webcam C920" "Integrated_Webcam_FHD: Integrat" "virtual" "virtio" "Dummy video device (0x0000)"; do
  if gate_face "$name"; then
    fail "$name is not an infrared camera and must not pass the gate"
  fi
done
pass "the face gate accepts infrared cameras and nothing else"

# The PAM file is what the lock screen runs, so its exact contents matter: a
# `required` line would demand a face on top of whatever else is in the stack,
# and a wrong module path breaks every unlock.
module="$test_tmp/pam.py"
: >"$module"
pam_file="$test_tmp/omarchy-lock-face"
export OMARCHY_FACE_PAM_MODULE="$module" OMARCHY_LOCK_FACE_PAM="$pam_file"

printed=$(omarchy security-face print-pam)
grep -Fxq 'auth       sufficient                  pam_python.so '"$module" <<<"$printed" ||
  fail "print-pam writes a sufficient pam_python line for the module it found"
grep -Fxq 'account    include                     system-local-login' <<<"$printed" ||
  fail "print-pam includes the local login account stack"
if grep -F 'required' <<<"$printed" >/dev/null; then
  fail "the face stack must not be required, or an unrecognised face fails the unlock"
fi
pass "print-pam writes a sufficient pam_python stack"

# A missing module is the one case that must not write anything: a stanza
# pointing at a file that is not there breaks the lock screen for every login.
# Reach that branch the way a machine would: an infrared camera, a face command
# installed, and only the PAM module missing.
mkdir -p "$test_tmp/camera/video0" "$test_tmp/bin"
printf 'Infrared Camera\n' >"$test_tmp/camera/video0/name"
printf '#!/bin/bash\nexit 0\n' >"$test_tmp/bin/howdy"
chmod +x "$test_tmp/bin/howdy"
export OMARCHY_VIDEO4LINUX_PATH="$test_tmp/camera"
export PATH="$test_tmp/bin:$PATH"

rm -f "$module"
if omarchy security-face print-pam >/dev/null 2>&1; then
  fail "a missing pam.py is refused rather than written into PAM"
fi
[[ ! -e $pam_file ]] || fail "a missing pam.py leaves no PAM file behind"
grep -Fq 'PAM module (pam.py) was not found' <<<"$(omarchy security-face status)" ||
  fail "status names the missing PAM module"
pass "a missing pam.py is reported and writes nothing"

# With the module back, the menu rows have to reach these commands.
: >"$module"
grep -F 'omarchy-security-face enroll' "$ROOT/default/omarchy/omarchy-menu.jsonc" >/dev/null ||
  fail "Setup > Security > Face has to run the enroll command"
grep -F 'omarchy-security-face disable' "$ROOT/default/omarchy/omarchy-menu.jsonc" >/dev/null ||
  fail "Remove > Security > Face has to run the disable command"
grep -F '"when":"omarchy-hw-face"' "$ROOT/default/omarchy/omarchy-menu.jsonc" >/dev/null ||
  fail "the face row has to be gated on the hardware helper"
pass "the menu rows reach the face commands and are gated on the hardware"
