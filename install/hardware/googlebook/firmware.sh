# DX13267 / XPS Googlebook (google,mica). Its DSP firmware is signed for the
# board and comes from the laptop's own modem_a partition. The generic Qualcomm
# OEM step installs firmware signed for Windows laptops, so it stays off here.
if omarchy-hw-aarch64-googlebook; then
  omarchy-pkg-add linux-firmware-qcom qcom-firmware-extract
  # The deferred hardware runner rebuilds once after the last leaf. Standalone
  # extractor runs use its Mica board-tool rebuild path, never a UEFI fallback.
  qcom-firmware-extract --install --no-rebuild
fi
