#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

require_command jq

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

# 1. QML security & first-party authentication service checks
run_node_test <<'JS'
const fs = require('fs')

const passkeysDir = path.join(root, 'shell/plugins/panels/passkeys')
const manifest = JSON.parse(fs.readFileSync(path.join(passkeysDir, 'manifest.json'), 'utf8'))
assertEqual(manifest.id, 'omarchy.passkeys', 'manifest declares omarchy.passkeys id')
assertDeepEqual(manifest.kinds, ['service'], 'manifest declares service kind')
assertEqual(manifest.keepLoaded, true, 'manifest keeps authentication service loaded')
assertDeepEqual(manifest.omarchy, { capabilities: ['authentication'] }, 'manifest declares authentication capability')
assertEqual(manifest.entryPoints.service, 'Panel.qml', 'manifest points to Panel.qml service entrypoint')

// Every Text element in ConfirmCard.qml and Panel.qml must explicitly set textFormat: Text.PlainText,
// and neither QML file may persist a plaintext PIN property or an idle PIN cache timer.
for (const file of ['ConfirmCard.qml', 'Panel.qml']) {
  const src = fs.readFileSync(path.join(passkeysDir, file), 'utf8')
  const textBlocks = []
  const re = /\bText\s*\{/g
  let m
  while ((m = re.exec(src)) !== null) {
    let depth = 1
    let pos = m.index + m[0].length
    while (pos < src.length && depth > 0) {
      if (src[pos] === '{') depth++
      else if (src[pos] === '}') depth--
      pos++
    }
    textBlocks.push(src.slice(m.index, pos))
  }
  assert(textBlocks.length > 0, `${file} renders Text elements`)
  for (const block of textBlocks) {
    assert(
      /\btextFormat\s*:\s*Text\.PlainText\b/.test(block),
      `${file} Text block sets textFormat: Text.PlainText: ${block.slice(0, 120)}`
    )
    assert(
      !/\btextFormat\s*:\s*Text\.(RichText|AutoText|StyledText)\b/.test(block),
      `${file} forbids RichText/AutoText`
    )
  }
  assert(!/property\s+(string|var)\s+pin\b/i.test(src), `${file} has no persistent PIN property`)
  assert(!/interval\s*:\s*5\s*\*\s*60/.test(src), `${file} has no multi-minute idle PIN timer`)
  assert(!/\bQuickshell\.clipboardText\b/.test(src), `${file} must not write secrets via unflagged Quickshell.clipboardText`)
}

const model = requireFromRoot('shell/plugins/panels/passkeys/PasskeysModel.js')
assertEqual(
  model.cleanText('evil.example\x1b]52;c;xx\x07\u202e\n', 80),
  'evil.example]52;c;xx',
  'cleanText strips control chars and bidi overrides'
)
assert(model.validKeysSpec('LeftCtrl + RightCtrl'), 'validKeysSpec accepts physical combo')
assert(!model.validKeysSpec('esc+leftctrl'), 'validKeysSpec rejects Esc in confirm combo')
assert(!model.validKeysSpec('leftctrl'), 'validKeysSpec rejects single key')
assertEqual(
  model.describeOp({ op: 'sign-in', rp: 'github.com\x1b[31m' }),
  'Sign in to github.com[31m',
  'describeOp sanitizes RP ID'
)
JS

if (( EUID == 0 )); then
  skip "running as root; skipping non-root omarchy-security-passkeys TEST_ROOT behavioral tests"
else
# 2. Behavioral tests for bin/omarchy-security-passkeys under TEST_ROOT
FAKE_ROOT="$test_tmp/fake-root"
STUBS="$test_tmp/stubs"
LOG="$test_tmp/calls.log"
mkdir -p "$STUBS"

reset_fixture() {
  rm -rf "$FAKE_ROOT" "$LOG"
  mkdir -p \
    "$FAKE_ROOT/sys/class/tpmrm" \
    "$FAKE_ROOT/dev" \
    "$FAKE_ROOT/etc/systemd/system" \
    "$FAKE_ROOT/etc/sysusers.d" \
    "$FAKE_ROOT/etc/modules-load.d" \
    "$FAKE_ROOT/etc/omarchy" \
    "$FAKE_ROOT/var/lib/omarchy-passkeys" \
    "$FAKE_ROOT/run/omarchy-passkeys" \
    "$FAKE_ROOT/run/omarchy-passkeys-presence"
  touch "$FAKE_ROOT/sys/class/tpmrm/tpmrm0" "$FAKE_ROOT/dev/tpmrm0" "$FAKE_ROOT/dev/uhid"
  : >"$LOG"
}

cat >"$STUBS/systemctl" <<'STUB'
#!/bin/bash
set -euo pipefail
echo "systemctl $*" >>"$STUB_LOG"
case "${1:-}" in
  -q)
    cmd=${2:-}
    unit=${3:-}
    if [[ $cmd == "is-enabled" ]]; then
      [[ ${TEST_UNIT_ENABLED:-1} == "1" ]]
    elif [[ $cmd == "is-active" ]]; then
      [[ ${TEST_UNIT_ACTIVE:-1} == "1" ]]
    fi
    exit $?
    ;;
  daemon-reload)
    [[ ${TEST_DAEMON_RELOAD_FAIL:-0} == "0" ]] || exit 1
    ;;
  enable)
    [[ ${TEST_ENABLE_FAIL:-0} == "0" ]] || exit 1
    ;;
  disable)
    [[ ${TEST_DISABLE_FAIL:-0} == "0" ]] || exit 1
    ;;
