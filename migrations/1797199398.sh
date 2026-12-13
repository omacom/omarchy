echo "Keep the Thunderbolt link to an attached NVIDIA eGPU at boot"

# See omarchy-device-egpu. Only an eGPU attached now is handled here, and a
# host_reset set anywhere else is left alone. An eGPU plugged in after this
# update is offered the same fix by a notice at login, so this never needs to
# stay pending for one. If the rebuild fails, the command rolls its change back
# and this stays pending to retry.
omarchy-hw-nvidia-egpu || exit 0
[[ $(omarchy-device-egpu state) == off ]] || exit 0

omarchy-device-egpu on
