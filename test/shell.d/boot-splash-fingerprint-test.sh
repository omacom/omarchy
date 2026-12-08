#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

# The login screen takes a fingerprint: etc/pam.d/omarchy-login listens with
# pam_fprintd in conversations the screen asks for through
# bin/omarchy-login-fingerprint, which end there, and default/splash/ui/Reader.qml
# follows the reader from pam_fprintd's messages and fprintd's finger-present.

pam="$ROOT/etc/pam.d/omarchy-login"
auth=$(grep -E '^-?auth\s' "$pam")
expected='auth [success=ignore ignore=ignore default=3] pam_exec.so quiet quiet_log /usr/bin/omarchy-login-fingerprint
-auth [success=1 default=ignore] pam_fprintd.so max-tries=3 timeout=3
auth [cred_err=ignore default=die] pam_deny.so
auth [success=done ignore=ignore default=die] pam_exec.so quiet quiet_log /usr/bin/true
auth include greetd'
actual=$(head -n 5 <<<"$auth" | tr -s ' ')
[[ $actual == "$expected" ]] ||
  fail "the gate skips exactly the reader and its end, which come before greetd's stack" "$actual"
pass "omarchy-login listens for a fingerprint only when asked, and never reaches the password then"

gate="$ROOT/bin/omarchy-login-fingerprint"
test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT
printf '#!/bin/bash\nexit 1\n' >"$test_tmp/open"
printf '#!/bin/bash\nexit 0\n' >"$test_tmp/closed"
chmod +x "$test_tmp/open" "$test_tmp/closed"
flag="$test_tmp/omarchy-login-fingerprint"

mkdir -p "$test_tmp/fprint/swp/goodixtls52xd/0" "$test_tmp/fprint/nobody"
: >"$test_tmp/fprint/swp/goodixtls52xd/0/7"
: >"$test_tmp/pam_fprintd.so"

gate_says() {
  PAM_USER=${user:-swp} OMARCHY_LOGIN_FINGERPRINT_FLAG=$flag OMARCHY_LAPTOP_CLOSED="$test_tmp/$1" \
    OMARCHY_FPRINT_STORE="$test_tmp/fprint" OMARCHY_PAM_FPRINTD="$test_tmp/${module:-pam_fprintd.so}" "$gate"
}

rm -f "$flag"
! gate_says open || fail "without the login screen's file the password comes alone"
: >"$flag"
gate_says open || fail "with the login screen's file and the lid open the reader listens"
! gate_says closed || fail "with the lid shut the password comes at once"
! user=nobody gate_says open || fail "without a print enrolled the password comes at once"
! user=../swp gate_says open || fail "a user name is not a path"
! module=missing.so gate_says open || fail "without pam_fprintd the password comes at once"
rm -f "$flag"
ln -s /etc/hostname "$flag"
! gate_says open || fail "a link is not the login screen's file"
rm -f "$flag"
pass "omarchy-login-fingerprint lets the reader listen only when the login screen asks, with a print and the lid open"

# Every conversation through libpam itself (pam_start_confdir, no root): the
# gate as true or false, pam_permit or pam_deny for pam_fprintd's match or
# miss, and for greetd's stack. Autologin runs pam_setcred with no
# pam_authenticate, where a stack that answers PAM_IGNORE stops greetd for good.
if ! command -v python3 >/dev/null || ! python3 -c 'import ctypes; ctypes.CDLL("libpam.so.0").pam_start_confdir' 2>/dev/null; then
  skip "python3 or libpam's pam_start_confdir not found; skipping omarchy-login through libpam"
else
  cat >"$test_tmp/pamrun.py" <<'PY'
import ctypes, sys
pam = ctypes.CDLL("libpam.so.0")
libc = ctypes.CDLL(None)
libc.calloc.restype = ctypes.c_void_p
class Response(ctypes.Structure):
    _fields_ = [("resp", ctypes.c_char_p), ("retcode", ctypes.c_int)]
CONV = ctypes.CFUNCTYPE(ctypes.c_int, ctypes.c_int, ctypes.c_void_p, ctypes.POINTER(ctypes.c_void_p), ctypes.c_void_p)
class Conv(ctypes.Structure):
    _fields_ = [("conv", CONV), ("appdata", ctypes.c_void_p)]
@CONV
def conv(n, msgs, resp, _):
    resp[0] = libc.calloc(n, ctypes.sizeof(Response))
    return 0
confdir, mode = sys.argv[1:3]
h = ctypes.c_void_p()
c = Conv(conv, None)
if pam.pam_start_confdir(b"omarchy-login", b"root", ctypes.byref(c), confdir.encode(), ctypes.byref(h)):
    sys.exit("pam_start failed")
pam.pam_strerror.restype = ctypes.c_char_p
said = lambda r: pam.pam_strerror(h, r).decode()
out = []
r = 0
if mode == "login":
    r = pam.pam_authenticate(h, 0)
    out.append("auth: " + said(r))
if r == 0:
    out.append("setcred: " + said(pam.pam_setcred(h, 0x2)))
