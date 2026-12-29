# DX13267 / XPS Googlebook (google,mica). Its DSP firmware is signed for the
# board and comes from the laptop's own modem_a partition. The generic Qualcomm
# OEM step installs firmware signed for Windows laptops, so it stays off here.
if omarchy-hw-aarch64-googlebook; then
  omarchy-pkg-add linux-firmware-qcom qcom-firmware-extract || return 1
  # The deferred hardware runner rebuilds once after the last leaf. Standalone
  # extractor runs use its Mica board-tool rebuild path, never a UEFI fallback.
  qcom-firmware-extract --install --no-rebuild || return 1
  # The extractor can exit zero after finding no usable modem_a source. Keep
  # this leaf queued until every required device-tree firmware name is present.
  missing_firmware=$(qcom-firmware-extract --list-missing) || return 1
  if [[ -n $missing_firmware ]]; then
    printf 'Mica firmware is still missing; hardware setup will retry:\n%s\n' "$missing_firmware" >&2
    return 1
  fi
fi
