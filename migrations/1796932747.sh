echo "Install Intel VA-API drivers for pre-Broadwell and unnamed Intel GPUs"

# Hardware setup previously matched Intel GPUs by lspci marketing name,
# missing older and unnamed parts. See install/hardware/intel/video-acceleration.sh.
if omarchy-hw-x86 && omarchy-hw-pci --class 03 '8086:*'; then
  packages=()
  for pkg in intel-media-driver libvpl vpl-gpu-rt libva-intel-driver; do
    pacman -T "$pkg" >/dev/null || packages+=("$pkg")
  done
  (( ${#packages[@]} == 0 )) || omarchy-pkg-add "${packages[@]}"
fi
