echo "Let a theme's terminal font show after another font was picked"

fonts=~/.config/fontconfig/fonts.conf
if [[ -f $fonts ]] && ! grep -q "Omarchy theme" "$fonts"; then
  # Dotfiles may keep the file where it can't be written.
  sed --follow-symlinks -i '/<edit name="family" mode="prepend_first" binding="strong">/i\    <test name="family" qual="first" compare="not_contains"><string>Omarchy theme</string></test>' "$fonts" ||
    echo "Could not change $fonts, so the picked font stays ahead of a theme's in terminals" >&2
fi
