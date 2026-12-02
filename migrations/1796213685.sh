echo "Redraw the Cursor editor's icon as Grok Build's mark"

# Icons are drawn from the set's templates on a theme or icon switch, so the
# editor keeps Cursor's cube until the next one unless it is drawn now.
if omarchy-pkg-present cursor-bin; then
  omarchy-theme-set-icons || true
fi
