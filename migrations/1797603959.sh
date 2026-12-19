echo "Set up universal clipboard shortcuts in Cursor"
if omarchy-cmd-missing cursor; then
  exit 0
fi

omarchy-setup-cursor-clipboard
