echo "Namespace the webapp shortcut icons"

# Pacman now installs the bundled icons as omarchy-*. Existing copies of the
# shipped launchers still name the old icons, as can a user-created web app.
data_home="${XDG_DATA_HOME:-$HOME/.local/share}"

while IFS='|' read -r launcher old_id; do
  installed="$data_home/applications/$launcher"
  [[ -f $installed && ! -L $installed ]] || continue
  grep -Fxq "Icon=$old_id" "$installed" || continue

  # The web app installer saves custom images here under the app's icon name.
  for icon in "$HOME/.local/share/icons/hicolor/256x256/apps/$old_id".* "$data_home/icons/hicolor/256x256/apps/$old_id".*; do
    [[ -f $icon ]] && continue 2
  done

  sed -i "s/^Icon=$old_id\$/Icon=omarchy-$old_id/" "$installed"
done <<'MAP'
Amap.desktop|amap
Basecamp.desktop|basecamp
battlenet.desktop|battle-net
Bilibili.desktop|bilibili
ChatGPT.desktop|chatgpt
Docker.desktop|docker
Google Contacts.desktop|google-contacts
Google Maps.desktop|google-maps
Google Messages.desktop|google-messages
Google Photos.desktop|google-photos
HEY.desktop|hey
Netflix.desktop|netflix
Weibo.desktop|weibo
WhatsApp.desktop|whatsapp
X.desktop|x
YouTube.desktop|youtube
Zoom.desktop|zoom
MAP

# Drawing the icon set puts the renamed icons where the launchers look for them
# right away, and takes the old links over the packaged icons with it.
omarchy-theme-set-icons || true
