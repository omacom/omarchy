echo "Install Capitaine cursors for existing Omarchy users"

# A fork the user chose (such as the capitaine-cursors-sainnhe-git AUR build) ships
# the same cursor theme and conflicts with capitaine-cursors; pacman --noconfirm
# refuses conflicts, and a failed install would stay pending and hold up every later
# migration. Look for the theme itself rather than the exact package name, and never
# block the queue.
if omarchy-pkg-missing capitaine-cursors && [[ ! -d /usr/share/icons/capitaine-cursors ]]; then
  omarchy-pkg-add capitaine-cursors || true
fi
