echo "Add the smooth fullscreen extension to Chromium-based browsers, off until toggled on"

omarchy-install-chromium-smooth-fullscreen

for browser in chromium brave brave-origin edge; do
  case $browser in
  edge) flags=microsoft-edge-stable-flags.conf ;;
  *) flags=$browser-flags.conf ;;
  esac

  if [[ -f $HOME/.config/$flags ]]; then
    omarchy-install-browser-extensions "$browser"
  fi
done

if omarchy-pkg-present google-chrome; then
  omarchy-install-browser-extensions chrome
fi
