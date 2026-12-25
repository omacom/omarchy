echo "Keep the Thunderbolt link to an attached NVIDIA eGPU at boot"

# See omarchy-device-egpu. Only an eGPU attached now is handled here, and a
# host_reset set anywhere else is left alone. An eGPU plugged in after this
# update is offered the same fix by a notice at login, so this never needs to
# stay pending for one. A failed enable leaves a rebuild to retry.
case $(omarchy-device-egpu state) in
on-pending) omarchy-device-egpu on ;;
off)
  if omarchy-hw-nvidia-egpu; then
    omarchy-device-egpu on
  fi
  ;;
esac
