echo "Render the Plymouth images in the current theme's colors"

[[ ! -f /var/lib/omarchy/login/plymouth/logo.png ]] || exit 0

if [[ ! -x /usr/bin/omarchy-theme-set-splash-plymouth ]]; then
  echo "Waiting for omarchy update with omarchy-theme-set-splash-plymouth"
  exit 75
fi

omarchy-theme-set-splash
