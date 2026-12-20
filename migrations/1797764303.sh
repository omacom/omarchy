echo "Re-arm Touch ID after a successful lock-screen password"

if [[ -S /run/aurora-touchid-rearm.sock || -f /usr/lib/security/pam_aurora_touchid.so || -f /usr/lib64/security/pam_aurora_touchid.so ]]; then
  omarchy-apply-lock
fi
