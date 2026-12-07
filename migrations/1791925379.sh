# Only an install that has Grok Build needs the defaults now; anyone who
# installs it later gets them from omarchy-install-ai-cli-grok.
if omarchy-cmd-present grok; then
  echo "Default Grok to the terminal palette"
  omarchy-setup-grok-theme
fi