esac
exit 0
STUB

cat >"$STUBS/systemd-sysusers" <<'STUB'
#!/bin/bash
echo "systemd-sysusers $*" >>"$STUB_LOG"
exit "${TEST_SYSUSERS_FAIL:-0}"
STUB

cat >"$STUBS/modprobe" <<'STUB'
#!/bin/bash
echo "modprobe $*" >>"$STUB_LOG"
exit "${TEST_MODPROBE_FAIL:-0}"
STUB

cat >"$STUBS/sudo" <<'STUB'
#!/bin/bash
echo "sudo $*" >>"$STUB_LOG"
exit 99
STUB

cat >"$STUBS/omarchy-passkeys-core" <<'STUB'
#!/bin/bash
set -euo pipefail
echo "core $*" >>"$STUB_LOG"
case "${1:-}" in
  status)
    if [[ ${TEST_STATUS_SHAPE:-admin} == "state" ]]; then
      printf '{"type":"hello","state":{"version":"1.0.0","pinSet":%s,"pinRetries":8,"device":"hidraw0","keyboards":1}}\n' "${TEST_PIN_SET:-false}"
    else
      printf '{"version":"1.0.0","authenticator":{"pinSet":%s,"pinRetries":8,"discoverable":1,"total":1,"minPinLength":6},"keyboards":[{"node":"event0","name":"Test Keyboard"}]}\n' "${TEST_PIN_SET:-false}"
    fi
    ;;
  pin)
    if [[ ${2:-} == "set" && ${3:-} == "--pin-fd" ]]; then
      fd=${4}
      secret=""
      IFS= read -r -u "$fd" secret || true
      printf '%s\n' "$secret" >"${STUB_LOG}.pin"
    elif [[ ${2:-} == "change" && ${3:-} == "--pin-fd" && ${5:-} == "--new-pin-fd" ]]; then
      old_fd=${4}
      new_fd=${6}
      IFS= read -r -u "$old_fd" old_s || true
      IFS= read -r -u "$new_fd" new_s || true
      printf '%s->%s\n' "$old_s" "$new_s" >"${STUB_LOG}.pinchange"
    fi
    ;;
  list)
    if [[ ${3:-} == "--pin-fd" ]]; then
      fd=${4}
      IFS= read -r -u "$fd" secret || true
      printf '[{"id":"qrvM3e7/","rpId":"example.com","userName":"alice","discoverable":true,"created":1700000000}]'
    fi
    ;;
  delete)
    if [[ ${2:-} == "--pin-fd" ]]; then
      fd=${3}
      IFS= read -r -u "$fd" secret || true
    fi
    ;;
  reset)
    ;;
  keys)
    ;;
  tpm)
    if [[ ${2:-} == "protect" ]]; then
      echo '{"stage":"confirm","recoveryCode":"ABCDEFGHIJKLMNOPQRSTUVWXYZ234567","confirmSuffix":"234567","lockoutProtected":false}'
      suffix=""
      IFS= read -r suffix || true
      [[ $suffix == "234567" ]] || exit 1
      echo '{"stage":"done","ok":true,"lockoutProtected":true}'
    fi
    ;;
