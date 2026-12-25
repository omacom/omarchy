echo "Configure lock-screen fingerprint PAM when a finger is already enrolled"

lock_pam="${OMARCHY_LOCK_FINGERPRINT_PAM:-/etc/pam.d/omarchy-lock-fingerprint}"
[[ -f $lock_pam ]] && exit 0

# Only an account with sudo can write PAM files.
(( EUID == 0 )) || id -nG | grep -qw wheel || exit 0

# Direct fprintd enrollment saves a print without running Omarchy's wizard, so
# the lock screen never gets its PAM file. Apply the lock helper when a finger
# is already enrolled.
fprintd_list="${OMARCHY_FPRINTD_LIST:-/usr/bin/fprintd-list}"
[[ -x $fprintd_list ]] || exit 0

# A masked fprintd was turned off on purpose and never answers.
case $(systemctl is-enabled fprintd.service 2>/dev/null || true) in
  masked | masked-runtime) exit 0 ;;
esac

if ! fingerprint_status=$("$fprintd_list" "${USER:-$(id -un)}" 2>&1); then
  # Without a reader there is nothing to repair. Any other failure says nothing
  # about enrollment, so leave the migration pending.
  [[ $fingerprint_status == *"No devices available"* ]] && exit 0
  echo "Could not check for enrolled fingerprints. Run omarchy update to try again."
  exit 75
fi

grep -qE '^[[:space:]]*-[[:space:]]*#[0-9]+:' <<< "$fingerprint_status" || exit 0
omarchy-apply-lock --keep-password
