#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

stub_bin="$test_tmp/bin"
log_file="$test_tmp/keyring.log"
mkdir -p "$stub_bin"

# Behavior is driven by env vars so each case can pick its failure point:
# KEYRING_TEST_PKG_MISSING     exit status of omarchy-pkg-missing (default 1: installed)
# KEYRING_TEST_LIST_FAIL_ON    which --list-keys call fails, counted per run (default: none)
# KEYRING_TEST_WKD_STATUS      exit status of the WKD lookup of Omarchy's key (default 0)
# KEYRING_TEST_REINSTALL_STATUS exit status of the archlinux-keyring refresh (default 0)
# KEYRING_TEST_WARN=1          pacman prints --needed's notice and another warning
# KEYRING_TEST_ARCH_TRUST     starting validity of the second Arch master key (default f)
# KEYRING_TEST_ALARM_TRUST     starting validity of the Arch Linux ARM key: f (trusted),
#                              - (imported by pacman's prompt, untrusted) or empty (absent)
# KEYRING_TEST_ALARM_FIX       validity populate/lsign leave behind (default f)
# KEYRING_TEST_ALARM_ADD_STATUS exit status of adding the shipped Arch Linux ARM key (default 0)
# KEYRING_TEST_OMARCHY_TRUST   starting validity of Omarchy's key: f (trusted), - (untrusted) or empty
# KEYRING_TEST_OMARCHY_FIX     validity lsign leaves behind (default f)
# KEYRING_TEST_MASTER_TRUST    validity of the default keyring's master key when pubring.kbx exists (u or empty)
omarchy_key=40DFB630FF42BCFFB047046CF0134EE680CAC571
omarchy_key2=0C370F6E842C95CE724A651F8421F6BC798B6132
alarm_key=68B3537F39A313B3E574D06777193F152BDBE6A6
cachyos_key=882DCFE48E2051D48E2562ABF3B607488DB35A47
gnupg_dir="$test_tmp/gnupg"
keyrings_dir="$test_tmp/keyrings"
mkdir -p "$gnupg_dir" "$keyrings_dir"

cat >"$stub_bin/sudo" <<'SH'
#!/bin/bash

printf 'sudo' >>"$KEYRING_TEST_LOG"
for arg in "$@"; do
  printf '\t%s' "$arg" >>"$KEYRING_TEST_LOG"
done
printf '\n' >>"$KEYRING_TEST_LOG"
[[ $1 != "-n" ]] || shift

omarchy_key=40DFB630FF42BCFFB047046CF0134EE680CAC571
omarchy_key2=0C370F6E842C95CE724A651F8421F6BC798B6132
alarm_key=68B3537F39A313B3E574D06777193F152BDBE6A6
cachyos_key=882DCFE48E2051D48E2562ABF3B607488DB35A47
trust_file="$KEYRING_TEST_DIR/alarm-trust"
omarchy_trust_file="$KEYRING_TEST_DIR/omarchy-trust"
cachyos_trust_file="$KEYRING_TEST_DIR/cachyos-trust"
cachyos_ownertrust_file="$KEYRING_TEST_DIR/cachyos-ownertrust"
arch_trust_file="$KEYRING_TEST_DIR/arch-trust"
arch_ownertrust_file="$KEYRING_TEST_DIR/arch-ownertrust"
omarchy2_trust_file="$KEYRING_TEST_DIR/omarchy2-trust"
omarchy2_ownertrust_file="$KEYRING_TEST_DIR/omarchy2-ownertrust"
master_key_file="$KEYRING_TEST_DIR/master-key"
gnupg_dir="$KEYRING_TEST_DIR/gnupg"

