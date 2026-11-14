echo "Put the printer widget in the tray's drawer"

# The widget is now in the default layout. It shows only while a printer is
# set up, and starts nothing before that, so adding it to every existing bar
# is free: a machine without a printer never sees it.
#
# Best-effort, like the put below: an update whose shell cannot be asked still
# finishes, and restarts the shell once the migrations are through.
omarchy-shell -q shell rescanPlugins

config_file="$HOME/.config/omarchy/shell.json"

on_bar() {
  [[ -s $config_file ]] && jq -e --arg id "$1" '[.bar.layout[]?[]? | if type == "object" then .id else . end] | index($id)' "$config_file" >/dev/null 2>&1
}

# A bar that carries the Printer plugin this widget grew out of gets the
# widget in its place: the entry keeps where it stands and the settings the
# two share, and no bar ends up with two, which would announce every print
# twice. The plugin's own folder is the user's and stays.
if ! on_bar omarchy.printer && on_bar navjottomer.printer; then
  tmp=$(mktemp)
  jq '
    def rename:
      if . == "navjottomer.printer" then "omarchy.printer"
      elif type == "object" and .id == "navjottomer.printer" then .id = "omarchy.printer"
      end;

    .bar.layout |= map_values(if type == "array" then map(rename) end)
  ' "$config_file" >"$tmp" && mv "$tmp" "$config_file" || rm -f "$tmp"
fi

if on_bar omarchy.printer; then
  echo "The printer widget is already on the bar"
else
  omarchy-bar put omarchy.printer --section tray
fi
