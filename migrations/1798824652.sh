echo "Let a theme's terminal font show after another font was picked"

fonts=~/.config/fontconfig/fonts.conf
if [[ -f $fonts ]] && ! grep -q "Omarchy theme" "$fonts"; then
  sed --follow-symlinks -i '/<edit name="family" mode="prepend_first" binding="strong">/i\    <test name="family" qual="first" compare="not_contains"><string>Omarchy theme</string></test>' "$fonts"
fi
