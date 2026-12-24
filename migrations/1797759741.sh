echo "Configure lock-screen fingerprint PAM when a finger is already enrolled"

lock_pam="${OMARCHY_LOCK_FINGERPRINT_PAM:-/etc/pam.d/omarchy-lock-fingerprint}"
[[ -f $lock_pam ]] && exit 0

# Direct fprintd enrollment saves a print without running Omarchy's wizard, so
# the lock screen never gets its PAM file. Apply the lock helper when a finger
# is already enrolled.
if [[ -x /usr/bin/fprintd-list ]]; then
  fingerprint_status=$(/usr/bin/fprintd-list "${USER:-$(id -un)}" 2>&1 || true)
else
  exit 0
fi

grep -qE '^[[:space:]]*-[[:space:]]*#[0-9]+:' <<< "$fingerprint_status" || exit 0
omarchy-apply-lock --keep-password
