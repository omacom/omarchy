# Headless cloud images have no local display manager; sessions run via
# omarchy-cloud-headless.service under loginctl enable-linger.
source "$OMARCHY_INSTALL/helpers/image-target.sh"
if omarchy_image_is_cloud; then
  return 0 2>/dev/null || exit 0
fi

# greetd shows the login screen (default/splash/greeter). Who it signs in, and
# whether boot signs them in by itself, is the ISO's to set through
# omarchy-system-login, since it knows whether the target is encrypted; until
# then it offers the first person's account.
omarchy-system-login --reset
systemctl enable greetd.service
