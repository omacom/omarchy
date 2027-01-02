echo "Tell the user when pam_faillock has locked the account"

# Fresh installs drop `silent` from the preauth line via
# install/config/increase-lockout-limit.sh. Existing machines still have
# `preauth silent`, so a lockout looks like a wrong password forever (#13185).
pam=/etc/pam.d/system-auth
if [[ -f $pam ]] && grep -Eq 'pam_faillock\.so[[:space:]]+preauth[[:space:]]+silent' "$pam"; then
  (( EUID == 0 )) || [[ " $(id -nG) " == *" wheel "* ]] || exit 0
  if ! sudo -n true 2>/dev/null; then
    echo "Waiting for sudo authorization to show lockout notices. Run omarchy update as a wheel user."
    exit 75
  fi

  sudo -n sed -i -E 's/(pam_faillock\.so[[:space:]]+preauth)[[:space:]]+silent/\1/' "$pam"
fi
