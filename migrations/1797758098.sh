echo "Leave Chrome profile colours alone when Omarchy only installed the bundled extensions"

chrome_policy_dir=/etc/opt/chrome/policies/managed
color_json="$chrome_policy_dir/color.json"
extensions_json="$chrome_policy_dir/omarchy-extensions.json"

# The 4.6 extension repair created Chrome's managed directory and then wrote a
# machine-wide BrowserThemeColor. That locks Customize Chrome for every profile.
(( EUID == 0 )) || [[ " $(id -nG) " == *" wheel "* ]] || exit 0
[[ -f $color_json && -f $extensions_json ]] || exit 0

if ! sudo -n true 2>/dev/null; then
  echo "Waiting for sudo authorization. Run omarchy update to apply this migration."
  exit 75
fi

sudo -n rm -f "$color_json"
