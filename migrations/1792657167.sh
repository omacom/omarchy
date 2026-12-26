echo "Install omarchy-mac on Apple Silicon Macs set up before it became a default"

if omarchy-hw-aarch64-apple; then
  # Record setup before installing so a failed setup retries without asking
  # for sudo on Macs that already shipped with omarchy-mac.
  pending=/var/lib/omarchy/migrations/1792657167-pending
  if omarchy-pkg-missing omarchy-mac || [[ -f $pending ]]; then
    # omarchy-mac needs mesa-aurora before the swap in 1796291500 runs.
    omarchy-update-apple-graphics
    sudo install -Dm644 /dev/null "$pending"
    omarchy-pkg-add omarchy-mac
    sudo omarchy-lifecycle-dispatch setup-system
    sudo rm -f "$pending"
  fi
  omarchy-lifecycle-dispatch setup-user
fi
