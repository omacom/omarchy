echo "Install the agent mode background"

# Agent mode shows its background with omarchy-tiny-background, now a base
# package, so it works offline. A checkout can run ahead of the package.
if ! pacman -Si omarchy-tiny-background &>/dev/null; then
  echo "Waiting for the omarchy-tiny-background package to reach the repository" >&2
  exit 75
fi

omarchy-pkg-add omarchy-tiny-background
