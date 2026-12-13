echo "Move Firefox and Zen preferences out of the distribution policy so an administrator policy cannot drop them"

source "$OMARCHY_PATH/install/helpers/browser-policy.sh"

firefox_dir=/usr/lib/firefox
if omarchy-pkg-present firefox; then
  browser_policy_install_firefox_preferences "$firefox_dir"
  if browser_policy_parent_hardened "$firefox_dir/distribution"; then
    browser_policy_firefox_strip_policy_preferences "$firefox_dir/distribution"
  fi
fi

if omarchy-pkg-present zen-browser-bin; then
  browser_policy_install_firefox_preferences /opt/zen-browser-bin
fi
