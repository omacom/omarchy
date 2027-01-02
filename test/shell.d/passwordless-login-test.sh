#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

SCRIPT="$ROOT/bin/omarchy-security-passwordless-login"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

FAKE_ROOT="$test_tmp/root"
STUBS="$test_tmp/stubs"
LOG_DIR="$test_tmp/logs"
SLOTS_DIR="$test_tmp/luks-slots"
mkdir -p "$FAKE_ROOT/etc/mkinitcpio.conf.d" "$FAKE_ROOT/etc/systemd/system" \
  "$FAKE_ROOT/var/lib/omarchy" "$FAKE_ROOT/run/lock" "$FAKE_ROOT/proc" \
  "$STUBS" "$LOG_DIR" "$SLOTS_DIR"

# Simulate a LUKS2 root device with user passphrase in slot 0.
reset_fixture() {
  rm -rf "$FAKE_ROOT" "$LOG_DIR" "$SLOTS_DIR"
  mkdir -p "$FAKE_ROOT/etc/mkinitcpio.conf.d" "$FAKE_ROOT/etc/systemd/system" \
    "$FAKE_ROOT/var/lib/omarchy" "$FAKE_ROOT/run/lock" "$FAKE_ROOT/proc" \
    "$LOG_DIR" "$SLOTS_DIR"
  printf 'user-passphrase' >"$SLOTS_DIR/0"
  printf 'cryptdevice=UUID=11111111-2222-3333-4444-555555555555:root root=/dev/mapper/root\n' >"$FAKE_ROOT/proc/cmdline"
  : >"$LOG_DIR/rebuild.log"
  : >"$LOG_DIR/cmdline.log"
  : >"$LOG_DIR/gum.log"
  : >"$LOG_DIR/refresh.log"
}

cat >"$STUBS/sudo" <<'STUB'
#!/bin/bash
exec "$@"
STUB

