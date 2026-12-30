echo "Remove unused OV08X40 intel-ipu7-camera stack on Samsung Galaxy Book6 Pro (SSLC2000)"

# Machine-wide marker so a second user does not re-prompt sudo and any later
# manual package install by the user is respected.
done_marker=${OMARCHY_MIGRATION_MARKER:-/var/lib/omarchy/migrations/1798642648-done}
sleep_hook=${OMARCHY_SLEEP_HOOK:-/usr/lib/systemd/system-sleep/camera-sleep-hook}

if [[ -e $done_marker ]] || ! omarchy-hw-acpi-present SSLC2000 || omarchy-hw-acpi-present OVTI08F4; then
  exit 0
fi

if omarchy-pkg-present intel-ipu7-camera; then
  required_by=$(LC_ALL=C pacman -Qi intel-ipu7-camera 2>/dev/null | sed -n 's/^Required By[[:space:]]*:[[:space:]]*//p')
  if [[ -z $required_by || $required_by == "None" ]]; then
    sudo systemctl disable --now v4l2-relayd@ipu7.service camera-init.service >/dev/null 2>&1 || true
    omarchy-pkg-drop intel-ipu7-camera
    # intel-ipu7-camera's pre_remove strips WebRtcPipeWireCamera from browser
    # flag files; restore it so the PipeWire/libcamera path keeps working.
    omarchy-install-camera
  fi
fi

# intel-ipu7-camera's install script wrote camera-sleep-hook outside package
# tracking; remove it once unowned so resume no longer tries to restart dead
# v4l2-relayd@ipu7 units.
if [[ -e $sleep_hook ]] && ! pacman -Qo "$sleep_hook" >/dev/null 2>&1; then
  sudo rm -f "$sleep_hook"
fi

sudo install -Dm644 /dev/null "$done_marker"
