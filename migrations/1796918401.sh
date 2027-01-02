echo "Configure N1x unified memory pools, watermark, and 64 KiB mTHP"

# See install/hardware/n1x.sh, which configures new N1x installs the same way.
omarchy-hw-aarch64-n1x || exit 0

watermark_conf=/etc/sysctl.d/zz-omarchy-n1x-memory.conf
mthp_conf=/etc/tmpfiles.d/omarchy-n1x-mthp.conf
pools_conf=/etc/modprobe.d/omarchy-n1x-nvidia-memory-pools.conf
rebuild_pending=/var/lib/omarchy/migrations/1796918401-rebuild-pending

if [[ ! -f $watermark_conf ]]; then
  sudo mkdir -p /etc/sysctl.d
  sudo tee "$watermark_conf" >/dev/null <<'CONF'
# N1x: keep the kernel's default free-memory watermark on unified memory; see
# install/hardware/n1x.sh.
vm.watermark_scale_factor=10
CONF
  sudo sysctl -q -p "$watermark_conf" || omarchy-state set reboot-required
fi

if [[ ! -f $mthp_conf ]]; then
  sudo mkdir -p /etc/tmpfiles.d
  sudo tee "$mthp_conf" >/dev/null <<'CONF'
w /sys/kernel/mm/transparent_hugepage/hugepages-64kB/enabled - - - - always
w /sys/kernel/mm/transparent_hugepage/hugepages-64kB/shmem_enabled - - - - within_size
w /sys/kernel/mm/transparent_hugepage/shmem_enabled - - - - advise
CONF
  sudo systemd-tmpfiles --create "$mthp_conf" || omarchy-state set reboot-required
fi

# Only configure NVIDIA memory pools when the GPU stack is enabled on this N1x laptop.
if [[ -f /etc/modprobe.d/nvidia.conf && ! -f /etc/modprobe.d/omarchy-n1x-nvidia-disable.conf ]]; then
  boot_backend=$(omarchy-boot-backend --managed 2>/dev/null || true)
  if [[ ! -f $pools_conf ]]; then
    if [[ -n $boot_backend && $boot_backend != "none" ]]; then
      sudo install -Dm644 /dev/null "$rebuild_pending"
    fi
    sudo mkdir -p /etc/modprobe.d
    sudo tee "$pools_conf" >/dev/null <<'CONF'
# N1x: return freed GPU memory to the system at once instead of pooling it in
# the driver; see install/hardware/n1x.sh.
options nvidia NVreg_EnableSystemMemoryPools=0
CONF
    if [[ -z $boot_backend || $boot_backend == "none" ]]; then
      omarchy-state set reboot-required
    fi
  fi

  if [[ -e $rebuild_pending ]]; then
    if [[ -n $boot_backend && $boot_backend != "none" ]]; then
      if ! sudo omarchy-boot-rebuild; then
        echo "A boot image was not rebuilt. Fix the error above, then run omarchy-migrate again before rebooting." >&2
        exit 1
      fi
      omarchy-state set reboot-required
    fi
    sudo rm -f "$rebuild_pending"
  fi
fi
