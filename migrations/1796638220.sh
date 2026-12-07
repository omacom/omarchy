echo "Disable iwd when NetworkManager owns networking"

as_root() {
  if (( EUID == 0 )); then
    "$@"
  else
    sudo "$@"
  fi
}

unit_enabled_at_boot() {
  local state
  state=$(systemctl is-enabled "$1" 2>/dev/null || true)
  [[ $state == "enabled" ]]
}

networkmanager_backend() {
  local output
  output=$(as_root NetworkManager --print-config) || return $?
  awk '
    /^[[:space:]]*[#;]/ { next }
    /^[[:space:]]*\[/ {
      section = $0
      sub(/^[[:space:]]*\[/, "", section)
      sub(/\].*$/, "", section)
      gsub(/^[[:space:]]+|[[:space:]]+$/, "", section)
      next
    }
    (section == "device" || section ~ /^device-/) && /^[[:space:]]*wifi\.backend[[:space:]]*=/ {
      val = $0
      sub(/^[^=]*=/, "", val)
      sub(/[[:space:]]*[#;].*$/, "", val)
      gsub(/^[[:space:]]+|[[:space:]]+$/, "", val)
      if (section == "device") {
        global_backend = val
      } else if (val == "iwd") {
        device_iwd = 1
      }
    }
    END {
      if (global_backend == "iwd" || device_iwd) {
        print "iwd"
      } else {
        print global_backend
      }
    }
  ' <<<"$output"
}

unit_enabled_at_boot NetworkManager.service || exit 0
unit_enabled_at_boot iwd.service || exit 0
command -v NetworkManager >/dev/null 2>&1 || exit 0

nm_backend=$(networkmanager_backend)
if [[ $nm_backend == "iwd" ]]; then
  exit 0
fi

# Disable without --now so a running iwd connection survives until reboot.
as_root systemctl disable iwd.service

if unit_enabled_at_boot iwd.service; then
  echo "Error: iwd.service is still enabled alongside NetworkManager.service" >&2
  exit 1
fi

if systemctl is-active --quiet iwd.service 2>/dev/null; then
  echo "Disabled iwd.service for the next boot without interrupting active networking."
fi
