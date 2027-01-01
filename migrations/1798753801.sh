echo "Gate sudo fingerprint auth behind a controlling terminal (password for non-TTY sudo)"

# Existing fingerprint setups have pam_fprintd in /etc/pam.d/sudo without a
# non-TTY gate, so non-interactive sudo (such as setsid -w sudo -S from a
# graphical panel) blocks on the fingerprint reader for 30 seconds before
# reading the piped password. Insert the pam_succeed_if gate before the
# clamshell gate (or before pam_fprintd if no clamshell gate is present). New
# setups already get this from omarchy-apply-fingerprint-pam.

pam="/etc/pam.d/sudo"

if [[ -f $pam ]] &&
  grep -q 'pam_fprintd\.so' "$pam" &&
  ! grep -q 'pam_succeed_if\.so quiet tty in :unknown' "$pam"; then
  if grep -q 'omarchy-hw-laptop-closed' "$pam"; then
    sudo sed -i "/omarchy-hw-laptop-closed/i auth      [success=2 default=ignore] pam_succeed_if.so quiet tty in :unknown" "$pam"
  else
    sudo sed -i "/pam_fprintd\.so/i auth      [success=1 default=ignore] pam_succeed_if.so quiet tty in :unknown" "$pam"
  fi
fi