esac
STUB

chmod +x "$STUBS/"*

run_script() {
  env \
    PATH="$STUBS:$PATH" \
    OMARCHY_PATH="$ROOT" \
    OMARCHY_SECURITY_PASSKEYS_TEST_ROOT="$FAKE_ROOT" \
    OMARCHY_PASSKEYS_CORE_BIN="$STUBS/omarchy-passkeys-core" \
    STUB_LOG="$LOG" \
    "$ROOT/bin/omarchy-security-passkeys" "$@"
}

# --active fast path: no unit file -> false, zero systemctl/sudo/TPM forks
reset_fixture
if run_script --active; then
  fail "--active returned 0 when service not installed"
fi
[[ ! -s $LOG ]] || fail "--active forked systemctl/sudo unnecessarily when not installed" "$(cat "$LOG")"

# --active active vs inactive when unit exists
touch "$FAKE_ROOT/etc/systemd/system/omarchy-passkeysd.service"
run_script --active || fail "--active returned non-zero when unit enabled"
! env TEST_UNIT_ENABLED=0 TEST_UNIT_ACTIVE=0 PATH="$STUBS:$PATH" OMARCHY_PATH="$ROOT" OMARCHY_SECURITY_PASSKEYS_TEST_ROOT="$FAKE_ROOT" STUB_LOG="$LOG" "$ROOT/bin/omarchy-security-passkeys" --active ||
  fail "--active returned 0 when unit disabled and inactive"
! grep -q '^sudo ' "$LOG" || fail "--active must never call sudo"
pass "--active is fast, unprivileged, and accurate"

# Enable flow: TPM failure fails closed
reset_fixture
rm -f "$FAKE_ROOT/sys/class/tpmrm/tpmrm0" "$FAKE_ROOT/dev/tpmrm0"
! run_script --enable-only >/dev/null 2>"$test_tmp/tpm-err" </dev/null ||
  fail "--enable-only must fail without TPM 2.0"
grep -qi 'TPM 2.0' "$test_tmp/tpm-err" || fail "missing TPM error message"

# Enable flow: installs all templates, seeds config 0644, calls systemd-sysusers & systemctl
reset_fixture
run_script --enable-only >/dev/null
for f in \
  "$FAKE_ROOT/etc/modules-load.d/omarchy-passkeys.conf" \
  "$FAKE_ROOT/etc/sysusers.d/omarchy-passkeys.conf" \
  "$FAKE_ROOT/etc/systemd/system/omarchy-passkeys-presence.socket" \
  "$FAKE_ROOT/etc/systemd/system/omarchy-passkeys-presence.service" \
  "$FAKE_ROOT/etc/systemd/system/omarchy-passkeysd.service" \
  "$FAKE_ROOT/etc/omarchy/passkeys.conf"; do
  [[ -f $f && ! -L $f ]] || fail "expected installed non-symlink file: $f"
done
[[ $(stat -c '%a' "$FAKE_ROOT/etc/omarchy/passkeys.conf") == "644" ]] || fail "passkeys.conf must be 0644"
grep -qx "users = $(id -u)" "$FAKE_ROOT/etc/omarchy/passkeys.conf" || fail "passkeys.conf missing current UID"
grep -q '^systemd-sysusers ' "$LOG" || fail "systemd-sysusers not invoked"
grep -q '^systemctl enable --now omarchy-passkeys-presence.socket$' "$LOG" || fail "presence socket not enabled"
grep -q '^systemctl enable --now omarchy-passkeysd.service$' "$LOG" || fail "passkeysd service not enabled"
pass "enable flow installs on-demand templates, config, and enables units"

