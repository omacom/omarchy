# Only an install that has Grok Build needs the defaults now; anyone who
# installs it later gets them from omarchy-install-ai-cli-grok. A deliberate
# skip inside the helper is already success, and this cosmetic default must
# never leave a migration pending and hold back the ones after it.
if omarchy-cmd-present grok; then
  echo "Default Grok to the terminal palette"
  omarchy-setup-grok-theme || true
fi
