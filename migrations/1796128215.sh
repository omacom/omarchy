echo "Enable alternate-screen rendering by default for Antigravity CLI"

# Inline rendering clears and replays scrollback on window resize, flashing
# blank when tiled windows open or close beside agy. Re-running its installer
# when agy is already present skips package installation and fills in
# altScreenMode without overwriting a choice the user made.
if omarchy-install-ai-cli --check agy; then
  omarchy-install-ai-cli-agy
fi