# Re-enabling preserves existing multi-line users = entries and settings without duplicating
printf '# custom\nusers = 2000\nusers = 2001\nconfirm_keys = leftalt+rightalt\nda_reserve = 3\n' >"$FAKE_ROOT/etc/omarchy/passkeys.conf"
run_script --enable-only >/dev/null
grep -qx "users = 2000, 2001, $(id -u)" "$FAKE_ROOT/etc/omarchy/passkeys.conf" || fail "existing multi-line UIDs lost on re-enable"
(( $(grep -c '^users = ' "$FAKE_ROOT/etc/omarchy/passkeys.conf") == 1 )) || fail "expected merged single users = line"
grep -qx "confirm_keys = leftalt+rightalt" "$FAKE_ROOT/etc/omarchy/passkeys.conf" || fail "confirm_keys lost on re-enable"
grep -qx "da_reserve = 3" "$FAKE_ROOT/etc/omarchy/passkeys.conf" || fail "da_reserve lost on re-enable"
run_script --enable-only >/dev/null
grep -qx "users = 2000, 2001, $(id -u)" "$FAKE_ROOT/etc/omarchy/passkeys.conf" || fail "UID duplicated on idempotent re-enable"
pass "config seeding merges multi-line users cleanly and is idempotent"

# Symlink refusal (-L checks) on unit, config dir, config file, and vault during --disable --wipe
reset_fixture
ln -s /tmp/should-not-write "$FAKE_ROOT/etc/systemd/system/omarchy-passkeysd.service"
! run_script --enable-only 2>"$test_tmp/sym1.err" || fail "must refuse symlinked unit destination"
grep -q 'Refusing symlink destination' "$test_tmp/sym1.err" || fail "expected symlink destination message"

reset_fixture
rm -rf "$FAKE_ROOT/etc/omarchy"
ln -s /tmp/elsewhere "$FAKE_ROOT/etc/omarchy"
! run_script --enable-only 2>"$test_tmp/sym2.err" || fail "must refuse symlinked config dir"
grep -q 'Refusing symlinked path component' "$test_tmp/sym2.err" || fail "expected symlink dir error"

reset_fixture
ln -s /tmp/target-secret "$FAKE_ROOT/etc/omarchy/passkeys.conf"
! run_script --enable-only 2>"$test_tmp/sym3.err" || fail "must refuse symlinked config file"
[[ ! -e /tmp/target-secret ]] || fail "wrote through symlinked passkeys.conf"

reset_fixture
run_script --enable-only >/dev/null
printf '{"version":1}\n' >"$FAKE_ROOT/var/lib/omarchy-passkeys/state.json"
rm -f "$FAKE_ROOT/var/lib/omarchy-passkeys/state.json"
ln -s /tmp/protected-file "$FAKE_ROOT/var/lib/omarchy-passkeys/state.json"
! run_script --disable --wipe >/dev/null 2>"$test_tmp/sym4.err" || fail "--disable --wipe must refuse symlinked state.json"
pass "symlink refusal (-L) protects units, config, and vault"

# Failure propagation + rollback on enable and disable
reset_fixture
! env TEST_ENABLE_FAIL=1 PATH="$STUBS:$PATH" OMARCHY_PATH="$ROOT" OMARCHY_SECURITY_PASSKEYS_TEST_ROOT="$FAKE_ROOT" OMARCHY_PASSKEYS_CORE_BIN="$STUBS/omarchy-passkeys-core" STUB_LOG="$LOG" \
  "$ROOT/bin/omarchy-security-passkeys" --enable-only >/dev/null 2>&1 ||
  fail "systemctl enable failure must propagate"
! run_script --active || fail "failed enable must roll back so --active is false"
for f in \
  "$FAKE_ROOT/etc/modules-load.d/omarchy-passkeys.conf" \
  "$FAKE_ROOT/etc/sysusers.d/omarchy-passkeys.conf" \
  "$FAKE_ROOT/etc/systemd/system/omarchy-passkeys-presence.socket" \
  "$FAKE_ROOT/etc/systemd/system/omarchy-passkeys-presence.service" \
  "$FAKE_ROOT/etc/systemd/system/omarchy-passkeysd.service"; do
  [[ ! -e $f ]] || fail "failed enable left behind $f"
done

reset_fixture
run_script --enable-only >/dev/null
! env TEST_DISABLE_FAIL=1 PATH="$STUBS:$PATH" OMARCHY_PATH="$ROOT" OMARCHY_SECURITY_PASSKEYS_TEST_ROOT="$FAKE_ROOT" OMARCHY_PASSKEYS_CORE_BIN="$STUBS/omarchy-passkeys-core" STUB_LOG="$LOG" \
  "$ROOT/bin/omarchy-security-passkeys" --disable >/dev/null 2>&1 ||
  fail "systemctl disable failure must propagate"
