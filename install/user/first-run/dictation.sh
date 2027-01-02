#!/bin/bash

# Fresh installs come with Superwhisper selected but not installed. Omarchy
# Dictation takes over in the languages it understands. In the others, using
# dictation for the first time installs Superwhisper. Where it's installed
# already, its per-user setup (service, shortcuts, bar panel) runs here, with no
# settings window and no toast.

set -e

[[ $(omarchy-default-dictation 2>/dev/null) == "superwhisper" ]] || exit 0

# setup-user creates this link, so whoever has it already uses Superwhisper.
if omarchy-pkg-present omarchy-dictation && [[ ! -e ${XDG_DATA_HOME:-$HOME/.local/share}/superwhisper/app/current ]]; then
  lang=$(omarchy-language)
  case "$lang" in
    ar | de | el | en | es* | fr | it | ja | ko | nl | pl | pt* | vi | zh*)
      omarchy-dictation-use dictate
      omarchy-restart-hyprctl
      exit 0
      ;;
  esac
  if omarchy-pkg-present omarchy-dictation-tinyasr && omarchy-dictation-language installed "$lang"; then
    omarchy-dictation-use dictate
    omarchy-restart-hyprctl
    exit 0
  fi
fi

if omarchy-pkg-present superwhisper-bin; then
  omarchy-install-dictation-superwhisper --background
fi
