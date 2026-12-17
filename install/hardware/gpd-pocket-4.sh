# GPD Pocket 4 (G1628-04): the 8.8" panel is physically portrait-mounted and
# used landscape, so orientation has to be fixed at three layers:
#   - boot: Limine menu rotation plus kernel params for the text console
#     (fbcon, LUKS prompt) and DRM-based renderers (plymouth)
#   - libinput: calibration matrix for the NVTK0603 digitizer frame outside
#     Hyprland (GDM/other clients). Hyprland replaces the matrix, so the
#     session uses an explicit device transform in the defaults.
#   - session: default/hypr/gpd-pocket-4.lua sets fixed landscape monitor
#     and touch transforms (the DRM panel-orientation
#     property is ignored by Hyprland, so there is no double rotation)
if omarchy-hw-gpd-pocket-4; then
  sudo omarchy-boot-cmdline set gpd-pocket4-orientation \
    fbcon=rotate:1 video=eDP-1:panel_orientation=right_side_up

  # Limine preserves unmanaged options across entry regeneration.
  if omarchy-boot-backend --managed | grep -qx limine; then
    gpd_esp=""
    if sudo test -f /etc/default/limine; then
      gpd_esp=$(sudo sed -n \
        -e 's/^ESP_PATH="\([^"]*\)".*/\1/p' \
        -e "s/^ESP_PATH='\([^']*\)'.*/\1/p" \
        -e 's/^ESP_PATH=\([^"'"'"'#[:space:]]*\).*/\1/p' \
        /etc/default/limine | tail -n 1)
    fi
    gpd_limine_conf="${gpd_esp:-/boot}/limine.conf"
    if sudo test -f "$gpd_limine_conf" && ! sudo grep -q "^interface_rotation:" "$gpd_limine_conf"; then
      sudo sed -i "1i interface_rotation: 90" "$gpd_limine_conf"
    fi
  fi

  # Rotate the raw digitizer frame into display orientation (270 degrees
  # clockwise; matrix reference in the libinput docs). Hyprland replaces
  # LIBINPUT_CALIBRATION_MATRIX, so in-session rotation comes only from the
  # explicit device transform in the Hyprland defaults.
  sudo mkdir -p /etc/udev/rules.d
  sudo tee /etc/udev/rules.d/99-gpd-pocket4-touchscreen.rules >/dev/null <<'EOF'
# GPD Pocket 4 (G1628-04) NVTK0603 touchscreen
# Calibrate touch input for the 270-degree rotated portrait panel.
# Matrix reference (libinput docs): "0 1 0 -1 0 1" == 270 degrees clockwise.
ACTION=="add|change", KERNEL=="event[0-9]*", ATTRS{name}=="NVTK0603:00 0603:F001", ENV{LIBINPUT_CALIBRATION_MATRIX}="0 1 0 -1 0 1"
EOF
  sudo udevadm control --reload || true
  sudo udevadm trigger --action=change --subsystem-match=input || true
fi
