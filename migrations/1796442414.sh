echo "Install omarchy-boot-secure for opt-in UEFI Secure Boot on aarch64"

# Non-Apple aarch64 platforms boot linux-omarchy and use UEFI Secure Boot with
# linux-omarchy-efi-signed; Apple Silicon boots linux-aurora via omarchy-mac-boot,
# and Googlebooks boot Android images through coreboot/Depthcharge, not UEFI.
if omarchy-hw-aarch64 && ! omarchy-hw-aarch64-apple && ! omarchy-hw-aarch64-googlebook; then
  omarchy-pkg-add omarchy-boot-secure
fi