pam.pam_end(h, 0)
print(", ".join(out))
PY

  pam_says() { # gate fprintd greetd login|autologin
    local dir="$test_tmp/pam.d"
    rm -rf "$dir"
    mkdir "$dir"
    sed -e "s#/usr/bin/omarchy-login-fingerprint#/usr/bin/$1#" -e "s#pam_fprintd\.so#$2#" "$pam" >"$dir/omarchy-login"
    printf 'auth required %s\naccount required pam_permit.so\nsession required pam_permit.so\n' "$3" >"$dir/greetd"
    python3 -I "$test_tmp/pamrun.py" "$dir" "$4"
  }

  expect_pam() { # what, then pam_says's arguments
    local want=$1 why=$2 got
    shift 2
    got=$(pam_says "$@" 2>&1)
    [[ $got == "$want" ]] || fail "$why" "$got"
  }

  ok='Success'
  expect_pam "setcred: $ok" "autologin sets credentials as greetd's stack does" true pam_permit.so pam_permit.so autologin
  expect_pam "setcred: Failure setting user credentials" "autologin reaches greetd's stack" true pam_permit.so pam_deny.so autologin
  expect_pam "setcred: $ok" "autologin works without pam_fprintd" true pam_missing.so pam_permit.so autologin
  expect_pam "auth: $ok, setcred: $ok" "a matching finger signs in without greetd's stack" true pam_permit.so pam_deny.so login
  expect_pam "auth: Authentication failure" "a finger that doesn't match never reaches the password" true pam_deny.so pam_permit.so login
  expect_pam "auth: $ok, setcred: $ok" "a password conversation goes to greetd's stack" false pam_permit.so pam_permit.so login
  expect_pam "auth: Authentication failure" "a wrong password is refused" false pam_permit.so pam_deny.so login
  pass "omarchy-login through libpam: autologin, a finger and a password each end where they should"
fi

# /usr/bin/qmltestrunner is the Qt 5 binary, which exits 0 having run nothing.
qml_test_runner=/usr/lib/qt6/bin/qmltestrunner
if [[ ! -x $qml_test_runner ]]; then
  skip "qt6 qmltestrunner not found; skipping the login screen's reader"
  exit 0
fi

cat >"$test_tmp/tst_reader.qml" <<QML
import QtQuick
import QtTest
import "file://$ROOT/default/splash/ui"

TestCase {
  name: "Reader"

  Reader { id: reader }

  function init() {
    reader.status = "off"
    reader.fingerOn = false
  }

  function test_stays_off_without_pam_fprintd() {
    compare(reader.mode, "off")
    compare(reader.hint, "")
    reader.end()
    compare(reader.mode, "off", "a password prompt without a reader shows nothing")
    reader.message("Failed to match fingerprint", true)
    compare(reader.mode, "off", "an error before the reader listened is not the reader's")
  }

  function test_listens_still_until_a_finger_is_on_it() {
    reader.message("Place your right index finger on the fingerprint reader", false)
    compare(reader.mode, "ready")
    compare(reader.hint, "Touch the fingerprint sensor or type your password")
    reader.fprintd("/net/reactivated/Fprint/Device/0: org.freedesktop.DBus.Properties.PropertiesChanged ('net.reactivated.Fprint.Device', {'finger-present': <true>}, @as [])")
    compare(reader.mode, "reading")
    reader.fprintd("/net/reactivated/Fprint/Device/0: org.freedesktop.DBus.Properties.PropertiesChanged ('net.reactivated.Fprint.Device', {'finger-present': <false>}, @as [])")
    compare(reader.mode, "ready")
    reader.fprintd("/net/reactivated/Fprint/Device/0: org.freedesktop.DBus.Properties.PropertiesChanged ('net.reactivated.Fprint.Device', {'finger-needed': <true>}, @as [])")
    compare(reader.mode, "ready", "other properties change nothing")
  }

  function test_ignores_a_finger_while_not_listening() {
    reader.fprintd("{'finger-present': <true>}")
    compare(reader.mode, "off")
    verify(!reader.fingerOn)
  }

  function test_a_no_match_shows_then_listens_again() {
    reader.message("Place your finger on the reader", false)
    reader.fprintd("{'finger-present': <true>}")
    reader.message("Failed to match fingerprint", true)
    compare(reader.mode, "retry")
    compare(reader.hint, "Not recognized, try again")
    tryCompare(reader, "mode", "reading", 2000)
    reader.fprintd("{'finger-present': <false>}")
    compare(reader.mode, "ready")
  }

  function test_timeout_ends_the_window() {
    reader.message("Place your finger on the reader", false)
    reader.message("Verification timed out", false)
    compare(reader.mode, "ended", "pam_fprintd sends its timeout as info")
    compare(reader.hint, "Press Enter to scan your fingerprint again")
  }

  function test_password_prompt_ends_the_window() {
    reader.message("Place your finger on the reader", false)
    reader.fprintd("{'finger-present': <true>}")
    reader.end()
    compare(reader.mode, "ended")
    verify(!reader.fingerOn)
  }

  function test_success_outlasts_the_conversation() {
    reader.message("Place your finger on the reader", false)
    reader.status = "success"
    reader.end()
    compare(reader.mode, "success", "greetd ending the conversation keeps the check mark")
    compare(reader.hint, "")
  }
}
QML

output=$(QT_QPA_PLATFORM=offscreen "$qml_test_runner" -input "$test_tmp/tst_reader.qml" -o -,txt 2>&1) ||
  fail "the login screen follows the reader through PAM and fprintd" "$output"
pass "the login screen follows the reader through PAM and fprintd"
