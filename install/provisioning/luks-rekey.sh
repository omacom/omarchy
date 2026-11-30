# Resumable re-key of the root LUKS volume from the staged install key to the
# owner's password. Sourcing performs no setup.
#
# Caller contract:
# - Set PROVISIONING_DIR (holds the staged luks-key), REKEY_STATE, LOG_FILE and
#   password. Secrets reach cryptsetup through key files and process
#   substitution, never argv, and the entry points turn tracing off.
# - Define luks_boot_layout, printing a fingerprint of the keyboard layout the
#   boot files ask for the disk password in (the same value while it is
#   unchanged, and never the layout's name).
# - Define log_step and say, plus the platform's boot-time unlock:
#   luks_auto_unlock_present succeeds while any boot-time copy of the staged
#   key or its unlock configuration remains; luks_auto_unlock_drop removes
#   them and rebuilds the boot files, restoring the unlock before it fails.
#   luks_record_slots <owner> records the kept slot wherever the platform's
#   boot checks look for it, and succeeds where nothing does.
#
# The journal (REKEY_STATE) records only the phase, slot numbers and the layout
# fingerprint, never key material. Phases advance staged → owner → boot → done, each written durably
# after its step, so an attempt interrupted anywhere resumes from the last one;
# the retire and record steps before done are idempotent. A retry may still
# choose a new password while the staged key opens the disk, even after the
# boot step, so the kept slot is recorded only once it is final. The
# caller removes the journal with the rest of its provisioning state, so until
# then a retry can only use the password the disk holds.

# cryptsetup open tries enrolled tokens (TPM2, FIDO2, keyring) before the key
# and reports a token's slot whatever key it was given. Restricting it to a
# token type no token has leaves only the key to decide.
luks_key_slot() {
  local out
  out=$(LC_ALL=C cryptsetup open --test-passphrase --verbose --token-type passphrase-only --key-file "$1" "$2" 2>&1) || return 0
  grep -o 'Key slot [0-9]* unlocked' <<<"$out" | grep -o '[0-9]*' | head -1 || true
}

luks_slot_for() {
  local -
  set +x
  luks_key_slot <(printf '%s' "$1") "$2"
}

luks_slot_opens() {
  local -
  set +x
  cryptsetup open --test-passphrase --token-type passphrase-only \
    --key-slot "$2" --key-file <(printf '%s' "$password") "$1" >/dev/null 2>&1
}

# LUKS2 lists keyslots under "Keyslots:", and a luks2-keyring token under
# "Tokens:" looks the same, so read only the keyslot section.
luks_dump_slots() {
  cryptsetup luksDump "$1" | awk '
    /^[^ \t]/ { keyslots = ($0 == "Keyslots:") }
    keyslots && /^ +[0-9]+: luks2/ { sub(":", "", $1); print $1 }
    /^Key Slot [0-9]+: ENABLED/ { sub(":", "", $3); print $3 }'
}

luks_is_luks2() {
  local dump
  dump=$(cryptsetup luksDump "$1" 2>/dev/null) || return 1
  grep -q '^Keyslots:' <<<"$dump"
}

