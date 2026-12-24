# Apply the ported CachyOS chwd Intel GPU profile through Omarchy's profile
# engine (install/helpers/chwd_profile_engine, GPL-3.0-only; see NOTICE.md).
#
# The engine discovers PCI display devices from cached sysfs, matches portable
# profiles by class/vendor/device IDs and priority, resolves driver conflict
# groups, runs the profile's conditional_packages / pre_install / post_install
# hooks, and queues the profile's package plan through omarchy-pkg-add. The
# Intel profile owns Intel GPU packages, including vulkan-intel, so
# install/hardware/vulkan.sh leaves Intel Vulkan to this leaf on x86.
#
# The profile matches Intel display controllers (vendor 8086, class 03xx), so
# guard on the same cached-sysfs detection first and stay a no-op elsewhere.

if omarchy-hw-pci --class 03 8086:*; then
  OMARCHY_PKG_DEFER=1 python3 \
    "${OMARCHY_PATH:?}/install/helpers/chwd_profile_engine/cli.py" \
    apply --profile intel
fi
