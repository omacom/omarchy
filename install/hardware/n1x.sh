# NVIDIA N1x laptop (GB10-class SoC, MediaTek CPU-side peripherals; first seen
# as the Dell XPS 16 DX16263). Runs in the target chroot from
# omarchy-apply-hardware, after the settings package has dropped its Limine and
# mkinitcpio defaults and before the ISO's final limine-update builds the UKIs.

omarchy-hw-aarch64-n1x || return 0

echo "Detected NVIDIA N1x platform, applying platform configuration..."

# The installer puts linux-omarchy and its headers on the machine, and the N1x
# package list names them. Leave no other kernel for Limine to show.
omarchy-pkg-drop linux linux-headers linux-aarch64 linux-aarch64-headers

# The internal keyboard and touchpad are I2C-HID devices behind the MediaTek
# MT8901 I2C controllers (ACPI NVDA0200). The keyboard hook only pulls in
# drivers/hid, so add the I2C controller and I2C-HID transport to type the disk
# passphrase.
mkdir -p /etc/mkinitcpio.conf.d
cat > /etc/mkinitcpio.conf.d/omarchy-n1x-input.conf <<'CONF'
# N1x: the internal keyboard is I2C-HID behind the MediaTek I2C controllers;
# see install/hardware/n1x.sh.
MODULES+=(i2c_mt65xx i2c_hid_acpi)
CONF

# Console boot contract.
#
# The firmware publishes an ACPI SPCR serial console at 0x16a00000; without
# acpi=nospcr the kernel adopts it and the LUKS prompt and any initramfs
# emergency shell go to a UART nobody is watching. The ISO installer gives
# every aarch64 install console=tty0 acpi=nospcr (00-omarchy-console.conf). The
# entry otherwise boots as quietly as on x86, so the boot splash stays up from
# the LUKS prompt to the login screen.

# cppc_cpufreq leaves CPPC autonomous selection off, so the CPUs follow the
# kernel governor and the energy performance preference that
# power-profiles-daemon sets per profile changes nothing. NVIDIA's RTX Spark
# images turn it on, and their power-profiles-daemon driver relies on it. The
# firmware hands over each core with its CPPC floor raised to its ceiling for a
# faster boot, which autonomous selection would keep (cppc_cpufreq.auto_sel_mode
# copies it into the policy too), so the cores would never slow down. As
# NVIDIA's images do, restore the full range when cppc_cpufreq loads and when a
# core comes back online, then turn autonomous selection on, which programs the
# floor and ceiling from that range.
cat > /etc/udev/rules.d/71-omarchy-n1x-cppc.rules <<'RULES'
# N1x: the firmware hands over each core with its CPPC floor raised to its
# ceiling, so restore the full range and turn on autonomous selection, which
# programs the floor and ceiling from it; see install/hardware/n1x.sh.
ACTION=="add", SUBSYSTEM=="module", KERNEL=="cppc_cpufreq", RUN+="/usr/bin/sh -c 'for p in /sys/devices/system/cpu/cpufreq/policy*; do echo 0 >$$p/auto_select; cat $$p/cpuinfo_max_freq >$$p/scaling_max_freq; cat $$p/cpuinfo_min_freq >$$p/scaling_min_freq; echo 1 >$$p/auto_select; done'"
ACTION=="online", SUBSYSTEM=="cpu", TEST=="cpufreq/auto_select", ATTR{cpufreq/auto_select}="0", ATTR{cpufreq/scaling_max_freq}="$attr{cpufreq/cpuinfo_max_freq}", ATTR{cpufreq/scaling_min_freq}="$attr{cpufreq/cpuinfo_min_freq}", ATTR{cpufreq/auto_select}="1"
RULES

# USB4: linux-omarchy drives the USB4 host routers, keeps them powered and
# keeps a tunnel root port awake while a dock's PCIe tunnel runs through it.
# The firmware leaves those root ports unconfigured, so reserve bus numbers and
# windows for docks behind them. A dock or adapter is approved through
# Omarchy's Thunderbolt authorization prompt, like any other accessory.
#
# The ASUS ProArt P14's sizes are validated with a CalDigit TS4 on all three
# ports. The ProArt P16 has the same three USB4 host routers and tunnel root
# ports and takes the same sizes; a Surface Thunderbolt 4 Dock's PCIe switch
# comes up behind one there. Other N1x laptops (the Dell XPS 16) set aside
# fewer bus numbers, as tested there with a TS4.
if omarchy-hw-match "H7407BA" || omarchy-hw-match "H7607BA"; then
  omarchy-boot-cmdline set 00-omarchy-n1x-usb4 pci=hpbussize=0x80,hpmmiosize=32M,hpmmioprefsize=32G
else
  omarchy-boot-cmdline set 00-omarchy-n1x-usb4 pci=hpbussize=0x20
