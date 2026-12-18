# The MacBookPro16,1 can hang soon after login when amdgpu binds before i915 and
# drives the panel (#9609). On linux-t2 every GPU waits for apple-gmux before it
# binds (patch 2009, apple-gmux-allow-switching-to-igpu-at-probe), so without
# apple-gmux in the initramfs the first driver to probe once it appears wins, and
# the Radeon sometimes does.
#
# These settings make Intel win every time, and were tested together on a 5300M
# (#9609) and 5500M (#21416):
# - apple_gmux.force_igd=1 switches the panel to Intel when apple-gmux probes,
#   and apple_gmux and i915 load from the initramfs in that order, ahead of the
#   udev coldplug that loads amdgpu. The busybox initramfs loads MODULES in
#   order already; the softdep keeps apple-gmux first when i915 loads some other
#   way, such as from an earlier MODULES entry or a systemd initramfs.
# - While the panel is muxed to Intel, amdgpu still exposes its unmuxed internal
#   eDP connector as "connected" with a 0-byte EDID and no modes (#21416). That
#   ghost connector breaks Aquamarine's internal-panel tie-break, clamshell
#   detection, workspace layout, and triggers omarchy-hyprland-monitor-modeless
#   reloads. The udev rule and helper below force that ghost connector off once
#   Intel's live eDP panel has a readable EDID. Suppressing the ghost connector
#   also lets Aquamarine pick Intel (i915) as the primary DRM renderer while
#   keeping Radeon (amdgpu) active for external displays and on-demand Vulkan /
#   DRI_PRIME offload.

mkinitcpio_conf_dir=${OMARCHY_MBP16_1_MKINITCPIO_CONF_DIR:-/etc/mkinitcpio.conf.d}
modprobe_conf_dir=${OMARCHY_MBP16_1_MODPROBE_CONF_DIR:-/etc/modprobe.d}
udev_rules_dir=${OMARCHY_MBP16_1_UDEV_RULES_DIR:-/etc/udev/rules.d}
libexec_dir=${OMARCHY_MBP16_1_LIBEXEC_DIR:-/usr/local/libexec}
run_udev_dir=${OMARCHY_MBP16_1_RUN_UDEV_DIR:-/run/udev}

if omarchy-hw-match "MacBookPro16,1"; then
  echo "Detected MacBookPro16,1; putting its panel on the Intel GPU at boot"

  omarchy-boot-cmdline set mbp16-1-gpu-order apple_gmux.force_igd=1

  mkdir -p "$libexec_dir"
  cat >"$libexec_dir/omarchy-mbp16-1-disable-ghost-edp" <<'EOF'
#!/bin/sh
# Force off the AMD dGPU's unmuxed ghost eDP connector on MacBookPro16,1 when
# apple_gmux.force_igd=1 puts the panel on the Intel iGPU (#21416). Plain POSIX
# sh so it also runs inside the busybox initramfs.
set -eu

SYSFS_ROOT="${SYSFS_ROOT:-/sys}"
PROC_CMDLINE="${PROC_CMDLINE:-/proc/cmdline}"

grep -qwE 'apple_gmux\.force_igd=(1|Y|y|on|true)' "$PROC_CMDLINE" 2>/dev/null || exit 0
[ "$(cat "$SYSFS_ROOT/class/dmi/id/product_name" 2>/dev/null || true)" = "MacBookPro16,1" ] || exit 0

# drm_sysfs reports a stat size of 0 for the binary edid attribute, so test -s
# always fails. Read one byte instead.
edid_has_bytes() {
  [ "$(head -c 1 "$1" 2>/dev/null | wc -c)" -gt 0 ]
}

# Never hide an AMD connector unless Intel is driving a live panel with EDID.
intel_ok=0
for c in "$SYSFS_ROOT"/bus/pci/drivers/i915/*/drm/card*/card*-eDP-*; do
  [ -e "$c/status" ] || continue
  if [ "$(cat "$c/status" 2>/dev/null || true)" = "connected" ] && edid_has_bytes "$c/edid"; then
    intel_ok=1
    break
  fi
done
[ "$intel_ok" -eq 1 ] || exit 0

for c in "$SYSFS_ROOT"/bus/pci/drivers/amdgpu/*/drm/card*/card*-eDP-*; do
  [ -e "$c/status" ] || continue
  [ -w "$c/status" ] || continue
  [ "$(cat "$c/status" 2>/dev/null || true)" != "disconnected" ] || continue
  if edid_has_bytes "$c/edid"; then
    continue
  fi
  echo off >"$c/status"
done
exit 0
EOF
  chmod 0755 "$libexec_dir/omarchy-mbp16-1-disable-ghost-edp"

  mkdir -p "$udev_rules_dir"
  cat >"$udev_rules_dir/85-omarchy-mbp16-1-ghost-edp.rules" <<'EOF'
# Suppress the unmuxed AMD ghost eDP connector on MacBookPro16,1 when
# apple_gmux.force_igd=1 switches the internal panel to Intel (i915).
SUBSYSTEM!="drm", GOTO="omarchy_mbp16_1_ghost_edp_end"
ATTR{[dmi/id]product_name}!="MacBookPro16,1", GOTO="omarchy_mbp16_1_ghost_edp_end"
IMPORT{cmdline}="apple_gmux.force_igd"
ENV{apple_gmux.force_igd}!="1|Y|y|on|true", GOTO="omarchy_mbp16_1_ghost_edp_end"
ACTION=="add|change", KERNEL=="card[0-9]*-eDP-*", SUBSYSTEMS=="pci", DRIVERS=="amdgpu|i915", \
  RUN+="/usr/local/libexec/omarchy-mbp16-1-disable-ghost-edp"
ACTION=="change", KERNEL=="card[0-9]*", SUBSYSTEMS=="pci", DRIVERS=="amdgpu", ENV{HOTPLUG}=="1", \
  RUN+="/usr/local/libexec/omarchy-mbp16-1-disable-ghost-edp"
LABEL="omarchy_mbp16_1_ghost_edp_end"
EOF

  # Sorts after apple-t2.conf, so the T2 keyboard modules still load first, as
  # they did in the tested image. Bundle the ghost-eDP udev rule and helper so
  # the unmuxed AMD connector is forced off before the compositor starts.
  mkdir -p "$mkinitcpio_conf_dir"
  cat >"$mkinitcpio_conf_dir/mbp16-1-gpu-order.conf" <<'EOF'
# Load apple-gmux, then i915, before udev loads amdgpu (see apple_gmux.force_igd),
# and suppress AMD's unmuxed ghost eDP connector from the initramfs.
MODULES+=(apple_gmux i915)
FILES+=(/etc/udev/rules.d/85-omarchy-mbp16-1-ghost-edp.rules /usr/local/libexec/omarchy-mbp16-1-disable-ghost-edp)
BINARIES+=(head wc grep)
EOF

  mkdir -p "$modprobe_conf_dir"
  cat >"$modprobe_conf_dir/mbp16-1-gpu-order.conf" <<'EOF'
# i915 waits for apple-gmux on this machine; load it first.
softdep i915 pre: apple_gmux
EOF

  if [[ ($udev_rules_dir == "/etc/udev/rules.d" || -n ${OMARCHY_MBP16_1_RUN_UDEV_DIR:-}) && -d $run_udev_dir ]] &&
    ! systemd-detect-virt --chroot >/dev/null 2>&1; then
    udevadm control --reload >/dev/null 2>&1 || true
    udevadm trigger --action=change --subsystem-match=drm --sysname-match='card*-eDP-*' >/dev/null 2>&1 || true
  fi
fi
