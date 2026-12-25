echo "Move the dock to the right when the bar is at the bottom"

# The dock now shows on every workspace, and on the bar's edge it stacks on top
# of the bar, so a bar moved to the bottom sends the dock to the right. A
# shell.json that can't be read fails here, leaving the migration pending.
bar_position=$(omarchy-bar position)
dock_position=$(omarchy-dock position)
[[ $bar_position == "bottom" && $dock_position == "bottom" ]] || exit 0

omarchy-dock position right
