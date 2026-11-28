# A hybrid laptop's iGPU drives the panel and its NVIDIA dGPU drives nothing,
# so the dGPU should sit in runtime suspend whenever no program needs it. Two
# defaults prevent that, and one of them also breaks nvidia-smi outright:
#
# - Linux leaves a PCI function at power/control=on, "never power down", and a
#   driver cannot override it. With no workload the card idles in D0 at about
#   10 W, which roughly doubles the machine's idle draw and holds the GPU at
#   47 C.
# - Firmware that cannot place the dGPU's 64 MB BAR0 leaves the driver with an
#   invalid region, so its probe fails and nvidia-smi reports no devices at all
#   ("could not communicate with the NVIDIA driver") on a machine where lspci
#   lists the card.
#
# NVreg_DynamicPowerManagement=0x02 lets the driver park the GPU at runtime even
# while clients hold /dev/nvidia0 open. That is why the compositor does not have
# to be pinned to the iGPU (AQ_DRM_DEVICES) for the card to sleep: with the pin,
# a transient DRM probe is the only remaining user, so every probe wakes the
# card and it flaps on a 15 s timer. Without the pin the compositor's open
# handles keep the card's user count non-zero and the driver sleeps it anyway.
#
# The boot image is rebuilt by the caller: the installer's final limine-update
# builds it on a fresh install, and the migration owed for existing installs
# runs omarchy-boot-rebuild.

pci_devices_path=${OMARCHY_PCI_DEVICES_PATH:-/sys/bus/pci/devices}
udev_rules_dir=${OMARCHY_NVIDIA_HYBRID_UDEV_RULES_DIR:-/etc/udev/rules.d}
rules_file="$udev_rules_dir/71-omarchy-nvidia-hybrid-runtime-pm.rules"

nvidia_hybrid_power() {
  local device params=() realloc=no

  if ! omarchy-hw-hybrid-gpu || ! omarchy-hw-nvidia; then
    return 0
  fi

  # Ask for pci=realloc only where the firmware really left BAR0 unassigned:
  # resource0 is that 64 MB window, and it is empty or missing when nothing was
  # placed. Reallocating windows can also drop an assignment that was fine, so
  # machines that do not need it do not get it.
  #
  # Keep it once it is in effect: with the option applied BAR0 is assigned, so
  # the original omission is no longer observable and a later run would drop
  # the option and break nvidia-smi again.
  case $(omarchy-boot-cmdline get nvidia-hybrid-power 2>/dev/null || true) in
  *pci=realloc*) realloc=yes ;;
  esac

  for device in "$pci_devices_path"/*; do
    [[ -r $device/vendor && -r $device/class ]] || continue
    [[ $(<"$device/vendor") == "0x10de" ]] || continue
    case $(<"$device/class") in
    0x030000 | 0x030200) ;;
    *) continue ;;
    esac
    [[ -s $device/resource0 ]] || realloc=yes
  done

  params=(nvidia.NVreg_DynamicPowerManagement=0x02)
  if [[ $realloc == yes ]]; then
    params+=(pci=realloc)
  fi
  omarchy-boot-cmdline set nvidia-hybrid-power "${params[@]}"

  mkdir -p "$udev_rules_dir"
  cat >"$rules_file" <<'RULES'
# Let a hybrid laptop's NVIDIA GPU enter runtime D3 when it is idle. Linux
# leaves this PCI function at power/control=on, "never power down", which keeps
# the dGPU awake at ~10 W with no workload; see
# install/hardware/nvidia/hybrid-power.sh. Matched on vendor and class rather
# than a PCI address, which firmware is free to renumber. A laptop dGPU is a VGA
# controller (0x030000) or a 3D controller (0x030200), depending on the firmware.
ACTION=="add", SUBSYSTEM=="pci", ATTR{vendor}=="0x10de", ATTR{class}=="0x030000", ATTR{power/control}="auto"
ACTION=="add", SUBSYSTEM=="pci", ATTR{vendor}=="0x10de", ATTR{class}=="0x030200", ATTR{power/control}="auto"
RULES

  if omarchy-cmd-present udevadm; then
    udevadm control --reload
  fi

  # Apply it to the running system too, so an existing install stops the drain
  # now instead of at the next reboot.
  for device in "$pci_devices_path"/*; do
    [[ -r $device/vendor && -r $device/class && -w $device/power/control ]] || continue
    [[ $(<"$device/vendor") == "0x10de" ]] || continue
    case $(<"$device/class") in
    0x030000 | 0x030200) ;;
    *) continue ;;
    esac
    if [[ $(<"$device/power/control") != "auto" ]]; then
      printf 'auto\n' >"$device/power/control"
    fi
  done
}

nvidia_hybrid_power