luks_free_slot() {
  local dump used max=8 slot
  dump=$(cryptsetup luksDump "$1" 2>/dev/null) || return 1
  if grep -q '^Keyslots:' <<<"$dump"; then
    max=32
    used=$(awk '
      /^[^ \t]/ { keyslots = ($0 == "Keyslots:") }
      keyslots && /^ +[0-9]+:/ { sub(":", "", $1); print $1 }' <<<"$dump")
  elif grep -q '^Key Slot [0-9]' <<<"$dump"; then
    used=$(awk '/^Key Slot [0-9]+: ENABLED/ { sub(":", "", $3); print $3 }' <<<"$dump")
  else
    return 1
  fi
  used=" ${used//$'\n'/ } "
  for (( slot = 0; slot < max; slot++ )); do
    [[ $used == *" $slot "* ]] || { echo "$slot"; return 0; }
  done
  return 1
}

# Read calibrated Argon2id parameters staged by the installer so luksAddKey
# avoids a ~7 s live PBKDF benchmark on first boot. Enforces the same bounds
# and ownership checks as omarchy-iso's luks_calibration.py; outputs nothing
# on any mismatch so cryptsetup falls back to its own calibration.
luks_calibration_args() {
  local device=$1 cal="$PROVISIONING_DIR/luks-calibration.json"
  [[ -f $cal && ! -L $cal ]] || return 0
  command -v python3 >/dev/null 2>&1 || return 0
  luks_is_luks2 "$device" || return 0

  python3 - "$cal" <<'PY' 2>/dev/null || true
import json, os, re, stat, sys
from pathlib import Path

path = Path(sys.argv[1])
fd = os.open(path, os.O_RDONLY | os.O_NOFOLLOW | os.O_NONBLOCK)
with os.fdopen(fd) as stream:
    st = os.fstat(stream.fileno())
    if not stat.S_ISREG(st.st_mode) or st.st_uid != os.geteuid() or st.st_mode & 0o022 or st.st_size > 4096:
        sys.exit(0)
    data = json.load(stream)
if not isinstance(data, dict):
    sys.exit(0)
if (type(data.get("schema")) is not int or data.get("schema") != 1
        or type(data.get("iter_time")) is not int or data.get("iter_time") != 2000
        or type(data.get("key_size")) is not int or data.get("key_size") != 512):
    sys.exit(0)
if data.get("cpus") != os.cpu_count():
    sys.exit(0)
iterations = data.get("iterations")
memory = data.get("memory")
parallel = data.get("parallel")
if (type(iterations) is not int or not 4 <= iterations <= 2**32 - 1
        or type(memory) is not int or memory != 1048576
        or type(parallel) is not int or not 1 <= parallel <= 4):
    sys.exit(0)
meminfo_path = "/proc/meminfo"
if os.environ.get("OMARCHY_MEMINFO_PATH") and (
    os.geteuid() != 0 or os.path.realpath(path) != "/var/lib/omarchy/provisioning/luks-calibration.json"
):
    meminfo_path = os.environ["OMARCHY_MEMINFO_PATH"]
meminfo = Path(meminfo_path).read_text()
mem_total = int(re.search(r"^MemTotal:\s+(\d+)", meminfo, re.M)[1])
mem_avail = int(re.search(r"^MemAvailable:\s+(\d+)", meminfo, re.M)[1])
if mem_total < 4 * 1024 * 1024 or memory + 256 * 1024 > mem_avail:
    sys.exit(0)
print(f"--pbkdf=argon2id\n--pbkdf-force-iterations={iterations}\n--pbkdf-memory={memory}\n--pbkdf-parallel={parallel}")
PY
}

rekey_state_get() {
  [[ -f $REKEY_STATE ]] || return 1
  awk -F= -v k="$1" '$1 == k { print $2; exit }' "$REKEY_STATE"
}

# Set key/value pairs, keeping every other recorded key.
rekey_state_put() {
  local line key tmp
  local -A updates=()
  local -a lines=()

  while (( $# >= 2 )); do
    updates[$1]=$2
    shift 2
  done

  if [[ -f $REKEY_STATE ]]; then
    while IFS= read -r line || [[ -n $line ]]; do
      if [[ -n $line && -z ${updates[${line%%=*}]+set} ]]; then
        lines+=("$line")
      fi
    done <"$REKEY_STATE"
  fi
  for key in "${!updates[@]}"; do
    lines+=("$key=${updates[$key]}")
  done

  tmp=$(mktemp "$REKEY_STATE.XXXXXX") || return 1
  if printf '%s\n' "${lines[@]}" >"$tmp" && chmod 600 "$tmp" && sync "$tmp" && mv -f "$tmp" "$REKEY_STATE"; then
    sync "$(dirname "$REKEY_STATE")"
    return
  fi
  rm -f "$tmp"
  return 1
}

staged_key_slot() {
  [[ -f $PROVISIONING_DIR/luks-key ]] || return 0
  luks_key_slot "$PROVISIONING_DIR/luks-key" "$1"
}

# The staged key or its boot-time auto-unlock is still on this machine.
luks_staged_unlock_remains() {
  [[ -e $PROVISIONING_DIR/luks-key ]] || luks_auto_unlock_present
}

# Re-key work is due while the staged unlock remains or the journal is open.
luks_rekey_pending() {
  [[ -e $REKEY_STATE ]] || luks_staged_unlock_remains
}

# Whether an interrupted re-key can finish with $password. Until the staged key
# is retired it can add any password; afterwards only one the disk holds.
luks_rekey_accepts_password() {
  local -
  set +x
  local device=$1

  [[ -f $REKEY_STATE ]] || return 0
  [[ -n $(luks_slot_for "$password" "$device") || -n $(staged_key_slot "$device") ]]
}

# Record the slot $password opens, adding it with the staged key when none does.
# A retry after a crash between the add and the journal write finds the slot
# instead of adding a duplicate, and a retry with a new password adds its own
# while the staged key still works; the retire step removes the stale one.
luks_rekey_owner() {
  local device=$1 phase=$2
  local owner="" slots="" next=""
  local -a pbkdf_args=() add_args=()

  if [[ -f $PROVISIONING_DIR/luks-key ]] && cmp -s "$PROVISIONING_DIR/luks-key" <(printf '%s' "$password"); then
    log_step "the owner's password is the staged install key; refusing to keep it"
    say --foreground 1 "Choose a disk password different from the temporary install key."
    return 1
  fi

  owner=$(luks_slot_for "$password" "$device")
  if [[ -z $owner ]]; then
    if [[ -z $(staged_key_slot "$device") ]]; then
      log_step "the password opens no LUKS slot and the staged key no longer unlocks $device"
      say --foreground 1 "Use the disk password chosen earlier in setup."
      return 1
    fi

    mapfile -t pbkdf_args < <(luks_calibration_args "$device")
    next=$(luks_free_slot "$device" || true)
    [[ -z $next ]] || add_args+=(--key-slot "$next")
    (( ${#pbkdf_args[@]} == 0 )) || add_args+=("${pbkdf_args[@]}")

    if ! cryptsetup luksAddKey "${add_args[@]}" --key-file "$PROVISIONING_DIR/luks-key" "$device" <(printf '%s' "$password"); then
      log_step "could not add the owner's key to $device"
      say --foreground 1 "Could not add your password to the disk; will retry."
      return 1
    fi

    if [[ -n $next ]]; then
      slots=$(luks_dump_slots "$device" 2>/dev/null || true)
      if [[ " ${slots//$'\n'/ } " == *" $next "* ]]; then
        owner=$next
      fi
    fi
    if [[ -z $owner ]]; then
      owner=$(luks_slot_for "$password" "$device")
    fi
    if [[ -z $owner ]]; then
      log_step "could not identify the owner's LUKS slot after adding it"
      say --foreground 1 "Could not confirm the LUKS re-key; will retry."
      return 1
    fi
  fi

  if [[ $owner == "$(rekey_state_get staged_slot || true)" ]]; then
    log_step "the owner's password is the staged install key; refusing to keep it"
    say --foreground 1 "Choose a disk password different from the temporary install key."
    return 1
  fi

  if [[ $phase == "staged" ]]; then
    rekey_state_put owner_slot "$owner" phase owner
  else
    rekey_state_put owner_slot "$owner"
  fi
}

luks_rekey_retire() {
  local device=$1 owner slot slots

  owner=$(rekey_state_get owner_slot || true)
  if [[ ! $owner =~ ^[0-9]+$ ]]; then
    log_step "no valid owner slot is recorded; refusing to retire LUKS slots"
    return 1
  fi

  if ! slots=$(luks_dump_slots "$device"); then
    log_step "luksDump failed while retiring slots; keeping the staged key for retry"
    say --foreground 1 "Could not enumerate LUKS slots; will retry."
    return 1
  fi
  if [[ " ${slots//$'\n'/ } " != *" $owner "* ]]; then
    log_step "owner slot $owner is not active on $device; refusing to retire slots"
    say --foreground 1 "Could not confirm your disk password slot; will retry."
    return 1
  fi
  if ! luks_slot_opens "$device" "$owner"; then
    log_step "the password does not open owner slot $owner on $device; refusing to retire slots"
    say --foreground 1 "Could not confirm your disk password; will retry."
    return 1
  fi
  for slot in $slots; do
    [[ $slot == "$owner" ]] && continue
    if ! cryptsetup luksKillSlot -q "$device" "$slot" </dev/null; then
      log_step "failed to kill LUKS slot $slot; keeping the staged key for retry"
      say --foreground 1 "Could not remove the throwaway LUKS key; will retry."
      return 1
    fi
  done
}

# The staged key must open nothing before it is destroyed: only the owner slot
# remains and no boot-time copy or unlock configuration is left behind.
luks_rekey_verify() {
  local device=$1 owner slots staged

  owner=$(rekey_state_get owner_slot || true)
  if ! slots=$(luks_dump_slots "$device") || [[ ! $owner =~ ^[0-9]+$ || $slots != "$owner" ]]; then
    log_step "LUKS slots other than the owner's remain on $device"
    return 1
  fi
  if [[ -f $PROVISIONING_DIR/luks-key ]]; then
    staged=$(rekey_state_get staged_slot || true)
    # Only $owner remains on disk. When it is not $staged and $password differs
    # from luks-key, luks-key cannot open the sole remaining slot, so skip the
    # 2 s Argon2id negative probe.
    if [[ -z $staged || $owner == "$staged" || -z ${password:-} ]] ||
      cmp -s "$PROVISIONING_DIR/luks-key" <(printf '%s' "$password"); then
      if [[ -n $(staged_key_slot "$device") ]]; then
        log_step "the staged LUKS key still unlocks $device"
        return 1
      fi
    fi
  fi
  if luks_auto_unlock_present; then
    log_step "the boot-time auto-unlock is still configured"
    return 1
  fi
}

# The boot files carry the console keyboard layout the disk password is typed
# in at boot, so rebuild them again when the owner chose another layout since
# they were built, or when an older journal recorded none. The phase stays.
luks_rekey_boot_layout() {
  local layout=$1

  [[ $(rekey_state_get boot_layout || true) != "$layout" ]] || return 0
  log_step "the boot files were not built with the current keyboard layout; rebuilding them"
  if ! luks_auto_unlock_drop; then
    say --foreground 1 "Could not rebuild the boot files for your keyboard layout; will retry."
    return 1
  fi
  sync
  rekey_state_put boot_layout "$layout"
}

# Order: record the staged slot, add the owner's key, rebuild boot without the
# auto-unlock (keeping the staged slot as the fallback while that can fail),
# retire every other slot, then verify, record the kept slot for the platform,
# destroy the staged key and record done.
# Failing is loud: silently keeping the staged key would leave the disk
# effectively unencrypted.
luks_rekey() {
  local -
  set +x
  local device=$1 phase staged="" layout

  if ! layout=$(luks_boot_layout) || [[ -z $layout ]]; then
    log_step "could not fingerprint the keyboard layout for the boot files"
    say --foreground 1 "Could not read the keyboard layout for the boot files; will retry."
    return 1
  fi

  phase=$(rekey_state_get phase || true)
  case $phase in
    "")
      staged=$(staged_key_slot "$device")
      if [[ -z $staged ]]; then
        log_step "the staged LUKS key is missing or does not unlock $device"
        say --foreground 1 "The staged LUKS key no longer unlocks $device."
        return 1
      fi
      rekey_state_put staged_slot "$staged" phase staged || return 1
      phase=staged
      ;;
    staged | owner | boot | done) ;;
    *)
      log_step "unknown LUKS re-key phase '$phase' in $REKEY_STATE"
      say --foreground 1 "The LUKS re-key journal is unreadable."
      return 1
      ;;
  esac

  if [[ $phase != "done" ]]; then
    luks_rekey_owner "$device" "$phase" || return 1
    [[ $phase == "staged" ]] && phase=owner

    if [[ $phase == "owner" ]] || luks_auto_unlock_present; then
      if ! luks_auto_unlock_drop; then
        say --foreground 1 "Could not rebuild the boot files without the install key; will retry."
        return 1
      fi
      sync
      rekey_state_put phase boot boot_layout "$layout" || return 1
    else
      luks_rekey_boot_layout "$layout" || return 1
    fi

    luks_rekey_retire "$device" || return 1
  else
    if [[ $(luks_slot_for "$password" "$device") != "$(rekey_state_get owner_slot || true)" ]]; then
      log_step "the password does not open the owner slot the finished re-key recorded on $device"
      say --foreground 1 "Use the disk password chosen earlier in setup."
      return 1
    fi
    luks_rekey_boot_layout "$layout" || return 1
  fi

  if ! luks_rekey_verify "$device"; then
    say --foreground 1 "Could not confirm the temporary install key was removed; will retry."
    return 1
  fi
  if ! luks_record_slots "$(rekey_state_get owner_slot)"; then
    log_step "the platform could not record the kept LUKS slot"
    say --foreground 1 "Could not record the disk's key slot for the boot checks; will retry."
    return 1
  fi

  if [[ -e $PROVISIONING_DIR/luks-key ]]; then
    shred -u "$PROVISIONING_DIR/luks-key" 2>/dev/null || rm -f "$PROVISIONING_DIR/luks-key" || return 1
  fi
  rm -f "$REKEY_STATE".??????
  [[ $phase == "done" ]] || rekey_state_put phase done
}
