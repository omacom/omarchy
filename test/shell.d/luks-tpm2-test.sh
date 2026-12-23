#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

# Regression tests for automatic hardware-bound TPM2+PIN LUKS2 unlock:
# - omarchy-hw-tpm2 hardware detection
# - omarchy-luks-tpm2 enroll (--stage-for), live-verify rollback, __verify,
#   __rekey, __settle, __rotate (LUKS1 & pending ambiguity), __add_passphrase,
#   and __add_keyfile
# - default/splash/answer & default/splash/plymouth console unlock

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT
unset XDG_STATE_HOME

# 1. omarchy-hw-tpm2 detection
hw_root="$test_tmp/hw"
mkdir -p "$hw_root/sys/class/tpmrm" "$hw_root/dev"
if OMARCHY_TPMRM_CLASS_PATH="$hw_root/sys/class/tpmrm" OMARCHY_DEV_PATH="$hw_root/dev" "$ROOT/bin/omarchy-hw-tpm2"; then
  fail "omarchy-hw-tpm2 returns false when no tpmrm node exists"
fi
touch "$hw_root/sys/class/tpmrm/tpmrm0"
OMARCHY_TPMRM_CLASS_PATH="$hw_root/sys/class/tpmrm" OMARCHY_DEV_PATH="$hw_root/dev" "$ROOT/bin/omarchy-hw-tpm2" ||
  fail "omarchy-hw-tpm2 detects /sys/class/tpmrm/tpmrm0"
rm -f "$hw_root/sys/class/tpmrm/tpmrm0"
touch "$hw_root/dev/tpmrm0"
OMARCHY_TPMRM_CLASS_PATH="$hw_root/sys/class/tpmrm" OMARCHY_DEV_PATH="$hw_root/dev" "$ROOT/bin/omarchy-hw-tpm2" ||
  fail "omarchy-hw-tpm2 detects /dev/tpmrm0"
pass "omarchy-hw-tpm2 detects TPM 2.0 resource manager nodes accurately"

# 2. Stubbed fixture for omarchy-luks-tpm2
SCRIPT="$ROOT/bin/omarchy-luks-tpm2"
STUBS="$test_tmp/stubs"
FAKE_ROOT="$test_tmp/fake-root"
LUKS_DIR="$test_tmp/luks"
LOG_DIR="$test_tmp/logs"
TEST_RECOVERY_KEY="K7MP-4XNR-9QWT-6VBC-2HJD-8FZY"
mkdir -p "$STUBS"

reset_fixture() {
  rm -rf "$FAKE_ROOT" "$LUKS_DIR" "$LOG_DIR"
  mkdir -p \
    "$FAKE_ROOT/sys/class/tpmrm" \
    "$FAKE_ROOT/dev" \
    "$FAKE_ROOT/etc/mkinitcpio.conf.d" \
    "$FAKE_ROOT/var/lib/omarchy" \
    "$FAKE_ROOT/run/lock" \
    "$FAKE_ROOT/home/alice" \
    "$LUKS_DIR/slots" \
    "$LUKS_DIR/tokens" \
    "$LOG_DIR"

  mkdir -p "$FAKE_ROOT/usr/lib/cryptsetup"
  touch "$FAKE_ROOT/sys/class/tpmrm/tpmrm0" "$FAKE_ROOT/dev/tpmrm0" "$FAKE_ROOT/usr/lib/cryptsetup/libcryptsetup-token-systemd-tpm2.so"
  printf 'HOOKS=(base udev omarchy-splash modconf kms keyboard keymap consolefont block encrypt filesystems fsck)\n' >"$FAKE_ROOT/etc/mkinitcpio.conf"
  printf '2\n' >"$LUKS_DIR/version"
  printf 'my-disk-passphrase' >"$LUKS_DIR/slots/0"
  : >"$LOG_DIR/enroll.log"
}

cat >"$STUBS/omarchy-lifecycle-dispatch" <<'STUB'
#!/bin/bash
if [[ ${TEST_DISPATCH_RC:-0} != "0" ]]; then
  exit "$TEST_DISPATCH_RC"
fi
if [[ -n ${TEST_LUKS_SLOTS_HANDLER:-} ]]; then
  printf '%s\n' "$TEST_LUKS_SLOTS_HANDLER"
fi
exit 0
STUB

cat >"$STUBS/findmnt" <<'STUB'
#!/bin/bash
echo "/dev/mapper/root[/@]"
STUB

cat >"$STUBS/lsblk" <<'STUB'
#!/bin/bash
if [[ $1 == "-dno" && $2 == "UUID" ]]; then
  echo "11111111-2222-3333-4444-555555555555"
  exit 0
fi
if [[ ${TEST_UNENCRYPTED:-0} == "1" ]]; then
  printf '/dev/nvme0n1p2 part btrfs\n'
else
  printf '/dev/mapper/root crypt btrfs\n/dev/nvme0n1p2 part crypto_LUKS\n'
fi
STUB