pass "systemctl enable/disable failures propagate and roll back failed enable cleanly"

# Terminal flow handles unprivileged .state.pinSet JSON and passes PIN on FD 0
cat >"$STUBS/gum" <<'STUB'
#!/bin/bash
if [[ ${1:-} == "input" ]]; then
  printf 'term1234\n'
fi
exit 0
STUB
cat >"$STUBS/omarchy-shell" <<'STUB'
#!/bin/bash
exit 0
STUB
chmod +x "$STUBS/gum" "$STUBS/omarchy-shell"

reset_fixture
: >"$LOG"
env WAYLAND_DISPLAY="" TEST_STATUS_SHAPE=state TEST_PIN_SET=true PATH="$STUBS:$PATH" OMARCHY_PATH="$ROOT" OMARCHY_SECURITY_PASSKEYS_TEST_ROOT="$FAKE_ROOT" OMARCHY_PASSKEYS_CORE_BIN="$STUBS/omarchy-passkeys-core" STUB_LOG="$LOG" \
  "$ROOT/bin/omarchy-security-passkeys" --interactive </dev/null >/dev/null 2>&1
! grep -q '^core pin set' "$LOG" || fail "terminal flow asked for PIN despite .state.pinSet=true"

reset_fixture
: >"$LOG"
env WAYLAND_DISPLAY="" TEST_STATUS_SHAPE=state TEST_PIN_SET=false PATH="$STUBS:$PATH" OMARCHY_PATH="$ROOT" OMARCHY_SECURITY_PASSKEYS_TEST_ROOT="$FAKE_ROOT" OMARCHY_PASSKEYS_CORE_BIN="$STUBS/omarchy-passkeys-core" STUB_LOG="$LOG" \
  "$ROOT/bin/omarchy-security-passkeys" --interactive </dev/null >/dev/null 2>&1
grep -q '^core pin set --pin-fd 0$' "$LOG" || fail "terminal flow did not use --pin-fd 0"
[[ $(cat "${LOG}.pin") == "term1234" ]] || fail "terminal flow --pin-fd 0 secret mismatch"
pass "terminal flow recognizes .state.pinSet and delivers PIN safely on FD 0"

# --disable preserves vault by default; --disable --wipe deletes it
reset_fixture
run_script --enable-only >/dev/null
printf '{"version":1}\n' >"$FAKE_ROOT/var/lib/omarchy-passkeys/state.json"
out=$(run_script --disable </dev/null)
grep -q 'Stored passkeys preserved' <<<"$out" || fail "--disable should report vault preserved"
[[ -f $FAKE_ROOT/var/lib/omarchy-passkeys/state.json ]] || fail "--disable silently wiped state.json"
for f in \
  "$FAKE_ROOT/etc/modules-load.d/omarchy-passkeys.conf" \
  "$FAKE_ROOT/etc/sysusers.d/omarchy-passkeys.conf" \
  "$FAKE_ROOT/etc/systemd/system/omarchy-passkeys-presence.socket" \
  "$FAKE_ROOT/etc/systemd/system/omarchy-passkeys-presence.service" \
  "$FAKE_ROOT/etc/systemd/system/omarchy-passkeysd.service"; do
  [[ ! -e $f ]] || fail "--disable left behind $f"
done

run_script --enable-only >/dev/null
run_script --disable --wipe >/dev/null </dev/null
[[ ! -e $FAKE_ROOT/var/lib/omarchy-passkeys/state.json ]] || fail "--disable --wipe failed to delete state.json"
pass "--disable preserves vault by default and --wipe deletes it"

# Broker PKEXEC_UID validation & pipe secret passing
reset_fixture
for bad_uid in "" "abc" "0" "99999999"; do
  rc=0
  env PKEXEC_UID="$bad_uid" PATH="$STUBS:$PATH" OMARCHY_PATH="$ROOT" OMARCHY_SECURITY_PASSKEYS_TEST_ROOT="$FAKE_ROOT" OMARCHY_PASSKEYS_CORE_BIN="$STUBS/omarchy-passkeys-core" STUB_LOG="$LOG" \
    "$ROOT/bin/omarchy-security-passkeys" panel </dev/null >/dev/null 2>&1 || rc=$?
  (( rc == 2 )) || fail "panel rejected invalid PKEXEC_UID='$bad_uid' with rc=$rc (expected 2)"
