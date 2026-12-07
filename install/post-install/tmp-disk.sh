# /tmp as a size-capped tmpfs fills up on machines that build software; mount it
# from a disk-backed btrfs subvolume instead, effective at the next boot.
# Non-fatal: a failure leaves the default tmpfs and stays visible in the install log.
"$OMARCHY_PATH/bin/omarchy-tmp-disk-setup" || echo "warning: omarchy-tmp-disk-setup failed; /tmp stays on tmpfs" >&2
