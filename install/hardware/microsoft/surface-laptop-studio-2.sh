# Microsoft Surface Laptop Studio 2 (Intel) board-specific setup.
# Touch and force-pad digitizers sit behind Intel Touch Host Controller (ithc)
# and rely on iptsd for multi-touch and stylus reports alongside hid-multitouch.

if omarchy-hw-surface && omarchy-hw-x86 && omarchy-hw-match "^Surface Laptop Studio 2$"; then
  echo "Detected Microsoft Surface Laptop Studio 2, installing iptsd..."
  OMARCHY_PKG_DEFER=1 omarchy-pkg-add iptsd
fi
