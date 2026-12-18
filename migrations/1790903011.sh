echo "Switch RetroArch to the glcore video driver on GPUs without Vulkan"

config="$HOME/.config/retroarch/retroarch.cfg"

if [[ -f $config ]] && grep -q '^video_driver = "vulkan"$' "$config"; then
  if omarchy-cmd-missing vulkaninfo; then
    omarchy-pkg-add vulkan-tools
  fi

  if ! "$OMARCHY_PATH/bin/omarchy-hw-vulkan-gpu"; then
    sed --follow-symlinks -i 's/^video_driver = "vulkan"$/video_driver = "glcore"/' "$config"
  fi
fi
