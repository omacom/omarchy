echo "Leave Chrome profile colours alone when Omarchy only installed the bundled extensions"

chrome_policy_dir=/etc/opt/chrome/policies/managed
color_json="$chrome_policy_dir/color.json"
extensions_json="$chrome_policy_dir/omarchy-extensions.json"

# The 4.6 extension repair created Chrome's managed directory and then wrote a
# machine-wide BrowserThemeColor. That locks Customize Chrome for every profile.
(( EUID == 0 )) || [[ " $(id -nG) " == *" wheel "* ]] || exit 0
[[ -f $color_json && -f $extensions_json ]] || exit 0

if (( EUID == 0 )); then
  rm -f "$color_json"
else
  # Removing the policy needs root. Prompt for sudo rather than deferring with
  # exit 75, which is reserved for packages a later release supplies: a sudo
  # prompt would otherwise hold back every later migration at each login until
  # omarchy update runs. The login notification opens a terminal, and
  # omarchy-update re-authenticates first, so sudo can always ask here.
  sudo rm -f "$color_json"
fi