done

panel_out=$(
  env PKEXEC_UID="$(id -u)" PATH="$STUBS:$PATH" OMARCHY_PATH="$ROOT" OMARCHY_SECURITY_PASSKEYS_TEST_ROOT="$FAKE_ROOT" OMARCHY_PASSKEYS_CORE_BIN="$STUBS/omarchy-passkeys-core" STUB_LOG="$LOG" \
    "$ROOT/bin/omarchy-security-passkeys" panel <<'EOF'
{"cmd":"enable"}
{"cmd":"set-pin","pin":"pass1234"}
{"cmd":"change-pin","pin":"pass1234","newPin":"pass5678"}
{"cmd":"tpm-protect-begin"}
{"cmd":"tpm-protect-confirm","suffix":"234567"}
{"cmd":"quit"}
EOF
)
grep -q '"event":"ready"' <<<"$panel_out" || fail "panel missing ready event" "$panel_out"
grep -q '"cmd":"enable","ok":true' <<<"$panel_out" || fail "panel enable failed" "$panel_out"
grep -q '"cmd":"set-pin","ok":true' <<<"$panel_out" || fail "panel set-pin failed" "$panel_out"
grep -q '"cmd":"change-pin","ok":true' <<<"$panel_out" || fail "panel change-pin failed" "$panel_out"
grep -q '"event":"tpm-protect-confirm-needed"' <<<"$panel_out" || fail "panel missing two-phase tpm-protect confirm event" "$panel_out"
grep -q '"cmd":"tpm-protect","ok":true' <<<"$panel_out" || fail "panel tpm-protect failed" "$panel_out"
[[ $(cat "${LOG}.pin") == "pass1234" ]] || fail "set-pin FD pipe mismatch"
[[ $(cat "${LOG}.pinchange") == "pass1234->pass5678" ]] || fail "change-pin dual FD pipe mismatch"
! grep -q 'pass1234\|pass5678\|ABCDEFGHIJKLMNOPQRSTUVWXYZ234567' "$LOG" || fail "secret leaked into command argv log!"
pass "panel broker validates PKEXEC_UID, keeps secrets out of argv, and drives all commands cleanly"
fi

# 3. Live omarchy-passkeys-presence-core virtual / uinput keyboard rejection test
source "$SHELL_TEST_DIR/core.sh"
use_core omarchy-passkeys-presence
use_core omarchy-passkeys --tests

pres_sys="$test_tmp/pres-sys"
pres_dev="$test_tmp/pres-dev"
pres_sock="$test_tmp/presence.sock"
mkdir -p "$pres_sys/event0" "$pres_sys/event1" "$pres_dev"
if [[ -d /sys/devices/virtual/input ]]; then
  ln -s /sys/devices/virtual/input "$pres_sys/event0/device"
fi
mkdir -p "$test_tmp/fake-virtual/devices/pci0000:00/input1/capabilities"
printf '200000000 20000000\n' >"$test_tmp/fake-virtual/devices/pci0000:00/input1/capabilities/key"
printf 'uinput Virtual Keyboard\n' >"$test_tmp/fake-virtual/devices/pci0000:00/input1/name"
ln -s "$test_tmp/fake-virtual/devices/pci0000:00/input1" "$pres_sys/event1/device"

"$ROOT/cmd/omarchy-passkeys-presence/build/omarchy-passkeys-presence-core" \
  --socket "$pres_sock" --allow-uid "$(id -u)" --socket-mode 0600 \
  --sys-dir "$pres_sys" --dev-dir "$pres_dev" >"$test_tmp/pres.log" 2>&1 &
PRES_PID=$!

# Also keep one cleanup handler covering both test_tmp and any QML fixture.
cleanup_passkeys_tests() {
  [[ -n ${PRES_PID:-} ]] && kill "$PRES_PID" 2>/dev/null || true
  [[ -n ${PRES_PID:-} ]] && wait "$PRES_PID" 2>/dev/null || true
  rm -rf "$test_tmp"
  if declare -F qml_fixture_cleanup >/dev/null; then
    qml_fixture_cleanup
  fi
}
trap cleanup_passkeys_tests EXIT

