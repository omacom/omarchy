echo "Replace Game Vibes with Games, which has its games and more"

# Removing the preinstalls left Game Vibes in place, so whoever has games in it
# gets Games even then.
wants_games() {
  [[ ! -f $HOME/.local/state/omarchy/preinstalls-removed ]] || compgen -G "$HOME/Games/vibes/*/index.html" >/dev/null
}

# A standard account still needs its dock pin changed before an administrator installs Games.
if [[ -z ${OMARCHY_SUDO_LEFT_OUT:-} ]] && wants_games && omarchy-pkg-missing games; then
  # A dev checkout can be ahead of the package.
  if ! pacman -Si games &>/dev/null; then
    echo "Waiting for the games package to reach the repository" >&2
    exit 75
  fi
  omarchy-pkg-add games
fi

# Change the saved pins, even when a theme temporarily supplies the dock.
source omarchy-shell-config
if [[ -s $CONFIG_FILE ]] && grep -q 'Game Vibes' "$CONFIG_FILE"; then
  target=$(readlink -f "$CONFIG_FILE")
  if [[ -w $target && -w ${target%/*} ]]; then
    THEME_LAYOUT="" commit '
      if (.dock | type) == "object" and (.dock.pinned | type) == "array" then
        .dock.pinned |= (map(if type == "string" and test("^\\s*Game Vibes(\\.desktop)?\\s*$") then "games" else . end)
          | reduce .[] as $app ([]; if $app == "games" and index("games") then . else . + [$app] end))
      else . end
    '
  else
    echo 'Read-only shell.json. To keep the dock pin, replace "Game Vibes" with "games" in dock.pinned.' >&2
  fi
fi

rm -f "$HOME/.local/share/applications/Game Vibes.desktop"
omarchy-theme-set-icons || true
