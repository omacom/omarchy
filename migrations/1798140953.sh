echo "Install Qualcomm VA-API driver for hardware video decode on Snapdragon laptops"

if ! omarchy-hw-aarch64-qualcomm; then
  exit 0
fi

if omarchy-pkg-missing qcom-va-driver; then
  if ! LC_ALL=C pacman -Si qcom-va-driver >/dev/null 2>&1; then
    echo "Waiting for qcom-va-driver to land in the configured repositories"
    exit 75
  fi

  omarchy-pkg-add qcom-va-driver
fi
