echo "Install Grok Build, its CLI and Grok Bot"

if [[ ! -f $HOME/.local/state/omarchy/preinstalls-removed ]] && omarchy-region-global; then
  omarchy-pkg-add cursor-bin grok-bot
  omarchy-install-ai-cli grok
fi
