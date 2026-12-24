#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

# The panel draws from lines a root helper prints, so nothing reaches it that
# it doesn't know how to draw.
run_node_test <<'JS'
const model = requireFromRoot('shell/plugins/panels/fingerprint/EnrollmentModel.js')

assertEqual(JSON.stringify(model.parseEvent('stage 4')), '{"kind":"stage","value":4}', 'a touch is a count')
assertEqual(model.parseEvent('stage 4000'), null, 'a count beyond any reader is dropped')
assertEqual(model.parseEvent('stage -1'), null, 'a negative count is dropped')
assertEqual(model.parseEvent('stages 12abc'), null, 'a count with trailing text is dropped')
assertEqual(model.parseEvent('step <img src=x>'), null, 'an unknown step is dropped')
assertEqual(model.parseEvent('finger nose'), null, 'an unknown finger is dropped')
assertEqual(model.parseEvent('Using device /net/reactivated/Fprint/Device/0'), null, 'tool chatter is dropped')
assertEqual(model.parseEvent('stage 4 5'), null, 'an event with more than its one value is dropped')
assertEqual(model.parseEvent('done already'), null, 'a bare event with a value is dropped')
assertEqual(model.parseEvent('fail'), null, 'a failure with no reason is dropped')
assertEqual(model.parseEvent('fail <b>'), null, 'a failure reason that is not a code is dropped')
assertEqual(model.parseEvent('retry sideways').value, 'again', 'an unknown retry reason reads as a plain retry')
assertEqual(model.parseEvent('scan sideways').value, '', 'an unknown scan type names neither touch nor swipe')

// Only failures with a sentence of their own stay on the panel.
assertEqual(model.failureKind('no-match'), 'line', 'a failed verify is explained on the panel')
assertEqual(model.failureKind('packages'), 'log', 'a failed install opens the log')
assertEqual(model.failureKind('stopped'), 'log', 'an unexpected stop opens the log')
assertEqual(model.failureKind('something-new'), 'log', 'a failure the panel has no sentence for opens the log')
assertEqual(model.failureKind('platform'), 'terminal', 'a reader its platform keeps off goes to the terminal setup')

assertEqual(model.progress('enroll', 6, 12), 0.5, 'the print fills with the touches')
assert(model.progress('enroll', 12, 12) < 1, 'the print is only full once enrollment completes')
assert(model.progress('enroll', 3, 0) > model.progress('enroll', 2, 0) && model.progress('enroll', 50, 0) < 1,
  'a reader that gives no count still fills, without ever reading as done')
assertEqual(model.progress('verify', 0, 0), 1, 'the print is full while verifying')

assertEqual(model.suggestFinger([]), 'right-index-finger', 'the first finger is the right index')
assertEqual(model.suggestFinger(['right-index-finger']), 'left-index-finger', 'an enrolled finger is passed over')
assertEqual(model.suggestFinger(model.FINGERS), '', 'ten enrolled fingers leave none to register')
JS

pass "fingerprint panel event model"

root=()
if (( EUID != 0 )); then
  if ! unshare -Ur true >/dev/null 2>&1; then
    skip "Validity enrollment helper needs root or a user namespace"
    exit 0
  fi
  root=(unshare -Ur)
fi

scratch=$(mktemp -d)
trap 'rm -rf "$scratch"' EXIT
mkdir -p "$scratch/bin" "$scratch/usb/reader"
export ENROLL_TEST_PATH="$scratch/bin:$ROOT/bin:/usr/bin"
export ENROLL_TEST_CALLS="$scratch/calls"
export OMARCHY_USB_DEVICES_PATH="$scratch/usb"
printf '06cb\n' > "$scratch/usb/reader/idVendor"
printf '009a\n' > "$scratch/usb/reader/idProduct"

# Use the real event-producing helper with a fake package database and daemons.
sed 's|^  export PATH=.*|  export PATH="$ENROLL_TEST_PATH"|' \
  "$ROOT/bin/omarchy-setup-security-fingerprint-enroll" > "$scratch/enroll"
grep -Fxq '  export PATH="$ENROLL_TEST_PATH"' "$scratch/enroll" || fail "enrollment uses the fixture PATH"

cat > "$scratch/bin/pacman" <<'STUB'
#!/bin/bash
printf 'pacman %s\n' "$*" >> "$ENROLL_TEST_CALLS"
case "$*" in
  '-Q -- python-validity') [[ $ENROLL_TEST_DRIVER == "installed" ]] ;;
  '-Q -- usbutils') exit 0 ;;
  *) exit 1 ;;
esac
STUB
cat > "$scratch/bin/systemctl" <<'STUB'
#!/bin/bash
case "$1" in
  show) echo 'argv[]=/usr/lib/python-validity/dbus-service --debug ;'; exit 0 ;;
  edit) cat > "$ENROLL_TEST_CALLS.override"; exit 0 ;;
esac
printf 'systemctl %s\n' "$*" >> "$ENROLL_TEST_CALLS"
if [[ $1 == "start" && $ENROLL_TEST_START == "fail" ]]; then
  echo "fixture daemon failed to start" >&2
  exit 1
fi
STUB
chmod +x "$scratch/bin/pacman" "$scratch/bin/systemctl"
ln -s /usr/bin/false "$scratch/bin/busctl"
ln -s /usr/bin/true "$scratch/bin/sleep"
ln -s /usr/bin/true "$scratch/bin/omarchy-lifecycle-dispatch"
mkfifo "$scratch/control"
exec {control}<>"$scratch/control"

run_enroll() {
  : > "$ENROLL_TEST_CALLS"
  PKEXEC_UID=0 ENROLL_TEST_DRIVER=$1 ENROLL_TEST_START=$2 \
    "${root[@]}" bash "$scratch/enroll" enroll right-index-finger \
    <&"$control" > "$scratch/events" 2> "$scratch/log"
}

run_enroll missing ok && fail "the panel hands missing Validity packages to the terminal"
[[ $(<"$scratch/events") == $'step packages\nfail platform' &&
   $(<"$ENROLL_TEST_CALLS") == 'pacman -Q -- python-validity' ]] ||
  fail "the panel hands off before installing any packages"
pass "the panel hands a missing Validity driver to the terminal"

run_enroll installed ok && fail "the fixture has no sensor behind the Validity daemons"
[[ $(<"$scratch/events") == $'step packages\nstep sensor\nfail no-reader' &&
   -f $ENROLL_TEST_CALLS.override &&
   $(<"$ENROLL_TEST_CALLS") == $'pacman -Q -- python-validity\nsystemctl try-restart python3-validity.service\nsystemctl enable open-fprintd.service python3-validity.service python3-validity-suspend-hotfix.service\nsystemctl start open-fprintd.service python3-validity.service\npacman -Q -- usbutils' ]] ||
  fail "the panel enables recovery, starts the two enrollment daemons and keeps the installed backend"
pass "the panel starts Validity enrollment without starting the suspend hotfix"

run_enroll installed fail && fail "the panel stops on a failed Validity daemon"
[[ $(<"$scratch/events") == $'step packages\nfail packages' ]] &&
  grep -Fxq 'fixture daemon failed to start' "$scratch/log" ||
  fail "the panel opens the startup failure log before looking for the reader"
pass "the panel reports a Validity daemon startup failure in the log"
