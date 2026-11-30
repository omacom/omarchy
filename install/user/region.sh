# A region's package mirrors that only config files can set (RubyGems and
# Bundler, Composer, Cargo), seeded into the home without replacing a file the
# user already has (docs/regions.md).
home="$OMARCHY_PATH/default/regions/$(omarchy-region)/home"
if [[ -d $home ]]; then
  cp -r --update=none "$home/." ~/
fi

# A region's starting font, for a user who has not picked one (docs/regions.md).
font="$OMARCHY_PATH/default/regions/$(omarchy-region)/font"
if [[ -s $font && ! -e ~/.config/fontconfig/fonts.conf ]]; then
  OMARCHY_FONT_HEADLESS=1 omarchy-font-set "$(<"$font")"
fi
