echo "Disable Limine snapshot sync when Limine is not the active boot loader"

# Earlier installs enabled limine-snapper-sync.service on every non-systemd-boot
# machine, including GRUB-booted Apple Silicon Macs that carry Limine's packages
# from omarchy-mac-boot without having activated Limine. On those Macs, creating
# or pruning a Snapper snapshot makes the watcher log and notify repeated
# "FAT32 boot partition with limine.conf not found" errors. Limine activation
# (omarchy-mac-boot/setup/limine-boot.sh) re-enables the service if the owner
# later switches from GRUB to Limine.

omarchy-hw-aarch64-apple || exit 0
backends=$(omarchy-boot-backend --managed 2>/dev/null) || exit 0
[[ -n $backends ]] || exit 0
! grep -qx 'limine' <<<"$backends" || exit 0

as_root() {
  if (( EUID == 0 )); then
    "$@"
  else
    sudo "$@"
  fi
}

unit_enabled() {
  local state
  state=$(systemctl is-enabled "$1" 2>/dev/null || true)
  [[ $state == enabled || $state == enabled-runtime ]]
}

unit_active() {
  systemctl is-active --quiet "$1" >/dev/null 2>&1
}

for unit in limine-snapper-sync.service limine-snapper-sync.path; do
  if unit_enabled "$unit" || unit_active "$unit"; then
    as_root systemctl disable --now "$unit"
  fi
done
