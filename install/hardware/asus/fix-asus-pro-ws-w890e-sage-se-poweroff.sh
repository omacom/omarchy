# Power-off on the ASUS Pro WS W890E-SAGE SE workstation board.
#
# The onboard HD-audio controller (Intel 800 Series with an ALC1220) gets a wake
# event the moment it runtime-suspends. With snd_hda_intel's default power_save
# it therefore suspends and wakes in a loop for as long as the machine is up, and
# a power-off while that loop runs comes straight back on a second later. Keeping
# the controller and its codec awake stops the wake events, and the machine stays
# off.
#
# The board is sold bare, so its DMI product name is the placeholder "System
# Product Name" and only the board name identifies it.

if [[ -r /sys/class/dmi/id/board_name && $(</sys/class/dmi/id/board_name) == "Pro WS W890E-SAGE SE" ]]; then
  mkdir -p /etc/modprobe.d
  cat >/etc/modprobe.d/asus-pro-ws-w890e-sage-se-audio.conf <<'EOF'
# ASUS Pro WS W890E-SAGE SE: the onboard HD-audio controller gets a wake event
# whenever it runtime-suspends, and the machine then powers back on after a
# power-off. Keep the controller and its codec awake.
options snd_hda_intel power_save=0 power_save_controller=N
EOF

  # modprobe reads that only when the driver loads. Set the running driver too,
  # so the next power-off holds without a reboot in between.
  hda_parameters=/sys/module/snd_hda_intel/parameters
  if [[ -w $hda_parameters/power_save && -w $hda_parameters/power_save_controller ]]; then
    echo 0 >"$hda_parameters/power_save" || true
    echo N >"$hda_parameters/power_save_controller" || true
  fi
fi
