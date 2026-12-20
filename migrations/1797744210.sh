echo "Remove deprecated rocm-smi-lib so btop stops warning on every start"

# Keep the library if another installed package still needs it.
if omarchy-pkg-present rocm-smi-lib; then
  if pacman -Rs --print rocm-smi-lib >/dev/null 2>&1; then
    omarchy-pkg-drop rocm-smi-lib
  else
    echo "Keeping rocm-smi-lib because pacman could not prepare its removal."
  fi
fi
