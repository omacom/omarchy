# Apply platform-specific PipeWire capture settings to the initial browser flags.
# Flags can be read-only when dotfiles are managed elsewhere, which mustn't stop
# the rest of user setup.
omarchy-install-camera || echo "Couldn't update the camera setting in every browser's flags." >&2
