#!/bin/bash

# Fresh installs come with Superwhisper selected but not set up. Omarchy
# Dictation takes over in the languages it understands. Superwhisper's per-user
# setup (service, shortcuts, bar panel) needs a live session, so it runs here
# rather than in the image. Unattended: no settings window, no toast. An image
# built without the packages is left alone, since first-run cannot ask for sudo.

set -e

[[ $(omarchy-default-dictation 2>/dev/null) == "superwhisper" ]] || exit 0

# setup-user creates this link, so whoever has it already uses Superwhisper.
if omarchy-pkg-present omarchy-dictation && [[ ! -e ${XDG_DATA_HOME:-$HOME/.local/share}/superwhisper/app/current ]]; then
  case $(omarchy-language) in
    ar | de | el | en | es* | fr | it | ja | ko | nl | pl | pt* | vi | zh*)
      omarchy-dictation-use dictate
      omarchy-restart-hyprctl
      exit 0
      ;;
  esac
fi

if omarchy-pkg-present superwhisper-bin; then
  omarchy-install-dictation-superwhisper --background
fi
