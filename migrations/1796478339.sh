echo "Namespace the webapp shortcut icons"

# Pacman now installs the bundled icons as omarchy-*. Existing copies of the
# shipped launchers still name the old icons, as can a user-created web app.
data_home="${XDG_DATA_HOME:-$HOME/.local/share}"

while IFS='|' read -r launcher old_id old_exec; do
  installed="$data_home/applications/$launcher"
  [[ -f $installed && ! -L $installed ]] || continue
  exec_line=$(grep -m1 '^Exec=' "$installed") || continue
  [[ $exec_line == "Exec=$old_exec" ]] || continue
  grep -Fxq "Icon=$old_id" "$installed" || continue

  # The web app installer saves custom images here under the app's icon name.
  for icon in "$HOME/.local/share/icons/hicolor/256x256/apps/$old_id".* "$data_home/icons/hicolor/256x256/apps/$old_id".*; do
    [[ -f $icon ]] && continue 2
  done

  sed -i "s/^Icon=$old_id\$/Icon=omarchy-$old_id/" "$installed"
done <<'MAP'
Amap.desktop|amap|omarchy-launch-webapp https://www.amap.com/
Basecamp.desktop|basecamp|omarchy-launch-webapp https://launchpad.37signals.com
battlenet.desktop|battle-net|omarchy-launch-battlenet
Bilibili.desktop|bilibili|omarchy-launch-webapp https://www.bilibili.com/
ChatGPT.desktop|chatgpt|omarchy-launch-webapp https://chatgpt.com
Docker.desktop|docker|xdg-terminal-exec --app-id=TUI.tile -e omarchy-launch-docker-tui
Google Contacts.desktop|google-contacts|omarchy-launch-webapp https://contacts.google.com/
Google Maps.desktop|google-maps|omarchy-launch-webapp https://maps.google.com
Google Messages.desktop|google-messages|omarchy-launch-webapp https://messages.google.com/web/conversations
Google Photos.desktop|google-photos|omarchy-launch-webapp https://photos.google.com/
HEY.desktop|hey|omarchy-webapp-handler-hey %u
Netflix.desktop|netflix|omarchy-launch-webapp https://www.netflix.com/
Weibo.desktop|weibo|omarchy-launch-webapp https://weibo.com/
WhatsApp.desktop|whatsapp|omarchy-launch-webapp https://web.whatsapp.com/
X.desktop|x|omarchy-launch-webapp https://x.com/
YouTube.desktop|youtube|omarchy-launch-webapp https://youtube.com/
Zoom.desktop|zoom|omarchy-webapp-handler-zoom %u
MAP

# Drawing the icon set puts the renamed icons where the launchers look for them
# right away, and takes the old links over the packaged icons with it.
omarchy-theme-set-icons || true
