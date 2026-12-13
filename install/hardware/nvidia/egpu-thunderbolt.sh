# Keep the firmware's Thunderbolt tunnel to an NVIDIA eGPU alive at boot.
#
# With pre-boot Thunderbolt support, the firmware connects the enclosure before
# Linux starts, and the NVIDIA modules in the initramfs bind to the GPU straight
# away. The thunderbolt driver then resets the host router by default, which
# tears that tunnel down under the bound driver: the GPU falls off the bus
# (Xid 79), the pciehp thread spins at 100% CPU because the NVIDIA driver never
# finishes the removal, and the GPU never comes back. Shutdown then hangs on it
# too. With host_reset=0 the driver adopts the existing tunnel instead.

# Left alone once set, so a rerun is not a boot image change to rebuild for.
if omarchy-hw-nvidia-egpu && [[ $(omarchy-boot-cmdline get nvidia-egpu-thunderbolt) != *thunderbolt.host_reset=* ]]; then
  omarchy-boot-cmdline set nvidia-egpu-thunderbolt thunderbolt.host_reset=0
fi