for _ in {1..50}; do
  [[ -S $pres_sock ]] && break
  kill -0 "$PRES_PID" 2>/dev/null || fail "omarchy-passkeys-presence-core exited early" "$(cat "$test_tmp/pres.log")"
  sleep 0.05
done
[[ -S $pres_sock ]] || fail "presence socket did not appear" "$(cat "$test_tmp/pres.log")"

if command -v python3 >/dev/null 2>&1 || [[ -x /usr/bin/python3 ]]; then
  py_bin=$(command -v python3 2>/dev/null || echo /usr/bin/python3)
  pres_out=$("$py_bin" - "$pres_sock" <<'PY'
import json, socket, sys
def req(payload):
    with socket.socket(socket.AF_UNIX, socket.SOCK_STREAM) as s:
        s.settimeout(3.0)
        s.connect(sys.argv[1])
        s.sendall((json.dumps(payload) + "\n").encode())
        return json.loads(s.makefile("r").readline())
k = req({"cmd": "keyboards", "combo": "leftctrl+rightctrl"})
w = req({"cmd": "wait", "combo": "leftctrl+rightctrl", "timeoutMs": 200})
assert k["ok"] is True and k["keyboards"] == [], k
assert w["ok"] is False and w["result"] == "no-keyboard", w
print("ok")
PY
  ) || fail "presence daemon failed virtual keyboard rejection check" "$(cat "$test_tmp/pres.log")"
  [[ $pres_out == "ok" ]] || fail "unexpected presence check output: $pres_out"
  pass "omarchy-passkeys-presence-core rejects virtual/uinput sysfs keyboards over live AF_UNIX IPC"
fi
kill "$PRES_PID" 2>/dev/null || true
wait "$PRES_PID" 2>/dev/null || true
PRES_PID=""

# 4. Sandboxed python-fido2 + TPM simulator E2E (MakeCredential, usernameless, allowList, PRF, manage.sock, DA headroom)
fido_py=""
for cand in "$(command -v python3 2>/dev/null || true)" /usr/bin/python3; do
  [[ -n $cand && -x $cand ]] || continue
  if "$cand" -c "import fido2" >/dev/null 2>&1; then
    fido_py=$cand
    break
  fi
done
PASSKEYS_TEST_BIN="$ROOT/cmd/omarchy-passkeys/build/omarchy-passkeys.test"
if [[ -n $fido_py && -x $PASSKEYS_TEST_BIN ]]; then
  if "$fido_py" "$SHELL_TEST_DIR/fixtures/passkeys-e2e/run.py" "$PASSKEYS_TEST_BIN"; then
    pass "python-fido2 + TPM simulator E2E covers registration, allowList, usernameless, PRF, manage.sock, and DA headroom"
  else
    fail "python-fido2 + TPM simulator E2E failed"
  fi
else
  skip "python-fido2 or omarchy-passkeys.test unavailable; skipping Python FIDO2 simulator E2E"
fi

# 5. Session input-group posture
if id -nG | grep -qw input; then
  if pacman -Q xpadneo-dkms &>/dev/null || pacman -Q ydotool &>/dev/null; then
    pass "session input group membership is backed by xpadneo-dkms/ydotool"
  else
    fail "session user is in the input group without opt-in hardware support"
  fi
else
  pass "session user is not in the input group"
fi

# 6. Live Quickshell UI layout, focus preservation & plain-text runtime check
require_quickshell "passkeys UI confirmation card and management panel render cleanly"
qml_fixture_scratch
trap cleanup_passkeys_tests EXIT
run_qml_fixture passkeys-ui "passkeys UI confirmation card and management panel render cleanly" Ui Commons plugins
if grep -Eq 'Binding loop detected|TypeError:|ReferenceError:' "$QML_FIXTURE_LOG"; then
  sed -n '1,120p' "$QML_FIXTURE_LOG" >&2
  fail "passkeys QML fixture logged runtime or binding-loop errors"
fi
pass "passkeys QML fixture renders cleanly with zero binding loops or QML runtime errors"
