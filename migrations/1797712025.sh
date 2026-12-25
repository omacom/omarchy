echo "Add the Theme Sync extension to Chromium-based browsers"

# The browsers load the extension from the installed tree, whatever
# OMARCHY_PATH is, and omarchy-settings ships it there.
if [[ ! -f /usr/share/omarchy/default/chromium/extensions/theme-sync/manifest.json ]]; then
  echo "Waiting for the omarchy-settings package that ships the Theme Sync extension" >&2
  exit 75
fi

omarchy-install-chromium-theme-sync

# A flags file is a copy from when the browser was set up, so it does not load
# the new extension. A browser that was never set up has no flags file. The
# migration adds only Theme Sync, so a bundled extension that the user removed
# stays out.
for entry in chromium:chromium-flags.conf brave:brave-flags.conf brave-origin:brave-origin-flags.conf edge:microsoft-edge-stable-flags.conf; do
  if [[ -f $HOME/.config/${entry#*:} ]]; then
    omarchy-install-browser-extensions --only theme-sync "${entry%%:*}"
  fi
done

# Chrome ignores the flags file and installs the extension from its policy.
if omarchy-pkg-present google-chrome; then
  omarchy-install-browser-extensions chrome
fi
