echo "Gate lock screen fingerprint auth behind the lid state"

# Existing enrolled setups have pam_fprintd in /etc/pam.d/omarchy-lock-fingerprint
# without a lid gate. When the lid closes before suspend, locking arms fprintd
# while the lid is shut, which can leave hardware fingerprint MCUs (such as the
# ChromeOS FPMCU over USB) active during s2idle and cause periodic spurious wakes.
# Insert a pam_exec gate before pam_fprintd so fingerprint auth fails fast while
# the lid is closed. New setups already get this from omarchy-apply-lock.

lock_pam="${OMARCHY_LOCK_FINGERPRINT_PAM:-/etc/pam.d/omarchy-lock-fingerprint}"
gate="auth       [success=die default=ignore] pam_exec.so quiet /usr/bin/omarchy-hw-laptop-closed"

if [[ -f $lock_pam ]] &&
  grep -q 'pam_fprintd\.so' "$lock_pam" &&
  ! grep -q 'omarchy-hw-laptop-closed' "$lock_pam"; then
  sudo sed -i "/pam_fprintd\.so/i $gate" "$lock_pam"
fi
