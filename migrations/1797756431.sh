echo "Load the integrated GPU before NVIDIA in the initramfs on hybrid laptops"

nvidia_conf="${OMARCHY_MKINITCPIO_NVIDIA_CONF:-/etc/mkinitcpio.conf.d/nvidia.conf}"
stock='MODULES+=(nvidia nvidia_modeset nvidia_uvm nvidia_drm)'

[[ -f $nvidia_conf ]] || exit 0
grep -qxF "$stock" "$nvidia_conf" || exit 0
omarchy-hw-hybrid-gpu || exit 0

igpu_modules=""
omarchy-hw-pci --class 03 8086:* && igpu_modules+="i915 "
omarchy-hw-pci --class 03 1002:* && igpu_modules+="amdgpu "
[[ -n $igpu_modules ]] || exit 0

printf 'MODULES+=(%s nvidia nvidia_modeset nvidia_uvm nvidia_drm)\n' "${igpu_modules% }" | sudo tee "$nvidia_conf" >/dev/null
sudo omarchy-boot-rebuild