cat >"$STUBS/readlink" <<'STUB'
#!/bin/bash
if [[ $1 == "-f" && $2 == /dev/* ]]; then
  printf '%s\n' "$2"
  exit 0
fi
exec /usr/bin/readlink "$@"
STUB

cat >"$STUBS/cryptsetup" <<'STUB'
#!/bin/bash
set -euo pipefail
action=$1
shift
case "$action" in
  luksDump)
    if [[ ${1:-} == "--dump-json-metadata" ]]; then
      [[ $(cat "$LUKS_DIR/version") == "2" ]] || exit 1
      echo '{'
      echo '  "keyslots":{'
      first=1
      for f in "$LUKS_DIR/slots"/*; do
        [[ -f $f ]] || continue
        s=$(basename "$f")
        (( first )) || echo ','
        first=0
        printf '    "%s":{"type":"luks2"}' "$s"
      done
      echo ''
      echo '  },'
      echo '  "tokens":{'
      first=1
      for f in "$LUKS_DIR/tokens"/*; do
        [[ -f $f ]] || continue
        (( first )) || echo ','
        first=0
        cat "$f"
      done
      echo ''
      echo '  }'
      echo '}'
      exit 0
    fi
    echo "Version:        $(cat "$LUKS_DIR/version")"
    exit 0
    ;;
  isLuks)
    [[ $(cat "$LUKS_DIR/version") == "2" ]] && exit 0
    exit 1
    ;;
  open)
    token_only=0 token_id="" token_type="" key_slot=""
    while (($#)); do
      case "$1" in
        --token-only) token_only=1; shift ;;
        --token-id=*) token_id=${1#--token-id=}; shift ;;
        --token-type) token_type=$2; shift 2 ;;
        --token-type=*) token_type=${1#--token-type=}; shift ;;
        --key-slot) key_slot=$2; shift 2 ;;
        --key-slot=*) key_slot=${1#--key-slot=}; shift ;;
        --key-file) shift 2 ;;
        --key-file=*) shift ;;
        *) shift ;;
      esac
    done
    entered=$(cat)
    if (( token_only )) && [[ -n $token_id ]]; then
      [[ ${TEST_TPM2_VERIFY_FAIL:-0} == "1" ]] && exit 2
      tf="$LUKS_DIR/tokens/$token_id"
      [[ -f $tf ]] || exit 2
      slot=$(jq -r '.keyslots[0] // ""' <<<"$(sed 's/^ *"[0-9]*"://' "$tf")" 2>/dev/null || true)
      [[ -n $slot && -f $LUKS_DIR/slots/$slot ]] || exit 2
      if [[ $(<"$LUKS_DIR/slots/$slot") == "tpm2-sealed-$entered" ]]; then
        exit 0
      fi
      exit 2
    fi
    if [[ $token_type == "passphrase-only" ]]; then
      [[ ${TEST_PASSPHRASE_VERIFY_FAIL:-0} == "1" ]] && exit 2
      if [[ -n $key_slot ]]; then
        [[ -f $LUKS_DIR/slots/$key_slot && $(<"$LUKS_DIR/slots/$key_slot") == "$entered" ]] && exit 0
        exit 2
      fi
      for f in "$LUKS_DIR/slots"/*; do
        [[ -f $f ]] || continue
        [[ $(<"$f") == "$entered" ]] && exit 0
      done
      exit 2
    fi
    exit 2
    ;;
  luksAddKey)
    token_only=0 token_id="" auth_file="" new_slot=""
    local_pos=()
    while (($#)); do
      case "$1" in
        --token-only) token_only=1; shift ;;
        --token-id=*) token_id=${1#--token-id=}; shift ;;
        --key-file) auth_file=$2; shift 2 ;;
        --key-file=*) auth_file=${1#--key-file=}; shift ;;
        --new-key-slot) new_slot=$2; shift 2 ;;
        --pbkdf|--iter-time) shift 2 ;;
        -*) shift ;;
        *) local_pos+=("$1"); shift ;;
      esac
    done
    keyfile=${local_pos[1]:-}
    [[ -n $keyfile && -f $keyfile ]] || exit 1
    if (( token_only )) && [[ -n $token_id ]]; then
      entered=$(cat)
      tf="$LUKS_DIR/tokens/$token_id"
      slot=$(jq -r '.keyslots[0] // ""' <<<"$(sed 's/^ *"[0-9]*"://' "$tf")" 2>/dev/null || true)
      [[ $(<"$LUKS_DIR/slots/$slot") == "tpm2-sealed-$entered" ]] || exit 2
    else
      [[ -n $auth_file && -f $auth_file ]] || exit 1
      pass=$(<"$auth_file")
      matched=0
      for f in "$LUKS_DIR/slots"/*; do
        [[ -f $f ]] || continue
        [[ $(<"$f") == "$pass" ]] && { matched=1; break; }
      done
      (( matched )) || exit 2
    fi
    if [[ -n $new_slot ]]; then
      s=$new_slot
      [[ ! -e $LUKS_DIR/slots/$s ]] || exit 1
    else
      s=0
      while [[ -e $LUKS_DIR/slots/$s ]]; do s=$((s + 1)); done
    fi
    cp "$keyfile" "$LUKS_DIR/slots/$s"
    exit 0
    ;;
  token)
    sub=$1
    shift
    if [[ $sub == "import" ]]; then
      payload=$(cat)
      if [[ -n ${TEST_RECOVERY_STAGE_FILE:-} ]] && jq -e '.type == "omarchy-recovery"' <<<"$payload" >/dev/null; then
        slot=$(jq -r '.keyslots[0]' <<<"$payload")
        [[ -f $TEST_RECOVERY_STAGE_FILE && $(<"$TEST_RECOVERY_STAGE_FILE") == "$(<"$LUKS_DIR/slots/$slot")" ]] || exit 1
      fi
      tok=0
      while [[ -e $LUKS_DIR/tokens/$tok ]]; do tok=$((tok + 1)); done
      printf '    "%s":%s\n' "$tok" "$payload" >"$LUKS_DIR/tokens/$tok"
      exit 0
    elif [[ $sub == "remove" ]]; then
      tid=""
      while (($#)); do
        if [[ $1 == "--token-id" ]]; then tid=$2; shift 2; else shift; fi
      done
      [[ -n $tid ]] && rm -f "$LUKS_DIR/tokens/$tid"
      exit 0
    fi
    exit 1
    ;;
esac
exit 1
STUB

cat >"$STUBS/systemd-cryptenroll" <<'STUB'
#!/bin/bash
set -euo pipefail
if [[ ${1:-} == "--help" ]]; then
  echo "     --tpm2-with-pin=BOOL|direct"
  exit 0
fi
echo "$*" >>"$LOG_DIR/enroll.log"
wipe="" enroll_tpm2=0 enroll_recovery=0 enroll_password=0 unlock_tpm2=0
for arg in "$@"; do
  case "$arg" in
    --wipe-slot=*) wipe=${arg#--wipe-slot=} ;;
    --tpm2-device=*) enroll_tpm2=1 ;;
    --recovery-key) enroll_recovery=1 ;;
    --password) enroll_password=1 ;;
    --unlock-tpm2-device=*) unlock_tpm2=1 ;;
  esac
done

verify_unlock() {
  [[ -n ${CREDENTIALS_DIRECTORY:-} ]] || exit 1
  if (( unlock_tpm2 )); then
    local pin
    pin=$(<"$CREDENTIALS_DIRECTORY/cryptenroll.tpm2-pin")
    for f in "$LUKS_DIR/slots"/*; do
      [[ -f $f ]] || continue
      [[ $(<"$f") == "tpm2-sealed-$pin" ]] && return 0
    done
    exit 1
  else
    local pass
    pass=$(<"$CREDENTIALS_DIRECTORY/cryptenroll.passphrase")
    for f in "$LUKS_DIR/slots"/*; do
      [[ -f $f ]] || continue
      [[ $(<"$f") == "$pass" ]] && return 0
    done
    exit 1
  fi
}

next_free_slot() {
  local s=0
  while [[ -e $LUKS_DIR/slots/$s ]]; do s=$((s + 1)); done
  echo "$s"
}
next_free_token() {
  local t=0
  while [[ -e $LUKS_DIR/tokens/$t ]]; do t=$((t + 1)); done
  echo "$t"
}

if (( enroll_recovery )); then
  verify_unlock
  s=$(next_free_slot)
  t=$(next_free_token)
  printf '%s' "$TEST_RECOVERY_KEY" >"$LUKS_DIR/slots/$s"
  printf '    "%s":{"type":"systemd-recovery","keyslots":["%s"]}\n' "$t" "$s" >"$LUKS_DIR/tokens/$t"
  printf '%s\n' "$TEST_RECOVERY_KEY"
  exit 0
fi
if (( enroll_tpm2 )); then
  verify_unlock
  pin=$(<"$CREDENTIALS_DIRECTORY/cryptenroll.new-tpm2-pin")
  s=$(next_free_slot)
  t=$(next_free_token)
  printf 'tpm2-sealed-%s' "$pin" >"$LUKS_DIR/slots/$s"
  printf '    "%s":{"type":"systemd-tpm2","keyslots":["%s"],"tpm2-pcrs":[],"tpm2-pin":true}\n' "$t" "$s" >"$LUKS_DIR/tokens/$t"
  exit 0
fi
if (( enroll_password )); then
  verify_unlock
  new_pw=$(<"$CREDENTIALS_DIRECTORY/cryptenroll.new-passphrase")
  s=$(next_free_slot)
  printf '%s' "$new_pw" >"$LUKS_DIR/slots/$s"
  exit 0
fi
if [[ $wipe =~ ^[0-9]+$ ]]; then
  [[ $wipe != "${TEST_WIPE_FAIL_SLOT:-}" ]] || exit 1
  rm -f "$LUKS_DIR/slots/$wipe"
  for tf in "$LUKS_DIR/tokens"/*; do
    [[ -f $tf ]] || continue
    tok_json=$(sed 's/^ *"[0-9]*"://' "$tf")
    if jq -e --arg s "$wipe" '(.keyslots // []) | index($s) != null' <<<"$tok_json" >/dev/null 2>&1; then
      if jq -e '.type == "omarchy-tpm2" or .type == "omarchy-recovery"' <<<"$tok_json" >/dev/null 2>&1; then
        tid=$(basename "$tf")
        ttype=$(jq -r '.type' <<<"$tok_json")
        printf '    "%s":{"type":"%s","keyslots":[]}\n' "$tid" "$ttype" >"$tf"
      else
        rm -f "$tf"
      fi
    fi
  done
  exit 0
fi
exit 1
STUB
chmod +x "$STUBS"/*

run_cmd() {
  env -u OMARCHY_PATH \
    PATH="$STUBS:$PATH" \
    OMARCHY_LUKS_TPM2_TEST_ROOT="$FAKE_ROOT" \
    LUKS_DIR="$LUKS_DIR" \
    LOG_DIR="$LOG_DIR" \
    TEST_RECOVERY_KEY="$TEST_RECOVERY_KEY" \
    "$SCRIPT" "$@"
}

# 2a. Automatic enrollment generates recovery key, seals TPM2+PIN with empty PCRs,
# live-verifies, stages recovery key 0600 for user, and wipes Keyslot 0.
reset_fixture
rk_staged="$FAKE_ROOT/home/alice/.local/state/omarchy/disk-recovery-key"
printf 'my-disk-passphrase\0' | TEST_RECOVERY_STAGE_FILE="$rk_staged" run_cmd enroll --stage-for alice ||
  fail "enroll makes the generated recovery key available before marking the slot for reuse"
run_cmd --active || fail "enroll activates TPM2 state"
grep -q -- '--tpm2-pcrs= ' "$LOG_DIR/enroll.log" || fail "enrolls with empty --tpm2-pcrs=" "$(<"$LOG_DIR/enroll.log")"
grep -q -- '--tpm2-with-pin=direct' "$LOG_DIR/enroll.log" || fail "uses --tpm2-with-pin=direct" "$(<"$LOG_DIR/enroll.log")"
[[ ! -e $LUKS_DIR/slots/0 && -f $LUKS_DIR/slots/1 && -f $LUKS_DIR/slots/2 ]] ||
  fail "wipes Keyslot 0 and keeps recovery slot 1 + TPM2 slot 2"
[[ -f $rk_staged ]] || fail "stages recovery key for first-login overlay"
staged_val=$(<"$rk_staged")
[[ $staged_val =~ ^[A-Z2-9]{4}(-[A-Z2-9]{4}){5}$ && ${#staged_val} == 29 ]] ||
  fail "staged recovery key matches macOS FileVault 24-char (29 with hyphens) format" "$staged_val"
[[ $(<"$LUKS_DIR/slots/1") == "$staged_val" ]] ||
  fail "LUKS2 recovery slot holds the exact staged recovery key"
[[ $(stat -c '%a' "$rk_staged") == "600" ]] || fail "staged recovery key is mode 0600"
pass "enroll creates 24-char recovery key + TPM2+PIN (empty PCRs), stages key 0600, and removes Keyslot 0"

# 2a2. Platforms with a luks-slots handler (or failing dispatch) skip TPM2 enrollment cleanly.
reset_fixture
if printf 'my-disk-passphrase\0' | TEST_LUKS_SLOTS_HANDLER="/usr/lib/omarchy/mac-boot/luks-slots" run_cmd enroll --stage-for alice 2>/dev/null; then
  fail "skips enrollment when platform manages luks-slots"
fi
[[ -f $LUKS_DIR/slots/0 && ! -e $LUKS_DIR/slots/1 ]] || fail "platform skip leaves Keyslot 0 untouched"
if printf 'my-disk-passphrase\0' | TEST_DISPATCH_RC=1 run_cmd enroll --stage-for alice 2>/dev/null; then
  fail "fails closed when lifecycle dispatch errors"
fi
pass "platform luks-slots check allows x86 (empty output) and skips managed/erroring platforms"

# 2a3. Missing/empty HOOKS, missing TPM2 plugin, and bare enroll without --stage-for fail closed.
reset_fixture
rm -f "$FAKE_ROOT/etc/mkinitcpio.conf"
if printf 'my-disk-passphrase\0' | run_cmd enroll --stage-for alice 2>/dev/null; then
  fail "enroll fails closed when mkinitcpio.conf HOOKS are missing"
fi
if run_cmd __preflight >/dev/null 2>&1; then
  fail "__preflight fails closed when mkinitcpio.conf HOOKS are missing"
fi
[[ -f $LUKS_DIR/slots/0 && ! -e $LUKS_DIR/slots/1 ]] || fail "missing HOOKS leaves Keyslot 0 untouched"

reset_fixture
rm -f "$FAKE_ROOT/usr/lib/cryptsetup/libcryptsetup-token-systemd-tpm2.so"
if printf 'my-disk-passphrase\0' | run_cmd enroll --stage-for alice 2>/dev/null; then
  fail "enroll fails closed when TPM2 cryptsetup plugin is missing"
fi
[[ -f $LUKS_DIR/slots/0 && ! -e $LUKS_DIR/slots/1 ]] || fail "missing plugin leaves Keyslot 0 untouched"

reset_fixture
if printf 'my-disk-passphrase\0' | run_cmd enroll 2>/dev/null; then
  fail "enroll refuses to generate and discard a recovery key when --stage-for is omitted"
fi
[[ -f $LUKS_DIR/slots/0 && ! -e $LUKS_DIR/slots/1 && ! -e $LUKS_DIR/slots/2 ]] ||
  fail "bare enroll refusal leaves Keyslot 0 untouched and creates no slots"

# Bare enroll still succeeds when a pre-existing recovery slot is already present.
printf '%s' "$TEST_RECOVERY_KEY" >"$LUKS_DIR/slots/4"
printf '    "9":{"type":"systemd-recovery","keyslots":["4"]}\n' >"$LUKS_DIR/tokens/9"
printf 'my-disk-passphrase\0' | run_cmd enroll ||
  fail "enroll without --stage-for succeeds when a recovery slot already exists"
[[ ! -e $LUKS_DIR/slots/0 && -f $LUKS_DIR/slots/4 ]] ||
  fail "enroll with pre-existing recovery slot preserves it"
pass "enroll fails closed on missing HOOKS, missing plugin, or unrecorded recovery key"

# 2b. Live verification failure rolls back recovery + TPM2 slots, stages nothing, keeps Keyslot 0.
reset_fixture
if printf 'my-disk-passphrase\0' | TEST_TPM2_VERIFY_FAIL=1 run_cmd enroll --stage-for alice 2>/dev/null; then
  fail "fails when newly enrolled TPM2 slot fails live verification"
fi
[[ -f $LUKS_DIR/slots/0 && ! -e $LUKS_DIR/slots/1 && ! -e $LUKS_DIR/slots/2 && ! -e $rk_staged && ! -e $FAKE_ROOT/var/lib/omarchy/tpm2 ]] ||
  fail "live verification failure rolls back cleanly and keeps Keyslot 0"
pass "live TPM2 verification failure rolls back without touching Keyslot 0"

# 2c. __verify, __rekey, __add_passphrase, and __add_keyfile on TPM2-only root
reset_fixture
printf 'my-disk-passphrase\0' | run_cmd enroll --stage-for alice
printf 'my-disk-passphrase\0' | run_cmd __verify || fail "__verify accepts valid PIN"
if printf 'wrong-pass\0' | run_cmd __verify; then fail "__verify rejects wrong PIN"; fi
printf 'my-disk-passphrase\0new-passphrase\0' | run_cmd __rekey || fail "__rekey rotates TPM2 PIN"
printf 'new-passphrase\0' | run_cmd __verify || fail "__verify accepts rotated PIN"
if printf 'my-disk-passphrase\0' | run_cmd __verify; then fail "__verify rejects old PIN"; fi
[[ -f $LUKS_DIR/slots/1 ]] || fail "__rekey preserves recovery key slot"
printf 'new-passphrase\0throwaway-reset-key\0' | run_cmd __add_passphrase || fail "__add_passphrase adds throwaway slot for factory reset"
kf="$test_tmp/boot.key"
printf 'binary-keyfile' >"$kf"
printf 'new-passphrase\0' | run_cmd __add_keyfile "$kf" || fail "__add_keyfile adds keyfile slot for passwordless login"
pass "__verify, __rekey, __add_passphrase, and __add_keyfile work cleanly on TPM2-only root"

# 2d. __settle retires leftover managed/pending slot while preserving user + recovery slots
reset_fixture
printf '%s' "$TEST_RECOVERY_KEY" >"$LUKS_DIR/slots/1"
printf '    "0":{"type":"systemd-recovery","keyslots":["1"]}\n' >"$LUKS_DIR/tokens/0"
rm -f "$LUKS_DIR/slots/0"
printf 'tpm2-sealed-old-pin' >"$LUKS_DIR/slots/2"
printf '    "1":{"type":"systemd-tpm2","keyslots":["2"],"tpm2-pcrs":[],"tpm2-pin":true}\n' >"$LUKS_DIR/tokens/1"
printf '    "2":{"type":"omarchy-tpm2","keyslots":["2"]}\n' >"$LUKS_DIR/tokens/2"
printf 'tpm2-sealed-new-pin' >"$LUKS_DIR/slots/3"
printf '    "3":{"type":"systemd-tpm2","keyslots":["3"],"tpm2-pcrs":[],"tpm2-pin":true}\n' >"$LUKS_DIR/tokens/3"
printf 'user-pin' >"$LUKS_DIR/slots/6"
printf '    "4":{"type":"systemd-tpm2","keyslots":["6"],"tpm2-pcrs":[],"tpm2-pin":true}\n' >"$LUKS_DIR/tokens/4"
printf 'DEVICE_UUID=11111111-2222-3333-4444-555555555555\nPRE_PIN_SLOTS=2 6\n' >"$FAKE_ROOT/var/lib/omarchy/tpm2.pending"
printf 'new-pin\0' | run_cmd __settle || fail "__settle completes interrupted rekey"
[[ ! -e $LUKS_DIR/slots/2 && -f $LUKS_DIR/slots/3 && -f $LUKS_DIR/slots/1 && -f $LUKS_DIR/slots/6 && ! -e $FAKE_ROOT/var/lib/omarchy/tpm2.pending ]] ||
  fail "__settle retires old slot 2, marks slot 3, preserves recovery + user slots"
pass "__settle cleans up interrupted TPM2 rekeys without touching recovery or user slots"

# 2e. __rotate skips LUKS1 and fails closed on ambiguous tpm2.pending
reset_fixture
printf '1\n' >"$LUKS_DIR/version"
printf 'new-luks1\0' | run_cmd __rotate || fail "__rotate skips LUKS1 cleanly"

reset_fixture
printf 'tpm2-sealed-a' >"$LUKS_DIR/slots/2"
printf '    "2":{"type":"systemd-tpm2","keyslots":["2"],"tpm2-pcrs":[],"tpm2-pin":true}\n' >"$LUKS_DIR/tokens/2"
printf 'tpm2-sealed-b' >"$LUKS_DIR/slots/3"
printf '    "3":{"type":"systemd-tpm2","keyslots":["3"],"tpm2-pcrs":[],"tpm2-pin":true}\n' >"$LUKS_DIR/tokens/3"
printf 'DEVICE_UUID=11111111-2222-3333-4444-555555555555\nPRE_PIN_SLOTS=\n' >"$FAKE_ROOT/var/lib/omarchy/tpm2.pending"
if printf 'new-pass\0' | run_cmd __rotate 2>/dev/null; then
  fail "__rotate fails closed on ambiguous tpm2.pending"
fi
[[ -f $LUKS_DIR/slots/2 && -f $LUKS_DIR/slots/3 ]] || fail "ambiguous tpm2.pending deletes neither slot"
pass "__rotate skips LUKS1 and fails closed on ambiguous tpm2.pending"

# 2f. enroll wrong passphrase exits 2 without mutating slots; disable restores passphrase and removes recovery key
reset_fixture
rc=0
printf 'wrong-passphrase\0' | run_cmd enroll --stage-for alice 2>/dev/null || rc=$?
[[ $rc == "2" ]] || fail "enroll returns exit 2 on wrong passphrase" "rc=$rc"
[[ -f $LUKS_DIR/slots/0 && ! -e $LUKS_DIR/slots/1 && ! -e $FAKE_ROOT/var/lib/omarchy/tpm2 ]] ||
  fail "wrong passphrase enroll leaves Keyslot 0 untouched"

printf 'my-disk-passphrase\0' | run_cmd enroll --stage-for alice || fail "enroll before disable test"
# Keep an unrelated pre-existing slot (e.g. passwordless-login keyfile) to verify disable preserves it.
printf 'unrelated-keyfile' >"$LUKS_DIR/slots/5"

rc=0
printf 'wrong-pin\0' | run_cmd disable --clear-staged-for alice 2>/dev/null || rc=$?
[[ $rc == "2" ]] || fail "disable returns exit 2 on wrong PIN" "rc=$rc"
run_cmd --active || fail "wrong PIN disable leaves TPM2 active"
[[ -f $LUKS_DIR/slots/1 && -f $LUKS_DIR/slots/2 && -f $rk_staged ]] ||
  fail "wrong PIN disable leaves recovery key, TPM2 slot, and staged file intact"

if printf 'my-disk-passphrase\0' | TEST_PASSPHRASE_VERIFY_FAIL=1 run_cmd disable --clear-staged-for alice 2>/dev/null; then
  fail "disable fails when new bare passphrase slot fails live verification"
fi
run_cmd --active || fail "failed disable rollback keeps TPM2 active"
run_cmd --disabling || fail "failed disable keeps its planned password slot for the retry"
[[ ! -e $LUKS_DIR/slots/0 && -f $LUKS_DIR/slots/1 && -f $LUKS_DIR/slots/2 && -f $rk_staged ]] ||
  fail "failed disable rolls back newly added bare slot and keeps TPM2 + recovery"

printf 'my-disk-passphrase\0' | run_cmd disable --clear-staged-for alice || fail "disable succeeds with valid PIN"
if run_cmd --active; then
  fail "disable clears TPM2 active state"
fi
[[ -f $LUKS_DIR/slots/0 && $(<"$LUKS_DIR/slots/0") == "my-disk-passphrase" ]] ||
  fail "disable restores bare passphrase slot with original password"
[[ ! -e $LUKS_DIR/slots/1 && ! -e $LUKS_DIR/slots/2 && -f $LUKS_DIR/slots/5 && ! -e $rk_staged ]] ||
  fail "disable removes Omarchy recovery + TPM2 slots and staged file while preserving unrelated slots"
[[ -z $(ls -A "$LUKS_DIR/tokens") ]] ||
  fail "disable prunes omarchy-tpm2 and omarchy-recovery tokens" "$(ls -A "$LUKS_DIR/tokens")"
pass "omarchy-luks-tpm2 disable restores bare passphrase, removes recovery key, and rolls back on verify failure"

reset_fixture
printf 'my-disk-passphrase\0' | run_cmd enroll --stage-for alice || fail "enroll before disable retry"
if printf 'my-disk-passphrase\0' | TEST_WIPE_FAIL_SLOT=1 run_cmd disable --clear-staged-for alice; then
  fail "disable must report a failed recovery slot wipe"
fi
run_cmd --active || fail "interrupted disable remains retryable"
run_cmd --disabling || fail "interrupted disable reports that cleanup is still in progress"
[[ -f $LUKS_DIR/slots/0 && -f $LUKS_DIR/slots/1 && ! -e $LUKS_DIR/slots/2 && -f $rk_staged ]] ||
  fail "partial disable keeps the verified password and recovery key when the recovery wipe fails"
rc=0
printf 'wrong-pin\0' | run_cmd disable --clear-staged-for alice || rc=$?
(( rc == 2 )) || fail "a retry must verify the disk password before wiping the recovery slot"
[[ -f $LUKS_DIR/slots/1 ]] || fail "a rejected password leaves the recovery slot intact"
printf 'my-disk-passphrase\0' | run_cmd disable --clear-staged-for alice || fail "retry after TPM2 slot was wiped"
[[ -f $LUKS_DIR/slots/0 && ! -e $LUKS_DIR/slots/1 && ! -e $rk_staged ]] ||
  fail "retry retires the recovery slot and clears its staged key"
if run_cmd --active; then
  fail "completed retry clears TPM2 state"
fi
pass "interrupted disable resumes after the TPM2 slot is gone"

# Keep the disable state when the staged file cannot be removed.
reset_fixture
export XDG_STATE_HOME="$test_tmp/staged-cleanup-state"
custom_rk="$XDG_STATE_HOME/omarchy/disk-recovery-key"
printf 'my-disk-passphrase\0' | run_cmd enroll --stage-for alice || fail "enroll before testing staged key cleanup"
chmod 500 "${custom_rk%/*}"
rc=0
printf 'my-disk-passphrase\0' | run_cmd disable --clear-staged-for alice 2>/dev/null || rc=$?
chmod 700 "${custom_rk%/*}"
(( rc != 0 )) && run_cmd --disabling || fail "a failed staged key removal leaves disable retryable"
[[ -f $custom_rk ]] || fail "the fixture must retain the staged file when removal fails"
printf 'my-disk-passphrase\0' | run_cmd disable --clear-staged-for alice || fail "retry after staged key removal failed"
[[ ! -e $custom_rk ]] || fail "retry removes the staged key"
unset XDG_STATE_HOME
pass "disable retries a failed staged recovery key removal with a custom state directory"

# 2g. omarchy-security-tpm interactive enable/disable and status
SEC_SCRIPT="$ROOT/bin/omarchy-security-tpm"
cat >"$STUBS/gum" <<'STUB'
#!/bin/bash
if [[ $1 == "confirm" ]]; then
  exit "${TEST_GUM_CONFIRM_RC:-0}"
elif [[ $1 == "input" ]]; then
  printf '%s\n' "${TEST_GUM_PASSWORD:-my-disk-passphrase}"
  exit "${TEST_GUM_INPUT_RC:-0}"
elif [[ $1 == "spin" ]]; then
  while (($#)); do
    if [[ $1 == "--" ]]; then
      shift
      exec "$@"
    fi
    shift
  done
  exit 0
fi
exit 0
STUB
cat >"$STUBS/omarchy-shell" <<'STUB'
#!/bin/bash
echo "$*" >>"$LOG_DIR/shell.log"
echo "${TEST_RECOVERY_OVERLAY_REPLY:-ok}"
STUB
chmod +x "$STUBS/gum" "$STUBS/omarchy-shell"

run_sec() {
  env -u OMARCHY_PATH \
    PATH="$STUBS:$PATH" \
    OMARCHY_SECURITY_TPM_TEST_ROOT="$FAKE_ROOT" \
    OMARCHY_TPM2_TOKEN_PLUGIN="$FAKE_ROOT/usr/lib/cryptsetup/libcryptsetup-token-systemd-tpm2.so" \
    USER="alice" \
    HOME="$FAKE_ROOT/home/alice" \
    LUKS_DIR="$LUKS_DIR" \
    LOG_DIR="$LOG_DIR" \
    TEST_RECOVERY_KEY="$TEST_RECOVERY_KEY" \
    "$SEC_SCRIPT" "$@"
}

reset_fixture
mkdir -p "$FAKE_ROOT/usr/lib/cryptsetup"
touch "$FAKE_ROOT/usr/lib/cryptsetup/libcryptsetup-token-systemd-tpm2.so"

out=$(run_sec status)
[[ $out == "TPM2 disk unlock is disabled." ]] || fail "status reports disabled when inactive" "$out"

# Refuse cleanly when passwordless login is active.
touch "$FAKE_ROOT/var/lib/omarchy/passwordless-login" "$FAKE_ROOT/etc/mkinitcpio.conf.d/99-omarchy-passwordless-login.conf"
if run_sec >/dev/null 2>&1; then
  fail "omarchy-security-tpm refuses to enable while passwordless login is active"
fi
rm -f "$FAKE_ROOT/var/lib/omarchy/passwordless-login" "$FAKE_ROOT/etc/mkinitcpio.conf.d/99-omarchy-passwordless-login.conf"

# Enable interactively (headless fallback prints recovery key).
out=$(WAYLAND_DISPLAY="" run_sec)
[[ $out == *"TPM2 disk unlock has been enabled."* && $out == *"Recovery key: "* ]] ||
  fail "interactive enable turns TPM2 on and prints recovery key when headless" "$out"
[[ $(run_sec status) == "TPM2 disk unlock is enabled." ]] || fail "status reports enabled after interactive enable"

# Disable interactively turns TPM2 off and removes recovery key.
out=$(run_sec)
[[ $out == *"TPM2 disk unlock has been disabled."* ]] ||
  fail "interactive disable turns TPM2 off" "$out"
[[ $(run_sec status) == "TPM2 disk unlock is disabled." ]] || fail "status reports disabled after interactive disable"
[[ ! -e $LUKS_DIR/slots/1 && ! -e $LUKS_DIR/slots/2 && -f $LUKS_DIR/slots/0 ]] ||
  fail "interactive disable restores bare passphrase and removes recovery + TPM2 slots"

# Re-enable with WAYLAND_DISPLAY summons the recovery key overlay.
: >"$LOG_DIR/shell.log"
out=$(WAYLAND_DISPLAY="wayland-1" run_sec)
grep -qx 'shell summon omarchy.recoverykey' "$LOG_DIR/shell.log" ||
  fail "desktop enable summons omarchy.recoverykey overlay" "$(<"$LOG_DIR/shell.log")"
[[ $out == *"shown on screen"* && $out != *"Recovery key: "* ]] ||
  fail "desktop enable shows the key only in the overlay when summon returns ok" "$out"

run_sec >/dev/null || fail "disable before testing a disabled recovery overlay"
out=$(WAYLAND_DISPLAY="wayland-1" TEST_RECOVERY_OVERLAY_REPLY=unknown run_sec)
[[ $out == *"Recovery key: $(<"$rk_staged")"* ]] ||
  fail "desktop enable prints the staged key if the overlay is disabled" "$out"

run_sec >/dev/null || fail "disable before testing a custom state directory"
: >"$LOG_DIR/shell.log"
custom_rk="$test_tmp/custom-state/omarchy/disk-recovery-key"
out=$(WAYLAND_DISPLAY="wayland-1" XDG_STATE_HOME="$test_tmp/custom-state" run_sec)
[[ -f $custom_rk && ! -e $rk_staged ]] ||
  fail "custom XDG_STATE_HOME stages recovery key under XDG_STATE_HOME" "$out"
grep -qx 'shell summon omarchy.recoverykey' "$LOG_DIR/shell.log" ||
  fail "custom XDG_STATE_HOME summons omarchy.recoverykey overlay" "$(<"$LOG_DIR/shell.log")"
[[ $out == *"shown on screen"* && $out != *"Recovery key: "* ]] ||
  fail "custom XDG_STATE_HOME displays key in overlay when paths match" "$out"
mkdir -p "${rk_staged%/*}"
printf '%s\n' "$TEST_RECOVERY_KEY" >"$rk_staged"
XDG_STATE_HOME="$test_tmp/custom-state" run_sec >/dev/null ||
  fail "disable with custom XDG_STATE_HOME succeeds"
[[ ! -e $custom_rk && ! -e $rk_staged ]] ||
  fail "disable clears staged recovery key from both custom XDG_STATE_HOME and default state dir"
pass "omarchy-security-tpm handles status, interactive enable/disable, recovery key presentation, and guards"

# 2h. Concurrent __rotate never wipes an active TPM2 slot without a bare passphrase slot,
#     __reconcile repairs snapshot-restored state in both directions, and drive-password.lock serializes runs.
reset_fixture
mkdir -p "$FAKE_ROOT/usr/lib/cryptsetup"
touch "$FAKE_ROOT/usr/lib/cryptsetup/libcryptsetup-token-systemd-tpm2.so"
printf 'my-disk-passphrase\0' | run_cmd enroll --stage-for alice || fail "enroll for concurrency test"

# Simulated concurrent __rotate after enroll retired bare passphrase slots must fail closed.
if printf 'other-passphrase\0' | run_cmd __rotate 2>/dev/null; then
  fail "__rotate refuses to wipe active TPM2 slot when no bare passphrase slot exists"
fi
run_cmd --active && [[ -f $LUKS_DIR/slots/2 ]] ||
  fail "failed __rotate leaves active TPM2 state and slot untouched"

# Interrupted enrollment with a bare passphrase slot and marked TPM2 token (no state file)
# must NOT be promoted into active TPM2-only state by __reconcile.
printf 'my-disk-passphrase' >"$LUKS_DIR/slots/0"
rm -f "$FAKE_ROOT/var/lib/omarchy/tpm2"
run_cmd __reconcile || fail "__reconcile skips interrupted enrollment cleanly"
if run_cmd --active; then
  fail "__reconcile must not activate TPM2-only state while a bare passphrase slot remains"
fi
rm -f "$LUKS_DIR/slots/0"

# Interrupted enrollment that stopped AFTER wiping the last bare passphrase slot but before
# writing STATE_FILE and removing PENDING_FILE must be recovered by __reconcile.
printf 'DEVICE_UUID=11111111-2222-3333-4444-555555555555\nPRE_PIN_SLOTS=\n' >"$FAKE_ROOT/var/lib/omarchy/tpm2.pending"
run_cmd __reconcile || fail "__reconcile recovers enrollment stopped after bare-slot wipe"
run_cmd --active && [[ ! -e $FAKE_ROOT/var/lib/omarchy/tpm2.pending ]] ||
  fail "__reconcile writes active state and clears tpm2.pending when only the marked TPM2 slot remains"
rm -f "$FAKE_ROOT/var/lib/omarchy/tpm2"

# Snapshot taken before enabling TPM2 dropped /var/lib/omarchy/tpm2 while LUKS header is still TPM2-bound
# (even when passwordless login is active and occupies an unmarked keyfile slot).
printf 'passwordless-keyfile' >"$LUKS_DIR/slots/3"
touch "$FAKE_ROOT/var/lib/omarchy/passwordless-login" "$FAKE_ROOT/etc/mkinitcpio.conf.d/99-omarchy-passwordless-login.conf"
out=$(run_sec status)
[[ $out == "TPM2 disk unlock is enabled." ]] ||
  fail "omarchy-security-tpm status reconciles missing state when passwordless login keyfile is active" "$out"
run_cmd --active || fail "__reconcile re-activates state when LUKS2 header is TPM2-bound with passwordless login"
rm -f "$LUKS_DIR/slots/3" "$FAKE_ROOT/var/lib/omarchy/passwordless-login" "$FAKE_ROOT/etc/mkinitcpio.conf.d/99-omarchy-passwordless-login.conf"

# Snapshot taken before disabling TPM2 restored stale /var/lib/omarchy/tpm2 after disk returned to bare passphrase.
printf 'my-disk-passphrase\0' | run_cmd disable --clear-staged-for alice || fail "disable before stale-state test"
printf 'UUID=11111111-2222-3333-4444-555555555555\nSLOT=2\n' >"$FAKE_ROOT/var/lib/omarchy/tpm2"
out=$(WAYLAND_DISPLAY="" run_sec)
[[ $out == *"TPM2 disk unlock has been enabled."* ]] ||
  fail "omarchy-security-tpm reconciles stale snapshot TPM2 state and allows re-enabling" "$out"
run_cmd --active || fail "re-enable after stale snapshot state activates TPM2"

# Holding drive-password.lock blocks concurrent omarchy-security-tpm runs.
mkdir -p "$FAKE_ROOT/home/alice/.local/state/omarchy"
(
  exec 9>"$FAKE_ROOT/home/alice/.local/state/omarchy/drive-password.lock"
  flock -n 9
  if run_sec >/dev/null 2>&1; then
    exit 1
  fi
) || fail "omarchy-security-tpm refuses to run concurrently with omarchy-drive-password"

# Pending drive-password.state journal blocks enabling TPM2 until password change finishes.
printf 'my-disk-passphrase\0' | run_cmd disable --clear-staged-for alice || fail "disable before pending-journal test"
printf 'uuid=11111111-2222-3333-4444-555555555555\nphase=luks\n' >"$FAKE_ROOT/home/alice/.local/state/omarchy/drive-password.state"
if run_sec >/dev/null 2>&1; then
  fail "omarchy-security-tpm refuses to enable while a disk password change is incomplete"
fi
rm -f "$FAKE_ROOT/home/alice/.local/state/omarchy/drive-password.state"

# Multiple bare passphrase/keyfile slots warn before replacing all of them.
printf 'second-passphrase' >"$LUKS_DIR/slots/3"
out=$(WAYLAND_DISPLAY="" TEST_GUM_CONFIRM_RC=1 run_sec)
[[ $out == *"2 passphrase/keyfile slots (0, 3)"* ]] ||
  fail "omarchy-security-tpm warns when multiple bare passphrase/keyfile slots would be replaced" "$out"
[[ -f $LUKS_DIR/slots/3 ]] && ! run_cmd --active ||
  fail "declining multi-slot warning leaves existing slots untouched"
rm -f "$LUKS_DIR/slots/3"

# Pre-existing systemd-recovery key is preserved on disable and reported accurately.
printf 'third-party-recovery' >"$LUKS_DIR/slots/4"
printf '    "9":{"type":"systemd-recovery","keyslots":["4"]}\n' >"$LUKS_DIR/tokens/9"
out=$(WAYLAND_DISPLAY="" run_sec)
[[ $out == *"Keep your existing disk recovery key."* ]] ||
  fail "enabling with a pre-existing systemd-recovery key keeps it" "$out"
out=$(run_sec)
[[ $out == *"existing recovery key was kept."* && $out != *"recovery key removed"* && -f $LUKS_DIR/slots/4 ]] ||
  fail "disabling with a third-party systemd-recovery key reports it was kept" "$out"
pass "concurrent __rotate guard, snapshot state reconciliation, multi-slot warning, and recovery messaging work cleanly"

# 3. Boot splash answer & plymouth console fallback on TPM2-only drives
ans_tmp="$test_tmp/answer"
mkdir -p "$ans_tmp/run" "$ans_tmp/bin" "$ans_tmp/dev" "$ans_tmp/mapper"
touch "$ans_tmp/plugin.so" "$ans_tmp/dev/tpmrm0"
sed -e "1s|#!/usr/bin/ash|#!/bin/sh|" \
    -e "s|/run/omarchy-splash|$ans_tmp/run|g" \
    -e "s|/dev/tpmrm\*|$ans_tmp/dev/tpmrm*|g" \
    "$ROOT/default/splash/answer" >"$ans_tmp/answer"
sed -e "s|/run/omarchy-splash|$ans_tmp/run|g" \
    -e "s|/usr/lib/omarchy-splash/stop|true|g" \
    -e "s|/dev/mapper|$ans_tmp/mapper|g" \
    "$ROOT/default/splash/plymouth" >"$ans_tmp/plymouth"
chmod +x "$ans_tmp/answer" "$ans_tmp/plymouth"

cat >"$ans_tmp/bin/cryptsetup" <<'STUB'
#!/bin/bash
if [[ $1 == "luksDump" && ${2:-} == "--dump-json-metadata" ]]; then
  if [[ ${TEST_PLAIN_VOLUME:-0} == "1" ]]; then
    printf '{"keyslots":{"0":{"type":"luks2"}},"tokens":{}}\n'
  elif [[ ${TEST_NO_TPM_TOKEN:-0} == "1" ]]; then
    cat <<'DUMP'
{
  "keyslots":{
    "0":{"type":"luks2"},
    "1":{"type":"luks2"}
  },
  "tokens":{
    "0":{"type":"omarchy-recovery","keyslots":["1"]}
  }
}
DUMP
  elif [[ ${TEST_HAS_BARE:-0} == "1" ]]; then
    cat <<'DUMP'
{
  "keyslots":{
    "0":{"type":"luks2"},
    "1":{"type":"luks2"},
    "2":{"type":"luks2"}
  },
  "tokens":{
    "0":{"type":"omarchy-recovery","keyslots":["1"]},
    "1":{"type":"systemd-tpm2","keyslots":["2"],"tpm2-pcrs":[],"tpm2-pin":true},
    "2":{"type":"omarchy-tpm2","keyslots":["2"]}
  }
}
DUMP
  else
    cat <<'DUMP'
{
  "keyslots":{
    "1":{"type":"luks2"},
    "2":{"type":"luks2"}
  },
  "tokens":{
    "0":{"type":"omarchy-recovery","keyslots":["1"]},
    "1":{"type":"systemd-tpm2","keyslots":["2"],"tpm2-pcrs":[],"tpm2-pin":true},
    "2":{"type":"omarchy-tpm2","keyslots":["2"]}
  }
}
DUMP
  fi
  exit 0
fi
pw=$(cat)
echo "$*|$pw" >>"$ANS_LOG"
if [[ " $* " == *" --token-id=1 "* ]]; then
  if [[ ${TEST_TPM2_HANG:-0} == "1" ]]; then
    exec sleep 30
  fi
  if [[ -n ${TEST_TPM2_STDERR:-} ]]; then
    printf '%s\n' "$TEST_TPM2_STDERR" >&2
  fi
  [[ ${TEST_TPM2_FAIL:-0} == "1" ]] && exit 1
  [[ $pw == "my-disk-passphrase" || $pw == "ABCD-EFGH-JKMP-NQRS-TUVW-XYZ2" || $pw == "abcd-efgh-jkmp-nqrs-tuvw-xyz2" ]] && exit 0
  exit 1
fi
[[ $pw == "K7MP-4XNR-9QWT-6VBC-2HJD-8FZY" || $pw == "abcdefgh-ijklmnop-qrstuvwx-yzabcdef-ghijklmn-opqrstuv-wxyzabcd-efghijkl" ]] && exit 0
[[ ${TEST_HAS_BARE:-0} == "1" && $pw == "bare-pass-word-with-four-char" ]] && exit 0
exit 2
STUB
chmod +x "$ans_tmp/bin/cryptsetup"
mkfifo -m 0600 "$ans_tmp/run/result"

# 3a. Splash TPM2 fast-path, typo retry, and recovery-key bypass
ANS_LOG="$ans_tmp/calls-fast.log"
: >"$ANS_LOG"
( cat "$ans_tmp/run/result" >"$ans_tmp/res1" ) &
rpid=$!
printf 'my-disk-passphrase' | PATH="$ans_tmp/bin:$PATH" OMARCHY_TPM2_TOKEN_PLUGIN="$ans_tmp/plugin.so" ANS_LOG="$ANS_LOG" \
  sh "$ans_tmp/answer" 1 cryptsetup open --type luks --key-file=- /dev/nvme0n1p2 root
wait "$rpid"
[[ $(<"$ans_tmp/res1") == ".1 0" ]] || fail "TPM2 fast-path succeeds" "$(<"$ans_tmp/res1")"
grep -q -- '--token-only --token-id=1' "$ANS_LOG" || fail "targets Omarchy token ID 1"

ANS_LOG="$ans_tmp/calls-typo.log"
: >"$ANS_LOG"
( cat "$ans_tmp/run/result" >"$ans_tmp/res2" ) &
rpid=$!
printf 'wrong' | PATH="$ans_tmp/bin:$PATH" OMARCHY_TPM2_TOKEN_PLUGIN="$ans_tmp/plugin.so" ANS_LOG="$ANS_LOG" \
  sh "$ans_tmp/answer" 2 cryptsetup open --type luks --key-file=- /dev/nvme0n1p2 root || true
wait "$rpid"
[[ $(<"$ans_tmp/res2") == ".2 2" && $(wc -l <"$ANS_LOG") == 1 ]] || fail "typo fails fast without Argon2id fallback"

ANS_LOG="$ans_tmp/calls-rk.log"
: >"$ANS_LOG"
( cat "$ans_tmp/run/result" >"$ans_tmp/res3" ) &
rpid=$!
printf '%s' "$TEST_RECOVERY_KEY" | PATH="$ans_tmp/bin:$PATH" OMARCHY_TPM2_TOKEN_PLUGIN="$ans_tmp/plugin.so" ANS_LOG="$ANS_LOG" TEST_TPM2_FAIL=1 \
  sh "$ans_tmp/answer" 3 cryptsetup open --type luks --key-file=- /dev/nvme0n1p2 root
wait "$rpid"
[[ $(<"$ans_tmp/res3") == ".3 0" && $(wc -l <"$ANS_LOG") == 1 ]] || fail "recovery key bypasses TPM2 and unlocks"

# A valid TPM2 PIN that happens to match the recovery-key pattern falls through to TPM2.
ANS_LOG="$ans_tmp/calls-pin-pattern.log"
: >"$ANS_LOG"
( cat "$ans_tmp/run/result" >"$ans_tmp/res4" ) &
rpid=$!
printf 'ABCD-EFGH-JKMP-NQRS-TUVW-XYZ2' | PATH="$ans_tmp/bin:$PATH" OMARCHY_TPM2_TOKEN_PLUGIN="$ans_tmp/plugin.so" ANS_LOG="$ANS_LOG" \
  sh "$ans_tmp/answer" 4 cryptsetup open --type luks --key-file=- /dev/nvme0n1p2 root
wait "$rpid"
[[ $(<"$ans_tmp/res4") == ".4 0" ]] || fail "PIN matching recovery-key format still unlocks via TPM2"
grep -q -- '--token-only --token-id=1' "$ANS_LOG" || fail "PIN matching recovery-key format falls through to TPM2 token"

# 3b. Console fallback unlocks via TPM2+PIN and recovery key, even with no splash running
OMARCHY_SPLASH_ANSWER="$ans_tmp/answer" OMARCHY_TPM2_TOKEN_PLUGIN="$ans_tmp/plugin.so" \
  sh "$ans_tmp/plymouth" --ping ||
  fail "plymouth --ping succeeds without a live splash when TPM2 console handler is bundled"

ANS_LOG="$ans_tmp/calls-console.log"
: >"$ANS_LOG"
printf 'my-disk-passphrase\n' | PATH="$ans_tmp/bin:$PATH" OMARCHY_SPLASH_ANSWER="$ans_tmp/answer" OMARCHY_TPM2_TOKEN_PLUGIN="$ans_tmp/plugin.so" ANS_LOG="$ANS_LOG" \
  sh "$ans_tmp/plymouth" ask-for-password --number-of-tries=1 --command="cryptsetup open --type luks --key-file=- /dev/nvme0n1p2 root" ||
  fail "console fallback unlocks TPM2-only drive"
grep -q -- '--token-only --token-id=1' "$ANS_LOG" || fail "console fallback targets Omarchy TPM2 token"

ANS_LOG="$ans_tmp/calls-console-rk.log"
: >"$ANS_LOG"
printf '%s\n' "$TEST_RECOVERY_KEY" | PATH="$ans_tmp/bin:$PATH" OMARCHY_SPLASH_ANSWER="$ans_tmp/answer" OMARCHY_TPM2_TOKEN_PLUGIN="$ans_tmp/plugin.so" ANS_LOG="$ANS_LOG" TEST_TPM2_FAIL=1 \
  sh "$ans_tmp/plymouth" ask-for-password --number-of-tries=1 --command="cryptsetup open --type luks --key-file=- /dev/nvme0n1p2 root" ||
  fail "console fallback unlocks with recovery key"

# Non-TPM2 console fallback strips --key-file=- so cryptsetup prompts on TTY with echo disabled.
ANS_LOG="$ans_tmp/calls-console-plain.log"
: >"$ANS_LOG"
PATH="$ans_tmp/bin:$PATH" OMARCHY_SPLASH_ANSWER="$ans_tmp/answer" TEST_PLAIN_VOLUME=1 ANS_LOG="$ANS_LOG" \
  sh "$ans_tmp/answer" --console cryptsetup open --type luks --key-file=- /dev/nvme0n1p2 root </dev/null >/dev/null 2>&1 || true
grep -q -- 'open --type luks /dev/nvme0n1p2 root' "$ANS_LOG" || fail "non-TPM2 console fallback strips --key-file=-"
! grep -q -- '--key-file=-' "$ANS_LOG" || fail "non-TPM2 console fallback does not forward --key-file=-"
pass "boot splash and console unlock handle TPM2+PIN, fast typo retry, and recovery-key bypass"

# 3c. Lowercase Omarchy recovery key normalizes to uppercase without touching TPM2;
#     legacy 64-char systemd-recovery stays lowercase; lowercase PIN matching format
#     falls through to TPM2 without case mutation.
ANS_LOG="$ans_tmp/calls-rk-lower.log"
: >"$ANS_LOG"
( cat "$ans_tmp/run/result" >"$ans_tmp/res-lower" ) &
rpid=$!
printf 'k7mp-4xnr-9qwt-6vbc-2hjd-8fzy' | PATH="$ans_tmp/bin:$PATH" OMARCHY_TPM2_TOKEN_PLUGIN="$ans_tmp/plugin.so" ANS_LOG="$ANS_LOG" TEST_TPM2_FAIL=1 \
  sh "$ans_tmp/answer" 5 cryptsetup open --type luks --key-file=- /dev/nvme0n1p2 root
wait "$rpid"
[[ $(<"$ans_tmp/res-lower") == ".5 0" && $(wc -l <"$ANS_LOG") == 1 ]] ||
  fail "lowercase recovery key bypasses TPM2 and unlocks" "$(cat "$ANS_LOG")"
grep -q -- '--key-slot=1.*|K7MP-4XNR-9QWT-6VBC-2HJD-8FZY$' "$ANS_LOG" ||
  fail "lowercase recovery key is normalized only for the Omarchy recovery slot" "$(cat "$ANS_LOG")"

ANS_LOG="$ans_tmp/calls-console-rk-lower.log"
: >"$ANS_LOG"
printf 'k7mp-4xnr-9qwt-6vbc-2hjd-8fzy\n' | PATH="$ans_tmp/bin:$PATH" OMARCHY_SPLASH_ANSWER="$ans_tmp/answer" OMARCHY_TPM2_TOKEN_PLUGIN="$ans_tmp/plugin.so" ANS_LOG="$ANS_LOG" TEST_TPM2_FAIL=1 \
  sh "$ans_tmp/plymouth" ask-for-password --number-of-tries=1 --command="cryptsetup open --type luks --key-file=- /dev/nvme0n1p2 root" ||
  fail "console fallback unlocks with lowercase Omarchy recovery key"
[[ $(wc -l <"$ANS_LOG") == 1 ]] && grep -q -- "|K7MP-4XNR-9QWT-6VBC-2HJD-8FZY$" "$ANS_LOG" ||
  fail "console lowercase recovery key normalizes without hitting TPM2" "$(cat "$ANS_LOG")"

ANS_LOG="$ans_tmp/calls-sd-rk.log"
: >"$ANS_LOG"
( cat "$ans_tmp/run/result" >"$ans_tmp/res-sd" ) &
rpid=$!
sd_rk="abcdefgh-ijklmnop-qrstuvwx-yzabcdef-ghijklmn-opqrstuv-wxyzabcd-efghijkl"
printf '%s' "$sd_rk" | PATH="$ans_tmp/bin:$PATH" OMARCHY_TPM2_TOKEN_PLUGIN="$ans_tmp/plugin.so" ANS_LOG="$ANS_LOG" TEST_TPM2_FAIL=1 \
  sh "$ans_tmp/answer" 6 cryptsetup open --type luks --key-file=- /dev/nvme0n1p2 root
wait "$rpid"
[[ $(<"$ans_tmp/res-sd") == ".6 0" && $(wc -l <"$ANS_LOG") == 1 ]] && grep -q -- "|$sd_rk$" "$ANS_LOG" ||
  fail "64-char systemd-recovery key stays lowercase and bypasses TPM2" "$(cat "$ANS_LOG")"

ANS_LOG="$ans_tmp/calls-lower-pin.log"
: >"$ANS_LOG"
( cat "$ans_tmp/run/result" >"$ans_tmp/res-lpin" ) &
rpid=$!
printf 'abcd-efgh-jkmp-nqrs-tuvw-xyz2' | PATH="$ans_tmp/bin:$PATH" OMARCHY_TPM2_TOKEN_PLUGIN="$ans_tmp/plugin.so" ANS_LOG="$ANS_LOG" \
  sh "$ans_tmp/answer" 7 cryptsetup open --type luks --key-file=- /dev/nvme0n1p2 root
wait "$rpid"
[[ $(<"$ans_tmp/res-lpin") == ".7 0" ]] && grep -q -- "--token-id=1.*|abcd-efgh-jkmp-nqrs-tuvw-xyz2$" "$ANS_LOG" ||
  fail "lowercase PIN matching recovery-key format keeps original case on TPM2 fallback" "$(cat "$ANS_LOG")"
pass "lowercase Omarchy recovery keys normalize to uppercase without altering systemd-recovery keys or PINs"

# 3d. Wedged TPM times out cleanly and console mode surfaces lockout/TPM/timeout hints.
ANS_LOG="$ans_tmp/calls-timeout.log"
: >"$ANS_LOG"
: >"$ans_tmp/res-to"
( timeout 6 cat "$ans_tmp/run/result" >"$ans_tmp/res-to" ) &
rpid=$!
ans_rc=0
printf 'my-disk-passphrase' | PATH="$ans_tmp/bin:$PATH" OMARCHY_TPM2_TOKEN_PLUGIN="$ans_tmp/plugin.so" OMARCHY_TPM2_TIMEOUT=1 TEST_TPM2_HANG=1 ANS_LOG="$ANS_LOG" \
  timeout 5 sh "$ans_tmp/answer" 8 cryptsetup open --type luks --key-file=- /dev/nvme0n1p2 root || ans_rc=$?
if (( ans_rc == 124 || ans_rc == 137 )); then
  kill "$rpid" 2>/dev/null || true
fi
wait "$rpid" 2>/dev/null || true
[[ $(<"$ans_tmp/res-to") == ".8 2" ]] || fail "wedged TPM2 attempt times out cleanly in splash mode" "ans_rc=$ans_rc res=$(<"$ans_tmp/res-to")"

timeout_err=$(printf 'my-disk-passphrase\n' | PATH="$ans_tmp/bin:$PATH" OMARCHY_TPM2_TOKEN_PLUGIN="$ans_tmp/plugin.so" OMARCHY_TPM2_TIMEOUT=1 TEST_TPM2_HANG=1 ANS_LOG="$ANS_LOG" \
  timeout 5 sh "$ans_tmp/answer" --console cryptsetup open --type luks --key-file=- /dev/nvme0n1p2 root 2>&1) && fail "wedged TPM2 fails in console mode" || true
[[ $timeout_err == *"timed out"* && $timeout_err == *"recovery key"* ]] ||
  fail "console timeout prints recovery-key hint" "$timeout_err"

lockout_err=$(printf 'my-disk-passphrase\n' | PATH="$ans_tmp/bin:$PATH" OMARCHY_TPM2_TOKEN_PLUGIN="$ans_tmp/plugin.so" TEST_TPM2_FAIL=1 TEST_TPM2_STDERR="TPM is in dictionary attack lock-out mode." ANS_LOG="$ANS_LOG" \
  sh "$ans_tmp/answer" --console cryptsetup open --type luks --key-file=- /dev/nvme0n1p2 root 2>&1) && fail "lockout fails in console mode" || true
[[ $lockout_err == *"locked out"* && $lockout_err == *"recovery key"* ]] ||
  fail "console lockout prints recovery-key hint" "$lockout_err"

tpm_err=$(printf 'my-disk-passphrase\n' | PATH="$ans_tmp/bin:$PATH" OMARCHY_TPM2_TOKEN_PLUGIN="$ans_tmp/plugin.so" TEST_TPM2_FAIL=1 TEST_TPM2_STDERR="TPM key integrity check failed." ANS_LOG="$ANS_LOG" \
  sh "$ans_tmp/answer" --console cryptsetup open --type luks --key-file=- /dev/nvme0n1p2 root 2>&1) && fail "TPM error fails in console mode" || true
[[ $tpm_err == *"TPM2 unlock failed"* && $tpm_err == *"recovery key"* ]] ||
  fail "console TPM error prints recovery-key hint" "$tpm_err"

realistic_pin_stderr=$'ERROR:esys:src/tss2-esys/api/Esys_Unseal.c:304:Esys_Unseal_Finish() Received TPM Error\ntpm:session(1):the authorization HMAC check failed\nBad PIN.\nToken 1 (systemd-tpm2) open failed with -55.'
pin_err=$(printf 'wrong\n' | PATH="$ans_tmp/bin:$PATH" OMARCHY_TPM2_TOKEN_PLUGIN="$ans_tmp/plugin.so" TEST_TPM2_FAIL=1 TEST_TPM2_STDERR="$realistic_pin_stderr" ANS_LOG="$ANS_LOG" \
  sh "$ans_tmp/answer" --console cryptsetup open --type luks --key-file=- /dev/nvme0n1p2 root 2>&1) && fail "wrong PIN fails in console mode" || true
[[ $pin_err == "No key available with this passphrase." ]] ||
  fail "plain wrong PIN keeps standard passphrase error" "$pin_err"
pass "wedged TPM times out cleanly and console mode prints recovery-key hints on lockout, TPM error, and timeout"

# 3e. Mixed TPM2 + bare lowercase 6x4 passphrase falls back to raw bare slot;
#     disabled/absent TPM in BIOS still normalizes lowercase 24-char recovery keys
#     without calling TPM2 and prints a recovery-key hint when no bare slot exists.
ANS_LOG="$ans_tmp/calls-bare-lower.log"
: >"$ANS_LOG"
( cat "$ans_tmp/run/result" >"$ans_tmp/res-bare" ) &
rpid=$!
printf 'bare-pass-word-with-four-char' | PATH="$ans_tmp/bin:$PATH" OMARCHY_TPM2_TOKEN_PLUGIN="$ans_tmp/plugin.so" ANS_LOG="$ANS_LOG" TEST_HAS_BARE=1 TEST_TPM2_FAIL=1 \
  sh "$ans_tmp/answer" 9 cryptsetup open --type luks --key-file=- /dev/nvme0n1p2 root || true
wait "$rpid"
[[ $(<"$ans_tmp/res-bare") == ".9 0" ]] && grep -q -- "|bare-pass-word-with-four-char$" "$ANS_LOG" ||
  fail "splash mode falls back to raw lowercase 6x4 bare passphrase when has_bare=1" "$(cat "$ANS_LOG")"

ANS_LOG="$ans_tmp/calls-console-bare-lower.log"
: >"$ANS_LOG"
printf 'bare-pass-word-with-four-char\n' | PATH="$ans_tmp/bin:$PATH" OMARCHY_TPM2_TOKEN_PLUGIN="$ans_tmp/plugin.so" ANS_LOG="$ANS_LOG" TEST_HAS_BARE=1 TEST_TPM2_FAIL=1 \
  sh "$ans_tmp/answer" --console cryptsetup open --type luks --key-file=- /dev/nvme0n1p2 root ||
  fail "console mode falls back to raw lowercase 6x4 bare passphrase when has_bare=1"
grep -q -- "|bare-pass-word-with-four-char$" "$ANS_LOG" ||
  fail "console mode passes unmodified lowercase bare passphrase to bare slot" "$(cat "$ANS_LOG")"

# Simulate TPM disabled/removed in BIOS (/dev/tpmrm* absent).
rm -f "$ans_tmp/dev/tpmrm0"
ANS_LOG="$ans_tmp/calls-notpm-rk.log"
: >"$ANS_LOG"
( cat "$ans_tmp/run/result" >"$ans_tmp/res-notpm" ) &
rpid=$!
printf 'k7mp-4xnr-9qwt-6vbc-2hjd-8fzy' | PATH="$ans_tmp/bin:$PATH" OMARCHY_TPM2_TOKEN_PLUGIN="$ans_tmp/plugin.so" ANS_LOG="$ANS_LOG" TEST_TPM2_FAIL=1 \
  sh "$ans_tmp/answer" 10 cryptsetup open --type luks --key-file=- /dev/nvme0n1p2 root || true
wait "$rpid"
[[ $(<"$ans_tmp/res-notpm") == ".10 0" && $(wc -l <"$ANS_LOG") == 1 ]] && grep -q -- "|K7MP-4XNR-9QWT-6VBC-2HJD-8FZY$" "$ANS_LOG" ||
  fail "splash mode normalizes lowercase recovery key when TPM is absent in BIOS" "$(cat "$ANS_LOG")"
! grep -q -- "--token-id=" "$ANS_LOG" || fail "absent TPM never invokes --token-id" "$(cat "$ANS_LOG")"

ANS_LOG="$ans_tmp/calls-console-notpm-rk.log"
: >"$ANS_LOG"
printf 'k7mp-4xnr-9qwt-6vbc-2hjd-8fzy\n' | PATH="$ans_tmp/bin:$PATH" OMARCHY_TPM2_TOKEN_PLUGIN="$ans_tmp/plugin.so" ANS_LOG="$ANS_LOG" TEST_TPM2_FAIL=1 \
  sh "$ans_tmp/answer" --console cryptsetup open --type luks --key-file=- /dev/nvme0n1p2 root ||
  fail "console mode unlocks lowercase recovery key when TPM is absent in BIOS"
[[ $(wc -l <"$ANS_LOG") == 1 ]] && grep -q -- "|K7MP-4XNR-9QWT-6VBC-2HJD-8FZY$" "$ANS_LOG" ||
  fail "console absent-TPM recovery key normalizes without calling TPM2" "$(cat "$ANS_LOG")"

notpm_err=$(printf 'my-disk-passphrase\n' | PATH="$ans_tmp/bin:$PATH" OMARCHY_TPM2_TOKEN_PLUGIN="$ans_tmp/plugin.so" ANS_LOG="$ANS_LOG" \
  sh "$ans_tmp/answer" --console cryptsetup open --type luks --key-file=- /dev/nvme0n1p2 root 2>&1) && fail "wrong passphrase fails when TPM is absent" || true
[[ $notpm_err == *"TPM2 unlock failed"* && $notpm_err == *"recovery key"* ]] ||
  fail "absent TPM prints recovery-key hint on TPM2-only drive" "$notpm_err"

# Splash mode without any TPM2 token still retries uppercase on a lowercase 24-char recovery key.
ANS_LOG="$ans_tmp/calls-plain-splash-rk.log"
: >"$ANS_LOG"
( cat "$ans_tmp/run/result" >"$ans_tmp/res-plain-rk" ) &
rpid=$!
printf 'k7mp-4xnr-9qwt-6vbc-2hjd-8fzy' | PATH="$ans_tmp/bin:$PATH" OMARCHY_TPM2_TOKEN_PLUGIN="$ans_tmp/plugin.so" ANS_LOG="$ANS_LOG" TEST_NO_TPM_TOKEN=1 \
  sh "$ans_tmp/answer" 11 cryptsetup open --type luks --key-file=- /dev/nvme0n1p2 root || true
wait "$rpid"
[[ $(<"$ans_tmp/res-plain-rk") == ".11 0" ]] && grep -q -- "|K7MP-4XNR-9QWT-6VBC-2HJD-8FZY$" "$ANS_LOG" ||
  fail "splash mode retries uppercase 24-char recovery key even when drive has no TPM2 token" "$(cat "$ANS_LOG")"

ANS_LOG="$ans_tmp/calls-console-recovery-only.log"
: >"$ANS_LOG"
printf 'k7mp-4xnr-9qwt-6vbc-2hjd-8fzy\n' | PATH="$ans_tmp/bin:$PATH" OMARCHY_TPM2_TOKEN_PLUGIN="$ans_tmp/missing-plugin.so" ANS_LOG="$ANS_LOG" TEST_NO_TPM_TOKEN=1 \
  sh "$ans_tmp/answer" --console cryptsetup open --type luks --key-file=- /dev/nvme0n1p2 root ||
  fail "console unlocks lowercase recovery key even without a TPM2 token or plugin"
grep -q -- '--key-slot=1.*|K7MP-4XNR-9QWT-6VBC-2HJD-8FZY$' "$ANS_LOG" ||
  fail "console recovery without a TPM2 token uses the marked key slot" "$(cat "$ANS_LOG")"

touch "$ans_tmp/dev/tpmrm0"
pass "mixed bare lowercase passphrases and absent-TPM recovery keys unlock cleanly"

# 4. Recovery key overlay requires confirmation before deleting an uncopied key.
run_node_test <<'JS'
const fs = require("fs")
const qml = fs.readFileSync(path.join(root, "shell/plugins/panels/recoverykey/Panel.qml"), "utf8")
const i18n = JSON.parse(fs.readFileSync(path.join(root, "default/i18n/en/shell.json"), "utf8"))

function extractFn(name) {
  const m = qml.match(new RegExp(`function ${name}\\(([^)]*)\\) \\{([\\s\\S]*?)\\n  \\}`))
  assert(m, `Panel.qml defines function ${name}`)
  return { args: m[1], body: m[2] }
}

const confirmSavedFn = extractFn("confirmSaved")
const copyKeyFn = extractFn("copyKey")
const closeFn = extractFn("close")
const openFn = extractFn("open")

let finalized = 0
const noopAnim = { stop() {}, restart() {} }
const copyProcess = { running: false, command: [] }
const rootObj = {
  opened: true,
  demo: false,
  recoveryKey: "K7MP-4XNR-9QWT-6VBC-2HJD-8FZY",
  copied: false,
  saved: false,
  pendingSave: false,
  confirmWithoutCopy: false,
  veil: 1,
  keyPath: "/state/omarchy/disk-recovery-key",
  finalizeSave() { finalized += 1 },
}

const confirmSaved = new Function("root", "copyProcess", confirmSavedFn.body)
const copyKey = new Function("root", "copyProcess", copyKeyFn.body)
const closePanel = new Function("root", "fadeIn", "fadeOut", closeFn.body)
const openPanel = new Function(
  "root", "fadeIn", "fadeOut", "Style", "keyFile", "Qt", "keyCatcher", "payloadJson",
  openFn.body
)

// First Done click without copying arms confirmation and does NOT delete.
confirmSaved(rootObj, copyProcess)
assertEqual(finalized, 0, "first Done click without copying must not delete staged key")
assertEqual(rootObj.confirmWithoutCopy, true, "first Done click without copying arms confirm state")

// Closing resets confirm state so reopening requires confirmation again.
closePanel(rootObj, noopAnim, noopAnim)
assertEqual(rootObj.confirmWithoutCopy, false, "close() resets uncopied confirm state")

// Reopening also resets confirm state.
rootObj.confirmWithoutCopy = true
openPanel(rootObj, noopAnim, noopAnim, { duration: () => 0 }, { reload() { rootObj.recoveryKey = "K7MP-4XNR-9QWT-6VBC-2HJD-8FZY" } }, { callLater() {} }, { forceActiveFocus() {} }, "{}")
assertEqual(rootObj.confirmWithoutCopy, false, "open() resets uncopied confirm state")

// Arming then clicking Copy clears confirm state.
confirmSaved(rootObj, copyProcess)
assertEqual(rootObj.confirmWithoutCopy, true, "re-armed confirm state")
copyKey(rootObj, copyProcess)
assertEqual(rootObj.confirmWithoutCopy, false, "copyKey() clears armed uncopied confirm state")
copyProcess.running = false

// Two clicks without copying calls finalizeSave() on the second click.
confirmSaved(rootObj, copyProcess)
assertEqual(finalized, 0, "still waiting for second click")
confirmSaved(rootObj, copyProcess)
assertEqual(finalized, 1, "second Done click confirms deletion without copying")

// Once copied, a single Done click finishes immediately.
rootObj.copied = true
rootObj.confirmWithoutCopy = false
confirmSaved(rootObj, copyProcess)
assertEqual(finalized, 2, "copied key finishes on first Done click")

assert(typeof i18n["recoverykey.doneConfirmButton"] === "string" && i18n["recoverykey.doneConfirmButton"].length > 0,
  "en/shell.json defines recoverykey.doneConfirmButton")
JS
