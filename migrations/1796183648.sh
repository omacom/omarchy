echo "Give installed web app icons their sites' names, so their notifications show them"

# A browser notification's icon is looked up by the site's hostname. Web apps
# installed before omarchy-webapp-install named their icons that way get the
# same link now.
shopt -s nullglob
for desktop in "$HOME/.local/share/applications"/*.desktop; do
  url=$(sed -nE '/^Exec=omarchy-launch-webapp /{s/^Exec=omarchy-launch-webapp "?(https?:\/\/[^" ]+).*/\1/Ip;q}' "$desktop")
  icon=$(sed -n '/^Icon=/{s/^Icon=//p;q}' "$desktop")
  if [[ -n $url && -n $icon ]]; then
    omarchy-webapp-site-icon "$url" "$icon"
  fi
done
