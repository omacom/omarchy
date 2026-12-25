echo "Hide AMD GPUs in btop until its suspended-card crash is fixed upstream"

# btop 1.4.8's amdgpu sysfs backend pushes no gpu-pwr-totals sample for a
# runtime-suspended card (its hwmon reads answer EBUSY), and the CPU box
# then aborts on deque::back() at launch (#23433). Dropping "amd" from
# shown_gpus avoids the crash; re-add it once a fixed btop ships.
#
# A running btop writes its configuration back on exit, which would undo
# the edit, so when btop is open the strip is queued for the next login
# instead, which runs before btop is open again.
if ! running=$(omarchy-btop-hide-amd-gpus); then
  # It names btop when btop being open is why it failed. Failing with
  # nothing named is a write that did not go through, which stays pending.
  [[ -n $running ]] || exit 1

  omarchy-provision-next-boot add omarchy-btop-hide-amd-gpus
  omarchy-state set reboot-required
fi
