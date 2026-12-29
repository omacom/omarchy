echo "Make image picker thumbnails with omarchy-thumbnail"

if omarchy-pkg-missing omarchy-thumbnail; then
  # A checkout can update before the package reaches the repository.
  if ! LC_ALL=C pacman -Si omarchy-thumbnail >/dev/null 2>&1; then
    echo "Waiting for the omarchy-thumbnail package to land in the repository" >&2
    exit 75
  fi

  omarchy-pkg-add omarchy-thumbnail
fi

# Thumbnails made by libvips, and the rows that name them, are dropped so the
# pickers rebuild both with the new tool.
rm -rf "${XDG_CACHE_HOME:-$HOME/.cache}/omarchy/image-selector"

# Rebuild the theme picker's preview links and thumbnails, and the background
# switcher's thumbnails for the theme in use, so neither waits for them on its
# next open. The switcher queues its thumbnails lazily, so build them eagerly.
omarchy-theme-switcher --print-rows >/dev/null || true
omarchy-menu-images --cache-only "${XDG_CACHE_HOME:-$HOME/.cache}/omarchy/theme-selector/previews" >/dev/null || true
omarchy-theme-bg-cache >/dev/null 2>&1 || true

# Nothing in Omarchy calls libvips once the picker uses omarchy-thumbnail.
omarchy-pkg-drop libvips || true
