echo "Let a theme's terminal font show after another font was picked"

fonts=~/.config/fontconfig/fonts.conf
# Match the rule omarchy-font-set wrote. Other rules can use the same edit.
monospace='    <test name="family" qual="any">\n      <string>monospace</string>\n    </test>'
edit='    <edit name="family" mode="prepend_first" binding="strong">'
if [[ -f $fonts ]] && grep -Pzq "$monospace\n$edit" "$fonts"; then
  guard='    <test name="family" qual="first" compare="not_contains"><string>Omarchy theme</string></test>'
  # Dotfiles may keep the file where it can't be written.
  if [[ ! -w $fonts ]] || ! sed --follow-symlinks -zi "s|$monospace\n$edit|$monospace\n$guard\n$edit|" "$fonts"; then
    echo "Could not change $fonts, so the picked font stays ahead of a theme's in terminals" >&2
  fi
fi
