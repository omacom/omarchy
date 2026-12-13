echo "Install Music, the music player for the Omarchy desktop"

if [[ -f $HOME/.local/state/omarchy/preinstalls-removed ]] || omarchy-pkg-present music; then
  exit 0
fi

if ! pacman -Si music &>/dev/null; then
  echo "Waiting for the Music package to reach the repository" >&2
  exit 75
fi

omarchy-pkg-add music