if [[ $1 == "gpg" && " $* " == *" --export"* && " $* " != *" --export-ownertrust"* ]]; then
  out_arg=""
  args=("$@")
  for ((i = 0; i < ${#args[@]}; i++)); do
    if [[ ${args[i]} == "--output" ]]; then
      out_arg=${args[i + 1]}
      break
    fi
  done
  if [[ ${KEYRING_TEST_EXPORT_STATUS:-0} != 0 ]]; then
    exit "$KEYRING_TEST_EXPORT_STATUS"
  fi
  if [[ -n $out_arg && ${KEYRING_TEST_KBX_KEYS:-0} == 1 ]]; then
    printf 'kbx-only-key\n' >"$out_arg"
  fi
  exit 0
fi

if [[ $1 == "gpg" && " $* " == *" --import "* ]]; then
  exit "${KEYRING_TEST_IMPORT_STATUS:-0}"
fi

if [[ $1 == "gpg" && " $* " == *" --list-secret-keys"* ]]; then
  [[ ! -f $master_key_file ]] || printf 'sec:u:4096:1:F2E4E7414F16F8EE:1700000000:::u:::scSC:\n'
  exit 0
fi

if [[ $1 == "gpg" && " $* " == *" --export-ownertrust"* ]]; then
  printf '%s\n' 'CB2B5565F797D4ECAC1D22A6F2E4E7414F16F8EE:6:' '1111111111111111111111111111111111111111:4:'
  printf '2222222222222222222222222222222222222222:%s:\n' "$(<"$arch_ownertrust_file")"
  printf '%s:4:\n%s:%s:\n' "$omarchy_key" "$omarchy_key2" "$(<"$omarchy2_ownertrust_file")"
  if [[ $(cat "$cachyos_ownertrust_file" 2>/dev/null) == "4" ]]; then
    printf '%s:4:\n' "$cachyos_key"
  fi
  exit 0
fi

if [[ $1 == "gpg" && " $* " == *" --import-ownertrust"* ]]; then
  if [[ ${*: -1} == */archlinux-trusted ]]; then
    printf '4\n' >"$arch_ownertrust_file"
  elif [[ ${*: -1} == */omarchy-trusted ]]; then
    printf '4\n' >"$omarchy2_ownertrust_file"
  elif [[ ${*: -1} == */cachyos-trusted ]]; then
    printf '4\n' >"$cachyos_ownertrust_file"
  fi
  trustdb_arg=""
  args=("$@")
  for ((i = 0; i < ${#args[@]}; i++)); do
    if [[ ${args[i]} == "--trustdb-name" ]]; then
      trustdb_arg=${args[i + 1]}
      break
    fi
  done
  [[ -n $trustdb_arg ]] && touch "$trustdb_arg"
  exit 0
fi

if [[ $1 == "gpg" && " $* " == *" --check-trustdb"* ]]; then
  exit "${KEYRING_TEST_REBUILD_STATUS:-0}"
fi

if [[ $1 == "gpg" && " $* " == *" --no-default-keyring "* && " $* " == *" --list-keys"* ]]; then
  printf 'pub:u:4096:1:F2E4E7414F16F8EE:1700000000:::-:::scESC:\n'
  exit 0
fi

if [[ $1 == "gpg" && ${*: -1} == "--list-keys" ]]; then
  if [[ -f $gnupg_dir/pubring.kbx && ${KEYRING_TEST_MASTER_TRUST:-} != "u" ]]; then
    printf 'pub:-:255:22:F0134EE680CAC571:1756376098:::-:::scESC:\n'
  else
    printf 'pub:u:4096:1:F2E4E7414F16F8EE:1700000000:::-:::scESC:\n'
  fi
  exit 0
fi

if [[ $1 == "gpg" && ${*: -1} == "$omarchy_key" ]]; then
  calls_file="$KEYRING_TEST_DIR/list-calls"
  calls=$(( $(cat "$calls_file" 2>/dev/null || echo 0) + 1 ))
  echo "$calls" >"$calls_file"
  if [[ -n ${KEYRING_TEST_LIST_FAIL_ON:-} ]] && (( calls >= KEYRING_TEST_LIST_FAIL_ON )); then
    exit 2
  fi
  trust=$(cat "$omarchy_trust_file" 2>/dev/null)
  [[ -n $trust ]] || exit 2
  printf 'tru::1:0:0:3:1:5\npub:%s:255:22:F0134EE680CAC571:1756376098:::-:::scESC:::::ed25519:::0:\n' "$trust"
  exit 0
fi

if [[ $1 == "gpg" && ${*: -1} == "$alarm_key" ]]; then
  trust=$(cat "$trust_file" 2>/dev/null)
  [[ -n $trust ]] || exit 2
  printf 'tru::1:0:0:3:1:5\npub:%s:4096:1:77193F152BDBE6A6:1390085363:::-:::scESC::::::23::0:\n' "$trust"
  exit 0
fi

if [[ $1 == "gpg" && ${*: -1} == "$cachyos_key" ]]; then
  trust=$(cat "$cachyos_trust_file" 2>/dev/null)
  [[ -n $trust ]] || exit 2
  printf 'pub:%s:3072:1:F3B607488DB35A47:1628554460:::-:::scSC::::::23::0:\n' "$trust"
  printf 'fpr:::::::::%s:\n' "$cachyos_key"
  exit 0
fi

if [[ $1 == "gpg" && ${*: -1} == "1111111111111111111111111111111111111111" ]]; then
  printf 'pub:u:\n'
  exit 0
fi

if [[ $1 == "gpg" && ${*: -1} == "2222222222222222222222222222222222222222" ]]; then
  trust=$(cat "$arch_trust_file")
  [[ -n $trust ]] || exit 2
  printf 'pub:%s:\n' "$trust"
  exit 0
fi

if [[ $1 == "gpg" && ${*: -1} == "$omarchy_key2" ]]; then
  trust=$(cat "$omarchy2_trust_file")
  [[ -n $trust ]] || exit 2
  printf 'pub:%s:\n' "$trust"
  exit 0
fi

if [[ $1 == "mktemp" || $1 == "mv" || $1 == "rm" || $1 == "chmod" || $1 == "test" || $1 == "touch" ]]; then
  "$@"
  rc=$?
  if [[ $1 == "mv" && ${*: -1} == "$gnupg_dir/trustdb.gpg" ]] && (( rc == 0 )); then
    echo "f" >"$omarchy_trust_file"
  fi
  exit "$rc"
fi

if [[ $1 == "pacman-key" && $2 == "--populate" && $# == 2 ]]; then
  exit "${KEYRING_TEST_POPULATE_STATUS:-0}"
fi

if [[ $1 == "pacman-key" && $2 == "--init" ]]; then
  mkdir -p "$gnupg_dir"
  printf 'pubring\n' >"$gnupg_dir/pubring.gpg"
  : >"$master_key_file"
  exit 0
fi

if [[ $1 == "pacman-key" && $2 == "--updatedb" ]]; then
  exit 0
fi

if [[ $1 == "pacman-key" && $2 == "--populate" && $3 == "archlinux" ]]; then
  if [[ ${KEYRING_TEST_ARCH_STALE:-0} == 1 && ! -f $KEYRING_TEST_DIR/synced ]]; then
    exit 1
  fi
  if [[ $(<"$arch_trust_file") != "f" ]]; then
    printf '%s\n' "${KEYRING_TEST_ARCH_FIX:-f}" >"$arch_trust_file"
    printf '4\n' >"$arch_ownertrust_file"
  fi
  exit 0
fi

if [[ $1 == "pacman-key" && $2 == "--populate" && $3 == "omarchy" ]]; then
  if [[ $(<"$omarchy_trust_file") != "f" ]]; then
    printf '%s\n' "${KEYRING_TEST_OMARCHY_FIX:-f}" >"$omarchy_trust_file"
  fi
  if [[ $(<"$omarchy2_trust_file") != "f" ]]; then
    printf 'f\n' >"$omarchy2_trust_file"
    printf '4\n' >"$omarchy2_ownertrust_file"
  fi
  exit 0
fi

if [[ $1 == "pacman-key" && $2 == "--populate" && $3 == "archlinuxarm" ]]; then
  echo "${KEYRING_TEST_ALARM_FIX:-f}" >"$trust_file"
  exit 0
fi

if [[ $1 == "pacman-key" && $2 == "--populate" && $3 == "cachyos" ]]; then
  pop_file="$KEYRING_TEST_DIR/cachyos-pop-count"
  pop_count=$(( $(cat "$pop_file" 2>/dev/null || echo 0) + 1 ))
  printf '%s\n' "$pop_count" >"$pop_file"
  [[ ${KEYRING_TEST_CACHYOS_POPULATE_STATUS:-0} == 0 ]] || exit "$KEYRING_TEST_CACHYOS_POPULATE_STATUS"
  if [[ ${KEYRING_TEST_CACHYOS_STALE:-0} == 1 && $pop_count == 1 ]]; then
    exit 1
  fi
  echo "${KEYRING_TEST_CACHYOS_POPULATE_FIX-${KEYRING_TEST_CACHYOS_FIX:-f}}" >"$cachyos_trust_file"
  exit 0
fi

# Adding the shipped key imports it untrusted; the file has to exist.
if [[ $1 == "pacman-key" && $2 == "--add" && $3 == */$alarm_key.asc ]]; then
  [[ -f $3 ]] || exit 1
  status=${KEYRING_TEST_ALARM_ADD_STATUS:-0}
  (( status != 0 )) || echo - >"$trust_file"
  exit "$status"
fi

if [[ $1 == "pacman-key" && $2 == "--lsign-key" && $3 == "$alarm_key" ]]; then
  echo "${KEYRING_TEST_ALARM_FIX:-f}" >"$trust_file"
  exit 0
fi

if [[ $1 == "pacman-key" && $2 == "--lsign-key" && $3 == "$omarchy_key" ]]; then
  echo "${KEYRING_TEST_OMARCHY_FIX:-f}" >"$omarchy_trust_file"
  exit 0
fi

if [[ $1 == "pacman-key" && $2 == "--lsign-key" && $3 == "$cachyos_key" ]]; then
  [[ ${KEYRING_TEST_CACHYOS_LSIGN_STATUS:-0} == 0 ]] || exit "$KEYRING_TEST_CACHYOS_LSIGN_STATUS"
  echo "${KEYRING_TEST_CACHYOS_FIX:-f}" >"$cachyos_trust_file"
  exit 0
fi

# The package's install script populates the keys it ships, which only trusts
# the key if populating does.
if [[ $1 == "pacman" && $* == *archlinuxarm-keyring* && $(cat "$trust_file" 2>/dev/null) != "f" ]]; then
  echo "${KEYRING_TEST_ALARM_FIX:-f}" >"$trust_file"
fi

if [[ $1 == "pacman" && $2 == -Sy* ]]; then
  if [[ $2 == "-Sy" && ${3:-} == "--noconfirm" && $# == 3 && ${KEYRING_TEST_SYNC_STATUS:-0} != 0 ]]; then
    exit "$KEYRING_TEST_SYNC_STATUS"
  fi
  touch "$KEYRING_TEST_DIR/synced"
fi

if [[ $1 == "pacman-key" && $2 == "--add" ]]; then
  exit 0
fi

if [[ $1 == "pacman-key" && $2 == "--lsign-key" ]]; then
  exit 0
fi

if [[ $1 == "pacman" && $* == *archlinux-keyring* ]]; then
  if [[ ${KEYRING_TEST_CACHYOS_STALE:-0} == 1 && " $* " == *" cachyos-keyring "* ]]; then
    printf '%s:4:\n' 882DCFE48E2051D48E2562ABF3B607488DB35A47 >"$KEYRING_TEST_DIR/keyrings/cachyos-trusted"
  fi
  # What --needed prints for a keyring that is already current, plus a
  # warning that must still reach the person running the update.
  if [[ ${KEYRING_TEST_WARN:-0} == 1 ]]; then
    echo "warning: archlinux-keyring-20260909-1 is up to date -- skipping" >&2
    echo "warning: omarchy-keyring-20251027-1 is up to date -- skipping" >&2
    echo "warning: some other warning" >&2
    echo " there is nothing to do"
  fi
  exit "${KEYRING_TEST_REINSTALL_STATUS:-0}"
fi

exit 0
SH
chmod +x "$stub_bin/sudo"

cat >"$stub_bin/omarchy-pkg-missing" <<'SH'
#!/bin/bash

exit "${KEYRING_TEST_PKG_MISSING:-1}"
SH
chmod +x "$stub_bin/omarchy-pkg-missing"

# KEYRING_TEST_ARM=1: Arch Linux ARM's keyring is installed.
# KEYRING_TEST_PLATFORM: the platform (default x86).
cat >"$stub_bin/omarchy-pkg-present" <<'SH'
#!/bin/bash

[[ ($* == "archlinuxarm-keyring" && ${KEYRING_TEST_ARM:-0} == 1) || " ${KEYRING_TEST_INSTALLED:-} " == *" $* "* ]]
SH
chmod +x "$stub_bin/omarchy-pkg-present"

# KEYRING_TEST_SYNC: the keyrings the sync databases carry once synced (default:
# the installed ones). Before a sync there are no databases to carry anything.
cat >"$stub_bin/pacman" <<'SH'
#!/bin/bash

printf 'pacman' >>"$KEYRING_TEST_LOG"
printf '\t%s' "$@" >>"$KEYRING_TEST_LOG"
printf '\n' >>"$KEYRING_TEST_LOG"
if ! (( $# == 3 )) || [[ $1 != "-Si" || $2 != "--" || -z $3 ]]; then
  echo "unexpected: pacman $*" >>"$KEYRING_TEST_DIR/unexpected"
  exit 99
fi
[[ -f $KEYRING_TEST_DIR/synced ]] && [[ " ${KEYRING_TEST_SYNC-${KEYRING_TEST_INSTALLED:-}} " == *" $3 "* ]]
SH
chmod +x "$stub_bin/pacman"

cat >"$stub_bin/omarchy-hw-aarch64" <<'SH'
#!/bin/bash

[[ ${KEYRING_TEST_PLATFORM:-x86} == aarch64* ]]
SH
chmod +x "$stub_bin/omarchy-hw-aarch64"

cat >"$stub_bin/omarchy-pkg-add" <<'SH'
#!/bin/bash

printf 'pkg-add\t%s\n' "$1" >>"$KEYRING_TEST_LOG"
exit 0
SH
chmod +x "$stub_bin/omarchy-pkg-add"

# Omarchy's key comes from its WKD, looked up by an unprivileged gpg.
cat >"$stub_bin/gpg" <<'SH'
#!/bin/bash

if [[ " $* " == *" --locate-external-keys "* ]]; then
  printf 'wkd\t%s\n' "${*: -1}" >>"$KEYRING_TEST_LOG"
  exit "${KEYRING_TEST_WKD_STATUS:-0}"
fi
if [[ " $* " == *" show-only "* ]]; then
  [[ ${KEYRING_TEST_SHOW_FAIL:-0} == 0 ]] || exit 1
  printf 'pub:-:3072:1:F3B607488DB35A47:1628554460:::-:::scSC::::::23::0:\n'
  printf 'fpr:::::::::%s:\n' "${KEYRING_TEST_CACHYOS_KEY_FPR:-882DCFE48E2051D48E2562ABF3B607488DB35A47}"
  exit 0
fi
[[ " $* " != *" --export "* ]] || echo "key"
exit 0
SH
printf '#!/bin/bash\nexit "${KEYRING_TEST_GPGCONF_STATUS:-0}"\n' >"$stub_bin/gpgconf"
cat >"$stub_bin/curl" <<'SH'
#!/bin/bash
printf 'curl' >>"$KEYRING_TEST_LOG"
for arg in "$@"; do
  printf '\t%s' "$arg" >>"$KEYRING_TEST_LOG"
done
printf '\n' >>"$KEYRING_TEST_LOG"
output=""
args=("$@")
for ((i = 0; i < ${#args[@]}; i++)); do
  case ${args[i]} in
    --output | -o) output=${args[i + 1]} ;;
  esac
done
[[ ${KEYRING_TEST_CURL_STATUS:-0} == 0 ]] || exit "$KEYRING_TEST_CURL_STATUS"
[[ -z $output ]] || printf 'stub-cachyos-key\n' >"$output"
exit 0
SH
cat >"$stub_bin/sha512sum" <<'SH'
#!/bin/bash
printf 'sha512sum' >>"$KEYRING_TEST_LOG"
for arg in "$@"; do
  printf '\t%s' "$arg" >>"$KEYRING_TEST_LOG"
done
printf '\n' >>"$KEYRING_TEST_LOG"
[[ ${KEYRING_TEST_SHA_STATUS:-0} == 0 ]] || exit "$KEYRING_TEST_SHA_STATUS"
printf '%s  %s\n' \
  "${KEYRING_TEST_SHA512-1933bb08294113c95ce05e608b5f1c8643e8f9afffc97e8bf479626440e31d451f54a5e92bbac6a20a991fa874eec47b36b2722b6529d87afb384bd2c32a5f30}" \
  "${1:-cachyos.gpg}"
exit 0
SH
chmod +x "$stub_bin/gpg" "$stub_bin/gpgconf" "$stub_bin/curl" "$stub_bin/sha512sum"

cat >"$stub_bin/systemctl" <<'SH'
#!/bin/bash
printf 'systemctl' >>"$KEYRING_TEST_LOG"
for arg in "$@"; do
  printf '\t%s' "$arg" >>"$KEYRING_TEST_LOG"
done
printf '\n' >>"$KEYRING_TEST_LOG"
case "${1:-}" in
  is-active)
    [[ ${KEYRING_TEST_WKD_TIMER_ACTIVE:-0} == 1 ]]
    ;;
  show)
    case "${KEYRING_TEST_WKD_SERVICE_MODE:-inactive}" in
      oneshot-then-done)
        count=0
        [[ ! -f $KEYRING_TEST_DIR/wkd-polls ]] || count=$(<"$KEYRING_TEST_DIR/wkd-polls")
        count=$((count + 1))
        printf '%s\n' "$count" >"$KEYRING_TEST_DIR/wkd-polls"
        if (( count == 1 )); then
          printf 'ActiveState=activating\nSubState=start\nJob=\n'
        elif (( count == 2 )); then
          printf 'ActiveState=inactive\nSubState=dead\nJob=99\n'
        else
          printf 'ActiveState=inactive\nSubState=dead\nJob=\n'
        fi
        ;;
      auto-restart)
        printf 'ActiveState=activating\nSubState=auto-restart\nJob=\n'
        ;;
      *)
        printf 'ActiveState=inactive\nSubState=dead\nJob=\n'
        ;;
    esac
    ;;
  *)
    exit 0
    ;;
esac
SH
cat >"$stub_bin/sleep" <<'SH'
#!/bin/bash
[[ ${1:-} == "1" ]] && exit 0
exec /usr/bin/sleep "$@"
SH
chmod +x "$stub_bin/systemctl" "$stub_bin/sleep"

# The platform's keyrings list and gnupg paths are read at fixed paths; the
# test runs a copy rewritten to read fixtures there.
platform_keyrings="$test_tmp/platform-keyrings"
mkdir -p "$test_tmp/run/systemd/system"
sed \
  -e "s|/usr/share/omarchy-platform/keyrings|$platform_keyrings|" \
  -e "s|/etc/pacman.d/gnupg|$gnupg_dir|g" \
  -e "s|/usr/share/pacman/keyrings|$keyrings_dir|g" \
  -e "s|/etc/omarchy/gpu-backend|$test_tmp/gpu-backend|g" \
  -e "s|/etc/pacman.d/omarchy-cachyos-repos.conf|$test_tmp/cachyos-repos.conf|g" \
  "$ROOT/bin/omarchy-update-keyring" >"$test_tmp/omarchy-update-keyring"
chmod +x "$test_tmp/omarchy-update-keyring"
sed "s|/run/systemd/system|$test_tmp/run/systemd/system|g" \
  "$ROOT/bin/omarchy-update-keyring-wkd-sync" >"$test_tmp/omarchy-update-keyring-wkd-sync"
chmod +x "$test_tmp/omarchy-update-keyring-wkd-sync"

run_keyring() {
  printf '%s\n' "${KEYRING_TEST_ALARM_TRUST-f}" >"$test_tmp/alarm-trust"
  printf '%s\n' "${KEYRING_TEST_OMARCHY_TRUST-f}" >"$test_tmp/omarchy-trust"
  printf '%s\n' "${KEYRING_TEST_ARCH_TRUST-f}" >"$test_tmp/arch-trust"
  printf '%s\n' "${KEYRING_TEST_ARCH_OWNERTRUST-4}" >"$test_tmp/arch-ownertrust"
  printf '%s\n' "${KEYRING_TEST_OMARCHY2_TRUST-f}" >"$test_tmp/omarchy2-trust"
  printf '%s\n' "${KEYRING_TEST_OMARCHY2_OWNERTRUST-4}" >"$test_tmp/omarchy2-ownertrust"
  printf '%s\n' "${KEYRING_TEST_CACHYOS_TRUST-f}" >"$test_tmp/cachyos-trust"
  printf '%s\n' "${KEYRING_TEST_CACHYOS_OWNERTRUST-4}" >"$test_tmp/cachyos-ownertrust"
  rm -f "$test_tmp/cachyos-pop-count"
  if [[ ${KEYRING_TEST_CACHYOS_NO_TRUSTED_FILE:-0} == 1 ]]; then
    rm -f "$keyrings_dir/cachyos-trusted"
  else
    printf '%s:4:\n' "$cachyos_key" >"$keyrings_dir/cachyos-trusted"
  fi
  if [[ ${KEYRING_TEST_CACHYOS_ACTIVE:-0} == 1 ]]; then
    printf 'cachyos\n' >"$test_tmp/gpu-backend"
    printf '[cachyos]\nInclude = /etc/pacman.d/cachyos-mirrorlist\n' >"$test_tmp/cachyos-repos.conf"
  else
    rm -f "$test_tmp/gpu-backend" "$test_tmp/cachyos-repos.conf"
  fi
  if [[ ${KEYRING_TEST_NO_MASTER_KEY:-0} == 1 ]]; then
    rm -f "$test_tmp/master-key"
  else
    mkdir -p "$gnupg_dir"
    [[ -s $gnupg_dir/pubring.gpg || -s $gnupg_dir/pubring.kbx ]] || printf 'pubring\n' >"$gnupg_dir/pubring.gpg"
    : >"$test_tmp/master-key"
  fi
  rm -f "$test_tmp/synced" "$test_tmp/wkd-polls"
  KEYRING_TEST_LOG="$log_file" \
    KEYRING_TEST_DIR="$test_tmp" \
    OMARCHY_PATH="$ROOT" \
    PATH="$stub_bin:$PATH" \
    "$test_tmp/omarchy-update-keyring" "$@"
}

printf '%s\n' '# Arch master keys' '' '1111111111111111111111111111111111111111:4:' >"$keyrings_dir/archlinux-trusted"
printf '%s' '2222222222222222222222222222222222222222:4:' >>"$keyrings_dir/archlinux-trusted"
printf '%s:4:\n%s:4:\n' "$omarchy_key" "$omarchy_key2" >"$keyrings_dir/omarchy-trusted"
printf '%s:4:\n' "$cachyos_key" >"$keyrings_dir/cachyos-trusted"

# Everything healthy: the key and package are present, the reinstall works.
: >"$log_file"
rm -f "$test_tmp/list-calls"
# stderr goes through a pipe read to EOF: the script's filtering grep runs in a
# process substitution, which can still be writing after the script exits.
KEYRING_TEST_WARN=1 run_keyring 2>&1 >"$test_tmp/ok.out" | cat >"$test_tmp/ok.err"

grep -F "Keys are correct" "$test_tmp/ok.out" >/dev/null ||
  fail "update-keyring reports success when the keyring is healthy" "$(cat "$test_tmp/ok.out")"
pass "update-keyring reports success when the keyring is healthy"

grep -Eq $'^sudo\tpacman\t-Sy\t--needed\t--noconfirm\tarchlinux-keyring\tomarchy-keyring$' "$log_file" ||
  fail "update-keyring refreshes the Arch and Omarchy keyrings, installing only newer ones" "$(cat "$log_file")"
! grep -Eq $'^(sudo\tpacman\t-Sy(\t--noconfirm)?$|pacman\t)' "$log_file" ||
  fail "update-keyring syncs and looks up nothing more without platform keyrings" "$(cat "$log_file")"
pass "update-keyring refreshes the Arch and Omarchy keyrings, installing only newer ones"

if grep -F "is up to date" "$test_tmp/ok.err" >/dev/null || ! grep -Fx "warning: some other warning" "$test_tmp/ok.err" >/dev/null; then
  fail "update-keyring hides only the up-to-date notice of a current keyring" "$(cat "$test_tmp/ok.err")"
fi
pass "update-keyring hides only the up-to-date notice of a current keyring"

: >"$log_file"
KEYRING_TEST_INSTALLED=archlinux-keyring run_keyring >"$test_tmp/arch-ok.out"
! grep -Fq $'pacman-key\t--populate\tarchlinux' "$log_file" ||
  fail "update-keyring does not repopulate a trusted Arch keyring" "$(cat "$log_file")"
pass "update-keyring does not repopulate a trusted Arch keyring"

: >"$log_file"
KEYRING_TEST_INSTALLED=archlinux-keyring KEYRING_TEST_ARCH_TRUST=- run_keyring >"$test_tmp/arch-populate.out"
populate_line=$(grep -nE $'^sudo\tpacman-key\t--populate\tarchlinux$' "$log_file" | cut -d: -f1 || true)
refresh_line=$(grep -nE $'^sudo\tpacman\t-Sy\t--needed\t--noconfirm\tarchlinux-keyring\tomarchy-keyring$' "$log_file" | cut -d: -f1 || true)
[[ -n $populate_line && -n $refresh_line ]] && (( populate_line < refresh_line )) ||
  fail "update-keyring repopulates an installed Arch keyring with an untrusted key before the refresh" "$(cat "$log_file")"
keys_correct=$(jq -r '."update.keysCorrect"' "$ROOT/default/i18n/en/cli.json")
grep -Fq "$keys_correct" "$test_tmp/arch-populate.out" ||
  fail "update-keyring reports success after repopulating the Arch keyring" "$(cat "$test_tmp/arch-populate.out")"
pass "update-keyring repopulates an installed Arch keyring with an untrusted key before the refresh"

: >"$log_file"
KEYRING_TEST_INSTALLED=archlinux-keyring KEYRING_TEST_ARCH_OWNERTRUST=2 run_keyring >"$test_tmp/arch-ownertrust.out"
import_line=$(grep -nF $'\t--import-ownertrust\t'"$keyrings_dir/archlinux-trusted" "$log_file" | cut -d: -f1 | tail -1 || true)
updatedb_line=$(grep -nE $'^sudo\tpacman-key\t--updatedb$' "$log_file" | cut -d: -f1 | tail -1 || true)
[[ -n $import_line && -n $updatedb_line ]] && (( updatedb_line > import_line )) && grep -Fq "$keys_correct" "$test_tmp/arch-ownertrust.out" ||
  fail "update-keyring restores ownertrust and updates trustdb for an already locally signed Arch master key" "$(cat "$log_file")"
pass "update-keyring restores ownertrust and updates trustdb for an already locally signed Arch master key"

: >"$log_file"
KEYRING_TEST_INSTALLED=archlinux-keyring KEYRING_TEST_ARCH_TRUST=- KEYRING_TEST_ARCH_STALE=1 run_keyring >"$test_tmp/arch-stale.out"
populate_after_refresh=$(grep -nE $'^sudo\tpacman-key\t--populate\tarchlinux$' "$log_file" | cut -d: -f1 | tail -1)
refresh_line=$(grep -nE $'^sudo\tpacman\t-Sy\t--needed\t--noconfirm\tarchlinux-keyring\tomarchy-keyring$' "$log_file" | cut -d: -f1)
(( populate_after_refresh > refresh_line )) && grep -Fq "$keys_correct" "$test_tmp/arch-stale.out" ||
  fail "update-keyring refreshes and retries when the old Arch keyring fails to populate" "$(cat "$log_file")"
pass "update-keyring refreshes and retries when the old Arch keyring fails to populate"

: >"$log_file"
KEYRING_TEST_INSTALLED=omarchy-keyring KEYRING_TEST_OMARCHY2_TRUST= KEYRING_TEST_OMARCHY2_OWNERTRUST=2 run_keyring >"$test_tmp/omarchy2.out"
grep -Fq $'pacman-key\t--populate\tomarchy' "$log_file" &&
  grep -Fq $'\t--import-ownertrust\t'"$keyrings_dir/omarchy-trusted" "$log_file" &&
  grep -Fq "$keys_correct" "$test_tmp/omarchy2.out" ||
  fail "update-keyring repopulates omarchy-trusted when a second Omarchy key is missing or untrusted" "$(cat "$log_file")"
pass "update-keyring repopulates omarchy-trusted when a second Omarchy key is missing or untrusted"

rm -rf "$gnupg_dir"
: >"$log_file"
KEYRING_TEST_NO_MASTER_KEY=1 KEYRING_TEST_INSTALLED="archlinux-keyring omarchy-keyring" run_keyring >"$test_tmp/init-missing.out"
init_line=$(grep -nE $'^sudo\tpacman-key\t--init$' "$log_file" | cut -d: -f1 | head -1 || true)
first_gpg_line=$(grep -nE $'^sudo\tgpg\t' "$log_file" | cut -d: -f1 | head -1 || true)
[[ -n $init_line && -n $first_gpg_line ]] && (( init_line < first_gpg_line )) ||
  fail "update-keyring runs pacman-key --init before gpg when /etc/pacman.d/gnupg is missing" "$(cat "$log_file")"
pass "update-keyring runs pacman-key --init before gpg when /etc/pacman.d/gnupg is missing"

# An aarch64 machine keeps Arch Linux ARM's keyring current alongside Arch's.
: >"$log_file"
rm -f "$test_tmp/list-calls"
for platform in aarch64-apple aarch64; do
  : >"$log_file"
  rm -f "$test_tmp/list-calls"
  KEYRING_TEST_ARM=1 KEYRING_TEST_PLATFORM=$platform run_keyring >"$test_tmp/arm.out"
  grep -Eq $'^sudo\tpacman\t-Sy\t--needed\t--noconfirm\tarchlinux-keyring\tomarchy-keyring\tarchlinuxarm-keyring$' "$log_file" ||
    fail "update-keyring also refreshes Arch Linux ARM's keyring on $platform" "$(cat "$log_file")"
done
: >"$log_file"
rm -f "$test_tmp/list-calls"
KEYRING_TEST_ARM=1 run_keyring >"$test_tmp/x86.out"
grep -Eq $'^sudo\tpacman\t-Sy\t--needed\t--noconfirm\tarchlinux-keyring\tomarchy-keyring$' "$log_file" ||
  fail "x86 refreshes only Arch's keyring, even with Arch Linux ARM's installed" "$(cat "$log_file")"
pass "aarch64 machines also refresh Arch Linux ARM's keyring where it is installed, x86 never"

# The platform package's list adds the installed keyrings it names, such as a
# platform repository's own, with no platform branch here.
printf '%s\n' '# Example' '' example-keyring archlinuxarm-keyring other-keyring example-keyring >"$platform_keyrings"
printf 'final-keyring' >>"$platform_keyrings"
: >"$log_file"
rm -f "$test_tmp/list-calls"
KEYRING_TEST_ARM=1 KEYRING_TEST_PLATFORM=aarch64-apple KEYRING_TEST_INSTALLED="example-keyring final-keyring" KEYRING_TEST_SYNC="example-keyring final-keyring other-keyring archlinuxarm-keyring" run_keyring >"$test_tmp/platform.out"
grep -Eq $'^sudo\tpacman\t-S\t--needed\t--noconfirm\tarchlinux-keyring\tomarchy-keyring\tarchlinuxarm-keyring\texample-keyring\tfinal-keyring$' "$log_file" ||
  fail "update-keyring refreshes the installed keyrings the platform names, once each" "$(cat "$log_file")"
pass "update-keyring refreshes the installed keyrings the platform names, once each"

for listed in 'example-keyring;reboot' '../example-keyring' 'example' '-Syu-keyring' 'example-keyring extra'; do
  printf '%s\n%s\n' "$listed" example-keyring >"$platform_keyrings"
  : >"$log_file"
  rm -f "$test_tmp/list-calls"
  KEYRING_TEST_INSTALLED=example-keyring run_keyring >"$test_tmp/invalid.out" 2>&1 ||
    fail "update-keyring carries on past a platform list line naming $listed" "$(cat "$test_tmp/invalid.out")"
  grep -qF "skipping $listed" "$test_tmp/invalid.out" ||
    fail "update-keyring warns about $listed" "$(cat "$test_tmp/invalid.out")"
  grep -Eq $'^sudo\tpacman\t-S\t--needed\t--noconfirm\tarchlinux-keyring\tomarchy-keyring\texample-keyring$' "$log_file" ||
    fail "update-keyring skips $listed and still refreshes the valid keyrings, and nothing else" "$(cat "$log_file")"
done
pass "update-keyring skips a platform list line naming anything but a keyring package, with a warning"

# A pacman.conf that dropped a platform repository before the platform package
# caught up leaves its installed keyring with nothing to install it from.
printf '%s\n' retired-keyring example-keyring >"$platform_keyrings"
: >"$log_file"
rm -f "$test_tmp/list-calls"
KEYRING_TEST_INSTALLED="example-keyring retired-keyring" KEYRING_TEST_SYNC=example-keyring run_keyring >"$test_tmp/retired.out" 2>&1 ||
  fail "update-keyring carries on past an installed keyring no repository carries" "$(cat "$test_tmp/retired.out")"
grep -qF "Warning: skipping retired-keyring in $platform_keyrings: no configured repository carries it" "$test_tmp/retired.out" ||
  fail "update-keyring warns about a keyring no repository carries" "$(cat "$test_tmp/retired.out")"
grep -Eq $'^sudo\tpacman\t-S\t--needed\t--noconfirm\tarchlinux-keyring\tomarchy-keyring\texample-keyring$' "$log_file" ||
  fail "update-keyring refreshes only the platform keyrings a repository carries" "$(cat "$log_file")"
sync_line=$(grep -m1 -n $'^sudo\tpacman\t-Sy\t--noconfirm$' "$log_file" | cut -d: -f1 || true)
lookup_line=$(grep -m1 -n $'^pacman\t-Si' "$log_file" | cut -d: -f1 || true)
[[ -n $sync_line && -n $lookup_line ]] && (( sync_line < lookup_line )) ||
  fail "update-keyring syncs the databases before looking up a platform keyring" "$(cat "$log_file")"
(( $(grep -c $'^sudo\tpacman\t-Sy' "$log_file" || true) == 1 )) ||
  fail "update-keyring syncs the databases once when platform keyrings are checked" "$(cat "$log_file")"

# Every platform keyring retired: only Arch's and Omarchy's are refreshed.
: >"$log_file"
rm -f "$test_tmp/list-calls"
KEYRING_TEST_INSTALLED="example-keyring retired-keyring" KEYRING_TEST_SYNC="" run_keyring >"$test_tmp/retired-all.out" 2>&1 ||
  fail "update-keyring carries on when no repository carries any platform keyring" "$(cat "$test_tmp/retired-all.out")"
grep -Eq $'^sudo\tpacman\t-S\t--needed\t--noconfirm\tarchlinux-keyring\tomarchy-keyring$' "$log_file" ||
  fail "update-keyring refreshes Arch's and Omarchy's keyrings when every platform keyring is retired" "$(cat "$log_file")"

# A failed pre-sync stops before any platform keyring lookup or install.
: >"$log_file"
rm -f "$test_tmp/list-calls"
sync_fail_status=0
KEYRING_TEST_INSTALLED="example-keyring" KEYRING_TEST_SYNC_STATUS=23 run_keyring >"$test_tmp/sync-fail.out" 2>&1 || sync_fail_status=$?
(( sync_fail_status == 23 )) ||
  fail "update-keyring propagates failure when the pre-lookup database sync fails" "status=$sync_fail_status"
grep -Eq $'^sudo\tpacman\t-Sy\t--noconfirm$' "$log_file" ||
  fail "update-keyring attempts the pre-lookup database sync before failing" "$(cat "$log_file")"
! grep -Eq $'^(pacman\t-Si|sudo\tpacman\t-Sy?\t--needed)' "$log_file" ||
  fail "update-keyring stops before lookup or install when pre-sync fails" "$(cat "$log_file")"
if grep -F "Keys are correct" "$test_tmp/sync-fail.out" >/dev/null; then
  fail "update-keyring does not report success when pre-sync fails" "$(cat "$test_tmp/sync-fail.out")"
fi
rm -f "$platform_keyrings"
pass "update-keyring skips an installed platform keyring no configured repository carries, with a warning"

# Key and package missing: the full populate path runs and verifies at the end,
# even when stopping the lookup's gpg daemons fails.
: >"$log_file"
rm -f "$test_tmp/list-calls"
KEYRING_TEST_PKG_MISSING=0 KEYRING_TEST_GPGCONF_STATUS=1 run_keyring >"$test_tmp/populate.out" 2>&1 ||
  fail "update-keyring populates a missing keyring even when stopping gpg's daemons fails" "$(cat "$test_tmp/populate.out")"

grep -F "Keys are correct" "$test_tmp/populate.out" >/dev/null ||
  fail "update-keyring populates a missing keyring and reports success" "$(cat "$test_tmp/populate.out")"
for expected in $'^wkd\tpkgs@omarchy.org$' $'pacman-key\t--add' 'lsign-key' $'pkg-add\tomarchy-keyring'; do
  grep -Eq "$expected" "$log_file" ||
    fail "update-keyring populates a missing keyring and reports success" "$(cat "$log_file")"
done
pass "update-keyring populates a missing keyring and reports success"

# A failed WKD lookup must stop the script, not end in "Keys are correct".
: >"$log_file"
rm -f "$test_tmp/list-calls"
mkdir -p "$test_tmp/scratch"
if KEYRING_TEST_PKG_MISSING=0 KEYRING_TEST_WKD_STATUS=1 KEYRING_TEST_GPGCONF_STATUS=1 TMPDIR="$test_tmp/scratch" run_keyring >"$test_tmp/recv.out" 2>&1; then
  fail "update-keyring fails when the WKD lookup fails"
fi
[[ -z $(ls -A "$test_tmp/scratch") ]] ||
  fail "update-keyring removes its temporary keyring when the WKD lookup fails" "$(ls -A "$test_tmp/scratch")"
if grep -F "Keys are correct" "$test_tmp/recv.out" >/dev/null; then
  fail "update-keyring fails when the WKD lookup fails" "$(cat "$test_tmp/recv.out")"
fi
if grep -q 'lsign-key' "$log_file"; then
  fail "update-keyring stops at the failed lookup instead of signing anyway" "$(cat "$log_file")"
fi
pass "update-keyring fails when the WKD lookup fails"

# A failed archlinux-keyring reinstall must not end in success either.
: >"$log_file"
rm -f "$test_tmp/list-calls"
if KEYRING_TEST_REINSTALL_STATUS=1 run_keyring >"$test_tmp/reinstall.out" 2>&1; then
  fail "update-keyring fails when the archlinux-keyring reinstall fails"
fi
if grep -F "Keys are correct" "$test_tmp/reinstall.out" >/dev/null; then
  fail "update-keyring fails when the archlinux-keyring reinstall fails" "$(cat "$test_tmp/reinstall.out")"
fi
pass "update-keyring fails when the archlinux-keyring reinstall fails"

# The closing check is what backs the success line: the first --list-keys
# passes (key present, populate skipped), the verifying one fails.
: >"$log_file"
rm -f "$test_tmp/list-calls"
if KEYRING_TEST_LIST_FAIL_ON=3 run_keyring >"$test_tmp/verify.out" 2>&1; then
  fail "update-keyring fails when the final key check fails"
fi
if grep -F "Keys are correct" "$test_tmp/verify.out" >/dev/null; then
  fail "update-keyring fails when the final key check fails" "$(cat "$test_tmp/verify.out")"
fi
pass "update-keyring fails when the final key check fails"

# x86 never asks after Arch Linux ARM's key.
: >"$log_file"
rm -f "$test_tmp/list-calls"
KEYRING_TEST_ALARM_TRUST= run_keyring >"$test_tmp/x86-alarm.out"
if grep -Eq "archlinuxarm|$alarm_key" "$log_file"; then
  fail "update-keyring leaves Arch Linux ARM's key alone on x86" "$(cat "$log_file")"
fi
pass "update-keyring leaves Arch Linux ARM's key alone on x86"

# aarch64 with the key trusted: nothing is bootstrapped again.
: >"$log_file"
rm -f "$test_tmp/list-calls"
KEYRING_TEST_ARM=1 KEYRING_TEST_PLATFORM=aarch64 run_keyring >"$test_tmp/arm-ok.out"
if grep -Eq $'pacman-key\t--(populate|add|lsign-key)\t(archlinuxarm|'"$alarm_key"'|.*/'"$alarm_key"'\.asc)' "$log_file"; then
  fail "update-keyring does not re-bootstrap a trusted Arch Linux ARM key" "$(cat "$log_file")"
fi
pass "update-keyring does not re-bootstrap a trusted Arch Linux ARM key"

# aarch64, package installed but never populated: populate it from the package
# before the refresh, whose packages that key signs.
: >"$log_file"
rm -f "$test_tmp/list-calls"
KEYRING_TEST_ARM=1 KEYRING_TEST_PLATFORM=aarch64 KEYRING_TEST_ALARM_TRUST= run_keyring >"$test_tmp/arm-populate.out"
grep -F "Keys are correct" "$test_tmp/arm-populate.out" >/dev/null ||
  fail "update-keyring populates an installed Arch Linux ARM keyring" "$(cat "$test_tmp/arm-populate.out")"
populate_line=$(grep -nE $'^sudo\tpacman-key\t--populate\tarchlinuxarm$' "$log_file" | cut -d: -f1 || true)
refresh_line=$(grep -nE $'^sudo\tpacman\t-Sy\t--needed\t--noconfirm\tarchlinux-keyring\tomarchy-keyring\tarchlinuxarm-keyring$' "$log_file" | cut -d: -f1 || true)
[[ -n $populate_line && -n $refresh_line ]] && (( populate_line < refresh_line )) ||
  fail "update-keyring populates an installed Arch Linux ARM keyring before the refresh" "$(cat "$log_file")"
pass "update-keyring populates an installed Arch Linux ARM keyring before the refresh"

# aarch64, package missing and the key only imported by pacman's prompt: add
# the copy Omarchy ships, sign it, then install the package with the refresh.
: >"$log_file"
rm -f "$test_tmp/list-calls"
KEYRING_TEST_PLATFORM=aarch64 KEYRING_TEST_ALARM_TRUST=- run_keyring >"$test_tmp/arm-recv.out"
grep -F "Keys are correct" "$test_tmp/arm-recv.out" >/dev/null ||
  fail "update-keyring bootstraps a missing Arch Linux ARM keyring" "$(cat "$test_tmp/arm-recv.out")"
for expected in $'^sudo\tpacman-key\t--add\t'"$ROOT/default/pacman/keys/$alarm_key"'\.asc$' \
  $'^sudo\tpacman-key\t--lsign-key\t'"$alarm_key"'$' \
  $'^sudo\tpacman\t-Sy\t--needed\t--noconfirm\tarchlinux-keyring\tomarchy-keyring\tarchlinuxarm-keyring$'; do
  grep -Eq "$expected" "$log_file" ||
    fail "update-keyring bootstraps a missing Arch Linux ARM keyring" "$(cat "$log_file")"
done
pass "update-keyring bootstraps a missing Arch Linux ARM keyring"

# A key that cannot be added stops before signing anything or touching
# archlinux-keyring.
: >"$log_file"
rm -f "$test_tmp/list-calls"
if KEYRING_TEST_PLATFORM=aarch64 KEYRING_TEST_ALARM_TRUST= KEYRING_TEST_ALARM_ADD_STATUS=1 \
  run_keyring >"$test_tmp/arm-recv-fail.out" 2>&1; then
  fail "update-keyring fails when the Arch Linux ARM key cannot be added"
fi
if grep -Eq $'lsign-key\t'"$alarm_key"$'|\tarchlinux-keyring(\t|$)' "$log_file"; then
  fail "update-keyring fails when the Arch Linux ARM key cannot be added" "$(cat "$log_file")"
fi
pass "update-keyring fails when the Arch Linux ARM key cannot be added"

# A key that is present but still not trusted at the end must not pass: that
# is the state pacman reports as "unknown trust".
: >"$log_file"
rm -f "$test_tmp/list-calls"
if KEYRING_TEST_ARM=1 KEYRING_TEST_PLATFORM=aarch64 KEYRING_TEST_ALARM_TRUST=- KEYRING_TEST_ALARM_FIX=- \
  run_keyring >"$test_tmp/arm-untrusted.out" 2>&1; then
  fail "update-keyring fails while the Arch Linux ARM key is untrusted"
fi
if grep -F "Keys are correct" "$test_tmp/arm-untrusted.out" >/dev/null; then
  fail "update-keyring fails while the Arch Linux ARM key is untrusted" "$(cat "$test_tmp/arm-untrusted.out")"
fi
pass "update-keyring fails while the Arch Linux ARM key is untrusted"

[[ ! -s $test_tmp/unexpected ]] || fail "update-keyring calls pacman only to look up a platform keyring" "$(cat "$test_tmp/unexpected")"
pass "update-keyring calls pacman only to look up a platform keyring, after a sync"

# An untrusted Omarchy key (present as pub:-) must not pass as "Keys are correct".
: >"$log_file"
rm -f "$test_tmp/list-calls"
if KEYRING_TEST_OMARCHY_TRUST=- KEYRING_TEST_OMARCHY_FIX=- run_keyring >"$test_tmp/omarchy-untrusted.out" 2>&1; then
  fail "update-keyring fails while Omarchy's key is untrusted"
fi
if grep -F "Keys are correct" "$test_tmp/omarchy-untrusted.out" >/dev/null; then
  fail "update-keyring does not report success while Omarchy's key is untrusted" "$(cat "$test_tmp/omarchy-untrusted.out")"
fi
pass "update-keyring fails while Omarchy's key is untrusted"

# A stray pubring.kbx created alongside non-empty pubring.gpg drops the master
# key (no pub:u:) and breaks pacman with unknown trust. If staging the new
# trustdb fails, both trustdb.gpg and pubring.kbx must remain intact so the next
# run can retry cleanly.
printf 'legacy keyring\n' >"$gnupg_dir/pubring.gpg"
printf 'stray keybox\n' >"$gnupg_dir/pubring.kbx"
printf 'original trustdb\n' >"$gnupg_dir/trustdb.gpg"
printf '%s:4:\n' "$omarchy_key" >"$keyrings_dir/omarchy-trusted"
: >"$log_file"
rm -f "$test_tmp/list-calls"
if KEYRING_TEST_OMARCHY_TRUST=- KEYRING_TEST_REBUILD_STATUS=1 run_keyring >"$test_tmp/repair-fail.out" 2>&1; then
  fail "update-keyring fails when staged trustdb rebuild fails"
fi
[[ -f $gnupg_dir/pubring.kbx && $(cat "$gnupg_dir/trustdb.gpg") == "original trustdb" ]] ||
  fail "failed staged trustdb rebuild leaves originals untouched for retry"
[[ -z $(find "$gnupg_dir" -maxdepth 1 -name '.trustdb.*') ]] ||
  fail "failed staged trustdb rebuild cleans up its temporary directory"
pass "update-keyring preserves trustdb.gpg and pubring.kbx if staged rebuild fails"

# If exporting or importing keybox-only keys fails, both trustdb.gpg and
# pubring.kbx must remain intact so custom keys in the keybox are never lost.
: >"$log_file"
rm -f "$test_tmp/list-calls"
if KEYRING_TEST_OMARCHY_TRUST=- KEYRING_TEST_EXPORT_STATUS=2 run_keyring >"$test_tmp/repair-export-fail.out" 2>&1; then
  fail "update-keyring fails when exporting stray pubring.kbx fails"
fi
[[ -f $gnupg_dir/pubring.kbx && $(cat "$gnupg_dir/trustdb.gpg") == "original trustdb" ]] ||
  fail "failed keybox export leaves trustdb.gpg and pubring.kbx intact"
pass "update-keyring preserves trustdb.gpg and pubring.kbx if keybox export fails"

: >"$log_file"
rm -f "$test_tmp/list-calls"
if KEYRING_TEST_OMARCHY_TRUST=- KEYRING_TEST_KBX_KEYS=1 KEYRING_TEST_IMPORT_STATUS=2 run_keyring >"$test_tmp/repair-import-fail.out" 2>&1; then
  fail "update-keyring fails when importing exported keybox keys fails"
fi
[[ -f $gnupg_dir/pubring.kbx && $(cat "$gnupg_dir/trustdb.gpg") == "original trustdb" ]] ||
  fail "failed keybox import leaves trustdb.gpg and pubring.kbx intact"
pass "update-keyring preserves trustdb.gpg and pubring.kbx if keybox import fails"

# When staging succeeds, repair checks via sudo test (for mode 0700 gnupg),
# preserves any keybox-only public keys, atomically replaces trustdb.gpg with
# mode 644, removes the stray keybox, and repopulates installed keyrings.
: >"$log_file"
rm -f "$test_tmp/list-calls"
KEYRING_TEST_OMARCHY_TRUST=- KEYRING_TEST_KBX_KEYS=1 run_keyring >"$test_tmp/repair.out" 2>&1 ||
  fail "update-keyring repairs a stray pubring.kbx shadowing pubring.gpg" "$(cat "$test_tmp/repair.out")"
[[ ! -e $gnupg_dir/pubring.kbx ]] || fail "repair removes stray pubring.kbx"
[[ -s $gnupg_dir/pubring.gpg ]] || fail "repair keeps pubring.gpg intact"
[[ $(stat -c '%a' "$gnupg_dir/trustdb.gpg") == "644" ]] ||
  fail "repair installs trustdb.gpg with mode 644" "$(stat -c '%a' "$gnupg_dir/trustdb.gpg")"
grep -Eq $'^sudo\ttest\t-f\t'"$gnupg_dir"'/pubring\.kbx$' "$log_file" ||
  fail "repair checks pubring.kbx via sudo test for mode 0700 gnupg directories" "$(cat "$log_file")"
import_line=$(grep -m1 -nE $'^sudo\tgpg\t.*--no-default-keyring\t--keyring\t'"$gnupg_dir"$'/pubring\.gpg\t.*--import\t.*kbx-keys\.gpg$' "$log_file" | cut -d: -f1 || true)
rm_kbx_line=$(grep -m1 -nE $'^sudo\trm\t-f\t'"$gnupg_dir"$'/pubring\.kbx\t' "$log_file" | cut -d: -f1 || true)
[[ -n $import_line && -n $rm_kbx_line ]] && (( import_line < rm_kbx_line )) ||
  fail "repair imports keybox-only keys into pubring.gpg before removing pubring.kbx" "$(cat "$log_file")"
grep -Eq $'^sudo\tgpg\t.*--import-ownertrust\t'"$keyrings_dir"'/omarchy-trusted$' "$log_file" ||
  fail "repair re-imports installed *-trusted ownertrust files" "$(cat "$log_file")"
grep -Eq $'^sudo\tgpg\t.*--check-trustdb$' "$log_file" ||
  fail "repair validates the staged trustdb before replacing trustdb.gpg" "$(cat "$log_file")"
grep -Eq $'^sudo\tpacman-key\t--populate$' "$log_file" ||
  fail "repair repopulates installed keyrings after removing stray pubring.kbx" "$(cat "$log_file")"
grep -F "Keys are correct" "$test_tmp/repair.out" >/dev/null ||
  fail "update-keyring succeeds after repairing stray pubring.kbx" "$(cat "$test_tmp/repair.out")"
pass "update-keyring atomically repairs a stray pubring.kbx shadowing pubring.gpg"

# If pubring.kbx already holds an ultimately trusted master key (pub:u:), leave
# it alone even when pubring.gpg also exists.
printf 'healthy keybox\n' >"$gnupg_dir/pubring.kbx"
: >"$log_file"
rm -f "$test_tmp/list-calls"
KEYRING_TEST_MASTER_TRUST=u run_keyring >"$test_tmp/keep-kbx.out" 2>&1 ||
  fail "update-keyring leaves a healthy pubring.kbx alone" "$(cat "$test_tmp/keep-kbx.out")"
[[ -f $gnupg_dir/pubring.kbx ]] || fail "update-keyring must not delete a pubring.kbx with a trusted master key"
! grep -Eq $'^sudo\tgpg\t.*--check-trustdb$' "$log_file" ||
  fail "update-keyring must not rebuild trustdb when pubring.kbx is healthy" "$(cat "$log_file")"
rm -f "$gnupg_dir/pubring.gpg" "$gnupg_dir/pubring.kbx" "$gnupg_dir/trustdb.gpg" "$keyrings_dir/omarchy-trusted"
pass "update-keyring leaves a healthy pubring.kbx with an ultimately trusted master key alone"

# If pacman-key --populate fails after pubring.kbx has been removed, the pending
# marker stays in gnupg so the next update still finishes --populate and clears it.
printf 'real keyring\n' >"$gnupg_dir/pubring.gpg"
printf 'stray keybox\n' >"$gnupg_dir/pubring.kbx"
printf 'original trustdb\n' >"$gnupg_dir/trustdb.gpg"
printf '40DFB630FF42BCFFB047046CF0134EE680CAC571:4:\n' >"$keyrings_dir/omarchy-trusted"
: >"$log_file"
rm -f "$test_tmp/list-calls"
if KEYRING_TEST_OMARCHY_TRUST=- KEYRING_TEST_POPULATE_STATUS=1 run_keyring >"$test_tmp/repair-pop-fail.out" 2>&1; then
  fail "update-keyring fails when pacman-key --populate fails during repair"
fi
[[ ! -e $gnupg_dir/pubring.kbx && -f $gnupg_dir/.omarchy-populate-pending ]] ||
  fail "failed --populate leaves .omarchy-populate-pending behind for retry"

: >"$log_file"
rm -f "$test_tmp/list-calls"
run_keyring >"$test_tmp/repair-pop-retry.out" 2>&1 ||
  fail "retry finishes pending pacman-key --populate after pubring.kbx is gone" "$(cat "$test_tmp/repair-pop-retry.out")"
grep -Eq $'^sudo\tpacman-key\t--populate$' "$log_file" ||
  fail "retry did not rerun pacman-key --populate" "$(cat "$log_file")"
[[ ! -e $gnupg_dir/.omarchy-populate-pending ]] ||
  fail "successful retry did not clear .omarchy-populate-pending"
rm -f "$gnupg_dir/pubring.gpg" "$gnupg_dir/trustdb.gpg" "$keyrings_dir/omarchy-trusted"
pass "update-keyring retries interrupted pacman-key --populate on the next run"

# Offline --local mode repairs installed untrusted Arch and Omarchy keyrings
# without touching WKD or pacman -Sy, and is a no-op when already trusted.
printf '# Arch master keys\n\n1111111111111111111111111111111111111111:4:\n2222222222222222222222222222222222222222:4:' >"$keyrings_dir/archlinux-trusted"
printf '%s:4:\n%s:4:\n' "$omarchy_key" "$omarchy_key2" >"$keyrings_dir/omarchy-trusted"

: >"$log_file"
rm -f "$test_tmp/list-calls"
KEYRING_TEST_INSTALLED="archlinux-keyring omarchy-keyring" run_keyring --local >"$test_tmp/local-ok.out" 2>&1 ||
  fail "update-keyring --local succeeds when installed keyrings are already trusted" "$(cat "$test_tmp/local-ok.out")"
! grep -Eq $'^(wkd\t|sudo\t(-n\t)?(pacman\t|pacman-key\t--populate))' "$log_file" ||
  fail "update-keyring --local does not repopulate or hit network when already trusted" "$(cat "$log_file")"
[[ ! -s $test_tmp/local-ok.out ]] ||
  fail "update-keyring --local stays quiet when already trusted" "$(cat "$test_tmp/local-ok.out")"
pass "update-keyring --local is a quiet offline no-op when installed keyrings are trusted"

: >"$log_file"
rm -f "$test_tmp/list-calls"
KEYRING_TEST_INSTALLED="archlinux-keyring omarchy-keyring" KEYRING_TEST_ARCH_TRUST=- KEYRING_TEST_OMARCHY2_TRUST=- run_keyring --local >"$test_tmp/local-repair.out" 2>&1 ||
  fail "update-keyring --local repairs untrusted Arch and Omarchy keyrings" "$(cat "$test_tmp/local-repair.out")"
grep -Fq $'sudo\t-n\tpacman-key\t--populate\tarchlinux' "$log_file" ||
  fail "update-keyring --local repopulates untrusted archlinux keyring" "$(cat "$log_file")"
grep -Fq $'sudo\t-n\tpacman-key\t--populate\tomarchy' "$log_file" ||
  fail "update-keyring --local repopulates untrusted omarchy keyring" "$(cat "$log_file")"
! grep -Eq $'^(wkd\t|sudo\t(-n\t)?pacman\t)' "$log_file" ||
  fail "update-keyring --local never runs WKD or pacman sync" "$(cat "$log_file")"
pass "update-keyring --local repairs untrusted Arch and Omarchy keyrings offline"

: >"$log_file"
rm -f "$test_tmp/list-calls"
KEYRING_TEST_PLATFORM=aarch64 KEYRING_TEST_ARM=1 KEYRING_TEST_ALARM_TRUST=- run_keyring --local >"$test_tmp/local-arm.out" 2>&1 ||
  fail "update-keyring --local populates an untrusted Arch Linux ARM keyring on aarch64" "$(cat "$test_tmp/local-arm.out")"
grep -Fq $'sudo\t-n\tpacman-key\t--populate\tarchlinuxarm' "$log_file" ||
  fail "update-keyring --local did not populate archlinuxarm on aarch64" "$(cat "$log_file")"
pass "update-keyring --local populates an untrusted Arch Linux ARM keyring on aarch64"

: >"$log_file"
rm -f "$test_tmp/list-calls"
status=0
KEYRING_TEST_INSTALLED="archlinux-keyring" KEYRING_TEST_ARCH_TRUST=- KEYRING_TEST_ARCH_FIX=- KEYRING_TEST_WKD_TIMER_ACTIVE=1 run_keyring --local >"$test_tmp/local-fail.out" 2>&1 || status=$?
(( status != 0 )) || fail "update-keyring --local fails when trust cannot be restored"
grep -Fq "archlinux signing keys are still not trusted" "$test_tmp/local-fail.out" ||
  fail "update-keyring --local reports unresolved trust failure" "$(cat "$test_tmp/local-fail.out")"
grep -Fq $'sudo\t-n\tsystemctl\tstart\tarchlinux-keyring-wkd-sync.timer' "$log_file" ||
  fail "update-keyring --local restores a paused wkd-sync timer on failure" "$(cat "$log_file")"
pass "update-keyring --local fails on unresolved trust and restores wkd-sync timer"

: >"$log_file"
status=0
run_keyring --bogus >"$test_tmp/bogus.out" 2>&1 || status=$?
(( status == 2 )) || fail "update-keyring exits 2 on an unknown option" "status=$status"
[[ ! -s $log_file ]] || fail "update-keyring rejects unknown options before running sudo or systemctl" "$(cat "$log_file")"
pass "update-keyring rejects unknown options with exit 2 before running sudo or systemctl"

# Standalone runs (including --local from standalone omarchy-migrate) pause an
# active wkd-sync timer, wait for an in-flight oneshot run, and restore it on exit.
: >"$log_file"
rm -f "$test_tmp/list-calls"
KEYRING_TEST_INSTALLED="archlinux-keyring omarchy-keyring" KEYRING_TEST_ARCH_TRUST=- KEYRING_TEST_WKD_TIMER_ACTIVE=1 KEYRING_TEST_WKD_SERVICE_MODE=oneshot-then-done run_keyring --local >"$test_tmp/wkd-local.out" 2>&1 ||
  fail "update-keyring --local succeeds after waiting for wkd-sync oneshot" "$(cat "$test_tmp/wkd-local.out")"
stop_line=$(grep -m1 -nFx $'sudo\t-n\tsystemctl\tstop\tarchlinux-keyring-wkd-sync.timer' "$log_file" | cut -d: -f1 || true)
populate_line=$(grep -m1 -nFx $'sudo\t-n\tpacman-key\t--populate\tarchlinux' "$log_file" | cut -d: -f1 || true)
start_line=$(grep -m1 -nFx $'sudo\t-n\tsystemctl\tstart\tarchlinux-keyring-wkd-sync.timer' "$log_file" | cut -d: -f1 || true)
[[ -n $stop_line && -n $populate_line && -n $start_line ]] &&
  (( stop_line < populate_line && populate_line < start_line )) ||
  fail "update-keyring --local pauses wkd-sync timer before keyring access and restarts it on exit" "$(cat "$log_file")"
! grep -Fq $'sudo\t-n\tsystemctl\tstop\tarchlinux-keyring-wkd-sync.service' "$log_file" ||
  fail "update-keyring waits for an in-flight wkd-sync oneshot instead of killing it" "$(cat "$log_file")"
(( $(<"$test_tmp/wkd-polls") >= 3 )) ||
  fail "update-keyring polled wkd-sync until activating oneshot and queued job finished" "polls=$(<"$test_tmp/wkd-polls")"
pass "update-keyring --local pauses active wkd-sync timer, waits for oneshot, and restores timer"

# When omarchy-update already paused the timer, omarchy-update-keyring cancels
# any queued auto-restart and leaves the inactive timer stopped on exit.
: >"$log_file"
rm -f "$test_tmp/list-calls"
KEYRING_TEST_INSTALLED="archlinux-keyring omarchy-keyring" KEYRING_TEST_WKD_TIMER_ACTIVE=0 KEYRING_TEST_WKD_SERVICE_MODE=auto-restart run_keyring --local >"$test_tmp/wkd-autorestart.out" 2>&1 ||
  fail "update-keyring --local cancels queued wkd-sync auto-restart" "$(cat "$test_tmp/wkd-autorestart.out")"
grep -Fq $'sudo\t-n\tsystemctl\tstop\tarchlinux-keyring-wkd-sync.service' "$log_file" ||
  fail "update-keyring stops queued wkd-sync auto-restart" "$(cat "$log_file")"
! grep -Fq $'sudo\t-n\tsystemctl\tstart\tarchlinux-keyring-wkd-sync.timer' "$log_file" ||
  fail "update-keyring leaves an already-paused wkd-sync timer stopped" "$(cat "$log_file")"
pass "update-keyring stops queued wkd-sync auto-restart and leaves an inactive timer stopped"

# ── opt-in CachyOS keyring guard ─────────────────────────────────────────────

: >"$log_file"
rm -f "$test_tmp/list-calls" "$platform_keyrings"
KEYRING_TEST_CACHYOS_ACTIVE=1 KEYRING_TEST_INSTALLED="archlinux-keyring omarchy-keyring cachyos-keyring" \
  KEYRING_TEST_CACHYOS_TRUST=f run_keyring >"$test_tmp/cachyos-trusted.out" 2>&1 ||
  fail "update-keyring refreshes and verifies the CachyOS keyring when opted in" "$(cat "$test_tmp/cachyos-trusted.out")"
grep -F "Keys are correct" "$test_tmp/cachyos-trusted.out" >/dev/null ||
  fail "update-keyring reports success with a trusted CachyOS keyring" "$(cat "$test_tmp/cachyos-trusted.out")"
grep -Eq $'^sudo\tpacman\t-Sy\t--needed\t--noconfirm\tarchlinux-keyring\tomarchy-keyring\tcachyos-keyring$' "$log_file" ||
  fail "update-keyring refreshes cachyos-keyring in lockstep" "$(cat "$log_file")"
! grep -Eq $'^(curl|sha512sum)\t' "$log_file" ||
  fail "a trusted CachyOS keyring needs no key bootstrap" "$(cat "$log_file")"
pass "update-keyring refreshes and verifies an installed CachyOS keyring when opted in"

: >"$log_file"
rm -f "$test_tmp/list-calls"
KEYRING_TEST_CACHYOS_ACTIVE=1 KEYRING_TEST_INSTALLED="archlinux-keyring omarchy-keyring cachyos-keyring" \
  KEYRING_TEST_CACHYOS_TRUST=f run_keyring --local >"$test_tmp/cachyos-local.out" 2>&1 ||
  fail "update-keyring --local verifies a trusted CachyOS keyring offline" "$(cat "$test_tmp/cachyos-local.out")"
! grep -Eq $'^(curl|sha512sum\t|sudo\t(-n\t)?pacman\t|wkd\t)' "$log_file" ||
  fail "update-keyring --local does not use the network for a trusted CachyOS keyring" "$(cat "$log_file")"
pass "update-keyring --local verifies a trusted CachyOS keyring without network"

: >"$log_file"
rm -f "$test_tmp/list-calls" "$platform_keyrings"
KEYRING_TEST_CACHYOS_ACTIVE=1 KEYRING_TEST_INSTALLED="archlinux-keyring omarchy-keyring cachyos-keyring" \
  KEYRING_TEST_CACHYOS_TRUST='' KEYRING_TEST_CACHYOS_POPULATE_FIX=- KEYRING_TEST_CACHYOS_FIX=f \
  run_keyring >"$test_tmp/cachyos-repair.out" 2>&1 ||
  fail "update-keyring repairs an untrusted CachyOS key from the pinned HTTPS source" "$(cat "$test_tmp/cachyos-repair.out")"
grep -F "Keys are correct" "$test_tmp/cachyos-repair.out" >/dev/null ||
  fail "update-keyring reports success after CachyOS key repair" "$(cat "$test_tmp/cachyos-repair.out")"
grep -Eq $'^curl\t.*https://raw\\.githubusercontent\\.com/CachyOS/CachyOS-PKGBUILDS/a4b99d76fd7de191c4fff078cec393512a6f2775/cachyos-keyring/cachyos\\.gpg' "$log_file" ||
  fail "CachyOS key repair fetches the pinned HTTPS key" "$(cat "$log_file")"
grep -Eq $'^sha512sum\t' "$log_file" ||
  fail "CachyOS key repair verifies the SHA-512 before import" "$(cat "$log_file")"
grep -Eq $'^sudo\tpacman-key\t--add\t' "$log_file" ||
  fail "CachyOS key repair adds only the verified key" "$(cat "$log_file")"
grep -Eq $'^sudo\tpacman-key\t--lsign-key\t'"$cachyos_key"'$' "$log_file" ||
  fail "CachyOS key repair locally signs the pinned fingerprint" "$(cat "$log_file")"
add_line=$(grep -nE $'^sudo\tpacman-key\t--add\t' "$log_file" | head -1 | cut -d: -f1)
lsign_line=$(grep -nE $'^sudo\tpacman-key\t--lsign-key\t'"$cachyos_key"'$' "$log_file" | head -1 | cut -d: -f1)
refresh_line=$(grep -nE $'^sudo\tpacman\t-Sy\t--needed\t--noconfirm\tarchlinux-keyring\tomarchy-keyring\tcachyos-keyring$' "$log_file" | head -1 | cut -d: -f1)
if [[ -z $add_line || -z $lsign_line || -z $refresh_line ]] || (( add_line >= lsign_line || lsign_line >= refresh_line )); then
  fail "CachyOS key repair completes before the main keyring transaction" "$(cat "$log_file")"
fi
pass "update-keyring repairs an untrusted CachyOS key from the pinned HTTPS key before the transaction"

: >"$log_file"
rm -f "$test_tmp/list-calls" "$platform_keyrings"
KEYRING_TEST_CACHYOS_ACTIVE=1 KEYRING_TEST_INSTALLED="archlinux-keyring omarchy-keyring cachyos-keyring" \
  KEYRING_TEST_CACHYOS_TRUST='' KEYRING_TEST_CACHYOS_OWNERTRUST='' \
  KEYRING_TEST_CACHYOS_POPULATE_STATUS=1 KEYRING_TEST_CACHYOS_FIX=f \
  run_keyring >"$test_tmp/cachyos-missing-ownertrust.out" 2>&1 ||
  fail "update-keyring repairs missing CachyOS ownertrust before the keyring transaction" "$(cat "$test_tmp/cachyos-missing-ownertrust.out")"
grep -F "Keys are correct" "$test_tmp/cachyos-missing-ownertrust.out" >/dev/null ||
  fail "update-keyring reports success with missing CachyOS ownertrust" "$(cat "$test_tmp/cachyos-missing-ownertrust.out")"
grep -Eq $'^sudo\tpacman\t-Sy\t--needed\t--noconfirm\tarchlinux-keyring\tomarchy-keyring\tcachyos-keyring$' "$log_file" ||
  fail "update-keyring runs the keyring transaction despite missing ownertrust" "$(cat "$log_file")"
import_line=$(grep -nE $'^sudo\tgpg\t.*--import-ownertrust\t.*/cachyos-trusted$' "$log_file" | head -1 | cut -d: -f1)
refresh_line=$(grep -nE $'^sudo\tpacman\t-Sy\t--needed\t--noconfirm\tarchlinux-keyring\tomarchy-keyring\tcachyos-keyring$' "$log_file" | head -1 | cut -d: -f1)
if [[ -z $import_line || -z $refresh_line ]] || (( import_line >= refresh_line )); then
  fail "missing CachyOS ownertrust is refreshed before the keyring transaction" "$(cat "$log_file")"
fi
pass "update-keyring repairs missing CachyOS ownertrust before the keyring package transaction"

: >"$log_file"
rm -f "$test_tmp/list-calls" "$platform_keyrings"
KEYRING_TEST_CACHYOS_ACTIVE=1 KEYRING_TEST_INSTALLED="archlinux-keyring omarchy-keyring cachyos-keyring" \
  KEYRING_TEST_CACHYOS_TRUST='' KEYRING_TEST_CACHYOS_OWNERTRUST='' \
  KEYRING_TEST_CACHYOS_NO_TRUSTED_FILE=1 KEYRING_TEST_CACHYOS_STALE=1 \
  run_keyring >"$test_tmp/cachyos-stale-keyring.out" 2>&1 ||
  fail "update-keyring recovers a stale CachyOS keyring after the keyring transaction" "$(cat "$test_tmp/cachyos-stale-keyring.out")"
grep -F "Keys are correct" "$test_tmp/cachyos-stale-keyring.out" >/dev/null ||
  fail "update-keyring reports success after repairing a stale CachyOS keyring" "$(cat "$test_tmp/cachyos-stale-keyring.out")"
first_populate=$(grep -nE $'^sudo\tpacman-key\t--populate\tcachyos$' "$log_file" | head -1 | cut -d: -f1)
last_populate=$(grep -nE $'^sudo\tpacman-key\t--populate\tcachyos$' "$log_file" | tail -1 | cut -d: -f1)
refresh_line=$(grep -nE $'^sudo\tpacman\t-Sy\t--needed\t--noconfirm\tarchlinux-keyring\tomarchy-keyring\tcachyos-keyring$' "$log_file" | head -1 | cut -d: -f1)
import_line=$(grep -nE $'^sudo\tgpg\t.*--import-ownertrust\t.*/cachyos-trusted$' "$log_file" | tail -1 | cut -d: -f1)
if [[ -z $first_populate || -z $last_populate || -z $refresh_line || -z $import_line ]] ||
  (( first_populate >= refresh_line || refresh_line >= last_populate || refresh_line >= import_line )); then
  fail "update-keyring retries repopulate_keyring for a stale CachyOS keyring after the transaction" "$(cat "$log_file")"
fi
pass "update-keyring retries repopulate_keyring for a stale CachyOS keyring after the keyring transaction"

: >"$log_file"
rm -f "$test_tmp/list-calls"
status=0
KEYRING_TEST_CACHYOS_ACTIVE=1 KEYRING_TEST_INSTALLED="archlinux-keyring omarchy-keyring cachyos-keyring" \
  KEYRING_TEST_CACHYOS_TRUST='' KEYRING_TEST_CACHYOS_POPULATE_FIX=- \
  KEYRING_TEST_SHA512=deadbeef run_keyring >"$test_tmp/cachyos-bad-sha.out" 2>&1 || status=$?
(( status != 0 )) || fail "update-keyring rejects a CachyOS key with the wrong SHA-512"
grep -q "SHA-512 mismatch" "$test_tmp/cachyos-bad-sha.out" ||
  fail "update-keyring names the CachyOS key checksum mismatch" "$(cat "$test_tmp/cachyos-bad-sha.out")"
! grep -Eq $'^sudo\tpacman-key\t--(add|lsign-key)\t' "$log_file" ||
  fail "a wrong CachyOS key checksum is rejected before import or signing" "$(cat "$log_file")"
! grep -Eq $'^sudo\tpacman\t-S' "$log_file" ||
  fail "a wrong CachyOS key checksum stops before the keyring transaction" "$(cat "$log_file")"
pass "update-keyring rejects a CachyOS key with the wrong SHA-512 before import"

: >"$log_file"
rm -f "$test_tmp/list-calls"
status=0
KEYRING_TEST_CACHYOS_ACTIVE=1 KEYRING_TEST_INSTALLED="archlinux-keyring omarchy-keyring cachyos-keyring" \
  KEYRING_TEST_CACHYOS_TRUST='' KEYRING_TEST_CACHYOS_POPULATE_FIX=- \
  KEYRING_TEST_CACHYOS_KEY_FPR=1111111111111111111111111111111111111111 \
  run_keyring >"$test_tmp/cachyos-bad-fpr.out" 2>&1 || status=$?
(( status != 0 )) || fail "update-keyring rejects a CachyOS key with the wrong fingerprint"
grep -q "does not carry the pinned fingerprint" "$test_tmp/cachyos-bad-fpr.out" ||
  fail "update-keyring names the CachyOS key fingerprint mismatch" "$(cat "$test_tmp/cachyos-bad-fpr.out")"
! grep -Eq $'^sudo\tpacman-key\t--(add|lsign-key)\t' "$log_file" ||
  fail "a wrong CachyOS key fingerprint is rejected before import" "$(cat "$log_file")"
! grep -Eq $'^sudo\tpacman\t-S' "$log_file" ||
  fail "a wrong CachyOS key fingerprint stops before the keyring transaction" "$(cat "$log_file")"
pass "update-keyring rejects a CachyOS key with the wrong fingerprint before import"

: >"$log_file"
rm -f "$test_tmp/list-calls"
KEYRING_TEST_CACHYOS_ACTIVE=1 KEYRING_TEST_INSTALLED="archlinux-keyring omarchy-keyring cachyos-keyring" \
  KEYRING_TEST_CACHYOS_TRUST=- KEYRING_TEST_CACHYOS_POPULATE_FIX=f \
  run_keyring --local >"$test_tmp/cachyos-local-repair.out" 2>&1 ||
  fail "update-keyring --local repairs an untrusted CachyOS keyring offline" "$(cat "$test_tmp/cachyos-local-repair.out")"
grep -Fq $'sudo\t-n\tpacman-key\t--populate\tcachyos' "$log_file" ||
  fail "update-keyring --local populates an untrusted cachyos keyring" "$(cat "$log_file")"
! grep -Eq $'^(curl|sha512sum\t)' "$log_file" ||
  fail "update-keyring --local repairs CachyOS offline without fetching a key" "$(cat "$log_file")"
pass "update-keyring --local repairs an untrusted CachyOS keyring offline"

: >"$log_file"
rm -f "$test_tmp/list-calls"
status=0
KEYRING_TEST_CACHYOS_ACTIVE=1 KEYRING_TEST_INSTALLED="archlinux-keyring omarchy-keyring cachyos-keyring" \
  KEYRING_TEST_CACHYOS_TRUST=- KEYRING_TEST_CACHYOS_POPULATE_FIX=- \
  run_keyring --local >"$test_tmp/cachyos-local-fail.out" 2>&1 || status=$?
(( status != 0 )) || fail "update-keyring --local fails while the CachyOS key stays untrusted"
grep -q "cachyos signing keys are still not trusted" "$test_tmp/cachyos-local-fail.out" ||
  fail "update-keyring --local reports the untrusted CachyOS keyring" "$(cat "$test_tmp/cachyos-local-fail.out")"
! grep -Eq $'^(curl|sha512sum\t)' "$log_file" ||
  fail "update-keyring --local does not fall back to network" "$(cat "$log_file")"
pass "update-keyring --local fails on an unrepaired CachyOS keyring without network"

: >"$log_file"
rm -f "$test_tmp/list-calls"
KEYRING_TEST_INSTALLED="archlinux-keyring omarchy-keyring cachyos-keyring" run_keyring \
  >"$test_tmp/cachyos-off.out" 2>&1 || fail "update-keyring behaves normally when the CachyOS backend is off" "$(cat "$test_tmp/cachyos-off.out")"
grep -F "Keys are correct" "$test_tmp/cachyos-off.out" >/dev/null ||
  fail "update-keyring succeeds when the CachyOS backend is off" "$(cat "$test_tmp/cachyos-off.out")"
! grep -Eq $'cachyos|^(curl|sha512sum)\t' "$log_file" ||
  fail "an off CachyOS backend does no CachyOS keyring lookups or refresh" "$(cat "$log_file")"
pass "an off CachyOS backend leaves update-keyring behavior exactly stock"
