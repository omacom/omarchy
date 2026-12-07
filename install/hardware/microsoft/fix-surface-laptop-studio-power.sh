# Power management on the Microsoft Surface Laptop Studio (11th-gen Intel Tiger Lake-H):
#
# Booting from a critical low-battery shutdown causes Surface firmware to latch
# Intel RAPL PL4 (peak_power, MSR 0x601) to its 15 W floor. On Windows,
# Microsoft's Surface SMF driver raises PL4 dynamically as the battery recovers
# (see linux-surface/linux-surface#2383); on Linux, PL4 remains clamped at 15 W
# even after AC is connected and the battery charges, capping CPU/iGPU clocks
# around 400-800 MHz until reboot.
#
# Install a udev rule that invokes omarchy-power-surface-pl4 only while PL4 is
# clamped below 30 W, restoring PL4 to the firmware-configured PL2 (short_term)
# limit once external power is online and the battery is non-discharging at >= 20%.

udev_rules_dir=${OMARCHY_SURFACE_LAPTOP_STUDIO_UDEV_RULES_DIR:-/etc/udev/rules.d}
run_udev_dir=${OMARCHY_SURFACE_LAPTOP_STUDIO_RUN_UDEV_DIR:-/run/udev}
dmi_dir=${OMARCHY_SURFACE_LAPTOP_STUDIO_DMI_DIR:-/sys/class/dmi/id}
powercap_dir=${OMARCHY_SURFACE_LAPTOP_STUDIO_POWERCAP_DIR:-/sys/class/powercap}

if omarchy-hw-x86 &&
  [[ -r $dmi_dir/sys_vendor && $(<"$dmi_dir/sys_vendor") == "Microsoft Corporation" ]] &&
  [[ -r $dmi_dir/product_name && $(<"$dmi_dir/product_name") == "Surface Laptop Studio" ]]; then
  mkdir -p "$udev_rules_dir"
  cat >"$udev_rules_dir/90-surface-laptop-studio-pl4.rules" <<'RULES'
# Clear stuck low-battery RAPL PL4 (peak_power) cap on Microsoft Surface Laptop Studio.
# See linux-surface/linux-surface#2383.

# Positive DMI guard so other machines skip all rules.
ATTR{[dmi/id]sys_vendor}=="Microsoft Corporation", ATTR{[dmi/id]product_name}=="Surface Laptop Studio", GOTO="surface_laptop_studio_pl4_start"
GOTO="surface_laptop_studio_pl4_end"
LABEL="surface_laptop_studio_pl4_start"

# Check once intel-rapl:0 appears at boot (often after power_supply) if PL4 is clamped (< 30 W).
ACTION=="add|change", SUBSYSTEM=="powercap", KERNEL=="intel-rapl:0", \
  ATTR{constraint_2_name}=="peak_power", \
  ATTR{constraint_2_power_limit_uw}=="[1-9]??????|[12]???????", \
  TEST=="/usr/bin/omarchy-power-surface-pl4", \
  RUN+="/usr/bin/systemd-run --no-block --collect /usr/bin/omarchy-power-surface-pl4"

# Re-check when external power connects while PL4 is still clamped (< 30 W).
ACTION=="change", SUBSYSTEM=="power_supply", ATTR{type}=="Mains|USB*", ATTR{online}=="1", \
  ATTR{[powercap/intel-rapl:0]constraint_2_name}=="peak_power", \
  ATTR{[powercap/intel-rapl:0]constraint_2_power_limit_uw}=="[1-9]??????|[12]???????", \
  TEST=="/usr/bin/omarchy-power-surface-pl4", \
  RUN+="/usr/bin/systemd-run --no-block --collect /usr/bin/omarchy-power-surface-pl4"

# Re-check when a charging/full battery reaches >= 20% while PL4 is still clamped (< 30 W).
ACTION=="change", SUBSYSTEM=="power_supply", ATTR{type}=="Battery", ATTR{status}=="Charging|Full|Not charging", \
  ATTR{capacity}=="[2-9][0-9]|100", \
  ATTR{[powercap/intel-rapl:0]constraint_2_name}=="peak_power", \
  ATTR{[powercap/intel-rapl:0]constraint_2_power_limit_uw}=="[1-9]??????|[12]???????", \
  TEST=="/usr/bin/omarchy-power-surface-pl4", \
  RUN+="/usr/bin/systemd-run --no-block --collect /usr/bin/omarchy-power-surface-pl4"

LABEL="surface_laptop_studio_pl4_end"
RULES

  # Apply the rules immediately on a live booted system (first-boot setup,
  # omarchy-apply-hardware, and upgrades), skipping install chroots where
  # /run/udev is bind-mounted from the live ISO.
  if [[ ($udev_rules_dir == "/etc/udev/rules.d" || -n ${OMARCHY_SURFACE_LAPTOP_STUDIO_RUN_UDEV_DIR:-}) && -d $run_udev_dir ]] &&
    ! systemd-detect-virt --chroot -q 2>/dev/null &&
    command -v udevadm >/dev/null 2>&1; then
    udevadm control --reload >/dev/null 2>&1 || true
    if [[ -d $powercap_dir/intel-rapl:0 ]]; then
      udevadm trigger --action=change --sysname-match="intel-rapl:0" --subsystem-match=powercap >/dev/null 2>&1 || true
    fi
  fi
fi
