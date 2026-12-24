# NVIDIA GPUs are selected through the ported CachyOS chwd profile engine
# (install/helpers/chwd_profile_engine, GPL-3.0-only; see NOTICE.md) and then
# adapted to Omarchy's package and boot conventions. The N1x laptop's
# on-package GPU is still handled by install/hardware/n1x.sh: whether the GPU
# may drive the panel depends on the system firmware and on the DKMS build, and
# there are no 32-bit libraries.
if omarchy-hw-aarch64-n1x; then
  echo "NVIDIA N1x platform detected; GPU driver policy is owned by hardware/n1x.sh"
elif omarchy-hw-nvidia; then
  engine_cli="${OMARCHY_PATH:?}/install/helpers/chwd_profile_engine/cli.py"
  profile_root="${OMARCHY_PROFILE_ROOT:-}"
  acpi_devices="${OMARCHY_ACPI_DEVICES:-/sys/bus/acpi/devices}"

  # Select profiles through the engine's chwd priority/conflict-group matching
  # for NVIDIA display devices. Vendor 10de keeps other GPU/non-GPU profiles out.
  plan_json=$(python3 "$engine_cli" plan --autoconfigure --class 03 --vendor 10de --force --json) || {
    echo "Could not select an NVIDIA GPU profile" >&2
    exit 0
  }
  mapfile -t selected_profiles < <(
    python3 -c 'import json, sys
data = json.load(sys.stdin)
for profile in data.get("profiles", []):
    print(profile["name"])
' <<<"$plan_json"
  )

  if (( ${#selected_profiles[@]} == 0 )); then
    echo "No compatible driver for your NVIDIA GPU. See: https://wiki.archlinux.org/title/NVIDIA"
    exit 0
  fi

  has_gsp=0
  if omarchy-hw-nvidia-gsp; then
    has_gsp=1
  fi
  has_nvidia_driver=0

  for profile in "${selected_profiles[@]}"; do
    case "$profile" in
      nvidia-dkms-580xx*)
        if ! omarchy-hw-x86; then
          echo "No compatible driver for your NVIDIA GPU. See: https://wiki.archlinux.org/title/NVIDIA"
          exit 0
        fi
        ;;
    esac

    # --omit-lib32 preserves Omarchy's policy that 32-bit NVIDIA userspace is
    # installed by omarchy-install-gaming-gpu-lib32 when a game launcher needs
    # it (the ported profile data itself keeps chwd's lib32 packages).
    OMARCHY_PKG_DEFER=1 python3 "$engine_cli" apply --profile "$profile" --omit-lib32 || exit 1
    case "$profile" in
      nvidia-*) has_nvidia_driver=1 ;;
    esac
  done

  if (( has_nvidia_driver )); then
    # Local models run in Podman, which reaches the GPU through the CDI spec the
    # container toolkit writes.
    OMARCHY_PKG_DEFER=1 omarchy-pkg-add nvidia-container-toolkit

    # Dynamic Boost raises mobile RTX power ceilings above the firmware fallback
    # (e.g. 95 W -> 175 W); NVDA0820 is the ACPI NVPCF device it talks to, so
    # gating on it keeps nvidia-powerd off desktops and unsupported laptops.
    if (( has_gsp )) && omarchy-battery-present &&
      compgen -G "$acpi_devices/NVDA0820:*" >/dev/null; then
      if [[ -n ${OMARCHY_PKG_QUEUE_FILE:-} && -n ${OMARCHY_SERVICE_QUEUE_FILE:-} ]]; then
        printf '%s\n' nvidia-powerd.service >>"$OMARCHY_SERVICE_QUEUE_FILE"
      else
        systemctl enable nvidia-powerd.service
      fi
    fi

    # Per-session Hyprland NVIDIA env vars are handled by default/hypr/nvidia.lua.

    # Configure modprobe for early KMS and mkinitcpio for early loading. Keep
    # any pre-existing machine-owned nvidia.conf untouched by writing Omarchy's
    # copy to omarchy-nvidia.conf; profile removal cleans up only files whose
    # content is still the exact Omarchy-generated text.
    mkdir -p "$profile_root/etc/modprobe.d" "$profile_root/etc/mkinitcpio.conf.d"
    modprobe_content='options nvidia_drm modeset=1'
    modprobe_target="$profile_root/etc/modprobe.d/nvidia.conf"
    if [[ -f $modprobe_target && $(<"$modprobe_target") != "$modprobe_content" ]]; then
      modprobe_target="$profile_root/etc/modprobe.d/omarchy-nvidia.conf"
    fi
    printf '%s\n' "$modprobe_content" >"$modprobe_target"

    mkinitcpio_content='MODULES+=(nvidia nvidia_modeset nvidia_uvm nvidia_drm)'
    mkinitcpio_target="$profile_root/etc/mkinitcpio.conf.d/nvidia.conf"
    if [[ -f $mkinitcpio_target && $(<"$mkinitcpio_target") != "$mkinitcpio_content" ]]; then
      mkinitcpio_target="$profile_root/etc/mkinitcpio.conf.d/omarchy-nvidia.conf"
    fi
    printf '%s\n' "$mkinitcpio_content" >"$mkinitcpio_target"
  fi
fi
