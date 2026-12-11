echo "Install Music, the music player for the Omarchy desktop"

if [[ ! -f $HOME/.local/state/omarchy/preinstalls-removed ]]; then
  omarchy-pkg-add music
fi
