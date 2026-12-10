# Reach a 24 GiB virtual-memory floor with a swapfile on fast encrypted btrfs machines;
# see omarchy-setup-disk-swap. Never fatal: without a swapfile zram still covers.

omarchy-setup-disk-swap || echo "Warning: could not set up the disk swap floor" >&2
