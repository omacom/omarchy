echo "Enable front camera relay on Dell XPS 13 9345"

if ! omarchy-hw-aarch64-qualcomm || ! omarchy-hw-match-device-tree dell,xps13-9345; then
  exit 0
fi

if ! pacman -Si qualcomm-camera-relay &>/dev/null; then
  echo "Waiting for qualcomm-camera-relay to be published"
  exit 75
fi

omarchy-pkg-add qualcomm-camera-relay

wp_conf="/etc/wireplumber/wireplumber.conf.d/50-dell-xps13-9345-camera.conf"
if [[ ! -e $wp_conf && ! -L $wp_conf ]]; then
  sudo install -d -m 0755 /etc/wireplumber/wireplumber.conf.d
  tmp_conf=$(sudo mktemp /etc/wireplumber/wireplumber.conf.d/.50-dell-xps13-9345-camera.conf.XXXXXX)
  sudo tee "$tmp_conf" >/dev/null <<'CONF'
# Dell XPS 13 9345: hide the raw OV02C10 libcamera sensor so camera pickers
# show only the relayed "Front Camera" loopback webcam.
monitor.libcamera.rules = [
  {
    matches = [
      { api.libcamera.path = "/base/soc@0/cci@ac16000/i2c-bus@1/camera@36" }
    ]
    actions = {
      update-props = { device.disabled = true }
    }
  }
]
CONF
  sudo chmod 0644 "$tmp_conf"
  sudo mv -f "$tmp_conf" "$wp_conf"
fi

camera_dt_node="/sys/firmware/devicetree/base/soc@0/cci@ac16000/i2c-bus@1/camera@36"
if [[ ! -e $camera_dt_node ]]; then
  # A custom kernel or unmanaged boot loader never boots linux-omarchy-dtbs's tree.
  omarchy-pkg-present linux-omarchy-dtbs || exit 0
  backends=$(omarchy-boot-backend --managed) || exit 75
  [[ -n $backends ]] || exit 75
  [[ $backends != "none" ]] || exit 0

  # A pinned tree survives every UKI rebuild. Secure Boot uses the signed
  # kernel's embedded trees instead of uki.conf.
  if ! grep -Fqx '# BEGIN OMARCHY QUALCOMM DEVICE TREES' /etc/kernel/uki.conf 2>/dev/null; then
    [[ $backends == "systemd-boot" ]] && grep -qx 'secure_boot=enabled' /var/lib/omarchy/boot/state 2>/dev/null || exit 0
  fi

  # Only request a reboot if the installed DTB actually includes the OV02C10
  # camera node; otherwise skip cleanly rather than deferring every later
  # migration forever on an older DTB or board variant without the sensor.
  dtb_path="/boot/dtbs/linux-omarchy/qcom/x1e80100-dell-xps13-9345.dtb"
  dtb_check=$(sudo sh -c 'test -r "$1" || exit 2; if grep -aFq ov02c10 "$1"; then echo present; else echo absent; fi' _ "$dtb_path" 2>/dev/null) || exit 75
  if [[ $dtb_check == "present" ]]; then
    echo "Waiting for the Dell XPS 13 9345 front camera device-tree node after reboot"
    omarchy-state set reboot-required
    exit 75
  elif [[ $dtb_check != "absent" ]]; then
    exit 75
  fi
  exit 0
fi

tuning_conf="$OMARCHY_PATH/default/camera/tunings/dell-xps-13-9345/tuning.conf"
if [[ ! -r $tuning_conf ]]; then
  echo "Waiting for omarchy-settings to ship the dell-xps-13-9345 camera tuning"
  exit 75
fi

sudo modprobe v4l2loopback || true
sudo udevadm control --reload-rules || true
sudo udevadm trigger --subsystem-match=dma_heap || true

if ! systemctl --user is-active --quiet pipewire.service 2>/dev/null; then
  echo "Waiting for a graphical session to apply front camera relay"
  exit 75
fi

if ! omarchy-camera-tuning on; then
  echo "Camera tuning not applied yet. After logging in, run: omarchy camera tuning on" >&2
  exit 1
fi
