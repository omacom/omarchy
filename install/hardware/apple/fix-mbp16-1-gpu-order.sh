# The MacBookPro16,1 can hang soon after login when amdgpu binds before i915 and
# drives the panel (#9609). On linux-t2 every GPU waits for apple-gmux before it
# binds (patch 2009, apple-gmux-allow-switching-to-igpu-at-probe), so without
# apple-gmux in the initramfs the first driver to probe once it appears wins, and
# the Radeon sometimes does.
#
# These three settings make Intel win every time, and were tested together on
# a 5300M (#9609): apple_gmux.force_igd=1 switches the panel to Intel when
# apple-gmux probes, and apple_gmux and i915 load from the initramfs in that
# order, ahead of the udev coldplug that loads amdgpu. The busybox initramfs
# loads MODULES in order already; the softdep keeps apple-gmux first when i915
# loads some other way, such as from an earlier MODULES entry or a systemd
# initramfs, where udev and the module list race. Apply them together or not
# at all. They decide which GPU drives the panel, not which one Hyprland
# renders on, so the Radeon stays powered.
if omarchy-hw-match "MacBookPro16,1"; then
  echo "Detected MacBookPro16,1; putting its panel on the Intel GPU at boot"

  omarchy-boot-cmdline set mbp16-1-gpu-order apple_gmux.force_igd=1

  # Sorts after apple-t2.conf, so the T2 keyboard modules still load first, as
  # they did in the tested image.
  mkdir -p /etc/mkinitcpio.conf.d
  cat > /etc/mkinitcpio.conf.d/mbp16-1-gpu-order.conf <<'EOF'
# Load apple-gmux, then i915, before udev loads amdgpu (see apple_gmux.force_igd).
MODULES+=(apple_gmux i915)
EOF

  mkdir -p /etc/modprobe.d
  cat > /etc/modprobe.d/mbp16-1-gpu-order.conf <<'EOF'
# i915 waits for apple-gmux on this machine; load it first.
softdep i915 pre: apple_gmux
EOF
fi
