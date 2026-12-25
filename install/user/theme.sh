# Setup user theme folder and seed the default only when no theme exists yet.
mkdir -p ~/.config/omarchy/themes

# A theme made for this computer comes first, then the one the region names (docs/regions.md).
default_theme=$(omarchy-theme-default)

if [[ ! -s $HOME/.local/state/omarchy/current/theme.name ]]; then
  # A new account starts on Kite, and setting the theme below draws it. A
  # migration does the same for accounts from before Kite.
  cursor_choice="$HOME/.local/state/omarchy/current/cursors.name"
  if [[ ! -e $cursor_choice ]]; then
    mkdir -p "${cursor_choice%/*}"
    echo kite >"$cursor_choice"
  fi

  # iso-chroot and provision-owner both run without a live session to notify.
  if [[ ${OMARCHY_SETUP_CONTEXT:-runtime} != "runtime" ]]; then
    OMARCHY_THEME_HEADLESS=1 omarchy-theme-set "$default_theme"
    rm -f ~/.config/google-chrome/SingletonLock ~/.config/chromium/SingletonLock # otherwise archiso owns the browser singleton
  else
    omarchy-theme-set "$default_theme"
  fi
fi

# A malformed optional app config must not abort provisioning. Only a successful
# setup is marked done; retrying never overrides an existing theme choice.
for app in codex grok pi claude; do
  if ! omarchy-done check "theme-activate-$app"; then
    "omarchy-theme-set-$app" --default || echo "Skipping $app theme; retry with omarchy-theme-set-$app --default." >&2
  fi
done
omarchy-theme-set-fcitx5 --activate
# A headless theme set skips the retints, so the seeded config would keep its
# default icon theme until the first switch.
omarchy-theme-set-qt

mkdir -p ~/.config/btop/themes
ln -snf "$HOME/.local/state/omarchy/current/theme/btop.theme" ~/.config/btop/themes/current.theme
