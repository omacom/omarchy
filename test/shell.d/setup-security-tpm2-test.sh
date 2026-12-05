#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

SCRIPT="$ROOT/bin/omarchy-setup-security-tpm2"
HW_TPM2="$ROOT/bin/omarchy-hw-tpm2"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

# 1. omarchy-hw-tpm2 detects TPM 2.0 resource manager nodes without opening them.
hw_tmp="$test_tmp/hw"
mkdir -p "$hw_tmp/sys/class/tpmrm" "$hw_tmp/dev"
if OMARCHY_TPMRM_CLASS_PATH="$hw_tmp/sys/class/tpmrm" OMARCHY_DEV_PATH="$hw_tmp/dev" "$HW_TPM2"; then
  fail "omarchy-hw-tpm2 returns false when no tpmrm device exists"
fi
touch "$hw_tmp/sys/class/tpmrm/tpmrm0"
OMARCHY_TPMRM_CLASS_PATH="$hw_tmp/sys/class/tpmrm" OMARCHY_DEV_PATH="$hw_tmp/dev" "$HW_TPM2" ||
  fail "omarchy-hw-tpm2 returns true when sysfs tpmrm0 exists"
rm -f "$hw_tmp/sys/class/tpmrm/tpmrm0"
touch "$hw_tmp/dev/tpmrm0"
OMARCHY_TPMRM_CLASS_PATH="$hw_tmp/sys/class/tpmrm" OMARCHY_DEV_PATH="$hw_tmp/dev" "$HW_TPM2" ||
  fail "omarchy-hw-tpm2 returns true when /dev/tpmrm0 exists"
pass "omarchy-hw-tpm2 detects TPM 2.0 resource manager nodes accurately"

# 2. Setup wizard & privileged operations under OMARCHY_SECURITY_TPM2_TEST_ROOT.
FAKE_ROOT="$test_tmp/root"
STUBS="$test_tmp/stubs"
LOG_DIR="$test_tmp/logs"
LUKS_DIR="$test_tmp/luks"
mkdir -p "$STUBS"

set_secure_boot() {
  local val=$1
  local efivar="$FAKE_ROOT/sys/firmware/efi/efivars/SecureBoot-8be4df61-93ca-11d2-aa0d-00e098032b8c"
  mkdir -p "${efivar%/*}"
  if [[ -z $val ]]; then
    rm -f "$efivar"
  else
    printf '\x06\x00\x00\x00\x0'"$val" >"$efivar"
  fi
}

reset_fixture() {
  rm -rf "$FAKE_ROOT" "$LOG_DIR" "$LUKS_DIR"
  mkdir -p "$FAKE_ROOT/etc/mkinitcpio.conf.d" "$FAKE_ROOT/var/lib/omarchy" \
    "$FAKE_ROOT/run/lock" "$FAKE_ROOT/proc" "$FAKE_ROOT/sys/class/tpmrm" \
    "$FAKE_ROOT/dev" "$FAKE_ROOT/sys/firmware/efi/efivars" \
    "$LOG_DIR" "$LUKS_DIR/slots" "$LUKS_DIR/tokens"
  touch "$FAKE_ROOT/sys/class/tpmrm/tpmrm0" "$FAKE_ROOT/dev/tpmrm0"
  printf 'my-disk-passphrase' >"$LUKS_DIR/slots/0"
  printf '2\n' >"$LUKS_DIR/version"
  printf 'cryptdevice=UUID=11111111-2222-3333-4444-555555555555:root root=/dev/mapper/root\n' >"$FAKE_ROOT/proc/cmdline"
  set_secure_boot 1
  : >"$LOG_DIR/rebuild.log"
  : >"$LOG_DIR/cmdline.log"
  : >"$LOG_DIR/enroll.log"
  : >"$LOG_DIR/gum-choose.log"
  rm -f "$LOG_DIR/input-idx"
}

cat >"$STUBS/sudo" <<'STUB'
#!/bin/bash
if [[ ${1:-} == "-v" ]]; then
  exit 0
