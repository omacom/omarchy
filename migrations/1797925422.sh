echo "Fetch the Wi-Fi firmware from Apple on T2 Macs whose macOS was erased"

# Fresh installs enable the service in install/hardware/apple/fix-t2.sh. A T2 Mac
# installed before it existed never got its Wi-Fi firmware once macOS was gone.
if ! omarchy-hw-pci 106b:1801 106b:1802 || ! pacman -Q apple-bcm-firmware-fetcher &>/dev/null; then
  exit 0
fi

if [[ ! -f /usr/lib/systemd/system/apple-bcm-firmware-fetcher.service ]]; then
  echo "Waiting for the apple-bcm-firmware-fetcher package that downloads the firmware from Apple" >&2
  exit 75
fi

# A service an administrator masked stays off, and the migration still completes.
case $(systemctl is-enabled apple-bcm-firmware-fetcher.service 2>/dev/null || true) in
  masked | masked-runtime) exit 0 ;;
esac

# A Mac that already has its firmware finishes at once; one without fetches in the background once it is online.
sudo systemctl enable --now --no-block apple-bcm-firmware-fetcher.service
