echo "Repair 1Password polkit owners and MCP setgid after a skipped after-install"

if [[ -d /opt/1Password ]] && ! omarchy-1password-finish-install --check >/dev/null 2>&1; then
  (( EUID == 0 )) || [[ " $(id -nG) " == *" wheel "* ]] || exit 0
  if ! sudo -n true 2>/dev/null; then
    echo "Waiting for sudo authorization to repair 1Password. Run omarchy update as a wheel user."
    exit 75
  fi

  omarchy-1password-finish-install
fi
