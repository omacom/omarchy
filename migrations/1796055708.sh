echo "Restore the last session in Chromium-family browsers by default"

source "$OMARCHY_PATH/install/helpers/browser-policy.sh"

for dir in "${BROWSER_POLICY_MANAGED_DIRS[@]}"; do
  browser_policy_dir_hardened "$dir" && browser_policy_parents_hardened "$dir" || continue
  browser_policy_install_recommended "$dir"
done
