echo "Install the Tiny launcher"

# Tiny opens apps with omarchy-tiny-launcher on Super+Space, now a base
# package, so it works offline. A checkout can run ahead of the package.
if ! pacman -Si omarchy-tiny-launcher &>/dev/null; then
  echo "Waiting for the omarchy-tiny-launcher package to reach the repository" >&2
  exit 75
fi

omarchy-pkg-add omarchy-tiny-launcher
