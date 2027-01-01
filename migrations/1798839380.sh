echo "Install Grok Build, its CLI and Grok Bot"

# Each on its own, and never holding back later migrations: someone's own build
# from the AUR, such as grok-bot-bin, conflicts with the package and stays.
if [[ ! -f $HOME/.local/state/omarchy/preinstalls-removed ]] && omarchy-region-global; then
  omarchy-pkg-add cursor-bin || true
  omarchy-pkg-add grok-bot || true
  omarchy-install-ai-cli grok || true
fi
