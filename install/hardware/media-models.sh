# A prebuilt image may boot offline. Never make provisioning wait for a
# package download there. The ISO carries both apps in its offline mirror.
[[ ${OMARCHY_IMAGE_DEFERRED_HARDWARE:-} != 1 ]] || return 0

# The live installer may not have the target's GPU driver yet. Keep both
# apps when the probe is inconclusive, as on an NVIDIA install before reboot.
media_model_apps() (
  local device
  for device in "${OMARCHY_PCI_DEVICES_PATH:-/sys/bus/pci/devices}"/*; do
    [[ -r $device/class && $(<"$device/class") == 0x03* ]] || continue
    [[ -L $device/driver ]] || return 1
  done
  if omarchy-hw-nvidia && ! nvidia-smi -L &>/dev/null; then
    return 1
  fi

  # list writes a per-user cache. Keep the installer's probe out of it.
  local scratch
  scratch=$(mktemp -d) || return 1
  trap 'rm -rf "$scratch"' EXIT
  set -o pipefail
  HOME="$scratch" omarchy-local-ai list --json | jq -er '
    if type != "array" or length == 0 or any(.[]; (.kind | type) != "string" or (.available | type) != "boolean")
    then error("Invalid local model catalog") else . end
    | [.[] | select(.available) | .kind]
    | if index("music") then "fantasi flowtunes"
      elif index("image") or index("video") then "fantasi"
      else "" end'
)

if ! apps=$(media_model_apps); then
  echo "Could not determine media model support. Keeping Fantasi and Flowtunes." >&2
  apps="fantasi flowtunes"
fi
if [[ -n $apps ]]; then
  read -ra packages <<<"$apps"
  OMARCHY_PKG_DEFER=1 omarchy-pkg-add "${packages[@]}"
fi
