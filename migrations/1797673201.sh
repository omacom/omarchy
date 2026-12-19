echo "Install OpenCL for the Apple Silicon GPU"

# See install/omarchy-aarch64-apple.packages.
omarchy-hw-aarch64-apple || exit 0

omarchy-pkg-add opencl-aurora
