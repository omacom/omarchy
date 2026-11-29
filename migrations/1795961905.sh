echo "Name the HEY and Zoom windows in their launchers, so titlebars show their icons"

# HEY and Zoom open through their own link handlers, and their launchers
# shipped without a StartupWMClass, so nothing tied their windows to them:
# titlebars showed no icon and the page title in place of the app's name. An
# earlier migration named HEY's window on the installs of its day; installs
# made since copied the launcher as it shipped.

applications=$HOME/.local/share/applications

for app in "HEY|omarchy-webapp-handler-hey|https://app.hey.com" "Zoom|omarchy-webapp-handler-zoom|https://app.zoom.us/wc/home"; do
  IFS="|" read -r name handler url <<<"$app"
  desktop_file=$applications/$name.desktop

  if [[ -f $desktop_file ]] && grep -q "^Exec=$handler" "$desktop_file" && ! grep -q '^StartupWMClass=' "$desktop_file"; then
    printf 'StartupWMClass=%s\n' "$(omarchy-webapp-window-class "$url")" >>"$desktop_file"
  fi
done
