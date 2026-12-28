echo "Enable VA-API hardware video flags for Google Chrome on Snapdragon laptops"

if omarchy-hw-aarch64-qualcomm; then
  omarchy-install-video-decode || true
fi
