# DX13267 / XPS Googlebook (google,mica). The separately published extractor
# copies board-signed firmware only: no UCM, topology or speaker gain changes.
# Do not run the generic Qualcomm OEM resolver here: a firmware provider can
# also pull a model support package with held audio/fingerprint payloads.
if omarchy-hw-aarch64-googlebook; then
  omarchy-pkg-add linux-firmware-qcom qcom-firmware-extract
  # The deferred hardware runner rebuilds once after the last leaf. Standalone
  # extractor runs use its Mica board-tool rebuild path, never a UEFI fallback.
  qcom-firmware-extract --install --no-rebuild
fi
