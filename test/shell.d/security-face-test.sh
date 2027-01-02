#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

export PATH="$ROOT/bin:$PATH"
test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

# The gate reads names the kernel publishes, so a fixture directory stands in
# for sysfs. "virtual" (v4l2loopback) and "virtio" contain the letters of "ir"
# and must not read as an infrared camera. Pointing the module override at
# nothing keeps the answer to the camera alone on a machine that has a face
# stack installed.
export OMARCHY_FACE_PAM_MODULE="$test_tmp/no-such-module"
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

# A machine where the face stack is installed and its module is present is a
# machine that can authenticate, whatever its camera is called: the row has to
# reach someone who already set this up by hand.
printf '#!/bin/bash\nexit 0\n' >"$test_tmp/howdy"
chmod +x "$test_tmp/howdy"
: >"$test_tmp/pam_howdy.so"
export OMARCHY_FACE_PAM_MODULE="$test_tmp/pam_howdy.so"
printf 'Integrated_Webcam_FHD: Integrat\n' >"$test_tmp/video0/name"
PATH="$test_tmp:$PATH" OMARCHY_VIDEO4LINUX_PATH="$test_tmp" omarchy-hw-face ||
  fail "an installed face stack with its PAM module passes the gate on a visible-light camera"
rm -f "$test_tmp/howdy"
pass "an installed face stack passes the gate without an infrared camera"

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

# Current howdy builds ship a native module instead, and it takes no argument:
# sending it through pam_python would need a shim that is not there.
native="$test_tmp/pam_howdy.so"
native_printed=$(OMARCHY_FACE_PAM_MODULE="$native" omarchy security-face print-pam)
grep -Fxq "auth       sufficient                  $native" <<<"$native_printed" ||
  fail "print-pam wires a native pam_howdy.so directly"
if grep -F 'pam_python' <<<"$native_printed" >/dev/null; then
  fail "a native module must not be passed through pam_python.so"
fi
pass "print-pam writes a native module directly"

# A missing module is the one case that must not write anything: a stanza
# pointing at a file that is not there breaks the lock screen for every login.
# Run enroll itself rather than print-pam: print-pam never touches the PAM file,
# so it cannot catch a broken guard inside enroll.
mkdir -p "$test_tmp/camera/video0" "$test_tmp/bin"
printf 'Infrared Camera\n' >"$test_tmp/camera/video0/name"
printf '#!/bin/bash\nprintf "%%s\\n" "$*" >>"%s"\n' "$test_tmp/howdy.log" >"$test_tmp/bin/howdy"
chmod +x "$test_tmp/bin/howdy"
export OMARCHY_VIDEO4LINUX_PATH="$test_tmp/camera"
export PATH="$test_tmp/bin:$PATH"

rm -f "$module" "$pam_file" "$test_tmp/howdy.log"
if omarchy security-face enroll >/dev/null 2>&1; then
  fail "enroll with a missing PAM module is refused rather than written into PAM"
fi
[[ ! -e $pam_file ]] || fail "a missing PAM module leaves no PAM file behind"
[[ ! -e $test_tmp/howdy.log ]] || fail "enroll does not run the face stack when its PAM module is missing"
grep -Fq 'PAM module was not found' <<<"$(omarchy security-face status)" ||
  fail "status names the missing PAM module"
pass "enroll with a missing PAM module is refused and writes nothing"

# The PAM file is shared but the face belongs to the account that runs the
# command. Run through sudo, id -un is root, and enrolling root's face would
# leave the lock screen asking for a face it never recorded. A stub sudo runs
# the command as the test user and a stub id answers as root, which is what
# sudo makes the helper see.
: >"$module"
printf '#!/bin/bash\nexec "$@"\n' >"$test_tmp/bin/sudo"
chmod +x "$test_tmp/bin/sudo"
printf '#!/bin/bash\nif [[ "${1:-}" == "-un" ]]; then echo root; else exec /usr/bin/id "$@"; fi\n' >"$test_tmp/bin/id"
chmod +x "$test_tmp/bin/id"
rm -f "$pam_file" "$test_tmp/howdy.log"
if ! SUDO_USER=desktopper omarchy security-face enroll >/dev/null 2>&1; then
  fail "enroll under sudo completes"
fi
grep -Fq -- "-U desktopper add" "$test_tmp/howdy.log" 2>/dev/null ||
  fail "enroll under sudo enrols the invoking account, not root: $(cat "$test_tmp/howdy.log" 2>/dev/null)"
grep -Fq "auth       sufficient                  pam_python.so $module" "$pam_file" 2>/dev/null ||
  fail "enroll writes the sufficient face stack to the PAM file"
rm -f "$test_tmp/bin/id"
pass "enroll under sudo enrols the invoking account and writes the stack"
