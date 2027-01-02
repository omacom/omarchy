source "$OMARCHY_INSTALL/helpers/image-target.sh"
if omarchy_image_is_cloud; then
  omarchy_cloud_image=1
else
  omarchy_cloud_image=0
fi

run_logged "$OMARCHY_INSTALL/config/pacman-keyring.sh"
run_logged "$OMARCHY_INSTALL/config/theme-system.sh"
run_logged "$OMARCHY_INSTALL/config/browser-policy.sh"
run_logged "$OMARCHY_INSTALL/config/increase-lockout-limit.sh"
run_logged "$OMARCHY_INSTALL/config/lockscreen-pam.sh"
run_logged "$OMARCHY_INSTALL/config/ssh-command-path.sh"
run_logged "$OMARCHY_INSTALL/config/ssh-keepalive.sh"
run_logged "$OMARCHY_INSTALL/config/docker.sh"
if (( ! omarchy_cloud_image )); then
  run_logged "$OMARCHY_INSTALL/config/ntsync.sh"
fi
run_logged "$OMARCHY_INSTALL/config/locale.sh"
run_logged "$OMARCHY_INSTALL/config/language.sh"
run_logged "$OMARCHY_INSTALL/config/region.sh"
if (( omarchy_cloud_image )); then
  run_logged "$OMARCHY_INSTALL/config/cloud.sh"
else
  run_logged "$OMARCHY_INSTALL/config/snapper.sh"
  run_logged "$OMARCHY_INSTALL/config/tmp.sh"
  run_logged "$OMARCHY_INSTALL/config/enable-services.sh"
  run_logged "$OMARCHY_INSTALL/config/firewall.sh"
  run_logged "$OMARCHY_INSTALL/config/usb-lock.sh"
fi
