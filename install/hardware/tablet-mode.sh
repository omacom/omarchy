# Convertibles and detachables get the touch keyboard their tablet-mode switch shows.
if omarchy-hw-tablet-mode; then
  OMARCHY_PKG_DEFER=1 omarchy-pkg-add wvkbd
fi
