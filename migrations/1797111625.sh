echo "Quiet expected open-lid results in sudo and polkit fingerprint checks"

# Only update the gate shipped by Omarchy. Keep the same helper, control
# flag and fingerprint module. The separate lock PAM stack has no lid gate.
gate='auth      [success=1 default=ignore] pam_exec.so quiet /usr/bin/omarchy-hw-laptop-closed'
for pam in /etc/pam.d/sudo /etc/pam.d/polkit-1; do
  [[ -f $pam && ! -L $pam ]] || continue
  # Leave legacy polkit stacks recognizable to the system-auth repair.
  if [[ $pam == "/etc/pam.d/polkit-1" ]] && ! grep -Eq '^auth[[:space:]]+include[[:space:]]+system-auth$' "$pam"; then
    continue
  fi
  if grep -Fxq "$gate" "$pam"; then
    sudo sed -i 's|^auth      \[success=1 default=ignore\] pam_exec\.so quiet /usr/bin/omarchy-hw-laptop-closed$|auth      [success=1 default=ignore] pam_exec.so quiet quiet_log /usr/bin/omarchy-hw-laptop-closed|' "$pam"
  fi
done
