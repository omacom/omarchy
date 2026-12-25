echo "Add the smooth fullscreen extension to Chromium-based browsers, off until toggled on"

omarchy-install-chromium-smooth-fullscreen

for browser in chromium brave brave-origin edge; do
  case $browser in
  edge) flags=microsoft-edge-stable-flags.conf ;;
  *) flags=$browser-flags.conf ;;
  esac

  # A flags file in a read-only dotfiles store is its owner's to change.
  if [[ -f $HOME/.config/$flags && -w $HOME/.config/$flags ]]; then
    omarchy-install-browser-extensions "$browser"
  fi
done

if omarchy-pkg-present google-chrome; then
  omarchy-install-browser-extensions chrome
fi
