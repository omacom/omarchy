# Apply the ported CachyOS chwd AMD GPU profile through Omarchy's profile
# engine (install/helpers/chwd_profile_engine, GPL-3.0-only; see NOTICE.md).
#
# The profile owns the AMD GPU packages (mesa, Vulkan, VAAPI, xf86-video-amdgpu,
# firmware, conditional OpenCL), so install/hardware/vulkan.sh leaves AMD Vulkan
# to this leaf on x86. amd/rocm.sh keeps its separate ROCm GPU tools.

if omarchy-hw-x86 && omarchy-hw-pci --class 03 1002:*; then
  OMARCHY_PKG_DEFER=1 python3 \
    "${OMARCHY_PATH:?}/install/helpers/chwd_profile_engine/cli.py" \
    apply --profile amd
fi
