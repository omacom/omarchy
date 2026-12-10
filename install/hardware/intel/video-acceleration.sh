# This installs hardware video acceleration for Intel GPUs.
# libva probes iHD (intel-media-driver, Broadwell+) first and falls back to
# i965 (libva-intel-driver, GM45 through Haswell and Cherryview) automatically.

if omarchy-hw-x86 && omarchy-hw-pci --class 03 '8086:*'; then
  OMARCHY_PKG_DEFER=1 omarchy-pkg-add intel-media-driver libvpl vpl-gpu-rt libva-intel-driver
fi