cat >"$STUBS/findmnt" <<'STUB'
#!/bin/bash
echo "${TEST_ROOT_SOURCE:-/dev/mapper/root}[/@]"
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
    echo "LUKS header information"
    echo "Keyslots:"
    for f in "$SLOTS_DIR"/*; do
      [[ -f $f ]] || continue
      echo "  $(basename "$f"): luks2"
    done
    ;;
  luksAddKey)
    : >"$LOG_DIR/luks-add-key-called"
    stdin_key=0
    while (($# > 2)); do
      case "$1" in
        --iter-time) shift 2 ;;
        --key-file)
          [[ $2 == "-" ]] && stdin_key=1
          shift 2
          ;;
        *) shift ;;
      esac
    done
    keyfile=$2
    [[ -f $keyfile ]] || exit 1
    if (( stdin_key )); then
      entered=$(cat)
      matched=0
      for f in "$SLOTS_DIR"/*; do
        [[ -f $f ]] || continue
        if [[ $entered == "$(<"$f")" ]]; then
          matched=1
          break
        fi
      done
      if (( matched == 0 )); then
        echo "No key available with this passphrase." >&2
        exit 2
      fi
    fi
    next=1
    while [[ -f "$SLOTS_DIR/$next" ]]; do
      next=$((next + 1))
    done
    cp "$keyfile" "$SLOTS_DIR/$next"
    ;;
  open)
    keyfile=""
    while (($#)); do
      if [[ $1 == "--key-file" ]]; then
        keyfile=$2
        shift 2
      else
        shift
      fi
    done
    for f in "$SLOTS_DIR"/*; do
      [[ -f $f ]] || continue
      if cmp -s "$keyfile" "$f"; then
        echo "Key slot $(basename "$f") unlocked."
        exit 0
      fi
    done
    exit 2
    ;;
  luksRemoveKey)
    keyfile=""
    for arg in "$@"; do
      keyfile=$arg
    done
    for f in "$SLOTS_DIR"/*; do
      [[ -f $f ]] || continue
      if cmp -s "$keyfile" "$f"; then
        rm -f "$f"
        exit 0
      fi
    done
    exit 2
    ;;
  *)
    exit 1
    ;;
esac
STUB

cat >"$STUBS/omarchy-boot-backend" <<'STUB'
#!/bin/bash
printf '%s\n' "${TEST_BOOT_BACKEND:-limine}"
STUB

cat >"$STUBS/omarchy-boot-rebuild" <<'STUB'
#!/bin/bash
echo "rebuild" >>"$LOG_DIR/rebuild.log"
[[ ${TEST_REBUILD_FAIL:-0} == "1" ]] && exit 1
exit 0
STUB

cat >"$STUBS/omarchy-boot-cmdline" <<'STUB'
#!/bin/bash
echo "$*" >>"$LOG_DIR/cmdline.log"
exit 0
STUB

cat >"$STUBS/omarchy-shell" <<'STUB'
#!/bin/bash
echo "$*" >>"$LOG_DIR/refresh.log"
exit 0
STUB

cat >"$STUBS/omarchy-hw-platform" <<'STUB'
#!/bin/bash
printf '%s\n' "${TEST_PLATFORM:-x86}"
STUB

cat >"$STUBS/gum" <<'STUB'
#!/bin/bash
sub=$1
shift
case "$sub" in
  confirm)
    exit "${TEST_GUM_CONFIRM:-0}"
    ;;
  input)
    printf '%s\n' "${TEST_PASSPHRASE:-user-passphrase}"
    ;;
  spin)
    while (($#)); do
      if [[ $1 == "--" ]]; then
        shift
        break
      fi
      shift
    done
    "$@"
    ;;
esac
STUB

chmod +x "$STUBS"/* "$SCRIPT"

run_cmd() {
  env \
    PATH="$STUBS:$PATH" \
    OMARCHY_PASSWORDLESS_LOGIN_TEST_ROOT="$FAKE_ROOT" \
    SLOTS_DIR="$SLOTS_DIR" \
    LOG_DIR="$LOG_DIR" \
    "$SCRIPT" "$@"
}

# 1. Running it turns it on, running it again turns it off
reset_fixture
run_cmd >/dev/null
run_cmd --active || fail "enabling marks passwordless login active"
[[ -f $FAKE_ROOT/crypto_keyfile.bin ]] || fail "enabling creates the keyfile"
[[ -f $FAKE_ROOT/etc/mkinitcpio.conf.d/99-omarchy-passwordless-login.conf ]] || fail "enabling writes the mkinitcpio drop-in"
[[ -f $SLOTS_DIR/1 ]] || fail "enabling enrolls LUKS key slot 1"
(( $(wc -l <"$LOG_DIR/rebuild.log") == 1 )) || fail "enabling rebuilds boot images once"

# Turning it off must work even if the loader is now unmanaged.
TEST_BOOT_BACKEND=none run_cmd >/dev/null
if run_cmd --active; then
  fail "running it again turns passwordless login off"
fi
[[ ! -e $FAKE_ROOT/crypto_keyfile.bin ]] || fail "disabling removes the keyfile"
[[ ! -e $FAKE_ROOT/etc/mkinitcpio.conf.d/99-omarchy-passwordless-login.conf ]] || fail "disabling removes the mkinitcpio drop-in"
[[ ! -e $FAKE_ROOT/var/lib/omarchy/passwordless-login ]] || fail "disabling removes the state file"
[[ ! -e $SLOTS_DIR/1 && -f $SLOTS_DIR/0 ]] || fail "disabling revokes only slot 1"
(( $(wc -l <"$LOG_DIR/rebuild.log") == 2 )) || fail "disabling rebuilds boot images"
pass "running it toggles passwordless login on and off"

# 2. A machine enabled for a number of boots by an older version still has its
# countdown unit, which may call the old name through a symlink. Its next run
# turns passwordless login off.
reset_fixture
run_cmd >/dev/null
sed -i 's/^MODE=always$/MODE=count\nREMAINING=3/' "$FAKE_ROOT/var/lib/omarchy/passwordless-login"
: >"$FAKE_ROOT/etc/systemd/system/omarchy-passwordless-login-expire.service"
run_cmd --active || fail "a counted grant from an older version is active"
ln -s "$ROOT/bin/omarchy-setup-security-passwordless-login" "$test_tmp/legacy-passwordless-login"
SCRIPT="$test_tmp/legacy-passwordless-login" run_cmd __boot-tick >/dev/null
if run_cmd --active; then
  fail "the countdown unit of an older version turns passwordless login off"
fi
[[ ! -e $FAKE_ROOT/etc/systemd/system/omarchy-passwordless-login-expire.service ]] || fail "the countdown unit is removed"
[[ ! -e $SLOTS_DIR/1 && -f $SLOTS_DIR/0 ]] || fail "the countdown unit revokes only slot 1"
pass "a counted grant from an older version ends on the next boot"

# A unit left behind without a count must not end what was since turned on.
# omarchy-iso enables through the old name with the old "always" argument.
reset_fixture
: >"$FAKE_ROOT/etc/systemd/system/omarchy-passwordless-login-expire.service"
printf 'user-passphrase' | SCRIPT="$test_tmp/legacy-passwordless-login" run_cmd __enable always >/dev/null ||
  fail "the old name still accepts __enable always"
run_cmd __boot-tick >/dev/null
run_cmd --active || fail "a leftover countdown unit leaves passwordless login on"
[[ ! -e $FAKE_ROOT/etc/systemd/system/omarchy-passwordless-login-expire.service ]] || fail "a leftover countdown unit removes itself"
pass "a leftover countdown unit does not turn off a later enable"

# 3. sd-encrypt sets and unsets rd.luks.key cmdline drop-in
reset_fixture
printf 'rd.luks.name=11111111-2222-3333-4444-555555555555=root root=/dev/mapper/root\n' >"$FAKE_ROOT/proc/cmdline"
run_cmd >/dev/null
grep -q '^set omarchy-passwordless-login rd\.luks\.key=11111111-2222-3333-4444-555555555555=/crypto_keyfile\.bin$' "$LOG_DIR/cmdline.log" ||
  fail "sd-encrypt sets rd.luks.key kernel parameter" "$(<"$LOG_DIR/cmdline.log")"
run_cmd --disable >/dev/null
grep -q '^unset omarchy-passwordless-login$' "$LOG_DIR/cmdline.log" ||
  fail "sd-encrypt unsets rd.luks.key kernel parameter on disable" "$(<"$LOG_DIR/cmdline.log")"
pass "sd-encrypt configures and clears rd.luks.key cmdline drop-ins"

# 4. Rollback when omarchy-boot-rebuild fails during enable
reset_fixture
if TEST_REBUILD_FAIL=1 run_cmd >/dev/null 2>&1; then
  fail "enable fails when omarchy-boot-rebuild fails"
fi
[[ ! -e $FAKE_ROOT/crypto_keyfile.bin ]] || fail "rollback removes keyfile"
[[ ! -e $FAKE_ROOT/etc/mkinitcpio.conf.d/99-omarchy-passwordless-login.conf ]] || fail "rollback removes mkinitcpio drop-in"
[[ ! -e $FAKE_ROOT/var/lib/omarchy/passwordless-login ]] || fail "rollback removes state file"
[[ ! -e $SLOTS_DIR/1 && -f $SLOTS_DIR/0 ]] || fail "rollback revokes enrolled key slot and preserves slot 0"
pass "failed boot-image rebuild rolls back LUKS slot and all files"

reset_fixture
if TEST_BOOT_BACKEND=none run_cmd >"$LOG_DIR/unsupported-backend.log" 2>&1; then
  fail "enable refuses a machine without a managed boot loader"
fi
grep -q 'requires a boot loader' "$LOG_DIR/unsupported-backend.log" ||
  fail "enable explains why the boot loader is unsupported"
[[ ! -e $FAKE_ROOT/crypto_keyfile.bin && ! -e $LOG_DIR/luks-add-key-called && ! -s $LOG_DIR/rebuild.log ]] ||
  fail "enable rejects an unmanaged boot loader before enrolling a key or rebuilding"
pass "enable rejects an unmanaged boot loader before changing the disk"

# 5. Refuses to revoke the last remaining LUKS key slot
reset_fixture
run_cmd >/dev/null
rm -f "$SLOTS_DIR/0"
if run_cmd --disable >/dev/null 2>&1; then
  fail "disable refuses to remove the last remaining LUKS slot"
fi
[[ -f $SLOTS_DIR/1 ]] || fail "last remaining LUKS slot stays intact"
pass "disable refuses to revoke the last remaining LUKS key slot"

# 6. Rejects non-LUKS root drives and unmanaged /crypto_keyfile.bin
reset_fixture
if TEST_UNENCRYPTED=1 run_cmd >/dev/null 2>&1; then
  fail "non-LUKS root drive is rejected"
fi
[[ ! -e $FAKE_ROOT/crypto_keyfile.bin ]] || fail "non-LUKS rejection writes no keyfile"

reset_fixture
printf 'existing-custom-key' >"$FAKE_ROOT/crypto_keyfile.bin"
if run_cmd >/dev/null 2>&1; then
  fail "existing unmanaged /crypto_keyfile.bin is not overwritten"
fi
[[ $(<"$FAKE_ROOT/crypto_keyfile.bin") == "existing-custom-key" ]] || fail "unmanaged keyfile content stays untouched"
pass "rejects non-LUKS root drives and preserves unmanaged /crypto_keyfile.bin"

# 7. Wrong disk passphrase fails cleanly and rolls back the keyfile
reset_fixture
wrong_err=$(TEST_PASSPHRASE="wrong-password" run_cmd 2>&1) && fail "wrong disk passphrase fails" || true
[[ $wrong_err == *"No key available with this passphrase."* ]] || fail "wrong passphrase prints cryptsetup error" "$wrong_err"
[[ ! -e $FAKE_ROOT/crypto_keyfile.bin && ! -e $SLOTS_DIR/1 ]] || fail "wrong passphrase rolls back keyfile and adds no slot"
pass "wrong disk passphrase prints error and rolls back cleanly"

# 8. Enable and disable push indicator refreshes, disable explains what it is
# doing before prompting, and the bar indicator routes active clicks to
# --disable and inactive clicks to setup.
reset_fixture
run_cmd >/dev/null
grep -qxF -- "-q omarchy.indicators refresh" "$LOG_DIR/refresh.log" ||
  fail "enabling refreshes the bar indicator" "$(<"$LOG_DIR/refresh.log")"
: >"$LOG_DIR/refresh.log"
disable_out=$(run_cmd --disable)
[[ $disable_out == "Disabling passwordless login..."$'\n'* ]] ||
  fail "--disable prints a status line before prompting" "$disable_out"
grep -qxF -- "-q omarchy.indicators refresh" "$LOG_DIR/refresh.log" ||
  fail "disabling refreshes the bar indicator" "$(<"$LOG_DIR/refresh.log")"
pass "enable and disable push bar indicator refreshes"

# 9. Missing or replaced keyfile refuses to finish disabling while its LUKS
# slot is still enabled, keeps state intact, and completes once the slot is
# manually killed.
reset_fixture
run_cmd >/dev/null
rm -f "$FAKE_ROOT/crypto_keyfile.bin"
missing_err=$(run_cmd --disable 2>&1) && fail "disable fails when keyfile is missing and slot is still enabled" || true
[[ $missing_err == *"sudo cryptsetup luksKillSlot /dev/nvme0n1p2 1"* ]] ||
  fail "missing-keyfile error prints manual luksKillSlot recovery command" "$missing_err"
run_cmd --active || fail "state stays active when enrolled slot could not be revoked"
[[ -f $FAKE_ROOT/var/lib/omarchy/passwordless-login ]] || fail "state file is preserved until slot is revoked"

# Same if keyfile was replaced with unrelated bytes while slot 1 is still active.
printf 'wrong-keyfile-bytes' >"$FAKE_ROOT/crypto_keyfile.bin"
mismatch_err=$(run_cmd --disable 2>&1) && fail "disable fails when keyfile does not match still-enabled slot" || true
[[ $mismatch_err == *"sudo cryptsetup luksKillSlot /dev/nvme0n1p2 1"* ]] ||
  fail "mismatched-keyfile error prints manual luksKillSlot recovery command" "$mismatch_err"
run_cmd --active || fail "state stays active when mismatched keyfile left slot enabled"

# Once the user kills slot 1 manually, --disable finishes cleanup cleanly.
rm -f "$SLOTS_DIR/1" "$FAKE_ROOT/crypto_keyfile.bin"
run_cmd --disable >/dev/null
if run_cmd --active; then
  fail "disable succeeds after manual slot revocation"
fi
[[ ! -e $FAKE_ROOT/var/lib/omarchy/passwordless-login ]] || fail "state file is cleared once slot is confirmed gone"
pass "missing or replaced keyfile refuses to clear state until the enrolled LUKS slot is revoked"

# 10. Dual cryptdevice= + rd.luks.* cmdline resolves the active hook from
# mkinitcpio config without tripping on comments or overridden HOOKS.
reset_fixture
printf 'cryptdevice=UUID=11111111-2222-3333-4444-555555555555:root rd.luks.name=11111111-2222-3333-4444-555555555555=root rd.luks.options=discard root=/dev/mapper/root\n' >"$FAKE_ROOT/proc/cmdline"
cat >"$FAKE_ROOT/etc/mkinitcpio.conf" <<'CONF'
HOOKS=(base systemd autodetect microcode modconf kms keyboard sd-vconsole block sd-encrypt filesystems fsck)
CONF
cp "$ROOT/etc/mkinitcpio.conf.d/00-omarchy-hooks.conf" "$FAKE_ROOT/etc/mkinitcpio.conf.d/"
run_cmd >/dev/null
run_cmd --active || fail "dual cmdline with busybox encrypt enables passwordless login"
[[ ! -s $LOG_DIR/cmdline.log ]] ||
  fail "dual cmdline with busybox encrypt does not write rd.luks.key cmdline" "$(<"$LOG_DIR/cmdline.log")"

reset_fixture
printf 'cryptdevice=UUID=11111111-2222-3333-4444-555555555555:root rd.luks.name=11111111-2222-3333-4444-555555555555=root root=/dev/mapper/root\n' >"$FAKE_ROOT/proc/cmdline"
cat >"$FAKE_ROOT/etc/mkinitcpio.conf" <<'CONF'
HOOKS=(base systemd autodetect microcode modconf kms keyboard sd-vconsole block sd-encrypt filesystems fsck)
CONF
run_cmd >/dev/null
run_cmd --active || fail "dual cmdline with sd-encrypt hook enables passwordless login"
grep -q '^set omarchy-passwordless-login rd\.luks\.key=11111111-2222-3333-4444-555555555555=/crypto_keyfile\.bin$' "$LOG_DIR/cmdline.log" ||
  fail "dual cmdline with sd-encrypt hook sets rd.luks.key kernel parameter" "$(<"$LOG_DIR/cmdline.log")"

reset_fixture
printf 'root=/dev/mapper/root\n' >"$FAKE_ROOT/proc/cmdline"
cp "$ROOT/etc/mkinitcpio.conf.d/00-omarchy-hooks.conf" "$FAKE_ROOT/etc/mkinitcpio.conf.d/"
run_cmd >/dev/null
run_cmd --active || fail "mkinitcpio fallback enables passwordless login"
[[ ! -s $LOG_DIR/cmdline.log ]] ||
  fail "mkinitcpio fallback with encrypt hook does not write rd.luks.key cmdline" "$(<"$LOG_DIR/cmdline.log")"
pass "dual cmdline and mkinitcpio fallback resolve active encrypt vs sd-encrypt hook"

run_node_test <<'JS'
const fs = require('fs')
const indicator = fs.readFileSync(path.join(root, 'shell/plugins/bar/indicators/PasswordlessLogin.qml'), 'utf8')
const press = new Function('root', indicator.match(/onPressed: function\(\) \{([\s\S]*?)\n  \}/)[1])
const launched = []
const button = { granted: true, bar: { run: command => launched.push(command) } }
press(button)
assertDeepEqual(
  launched,
  ['omarchy-launch-floating-terminal-with-presentation omarchy-security-passwordless-login --disable'],
  'active indicator click opens disable flow'
)
launched.length = 0
button.granted = false
press(button)
assertDeepEqual(
  launched,
  [],
  'inactive indicator click does not open enable flow'
)
JS
