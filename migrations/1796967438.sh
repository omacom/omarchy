echo "Install the updated recommended Chromium-family policy with background mode on"

source "$OMARCHY_PATH/install/helpers/browser-policy.sh"

for dir in "${BROWSER_POLICY_MANAGED_DIRS[@]}"; do
  browser_policy_dir_hardened "$dir" && browser_policy_parents_hardened "$dir" || continue
  # Already current, e.g. installed by another user on this machine.
  cmp -s "$OMARCHY_PATH/default/chromium/policies/omarchy-recommended.json" "${dir%/managed}/recommended/omarchy.json" && continue
  browser_policy_install_recommended "$dir"
done
