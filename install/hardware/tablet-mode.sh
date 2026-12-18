# Convertibles and detachables get the touch keyboard their tablet-mode switch shows.
# Any wvkbd already installed (an AUR build included) is kept rather than replaced.
if omarchy-hw-tablet-mode && omarchy-cmd-missing wvkbd-mobintl; then
  OMARCHY_PKG_DEFER=1 omarchy-pkg-add wvkbd
fi
