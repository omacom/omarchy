echo "Finish Superwhisper setup for installs that came up with it unconfigured"

# Superwhisper became the default dictation backend before first run set it up
# (#17286), and aarch64 images before omacom/omarchy-iso#377 left the package
# out entirely. Both left dictation selected but unusable. setup-user creates
# the app/current link, so its presence means setup already ran.
if [[ $(omarchy-default-dictation 2>/dev/null) == "superwhisper" ]] &&
  [[ ! -e ${XDG_DATA_HOME:-$HOME/.local/share}/superwhisper/app/current ]]; then
  # Setting its shortcut reads the running compositor's bindings. During an
  # upgrade from Omarchy 3 that is still Hyprland 0.56, which lists them as
  # invalid JSON, so finish on the new one.
  if [[ ${OMARCHY_UPGRADE_TO_QUATTRO_LIVE:-0} == "1" ]]; then
    omarchy-provision-next-boot add omarchy-install-dictation-superwhisper-default
  else
    omarchy-install-dictation-superwhisper --background
  fi
fi
