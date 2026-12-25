echo "Redraw app icons whose shapes spilled out in the launcher"

# Icons are drawn from the set's templates on a theme or icon switch, so redraw
# now rather than at the next switch.
omarchy-theme-set-icons || true
