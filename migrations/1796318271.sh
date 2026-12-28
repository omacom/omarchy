echo "Install the Tiny status bar"

# Tiny shows a status bar with omarchy-tiny-status, now a base package, so it
# works offline. A checkout can run ahead of the package.
if ! pacman -Si omarchy-tiny-status &>/dev/null; then
  echo "Waiting for the omarchy-tiny-status package to reach the repository" >&2
  exit 75
fi

omarchy-pkg-add omarchy-tiny-status
