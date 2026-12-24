# Intel GPU profile leaf: Mesa, Vulkan, VAAPI, media runtime, firmware and the
# Rusticl/OpenCL path are planned together by the vendor-generic profile engine
# in install/helpers/gpu-profiles.sh. Keeping Intel's GPU packages in one plan
# avoids double-installing or diverging plans across hardware leaves.
#
# VAAPI generation selection still comes from omarchy-hw-intel-vaapi-driver:
# Broadwell and later Core/Arc use intel-media-driver (iHD), GM45 through
# Haswell plus CherryView/Braswell use libva-intel-driver (i965), pre-GM45
# chipset graphics skip VAAPI, and a machine needing both gets both. Vulkan is
# installed only where Mesa supports it (Gen7+, excluding gma500-bound
# Cedarview). Intel Media SDK serves the older iHD ID set; oneVPL (libvpl +
# vpl-gpu-rt) serves newer iHD IDs. See docs/intel-gpu.md.

# shellcheck disable=SC1091 # resolved relative to the sourced hardware leaf
source "$(dirname -- "${BASH_SOURCE[0]}")/../../helpers/gpu-profiles.sh"
omarchy_gpu_profile_apply intel
