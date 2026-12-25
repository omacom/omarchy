echo "Remove the China region's web apps that the Quattro upgrade added on every machine"

# Omarchy 3 had no region marker. Even an explicit global marker can mean
# someone switched back from China and wants to keep its launchers.
[[ ! -e ${OMARCHY_REGION_FILE:-/etc/omarchy/region} ]] || exit 0
compgen -G "$HOME/.local/share/omarchy.omarchy-upgrade-to-quattro.*.bak" >/dev/null || exit 0

applications="$HOME/.local/share/applications"
for name in Amap Bilibili DeepSeek Qwen Weibo; do
  launcher="$applications/$name.desktop"
  [[ -f $launcher && ! -L $launcher ]] || continue
  if cmp -s "$OMARCHY_PATH/applications/$name.desktop" "$launcher"; then
    rm "$launcher"
  fi
done
