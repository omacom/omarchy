echo "Rebuild the boot image a prebuilt image brought from the machine that built it"

image_dir=/var/lib/omarchy/image
if [[ ! -e $image_dir/target.booted || -e $image_dir/boot-image-rebuilt ]]; then
  exit 0
fi

if [[ $(omarchy-boot-backend) == "none" ]]; then
  sudo mkinitcpio -P </dev/null
else
  sudo omarchy-boot-rebuild --verify-limine </dev/null
fi || {
  echo "A boot image was not rebuilt. Fix the error above, then run omarchy-migrate again before rebooting."
  exit 1
}

sudo sync
sudo install -Dm644 /dev/null "$image_dir/boot-image-rebuilt"
omarchy-state set reboot-required
