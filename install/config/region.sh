# The session environment of the mirrors in use, such as China's Node and npm
# mirrors (docs/regions.md).
environment="$OMARCHY_PATH/default/regions/$(omarchy-region-mirrors)/environment.conf"
if [[ -f $environment ]]; then
  install -D -m 644 "$environment" /etc/environment.d/60-omarchy-region.conf
else
  rm -f /etc/environment.d/60-omarchy-region.conf
fi
