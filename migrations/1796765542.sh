echo "Install the touch keyboard on convertibles and detachables"

# Any wvkbd build already provides the keyboard, including an AUR one (wvkbd-git)
# that pacman --noconfirm would refuse to replace, leaving this migration pending.
if omarchy-hw-tablet-mode && omarchy-cmd-missing wvkbd-mobintl; then
  omarchy-pkg-add wvkbd
fi
