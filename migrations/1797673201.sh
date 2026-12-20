echo "Install OpenCL for the Apple Silicon GPU"

# See install/omarchy-aarch64-apple.packages.
omarchy-hw-aarch64-apple || exit 0
omarchy-pkg-present opencl-aurora && exit 0

# opencl-aurora is built in lockstep with mesa-aurora, which conflicts with
# stock mesa; leave Macs off mesa-aurora alone rather than failing a conflict.
if ! omarchy-pkg-present mesa-aurora; then
  echo "Skipped: mesa-aurora is not installed"
  exit 0
fi

# opencl-aurora conflicts with opencl-mesa and owns /etc/OpenCL/vendors/rusticl.icd;
# keep a conflicting Rusticl runtime the user already chose so pacman --noconfirm
# does not fail and block later migrations.
if omarchy-pkg-present opencl-mesa || [[ -e /etc/OpenCL/vendors/rusticl.icd ]]; then
  echo "Skipped: a conflicting Rusticl OpenCL runtime is already installed"
  exit 0
fi

# opencl-aurora reaches edge before rc and stable; keep this migration pending
# without breaking updates on channels that do not carry it yet.
if ! pacman -Si opencl-aurora >/dev/null 2>&1; then
  echo "Waiting for opencl-aurora in the configured repositories"
  exit 75
fi

omarchy-pkg-add opencl-aurora
