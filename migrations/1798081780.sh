echo "Switch to the Kite mouse cursor"

# The cursor commands draw with python-cairo, which updates don't bring in.
omarchy-pkg-add python-cairo

# A cursor picked in Omarchy stays.
cursor_choice="$HOME/.local/state/omarchy/current/cursors.name"
[[ ! -e $cursor_choice ]] || exit 0

# The pick is saved once Kite is drawn. An app that couldn't be told right now
# hears about it at the next login.
omarchy-cursors set kite || [[ -s $cursor_choice ]]