fi

# GPU policy, decided by the system firmware version.
#
# Dell's pre-release firmware (0.x, e.g. 0.60.1) leaves the GPU's secure boot
# unanswered: the open driver binds 10de:2e06 but cannot boot the GSP (FWSEC
# chain-of-trust timeout), and its dead render node aborts Hyprland. Keep the
# whole stack unloaded there so Hyprland renders in software on the firmware
# framebuffer. install lines also stop explicit modprobe calls (nvidia-smi,
# session start) that a blacklist alone allows.
#
# Release firmware (Dell 1.0.4 and later, ASUS H7407BA.302 and later) boots the
# GSP. There the GPU drives the panel:
# early KMS so the console and LUKS prompt land on nvidia-drm's fbdev, and
# the firmware framebuffer driver is blacklisted (as NVIDIA ships on the
# Spark) so Hyprland sees exactly one DRM device. Verified 2026-09-11:
# eDP-1 at 1920x1200@120 with nothing else configured.
#
# The Surface Laptop Ultra has release firmware but also resets the SoC without
# n1x_carveout_memmap, so omarchy-n1x-gpu-modules fails there until it's built.
bios_version=$(cat /sys/class/dmi/id/bios_version 2>/dev/null || true)
rm -f /etc/modprobe.d/nvidia.conf /etc/modprobe.d/omarchy-n1x-nvidia-memory-pools.conf /etc/mkinitcpio.conf.d/nvidia.conf /etc/modprobe.d/omarchy-n1x-nvidia-disable.conf
if [[ ! $bios_version =~ ^0\. ]] && n1x_gpu_modules=$(omarchy-n1x-gpu-modules); then
  echo "N1x firmware $bios_version: GPU drives the panel"
  OMARCHY_PKG_DEFER=1 omarchy-pkg-add linux-omarchy-nvidia-open nvidia-utils libva-nvidia-driver nvidia-container-toolkit
  cat > /etc/modprobe.d/nvidia.conf <<'CONF'
options nvidia_drm modeset=1 fbdev=1
CONF
  # N1x shares unified LPDDR5X between CPU and GB20B GPU; match GB10 and return
  # freed GPU pages to Linux immediately instead of pooling 20-40+ GiB in KReclaimable.
  cat > /etc/modprobe.d/omarchy-n1x-nvidia-memory-pools.conf <<'CONF'
# N1x: return freed GPU memory to the system at once instead of pooling it in
# the driver; see install/hardware/n1x.sh.
options nvidia NVreg_EnableSystemMemoryPools=0
CONF
  printf 'MODULES+=(%s)\n' "$n1x_gpu_modules" > /etc/mkinitcpio.conf.d/nvidia.conf
  cat > /etc/mkinitcpio.conf.d/omarchy-n1x-nvidia-firmware.conf <<'CONF'
