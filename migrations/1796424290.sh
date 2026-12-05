echo "Put the printer widget in the tray's drawer"

# The widget is now in the default layout. It shows only while a printer is
# set up, and starts nothing before that, so adding it to every existing bar
# is free: a machine without a printer never sees it.
#
# Placement is best-effort when an update runs without a graphical session.
omarchy-shell -q shell rescanPlugins

config_file="$HOME/.config/omarchy/shell.json"

on_bar() {
  [[ -s $config_file ]] && jq -e --arg id "$1" '[.bar.layout[]?[]? | if type == "object" then .id else . end] | index($id)' "$config_file" >/dev/null 2>&1
}

# A bar that carries the Printer plugin this widget grew out of gets the
# widget in its place: the entry keeps where it stands and the settings the
# two share, and no bar ends up with two, which would announce every print
# twice. The plugin's own folder is the user's and stays.
if on_bar navjottomer.printer; then
  already_placed=false
  if on_bar omarchy.printer; then
    already_placed=true
  fi
  if ! target=$(realpath -e -- "$config_file") || ! tmp=$(mktemp "$(dirname "$target")/.omarchy-printer.XXXXXX"); then
    echo "Could not update the printer widget in $config_file" >&2
    exit 0
  fi
  jq --argjson already_placed "$already_placed" '
    def migrate:
      if . == "navjottomer.printer" or (type == "object" and .id == "navjottomer.printer") then
        if $already_placed then empty
        elif type == "object" then .id = "omarchy.printer"
        else "omarchy.printer"
        end
      else .
      end;

    .bar.layout |= map_values(if type == "array" then map(migrate) else . end)
  ' "$target" >"$tmp" && chmod --reference="$target" "$tmp" && mv -- "$tmp" "$target" || {
    rm -f -- "$tmp"
    echo "Could not update the printer widget in $config_file" >&2
    exit 0
  }
  omarchy-shell -q shell reloadConfig
fi

if on_bar omarchy.printer; then
  echo "The printer widget is already on the bar"
else
  omarchy-bar put omarchy.printer --section tray
fi
