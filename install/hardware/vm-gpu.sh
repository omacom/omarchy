# Apply the ported CachyOS chwd virtual-machine GPU profiles (virtualbox,
# vmware, qemu, and the fallback profile for an unrecognized virtual display)
# through Omarchy's profile engine (install/helpers/chwd_profile_engine,
# GPL-3.0-only; see NOTICE.md).
#
# The engine matches each display device by vendor, class and the VM reported
# by systemd-detect-virt --vm, and queues the profile through omarchy-pkg-add.

if omarchy-hw-vm; then
  OMARCHY_PKG_DEFER=1 python3 \
    "${OMARCHY_PATH:?}/install/helpers/chwd_profile_engine/cli.py" \
    apply --autoconfigure --class 03
fi
