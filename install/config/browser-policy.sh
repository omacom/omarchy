source "$OMARCHY_PATH/install/helpers/browser-policy.sh"
# The Try image sources this leaf directly, without the installer flags.
if [[ ${OMARCHY_FIRST_INSTALL:-1} == "1" ]]; then
  browser_policy_setup_chrome
else
  browser_policy_setup_dir /etc/opt/chrome/policies/managed
fi
browser_policy_setup_dir /etc/chromium/policies/managed
