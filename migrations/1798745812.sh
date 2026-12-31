echo "Replace Game Vibes with Games, which has its games and more"

# Removing the preinstalls left Game Vibes in place, so whoever has games in it
# gets Games even then.
if [[ ! -f $HOME/.local/state/omarchy/preinstalls-removed ]] || compgen -G "$HOME/Games/vibes/*/index.html" >/dev/null; then
  wanted=true
else
  wanted=false
fi

if [[ $wanted == "true" ]] && omarchy-pkg-missing games; then
  # A dev checkout can be ahead of the package.
  if ! pacman -Si games &>/dev/null; then
    echo "Waiting for the games package to reach the repository" >&2
    exit 75
  fi
  omarchy-pkg-add games
fi

# The package brings a launcher of its own. The games in ~/Games/vibes stay
# where they are, and Games lists them.
rm -f "$HOME/.local/share/applications/Game Vibes.desktop"

# A dock that has Game Vibes gets Games in its place.
config_file="$HOME/.config/omarchy/shell.json"
if [[ -s $config_file ]] && grep -q '"Game Vibes"' "$config_file"; then
  # Written through, so a shell.json linked from dotfiles stays a link.
  tmp=$(mktemp)
  if jq '
    if (.dock | type) == "object" and (.dock.pinned | type) == "array" then
      .dock.pinned |= (map(if . == "Game Vibes" then "games" else . end)
        | reduce .[] as $app ([]; if index([$app]) then . else . + [$app] end))
    else . end
  ' "$config_file" >"$tmp"; then
    cat "$tmp" >"$config_file"
  else
    # A shell.json jq can't read stays as it is, and the migration pending.
    status=$?
    rm -f "$tmp"
    exit "$status"
  fi
  rm -f "$tmp"
fi

omarchy-theme-set-icons || true
