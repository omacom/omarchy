echo "Load the integrated GPU before NVIDIA in the initramfs on hybrid laptops"

nvidia_conf="${OMARCHY_MKINITCPIO_NVIDIA_CONF:-/etc/mkinitcpio.conf.d/nvidia.conf}"
stock='MODULES+=(nvidia nvidia_modeset nvidia_uvm nvidia_drm)'

[[ -f $nvidia_conf ]] || exit 0
omarchy-hw-hybrid-gpu || exit 0

# shellcheck source=/dev/null
source "${OMARCHY_PATH}/install/hardware/nvidia-hybrid-modules.sh"
igpu_modules=$(nvidia_hybrid_igpu_modules)
[[ -n $igpu_modules ]] || exit 0

updated="MODULES+=($igpu_modules nvidia nvidia_modeset nvidia_uvm nvidia_drm)"

if grep -qxF "$stock" "$nvidia_conf"; then
  tmp=$(mktemp)
  while IFS= read -r line || [[ -n $line ]]; do
    if [[ $line == "$stock" ]]; then
      printf '%s\n' "$updated"
    else
      printf '%s\n' "$line"
    fi
  done <"$nvidia_conf" >"$tmp"
  sudo cp "$tmp" "$nvidia_conf"
  rm -f "$tmp"
elif ! grep -qxF "$updated" "$nvidia_conf"; then
  exit 0
fi

sudo omarchy-boot-rebuild
