echo "Install omarchy-boot-secure for opt-in UEFI Secure Boot"

# omarchy-boot-secure has no aarch64 build (install/omarchy-x86_64-only.packages).
if omarchy-hw-x86; then
  omarchy-pkg-add omarchy-boot-secure
fi
