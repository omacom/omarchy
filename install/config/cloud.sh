# Headless cloud VM image setup. Runs only when /var/lib/omarchy/image/target
# declares profile=cloud or /etc/omarchy/profile contains cloud.
#
# Configures a generic, zero-credential Omarchy Cloud headless image ready for
# cloud-init provisioning and gliff remote desktop access on x86_64 and aarch64:
#   - Autoloads vkms so a virtual DRM KMS device exists without a GPU
#   - Persists /etc/omarchy/profile=cloud past first-boot manifest retirement
#   - Globally enables omarchy-cloud-headless.service for non-system users
#   - Enables cloud system services (requiring SSH, seatd, networkd, resolved)
#   - Records seat/video/render groups for deferred user provisioning
#   - Removes any baked SSH host keys so each instance generates its own
source "$OMARCHY_INSTALL/helpers/image-target.sh"
omarchy_image_is_cloud || return 0 2>/dev/null || exit 0

root=$omarchy_image_root

# Load vkms at boot so Hyprland/Aquamarine has a virtual DRM KMS device.
vkms_conf="$root/etc/modules-load.d/vkms.conf"
if [[ ! -e $vkms_conf && ! -L $vkms_conf ]]; then
  install -Dm644 /dev/stdin "$vkms_conf" <<<vkms
fi

# Persist the cloud profile marker across first-boot manifest retirement.
install -Dm644 /dev/stdin "$root/etc/omarchy/profile" <<<cloud

# Enable the persistent headless Omarchy Cloud user service globally so any user
# created by cloud-init starts Hyprland automatically once lingering is enabled.
unit_name="omarchy-cloud-headless.service"
if [[ -f $root/usr/lib/systemd/user/$unit_name ]]; then
  rm -f "$root/etc/systemd/user/$unit_name"
  unit_target="/usr/lib/systemd/user/$unit_name"
else
  install -Dm644 "$OMARCHY_PATH/default/systemd/user/$unit_name" "$root/etc/systemd/user/$unit_name"
  unit_target="/etc/systemd/user/$unit_name"
fi
install -d -m 0755 "$root/etc/systemd/user/default.target.wants"
ln -sfn "$unit_target" "$root/etc/systemd/user/default.target.wants/$unit_name"

# Enable cloud system services. Essential remote-access and networking units
# must be installed; optional units are enabled only when present. Do not mask
# systemd-networkd-wait-online.service: cloud-init depends on
# network-online.target before querying instance metadata services.
required_units=(
  seatd.service
  sshd.service
  systemd-networkd.service
  systemd-resolved.service
)
optional_units=(
  systemd-timesyncd.service
  systemd-oomd.service
  linux-modules-cleanup.service
  docker.socket
  tailscaled.service
  cloud-init-local.service
  cloud-init-main.service
  cloud-init-network.service
  cloud-init.service
  cloud-config.service
  cloud-final.service
)
to_enable=()
for unit in "${required_units[@]}"; do
  if [[ ! -e $root/usr/lib/systemd/system/$unit && ! -e $root/etc/systemd/system/$unit ]]; then
    echo "Error: cloud image missing required unit $unit" >&2
    return 1 2>/dev/null || exit 1
  fi
  to_enable+=("$unit")
done
for unit in "${optional_units[@]}"; do
  if [[ -e $root/usr/lib/systemd/system/$unit || -e $root/etc/systemd/system/$unit ]]; then
    to_enable+=("$unit")
  fi
done
systemctl_args=()
[[ -z $root ]] || systemctl_args=(--root="$root")
systemctl "${systemctl_args[@]}" enable "${to_enable[@]}"

# Grant DRM and seat access for headless Hyprland under loginctl enable-linger.
# Omit `input` (seatd opens input devices on the user's behalf).
cloud_groups=(seat video render)
if [[ -n ${OMARCHY_INSTALL_USER:-} ]]; then
  for group in "${cloud_groups[@]}"; do
    if getent group "$group" >/dev/null 2>&1; then
      usermod -aG "$group" "$OMARCHY_INSTALL_USER"
    fi
  done
else
  groups_file="$root/var/lib/omarchy/provisioning/groups"
  install -d -m 0755 "$(dirname "$groups_file")"
  for group in "${cloud_groups[@]}"; do
    grep -qxF "$group" "$groups_file" 2>/dev/null || printf '%s\n' "$group" >>"$groups_file"
  done
fi

# Never ship pre-baked SSH host keys in a reusable cloud image, but never wipe
# a live booted instance's host keys when setup is rerun after first boot.
if omarchy_image_manifest_present; then
  rm -f "$root"/etc/ssh/ssh_host_*_key "$root"/etc/ssh/ssh_host_*_key.pub
fi