# N1x: the Blackwell GPU boots its GSP from the ga10x firmware. The nvidia
# module also lists Turing's (tu10x), which only Turing GPUs load: leave it out
# of the initramfs, about 32 MB. mkinitcpio sources this file again after the
# hooks run, so add_firmware is wrapped only once. It returns the status of the
# firmware it did add, which add_module reads to warn about missing firmware.
if declare -F add_firmware >/dev/null && ! declare -F _omarchy_n1x_add_firmware >/dev/null; then
  eval "_omarchy_n1x_$(declare -f add_firmware)"
  add_firmware() {
    local fw
    local -a kept=()
    local -i status=0
    for fw; do
      case $fw in
        nvidia/*/gsp_tu10x.bin | nvidia/*/ucodes_tu10x.bin) ;;
        *) kept+=("$fw") ;;
      esac
    done
    if ((${#kept[@]})); then
      _omarchy_n1x_add_firmware "${kept[@]}" || status=$?
    fi
    return "$status"
  }
fi
CONF
  # N1x on firmware >= 1.0: the GPU owns the panel; drop the firmware
  # framebuffer so Hyprland sees one DRM device.
  omarchy-boot-cmdline set 00-omarchy-n1x-gpu initcall_blacklist=simpledrm_platform_driver_init

  # The panel stays at its dim power-on backlight until the NVIDIA backlight
  # is first written: its DPCD brightness registers read zero and nvidia_0
  # reports 100 regardless. systemd-backlight only writes it once the root
  # filesystem is unlocked, so the LUKS prompt is nearly black. An initramfs
  # hook right after the boot splash's (omarchy-splash, or plymouth) writes it
  # first.
  mkdir -p /etc/initcpio/install /etc/initcpio/hooks
  cat > /etc/initcpio/install/omarchy-n1x-boot-brightness <<'HOOK'
#!/bin/bash

build() {
    add_runscript
}

help() {
    cat <<HELPEOF
Light the NVIDIA N1x panel for the LUKS prompt.
HELPEOF
}
HOOK
  cat > /etc/initcpio/hooks/omarchy-n1x-boot-brightness <<'HOOK'
#!/usr/bin/ash

# The panel stays at its dim power-on backlight until the NVIDIA backlight is
# first written, which systemd-backlight only does once the root filesystem is
# unlocked. Write it here so the LUKS prompt is readable;
# systemd-backlight restores the saved level after unlock.
run_hook() {
    if [ -w /sys/class/backlight/nvidia_0/brightness ]; then
        echo 60 > /sys/class/backlight/nvidia_0/brightness
    fi
}
HOOK
  cat > /etc/mkinitcpio.conf.d/zz-omarchy-n1x-boot-brightness.conf <<'CONF'
# N1x: light the panel for the LUKS prompt; see install/hardware/n1x.sh.
# Sorts after omarchy_hooks.conf so HOOKS is already set.
_omarchy_n1x_hooks=()
for _omarchy_n1x_hook in "${HOOKS[@]}"; do
  _omarchy_n1x_hooks+=("$_omarchy_n1x_hook")
  [[ $_omarchy_n1x_hook == omarchy-splash || $_omarchy_n1x_hook == plymouth ]] &&
    _omarchy_n1x_hooks+=(omarchy-n1x-boot-brightness)
done
HOOKS=("${_omarchy_n1x_hooks[@]}")
unset _omarchy_n1x_hooks _omarchy_n1x_hook
CONF
else
  echo "N1x firmware $bios_version: GPU cannot run on this machine; keeping the NVIDIA stack unloaded"
  omarchy-boot-cmdline unset 00-omarchy-n1x-gpu
  rm -f /etc/mkinitcpio.conf.d/zz-omarchy-n1x-boot-brightness.conf \
    /etc/mkinitcpio.conf.d/omarchy-n1x-nvidia-firmware.conf
  cat > /etc/modprobe.d/omarchy-n1x-nvidia-disable.conf <<'CONF'
# N1x: the NVIDIA stack cannot drive this panel here; see install/hardware/n1x.sh.
blacklist nvidia
blacklist nvidia_drm
blacklist nvidia_modeset
blacklist nvidia_uvm
install nvidia /bin/false
install nvidia_drm /bin/false
install nvidia_modeset /bin/false
install nvidia_uvm /bin/false
CONF
fi

mkdir -p /etc/sysctl.d /etc/tmpfiles.d
# Named to sort after 99-omarchy-sysctl.conf (watermark_scale_factor=125),
# reclaiming ~2 GiB of unified memory on 64 GiB N1x laptops.
cat > /etc/sysctl.d/zz-omarchy-n1x-memory.conf <<'CONF'
# N1x: keep the kernel's default free-memory watermark on unified memory; see
# install/hardware/n1x.sh.
vm.watermark_scale_factor=10
CONF
if [[ ${OMARCHY_IMAGE_DEFERRED_HARDWARE:-} == "1" ]]; then
  sysctl -q -p /etc/sysctl.d/zz-omarchy-n1x-memory.conf || true
fi

# Enable ARMv9 64 KiB Contiguous-PTE mTHP on anonymous memory and shmem so
# NVLink-C2C + ARM SMMUv3 ATS incurs 16x fewer TLB misses without 2 MiB compaction stalls.
cat > /etc/tmpfiles.d/omarchy-n1x-mthp.conf <<'CONF'
w /sys/kernel/mm/transparent_hugepage/hugepages-64kB/enabled - - - - always
w /sys/kernel/mm/transparent_hugepage/hugepages-64kB/shmem_enabled - - - - within_size
w /sys/kernel/mm/transparent_hugepage/shmem_enabled - - - - advise
CONF
if [[ ${OMARCHY_IMAGE_DEFERRED_HARDWARE:-} == "1" ]]; then
  systemd-tmpfiles --create /etc/tmpfiles.d/omarchy-n1x-mthp.conf || true
fi

# Event-driven IRQ affinity and AC PlatIdle-DSUOFF daemon; see bin/omarchy-n1x-hw-tune.
install -Dm644 "$OMARCHY_PATH/default/systemd/system/omarchy-n1x-hw-tune.service" \
  /etc/systemd/system/omarchy-n1x-hw-tune.service
systemctl enable omarchy-n1x-hw-tune.service

if [[ ${OMARCHY_IMAGE_DEFERRED_HARDWARE:-} == "1" ]]; then
  systemctl start --no-block omarchy-n1x-hw-tune.service || true
fi

# omarchy-n1x-probe collects hardware and boot evidence on demand and uses
# lspci.
OMARCHY_PKG_DEFER=1 omarchy-pkg-add pciutils
