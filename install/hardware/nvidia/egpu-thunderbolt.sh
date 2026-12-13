# Keep the Thunderbolt link to an NVIDIA eGPU attached at install time, so its
# first boot keeps it. See omarchy-device-egpu. A host_reset set anywhere else
# is left alone, and the installer's final limine-update builds the images.
if omarchy-hw-nvidia-egpu && [[ $(omarchy-device-egpu state) == off ]]; then
  omarchy-device-egpu on --no-rebuild
fi
