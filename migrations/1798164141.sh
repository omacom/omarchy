echo "Remove the China region's web apps that the Quattro upgrade added on every machine"

# The upgrade copied every launcher in applications/, including the ones only
# that region installs. Files the user changed stay.
if omarchy-region-global && compgen -G "$HOME/.local/share/omarchy.omarchy-upgrade-to-quattro.*.bak" >/dev/null; then
  for name in Amap Bilibili DeepSeek Qwen Weibo; do
    if cmp -s "$OMARCHY_PATH/applications/$name.desktop" "$HOME/.local/share/applications/$name.desktop"; then
      rm "$HOME/.local/share/applications/$name.desktop"
      update-desktop-database "$HOME/.local/share/applications"
    fi
  done
fi
