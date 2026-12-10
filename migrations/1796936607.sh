echo "Install Capitaine cursors for existing Omarchy users"

if omarchy-pkg-missing capitaine-cursors; then
  omarchy-pkg-add capitaine-cursors
fi
