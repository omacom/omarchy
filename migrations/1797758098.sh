echo "Leave Chrome profile colours alone when Omarchy only installed the bundled extensions"

chrome_policy_dir="${OMARCHY_CHROME_POLICY_DIR:-/etc/opt/chrome/policies/managed}"
color_json="$chrome_policy_dir/color.json"
extensions_json="$chrome_policy_dir/omarchy-extensions.json"

# The 4.6 extension repair created Chrome's managed directory and then wrote a
# machine-wide BrowserThemeColor. That locks Customize Chrome for every profile.
[[ -f $color_json && -f $extensions_json ]] || exit 0

sudo rm -f "$color_json"