fi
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
    if [[ ${1:-} == "--dump-json-metadata" ]]; then
      [[ ${TEST_LUKS_DUMP_FAIL:-0} == "1" ]] && exit 1
      if [[ -n ${TEST_LUKS_DUMP_FAIL_AFTER:-} ]]; then
        count_file="$LOG_DIR/luks-dump-count"
        n=0
        [[ -f $count_file ]] && n=$(<"$count_file")
        n=$((n + 1))
        echo "$n" >"$count_file"
        (( n > TEST_LUKS_DUMP_FAIL_AFTER )) && exit 1
      fi
      echo '{'
      echo '  "keyslots":{'
      first=1
      for f in "$LUKS_DIR/slots"/*; do
        [[ -f $f ]] || continue
        (( first )) || echo ','
        first=0
        printf '    "%s":{"type":"luks2"}' "$(basename "$f")"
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
    ver=$(cat "$LUKS_DIR/version")
    echo "LUKS header information"
    echo "Version:       	$ver"
    echo "Keyslots:"
    for f in "$LUKS_DIR/slots"/*; do
      [[ -f $f ]] || continue
      echo "  $(basename "$f"): luks2"
    done
    echo "Tokens:"
    for f in "$LUKS_DIR/tokens"/*; do
      [[ -f $f ]] || continue
      echo "  $(basename "$f"): systemd-tpm2"
    done
    ;;
  open)
    entered=$(cat)
    for f in "$LUKS_DIR/slots"/*; do
      [[ -f $f ]] || continue
      if [[ $entered == "$(<"$f")" ]]; then
        echo "Key slot $(basename "$f") unlocked."
        exit 0
      fi
    done
    echo "No key available with this passphrase." >&2
    exit 2
    ;;
  token)
    sub=$1
    shift
    case "$sub" in
      import)
        payload=$(cat)
        tok=0
        while [[ -e $LUKS_DIR/tokens/$tok ]]; do
          tok=$((tok + 1))
        done
        printf '    "%s":%s\n' "$tok" "$payload" >"$LUKS_DIR/tokens/$tok"
        exit 0
        ;;
      remove)
        tid=""
        while (($#)); do
          if [[ $1 == "--token-id" ]]; then
            tid=$2
            shift 2
          else
            shift
          fi
        done
        [[ -n $tid ]] && rm -f "$LUKS_DIR/tokens/$tid"
        exit 0
        ;;
    esac
    exit 1
    ;;
  *)
    exit 1
    ;;
esac
STUB

cat >"$STUBS/systemd-cryptenroll" <<'STUB'
#!/bin/bash
set -euo pipefail
if [[ ${1:-} == "--help" ]]; then
  if [[ ${TEST_OLD_SYSTEMD:-0} == "1" ]]; then
    echo "     --tpm2-with-pin=BOOL                    Whether to require entering a PIN"
  else
    echo "     --tpm2-with-pin=BOOL|direct             Whether to require entering a PIN"
    echo "     --tpm2-seal-key-handle=HANDLE           Specify handle of key to use for sealing"
  fi
  exit 0
fi

echo "$*" >>"$LOG_DIR/enroll.log"

wipe=""
pcrs=""
enroll=0
for arg in "$@"; do
  case "$arg" in
    --wipe-slot=*) wipe=${arg#--wipe-slot=} ;;
    --tpm2-pcrs=*) pcrs=${arg#--tpm2-pcrs=} ;;
    --tpm2-device=*) enroll=1 ;;
  esac
done

if (( enroll )); then
  [[ -n ${CREDENTIALS_DIRECTORY:-} ]] || { echo "missing CREDENTIALS_DIRECTORY" >&2; exit 1; }
  pass=$(<"$CREDENTIALS_DIRECTORY/cryptenroll.passphrase")
  pin=$(<"$CREDENTIALS_DIRECTORY/cryptenroll.new-tpm2-pin")
  printf '%s|%s' "$pass" "$pin" >"$LOG_DIR/last-creds"
  [[ -f $LUKS_DIR/slots/0 && $pass == "$(<"$LUKS_DIR/slots/0")" ]] || {
    echo "wrong passphrase" >&2
    exit 1
  }

  next=1
  while [[ -e $LUKS_DIR/slots/$next ]]; do
    next=$((next + 1))
  done

  if [[ $wipe == "tpm2" ]]; then
    for tf in "$LUKS_DIR/tokens"/*; do
      [[ -f $tf ]] || continue
      old_slot=$(sed -n 's/.*"\([0-9][0-9]*\)".*/\1/p' "$tf" | sed -n '2p')
      rm -f "$tf" "$LUKS_DIR/slots/$old_slot"
    done
  fi

  printf 'tpm2-sealed-%s\n' "$pin" >"$LUKS_DIR/slots/$next"
  pcr_json=""
  if [[ -n $pcrs ]]; then
    pcr_json=${pcrs//+/,}
  fi
  tok=0
  while [[ -e $LUKS_DIR/tokens/$tok ]]; do
    tok=$((tok + 1))
  done
  cat >"$LUKS_DIR/tokens/$tok" <<EOF
    "$tok":{
      "type":"systemd-tpm2",
      "keyslots":[
        "$next"
      ],
      "tpm2-pcrs":[$pcr_json],
      "tpm2-pin":true
    }
EOF
  echo "New TPM2 token enrolled as key slot $next."
  exit 0
fi

if [[ $wipe == "tpm2" ]]; then
  for tf in "$LUKS_DIR/tokens"/*; do
    [[ -f $tf ]] || continue
    old_slot=$(sed -n 's/.*"\([0-9][0-9]*\)".*/\1/p' "$tf" | sed -n '2p')
    rm -f "$tf" "$LUKS_DIR/slots/$old_slot"
  done
  exit 0
elif [[ $wipe =~ ^[0-9]+$ ]]; then
  rm -f "$LUKS_DIR/slots/$wipe"
  for tf in "$LUKS_DIR/tokens"/*; do
    [[ -f $tf ]] || continue
    if awk '/"keyslots"/,/\]/' "$tf" | grep -q "\"$wipe\""; then
      rm -f "$tf"
    fi
  done
  exit 0
fi

exit 1
STUB

cat >"$STUBS/omarchy-boot-backend" <<'STUB'
#!/bin/bash
printf '%s\n' "${TEST_BOOT_BACKEND:-systemd-boot}"
STUB

cat >"$STUBS/omarchy-boot-rebuild" <<'STUB'
#!/bin/bash
echo "rebuild" >>"$LOG_DIR/rebuild.log"
[[ ${TEST_REBUILD_FAIL:-0} == "1" ]] && exit 1
exit 0
STUB

cat >"$STUBS/omarchy-boot-cmdline" <<'STUB'
#!/bin/bash
action=$1
group=$2
shift 2
case "$action" in
  get)
    [[ -f "$LOG_DIR/cmdline.$group" ]] && cat "$LOG_DIR/cmdline.$group"
    ;;
  set)
    echo "set $group $*" >>"$LOG_DIR/cmdline.log"
    printf '%s\n' "$*" >"$LOG_DIR/cmdline.$group"
    ;;
  unset)
    echo "unset $group" >>"$LOG_DIR/cmdline.log"
    rm -f "$LOG_DIR/cmdline.$group"
    ;;
esac
exit 0
STUB

cat >"$STUBS/gum" <<'STUB'
#!/bin/bash
sub=$1
shift
case "$sub" in
  choose)
    while (($#)); do
      if [[ $1 == "--header" ]]; then
        shift 2
      else
        printf '%s\n' "$1" >>"$LOG_DIR/gum-choose.log"
        shift
      fi
    done
    printf '%s\n' "${TEST_GUM_CHOICE:-Cancel}"
    ;;
  confirm)
    exit "${TEST_GUM_CONFIRM:-0}"
    ;;
  input)
    printf '%s\n' "${TEST_PASSPHRASE:-my-disk-passphrase}"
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

chmod +x "$STUBS"/*

run_cmd() {
  env \
    PATH="$STUBS:$PATH" \
    OMARCHY_SECURITY_TPM2_TEST_ROOT="$FAKE_ROOT" \
    LUKS_DIR="$LUKS_DIR" \
    LOG_DIR="$LOG_DIR" \
    "$SCRIPT" "$@"
}

# 2a. Enrollment with Secure Boot ON binds PCR 7, uses --tpm2-with-pin=direct,
# passes the same disk passphrase via CREDENTIALS_DIRECTORY (never argv),
# writes mkinitcpio drop-in, and rebuilds boot images.
reset_fixture
run_cmd >/dev/null
run_cmd --active || fail "enroll activates TPM2 state"
grep -q -- '--tpm2-pcrs=7' "$LOG_DIR/enroll.log" || fail "Secure Boot ON binds PCR 7" "$(<"$LOG_DIR/enroll.log")"
grep -q -- '--tpm2-with-pin=direct' "$LOG_DIR/enroll.log" || fail "systemd 262+ uses --tpm2-with-pin=direct" "$(<"$LOG_DIR/enroll.log")"
if grep -q 'my-disk-passphrase' "$LOG_DIR/enroll.log"; then
  fail "passphrase must never appear in systemd-cryptenroll argv" "$(<"$LOG_DIR/enroll.log")"
fi
[[ $(<"$LOG_DIR/last-creds") == "my-disk-passphrase|my-disk-passphrase" ]] ||
  fail "same disk passphrase passed as both passphrase and TPM2 pin"
[[ -z $(find "$FAKE_ROOT/run" -maxdepth 1 -name '.omarchy-tpm2-cred.*') ]] ||
  fail "credential temp dir is cleaned up after enrollment"
[[ -f $FAKE_ROOT/etc/mkinitcpio.conf.d/99-omarchy-security-tpm2.conf ]] ||
  fail "writes mkinitcpio drop-in for encrypt hook"
grep -q 'libcryptsetup-token-systemd-tpm2.so' "$FAKE_ROOT/etc/mkinitcpio.conf.d/99-omarchy-security-tpm2.conf" ||
  fail "drop-in includes systemd-tpm2 token plugin"
grep -q '^PCRS=7$' "$FAKE_ROOT/var/lib/omarchy/tpm2" || fail "state records PCR 7"
[[ -f $LUKS_DIR/slots/0 && -f $LUKS_DIR/slots/1 ]] || fail "keeps Keyslot 0 intact alongside TPM2 slot"
(( $(wc -l <"$LOG_DIR/rebuild.log") == 1 )) || fail "enroll rebuilds boot images once"
pass "Secure Boot ON enrolls disk passphrase with PCR 7 via CREDENTIALS_DIRECTORY and rebuilds boot images"

reset_fixture
OMARCHY_TPM2_ECC_SRK_HANDLE=0x81000009 run_cmd >/dev/null
grep -q -- '--tpm2-seal-key-handle=0x81000009' "$LOG_DIR/enroll.log" ||
  fail "uses persistent ECC P-256 SRK handle when available" "$(<"$LOG_DIR/enroll.log")"
pass "uses persistent ECC P-256 SRK handle when available"

# 2b. Enrollment with Secure Boot OFF binds empty PCRs, and older systemd uses yes.
reset_fixture
set_secure_boot 0
out=$(TEST_OLD_SYSTEMD=1 run_cmd)
[[ $out == *"Secure Boot is off"* && $out == *"Setup > Security > Secure Boot"* ]] ||
  fail "Secure Boot OFF explains PCR 7 omission" "$out"
grep -q -- '--tpm2-pcrs= ' "$LOG_DIR/enroll.log" || fail "Secure Boot OFF passes empty --tpm2-pcrs=" "$(<"$LOG_DIR/enroll.log")"
grep -q -- '--tpm2-with-pin=yes' "$LOG_DIR/enroll.log" || fail "older systemd uses --tpm2-with-pin=yes" "$(<"$LOG_DIR/enroll.log")"
grep -q '^PCRS=$' "$FAKE_ROOT/var/lib/omarchy/tpm2" || fail "state records empty PCR policy"
pass "Secure Boot OFF enrolls empty PCR policy and older systemd uses --tpm2-with-pin=yes"

# 2c. --sync rotates only Omarchy's TPM2 slot with updated passphrase & PCR 7
# without rebuilding when mkinitcpio drop-in is unchanged, leaving unrelated
# user TPM2 slots (both non-PIN slot 5 and user-created PIN slot 6) untouched.
printf 'user-tpm2-slot\n' >"$LUKS_DIR/slots/5"
cat >"$LUKS_DIR/tokens/5" <<'EOF'
    "5":{
      "type":"systemd-tpm2",
      "keyslots":["5"],
      "tpm2-pcrs":[0,7],
      "tpm2-pin":false
    }
EOF
printf 'user-tpm2-pin-slot\n' >"$LUKS_DIR/slots/6"
cat >"$LUKS_DIR/tokens/6" <<'EOF'
    "6":{
      "type":"systemd-tpm2",
      "keyslots":["6"],
      "tpm2-pcrs":[7],
      "tpm2-pin":true
    }
EOF
set_secure_boot 1
printf 'rotated-passphrase' >"$LUKS_DIR/slots/0"
printf 'rotated-passphrase\0' | run_cmd --sync >/dev/null
grep -q -- '--wipe-slot=1 ' "$LOG_DIR/enroll.log" ||
  fail "--sync retires only the prior Omarchy-managed TPM2 slot" "$(<"$LOG_DIR/enroll.log")"
[[ $(<"$LOG_DIR/last-creds") == "rotated-passphrase|rotated-passphrase" ]] ||
  fail "--sync seals the rotated passphrase"
grep -q '^PCRS=7$' "$FAKE_ROOT/var/lib/omarchy/tpm2" || fail "--sync updates PCR policy"
[[ -f $LUKS_DIR/slots/0 && -f $LUKS_DIR/slots/2 && ! -e $LUKS_DIR/slots/1 && -f $LUKS_DIR/slots/5 && -f $LUKS_DIR/slots/6 ]] ||
  fail "--sync replaces old Omarchy TPM2 slot while keeping Keyslot 0 and unrelated slots 5 & 6"
(( $(wc -l <"$LOG_DIR/rebuild.log") == 1 )) || fail "--sync skips rebuild when drop-in is unchanged"
pass "--sync rotates only Omarchy-managed TPM2 slot and preserves unrelated TPM2 PIN and non-PIN slots"

# 2d. --off wipes only Omarchy's TPM2 slot, keeps Keyslot 0 & slots 5/6, cleans up, rebuilds.
if TEST_LUKS_DUMP_FAIL=1 run_cmd --disable >/dev/null 2>&1; then
  fail "--disable must fail when LUKS header cannot be read to verify revocation"
fi
[[ -f $FAKE_ROOT/var/lib/omarchy/tpm2 ]] || fail "failed header read preserves state file"
run_cmd --off >/dev/null
if run_cmd --active; then
  fail "--off clears active state"
fi
[[ -f $LUKS_DIR/slots/0 && ! -e $LUKS_DIR/slots/2 && -f $LUKS_DIR/slots/5 && -f $LUKS_DIR/tokens/5 && -f $LUKS_DIR/slots/6 && -f $LUKS_DIR/tokens/6 ]] ||
  fail "--off wipes only Omarchy's TPM2 slot and preserves Keyslot 0 and unrelated slots 5 & 6"
[[ ! -e $FAKE_ROOT/etc/mkinitcpio.conf.d/99-omarchy-security-tpm2.conf && ! -e $FAKE_ROOT/var/lib/omarchy/tpm2 ]] ||
  fail "--off deletes mkinitcpio drop-in and state file"
(( $(wc -l <"$LOG_DIR/rebuild.log") == 2 )) || fail "--off rebuilds boot images"
pass "--off verifies revocation, wipes only Omarchy's TPM2 slot, and rebuilds boot images"

# 2e. sd-encrypt preserves systemd rd.luks.options precedence (UUID > crypttab > global);
# dual cryptdevice + rd.luks.name with busybox encrypt HOOKS selects encrypt.
reset_fixture
printf 'rd.luks.name=11111111-2222-3333-4444-555555555555=root rd.luks.options=discard,tries=3 root=/dev/mapper/root\n' >"$FAKE_ROOT/proc/cmdline"
run_cmd >/dev/null
run_cmd --active || fail "sd-encrypt --active returns true after enroll"
grep -qx 'set omarchy-security-tpm2 rd.luks.options=11111111-2222-3333-4444-555555555555=discard,tries=3,tpm2-device=auto' "$LOG_DIR/cmdline.log" ||
  fail "sd-encrypt preserves global rd.luks.options containing = alongside tpm2-device=auto" "$(<"$LOG_DIR/cmdline.log")"
[[ ! -e $FAKE_ROOT/etc/mkinitcpio.conf.d/99-omarchy-security-tpm2.conf ]] || fail "sd-encrypt does not write encrypt drop-in"

# UUID-scoped rd.luks.options overrides global rd.luks.options (does not union global discard).
reset_fixture
printf 'rd.luks.name=11111111-2222-3333-4444-555555555555=root rd.luks.options=discard rd.luks.options=11111111-2222-3333-4444-555555555555=tries=3 root=/dev/mapper/root\n' >"$FAKE_ROOT/proc/cmdline"
run_cmd >/dev/null
grep -qx 'set omarchy-security-tpm2 rd.luks.options=11111111-2222-3333-4444-555555555555=tries=3,tpm2-device=auto' "$LOG_DIR/cmdline.log" ||
  fail "UUID-scoped rd.luks.options takes precedence over global rd.luks.options" "$(<"$LOG_DIR/cmdline.log")"
# Simulated root snapshot rollback: state file rolled back to KEY_SLOT=1 while
# the live LUKS2 header now holds Omarchy-owned slot 2 (marked with omarchy-tpm2)
# plus unrelated non-PIN slot 5 and user-created PIN slot 6.
# --disable must revoke slot 2 and preserve both slots 5 & 6.
rm -f "$LUKS_DIR/slots/1" "$LUKS_DIR/tokens/0" "$LUKS_DIR/tokens/1"
printf 'tpm2-sealed-new\n' >"$LUKS_DIR/slots/2"
cat >"$LUKS_DIR/tokens/2" <<'EOF'
    "2":{
      "type":"systemd-tpm2",
      "keyslots":["2"],
      "tpm2-pcrs":[7],
      "tpm2-pin":true
    }
EOF
cat >"$LUKS_DIR/tokens/3" <<'EOF'
    "3":{
      "type":"omarchy-tpm2",
      "keyslots":["2"]
    }
EOF
printf 'user-tpm2-slot\n' >"$LUKS_DIR/slots/5"
cat >"$LUKS_DIR/tokens/5" <<'EOF'
    "5":{
      "type":"systemd-tpm2",
      "keyslots":["5"],
      "tpm2-pcrs":[0,7],
      "tpm2-pin":false
    }
EOF
printf 'user-tpm2-pin-slot\n' >"$LUKS_DIR/slots/6"
cat >"$LUKS_DIR/tokens/6" <<'EOF'
    "6":{
      "type":"systemd-tpm2",
      "keyslots":["6"],
      "tpm2-pcrs":[7],
      "tpm2-pin":true
    }
EOF
cat >"$FAKE_ROOT/var/lib/omarchy/tpm2" <<'EOF'
DEVICE_UUID=11111111-2222-3333-4444-555555555555
KEY_SLOT=1
PCRS=7
INITRAMFS_HOOK=sd-encrypt
EOF
run_cmd --disable >/dev/null
[[ ! -e $LUKS_DIR/slots/1 && ! -e $LUKS_DIR/slots/2 && -f $LUKS_DIR/slots/5 && -f $LUKS_DIR/slots/6 && ! -e $FAKE_ROOT/var/lib/omarchy/tpm2 ]] ||
  fail "--disable revokes Omarchy-owned slot 2 after a snapshot rollback while preserving slots 5 & 6"

# Re-enroll and verify failed rebuild rollback + failed disable retry.
run_cmd >/dev/null
printf 'rd.luks.name=11111111-2222-3333-4444-555555555555=root rd.luks.options=11111111-2222-3333-4444-555555555555=discard,tries=4 root=/dev/mapper/root\n' >"$FAKE_ROOT/proc/cmdline"
if printf 'my-disk-passphrase\0' | TEST_REBUILD_FAIL=1 run_cmd --sync >/dev/null 2>&1; then
  fail "sd-encrypt re-enroll returns error when rebuild fails"
fi
grep -qx 'KEY_SLOT=1' "$FAKE_ROOT/var/lib/omarchy/tpm2" ||
  fail "failed re-enroll rebuild rolls back to the intact prior slot" "$(<"$FAKE_ROOT/var/lib/omarchy/tpm2")"
[[ -f $LUKS_DIR/slots/1 && ! -e $LUKS_DIR/slots/2 ]] ||
  fail "failed re-enroll rebuild wipes only the newly enrolled slot and preserves slot 1"
# Failed rebuild on --disable preserves state so a retry finishes the rebuild.
if TEST_REBUILD_FAIL=1 run_cmd --disable >/dev/null 2>&1; then
  fail "--disable returns error when rebuild fails"
fi
[[ -f $FAKE_ROOT/var/lib/omarchy/tpm2 ]] || fail "failed --disable rebuild preserves state file for retry"
rebuilds_before=$(wc -l <"$LOG_DIR/rebuild.log")
run_cmd --disable >/dev/null
(( $(wc -l <"$LOG_DIR/rebuild.log") == rebuilds_before + 1 )) || fail "retrying --disable reruns boot rebuild"
[[ ! -e $FAKE_ROOT/var/lib/omarchy/tpm2 ]] || fail "retried --disable deletes state file after rebuild succeeds"
grep -qx 'unset omarchy-security-tpm2' "$LOG_DIR/cmdline.log" || fail "sd-encrypt unsets cmdline on disable" "$(<"$LOG_DIR/cmdline.log")"

reset_fixture
printf 'HOOKS=(base udev block omarchy-splash encrypt filesystems)\n' >"$FAKE_ROOT/etc/mkinitcpio.conf"
printf 'cryptdevice=PARTUUID=aaaa:root root=/dev/mapper/root rd.luks.name=11111111-2222-3333-4444-555555555555=root\n' >"$FAKE_ROOT/proc/cmdline"
run_cmd >/dev/null
[[ -f $FAKE_ROOT/etc/mkinitcpio.conf.d/99-omarchy-security-tpm2.conf ]] ||
  fail "dual cmdline with encrypt HOOKS writes mkinitcpio drop-in"
grep -q '^INITRAMFS_HOOK=encrypt$' "$FAKE_ROOT/var/lib/omarchy/tpm2" ||
  fail "dual cmdline with encrypt HOOKS records encrypt"

# Verify generated drop-in follows /sys/class/tpm/tpm*/device/driver/module for modular TPM drivers.
sys_tmp="$test_tmp/sys-tpm"
mkdir -p "$sys_tmp/sys/class/tpm/tpm0/device/driver" "$sys_tmp/modules/tpm_tis_spi"
ln -s "$sys_tmp/modules/tpm_tis_spi" "$sys_tmp/sys/class/tpm/tpm0/device/driver/module"
resolved_mods=$(
  HOOKS=(base udev encrypt filesystems)
  MODULES=()
  BINARIES=()
  modinfo() { echo "/usr/lib/modules/test/tpm_tis_spi.ko.zst"; }
  dropin_patched="$test_tmp/dropin-sys.conf"
  sed "s|/sys/class/|$sys_tmp/sys/class/|g" "$FAKE_ROOT/etc/mkinitcpio.conf.d/99-omarchy-security-tpm2.conf" >"$dropin_patched"
  # shellcheck disable=SC1090
  source "$dropin_patched"
  printf '%s\n' "${MODULES[*]:-}"
)
[[ " $resolved_mods " == *" tpm_tis_spi "* ]] ||
  fail "mkinitcpio drop-in resolves modular TPM driver through /sys/class/tpm/tpm*/device/driver/module" "$resolved_mods"

reset_fixture
printf 'HOOKS=(base udev plymouth block encrypt filesystems)\n' >"$FAKE_ROOT/etc/mkinitcpio.conf"
if run_cmd >/dev/null 2>&1; then
  fail "rejects legacy plymouth encrypt setup that cannot run default/splash/answer"
fi
pass "hook detection handles sd-encrypt option merge, TPM driver discovery, and legacy plymouth rejection"

# 2f. Prerequisites, conflict, rollback, and last-keyslot safety checks.
reset_fixture
rm -f "$FAKE_ROOT/sys/class/tpmrm/tpmrm0" "$FAKE_ROOT/dev/tpmrm0"
if run_cmd >/dev/null 2>&1; then fail "rejects machine without TPM2"; fi

reset_fixture
if TEST_UNENCRYPTED=1 run_cmd >/dev/null 2>&1; then fail "rejects unencrypted root"; fi

reset_fixture
printf '1\n' >"$LUKS_DIR/version"
if run_cmd >/dev/null 2>&1; then fail "rejects LUKS1 root"; fi

reset_fixture
touch "$FAKE_ROOT/var/lib/omarchy/passwordless-login" "$FAKE_ROOT/etc/mkinitcpio.conf.d/99-omarchy-passwordless-login.conf"
if run_cmd >/dev/null 2>&1; then fail "refuses enrollment when passwordless login is active"; fi

reset_fixture
if TEST_REBUILD_FAIL=1 run_cmd >/dev/null 2>&1; then fail "returns error when boot rebuild fails"; fi
[[ ! -e $FAKE_ROOT/etc/mkinitcpio.conf.d/99-omarchy-security-tpm2.conf && ! -e $FAKE_ROOT/var/lib/omarchy/tpm2 ]] ||
  fail "rebuild failure rolls back drop-in and state"
[[ -f $LUKS_DIR/slots/0 && ! -e $LUKS_DIR/slots/1 && ! -e $LUKS_DIR/tokens/0 ]] ||
  fail "rebuild failure rolls back enrolled TPM2 slot"

# Post-enrollment luksDump failure still rolls back the newly enrolled slot via
# the slot ID printed by systemd-cryptenroll.
reset_fixture
if TEST_LUKS_DUMP_FAIL_AFTER=1 run_cmd >/dev/null 2>&1; then
  fail "returns error when post-enrollment luksDump fails"
fi
[[ -f $LUKS_DIR/slots/0 && ! -e $LUKS_DIR/slots/1 && ! -e $LUKS_DIR/tokens/0 ]] ||
  fail "post-enrollment luksDump failure rolls back newly enrolled slot"

# Restored snapshot with stale STATE_SLOT pointing at an unmarked user TPM2 PIN
# slot must NEVER wipe that user slot.
reset_fixture
printf 'user-reused-pin-slot\n' >"$LUKS_DIR/slots/1"
cat >"$LUKS_DIR/tokens/0" <<'EOF'
    "0":{
      "type":"systemd-tpm2",
      "keyslots":["1"],
      "tpm2-pcrs":[7],
      "tpm2-pin":true
    }
EOF
cat >"$FAKE_ROOT/var/lib/omarchy/tpm2" <<'EOF'
DEVICE_UUID=11111111-2222-3333-4444-555555555555
KEY_SLOT=1
PCRS=7
INITRAMFS_HOOK=encrypt
EOF
run_cmd --disable >/dev/null
[[ -f $LUKS_DIR/slots/1 && -f $LUKS_DIR/tokens/0 && ! -e $FAKE_ROOT/var/lib/omarchy/tpm2 ]] ||
  fail "--disable never wipes an unmarked user TPM2 PIN slot on slot-number reuse"

# Explicit --off without local state/drop-in still checks the live LUKS2 header
# and revokes an Omarchy-owned slot left behind after a snapshot restore.
reset_fixture
run_cmd >/dev/null
rm -f "$FAKE_ROOT/var/lib/omarchy/tpm2" "$FAKE_ROOT/etc/mkinitcpio.conf.d/99-omarchy-security-tpm2.conf"
run_cmd --off >/dev/null
[[ -f $LUKS_DIR/slots/0 && ! -e $LUKS_DIR/slots/1 ]] ||
  fail "explicit --off revokes live Omarchy-marked slot even without state file or drop-in"

reset_fixture
run_cmd >/dev/null
rm -f "$LUKS_DIR/slots/0"
# Even with a FIDO2 token slot present, disabling TPM2 must refuse without a passphrase slot.
printf 'fido2-slot\n' >"$LUKS_DIR/slots/3"
cat >"$LUKS_DIR/tokens/3" <<'EOF'
    "3":{
      "type":"systemd-fido2",
      "keyslots":["3"]
    }
EOF
if run_cmd --disable >/dev/null 2>&1; then
  fail "--disable refuses to wipe TPM2 slot when only token-backed slots remain"
fi
[[ -f $LUKS_DIR/slots/1 ]] || fail "TPM2 slot preserved when removal is refused"
pass "prerequisites, passwordless-login conflict, rollback, and recovery-slot safety checks hold"

# 3. Boot splash answer script: transparent TPM2 fast-path and Keyslot 0 fallback.
ans_tmp="$test_tmp/answer"
mkdir -p "$ans_tmp/run" "$ans_tmp/bin" "$ans_tmp/dev"
touch "$ans_tmp/plugin.so" "$ans_tmp/dev/tpmrm0"
sed -e "s|/run/omarchy-splash|$ans_tmp/run|g" \
    -e "s|/dev/tpmrm\*|$ans_tmp/dev/tpmrm*|g" \
    "$ROOT/default/splash/answer" >"$ans_tmp/answer"
chmod +x "$ans_tmp/answer"

cat >"$ans_tmp/bin/cryptsetup" <<'STUB'
#!/bin/bash
if [[ $1 == "luksDump" && ${2:-} == "--dump-json-metadata" ]]; then
  if [[ ${TEST_UNMARKED_ONLY:-0} == "1" ]]; then
    cat <<'DUMP'
{
  "tokens":{
    "0":{
      "type":"systemd-tpm2",
      "keyslots":[
        "6"
      ],
      "tpm2-pcrs":[7],
      "tpm2-pin":true
    }
  }
}
DUMP
  else
    cat <<'DUMP'
{
  "tokens":{
    "0":{
      "type":"systemd-tpm2",
      "keyslots":[
        "6"
      ],
      "tpm2-pcrs":[7],
      "tpm2-pin":true
    },
    "1":{
      "type":"systemd-tpm2",
      "keyslots":[
        "1"
      ],
      "tpm2-pcrs":[7],
      "tpm2-pin":true
    },
    "2":{
      "type":"omarchy-tpm2",
      "keyslots":[
        "1"
      ]
    }
  }
}
DUMP
  fi
  exit 0
fi
pw=$(cat)
echo "$*|$pw" >>"$ANS_LOG"
if [[ " $* " == *" --token-id=1 "* ]]; then
  [[ ${TEST_TPM2_FAIL:-0} == "1" ]] && exit 1
  [[ $pw == "my-disk-passphrase" ]] && exit 0
  exit 1
fi
[[ $pw == "my-disk-passphrase" ]] && exit 0
exit 2
STUB
chmod +x "$ans_tmp/bin/cryptsetup"

# 3a. Mixed tokens (user PIN token 0 on slot 6, Omarchy PIN token 1 on slot 1):
# TPM2 fast-path targets ONLY --token-id=1 and skips Keyslot 0 Argon2id.
ANS_LOG="$ans_tmp/calls-fast.log"
: >"$ANS_LOG"
mkfifo -m 0600 "$ans_tmp/run/result"
( cat "$ans_tmp/run/result" >"$ans_tmp/res1" ) &
rpid=$!
printf 'my-disk-passphrase' | PATH="$ans_tmp/bin:$PATH" OMARCHY_TPM2_TOKEN_PLUGIN="$ans_tmp/plugin.so" ANS_LOG="$ANS_LOG" \
  sh "$ans_tmp/answer" 1 cryptsetup open --type luks --key-file=- /dev/nvme0n1p2 root
wait "$rpid"
[[ $(<"$ans_tmp/res1") == ".1 0" ]] || fail "TPM2 fast-path reports success" "$(<"$ans_tmp/res1")"
(( $(wc -l <"$ANS_LOG") == 1 )) || fail "TPM2 fast-path skips Argon2id fallback when TPM2 succeeds" "$(<"$ANS_LOG")"
grep -q -- '--token-only --token-id=1' "$ANS_LOG" || fail "fast-path targets Omarchy token ID 1 specifically" "$(<"$ANS_LOG")"
[[ -z $(find "$ans_tmp/run" -name 'pw.*') ]] || fail "temporary passphrase file is removed"

# 3b. Unmarked user TPM2 PIN token alone skips TPM2 fast-path (goes straight to Keyslot 0).
rm -f "$ans_tmp/run/tpm2-tried"
ANS_LOG="$ans_tmp/calls-unmarked.log"
: >"$ANS_LOG"
( cat "$ans_tmp/run/result" >"$ans_tmp/res-unmarked" ) &
rpid=$!
printf 'my-disk-passphrase' | PATH="$ans_tmp/bin:$PATH" OMARCHY_TPM2_TOKEN_PLUGIN="$ans_tmp/plugin.so" ANS_LOG="$ANS_LOG" TEST_UNMARKED_ONLY=1 \
  sh "$ans_tmp/answer" 3 cryptsetup open --type luks --key-file=- /dev/nvme0n1p2 root
wait "$rpid"
[[ $(<"$ans_tmp/res-unmarked") == ".3 0" ]] || fail "unmarked token goes straight to Keyslot 0"
(( $(wc -l <"$ANS_LOG") == 1 )) || fail "unmarked token makes only one Keyslot 0 attempt" "$(<"$ANS_LOG")"
grep -q -- '--key-file=-' "$ANS_LOG" || fail "unmarked token invokes original --key-file=- command"

# 3c. TPM2 fails (e.g. PCR changed / drive moved) -> transparently retries same passphrase on Keyslot 0.
rm -f "$ans_tmp/run/tpm2-tried"
ANS_LOG="$ans_tmp/calls-fallback.log"
: >"$ANS_LOG"
( cat "$ans_tmp/run/result" >"$ans_tmp/res2" ) &
rpid=$!
printf 'my-disk-passphrase' | PATH="$ans_tmp/bin:$PATH" OMARCHY_TPM2_TOKEN_PLUGIN="$ans_tmp/plugin.so" ANS_LOG="$ANS_LOG" TEST_TPM2_FAIL=1 \
  sh "$ans_tmp/answer" 2 cryptsetup open --type luks --key-file=- /dev/nvme0n1p2 root
wait "$rpid"
[[ $(<"$ans_tmp/res2") == ".2 0" ]] || fail "transparent fallback succeeds with same passphrase" "$(<"$ans_tmp/res2")"
(( $(wc -l <"$ANS_LOG") == 2 )) || fail "fallback runs TPM2 then original Keyslot 0 command" "$(<"$ANS_LOG")"
grep -q -- '--key-file=-' "$ANS_LOG" || fail "fallback invokes original --key-file=- command"
[[ -z $(find "$ans_tmp/run" -name 'pw.*') ]] || fail "temporary passphrase file is removed after fallback"

# 3d. A second attempt in the same boot skips TPM2 and goes straight to Keyslot 0
# so repeated typos never burn multiple TPM dictionary-attack lockout counters.
ANS_LOG="$ans_tmp/calls-second.log"
: >"$ANS_LOG"
( cat "$ans_tmp/run/result" >"$ans_tmp/res4" ) &
rpid=$!
printf 'my-disk-passphrase' | PATH="$ans_tmp/bin:$PATH" OMARCHY_TPM2_TOKEN_PLUGIN="$ans_tmp/plugin.so" ANS_LOG="$ANS_LOG" \
  sh "$ans_tmp/answer" 4 cryptsetup open --type luks --key-file=- /dev/nvme0n1p2 root
wait "$rpid"
[[ $(<"$ans_tmp/res4") == ".4 0" ]] || fail "second attempt in same boot succeeds via Keyslot 0"
(( $(wc -l <"$ANS_LOG") == 1 )) || fail "second attempt skips TPM2 after first try" "$(<"$ANS_LOG")"
grep -q -- '--key-file=-' "$ANS_LOG" || fail "second attempt goes straight to Keyslot 0"
pass "boot splash answer targets only Omarchy-owned TPM2 PIN token (once per boot) and falls back to Keyslot 0"
