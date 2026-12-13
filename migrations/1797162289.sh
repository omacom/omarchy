echo "Move Firefox and Zen preferences out of the distribution policy so an administrator policy cannot drop them"

source "$OMARCHY_PATH/install/helpers/browser-policy.sh"

for dir in "${BROWSER_POLICY_FIREFOX_DIRS[@]}"; do
  if browser_policy_firefox_hardened "$dir"; then
    browser_policy_install_firefox_preferences "$dir"
    browser_policy_firefox_strip_policy_preferences "$dir"
  fi
done
