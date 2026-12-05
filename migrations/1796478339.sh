echo "Namespace the webapp shortcut icons"

# The webapp shortcut icons are packaged under omarchy-* names now. Their bare
# names sat in /usr/share/icons/hicolor next to the real apps' icons, so a
# package for the real app owns the same file: bilibili-bin owns bilibili.png,
# and one file two packages own stops the whole upgrade. The agent, Browser and
# Terminal launchers already carried omarchy- names; these move under the same
# rule, and the icon-set templates that key off the Icon= name move with them.
#
# An existing install's launcher copies still name the old icons, so point the
# launchers Omarchy ships at the new names. Only those launchers are touched: a
# web app the user created keeps the icon it named.

apps_dir="${XDG_DATA_HOME:-$HOME/.local/share}/applications"

while IFS='|' read -r launcher old_id new_id; do
  installed="$apps_dir/$launcher"
  [[ -f $installed ]] || continue
  grep -q "^Icon=$old_id\$" "$installed" || continue
  sed -i "s/^Icon=$old_id\$/Icon=$new_id/" "$installed"
done <<'MAP'
Amap.desktop|amap|omarchy-amap
Basecamp.desktop|basecamp|omarchy-basecamp
battlenet.desktop|battle-net|omarchy-battle-net
Bilibili.desktop|bilibili|omarchy-bilibili
ChatGPT.desktop|chatgpt|omarchy-chatgpt
Docker.desktop|docker|omarchy-docker
Google Contacts.desktop|google-contacts|omarchy-google-contacts
Google Maps.desktop|google-maps|omarchy-google-maps
Google Messages.desktop|google-messages|omarchy-google-messages
Google Photos.desktop|google-photos|omarchy-google-photos
HEY.desktop|hey|omarchy-hey
Netflix.desktop|netflix|omarchy-netflix
Weibo.desktop|weibo|omarchy-weibo
WhatsApp.desktop|whatsapp|omarchy-whatsapp
X.desktop|x|omarchy-x
YouTube.desktop|youtube|omarchy-youtube
Zoom.desktop|zoom|omarchy-zoom
MAP

# Drawing the icon set puts the renamed icons where the launchers look for them
# right away, and takes the old links over the packaged icons with it.
omarchy-theme-set-icons || true
