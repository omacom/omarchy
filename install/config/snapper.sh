SNAPPER_CONFIG_PATH="${OMARCHY_SNAPPER_CONFIG_PATH:-/etc/snapper/configs/root}"
SNAPPER_CONF_PATH="${OMARCHY_SNAPPER_CONF_PATH:-/etc/conf.d/snapper}"
template="${OMARCHY_SNAPPER_TEMPLATE:-${OMARCHY_PATH:-/usr/share/omarchy}/default/snapper/root}"

echo "Configuring Omarchy Snapper snapshot retention"

if [[ ! -f $SNAPPER_CONFIG_PATH ]]; then
  mkdir -p "$(dirname "$SNAPPER_CONFIG_PATH")"

  if [[ ${OMARCHY_SNAPPER_CONFIGURE_TEST:-0} == "1" ]]; then
    : >"$SNAPPER_CONFIG_PATH"
  else
    snapper --no-dbus -c root create-config / >/dev/null 2>&1 || snapper -c root create-config / >/dev/null
  fi
fi

install -m 0644 "$template" "$SNAPPER_CONFIG_PATH"

mkdir -p "$(dirname "$SNAPPER_CONF_PATH")"
# Keep configs the user registered themselves (such as home) alongside root.
snapper_configs=(root)
if [[ -f $SNAPPER_CONF_PATH ]]; then
  # Snapper uses the first valid assignment, including one with an inline comment.
  registered=$(sed -nE "
    /^[[:blank:]]*SNAPPER_CONFIGS=/!b
    s/^[^=]*=\"([^\"]*)\"[[:blank:]]*(#.*)?$/\1/; t found
    s/^[^=]*='([^']*)'[[:blank:]]*(#.*)?$/\1/; t found
    s/^[^=]*=([^[:blank:]]*)[[:blank:]]*(#.*)?$/\1/; t found
    b
    :found
    p
    q
  " "$SNAPPER_CONF_PATH")
  IFS=' ' read -ra registered_configs <<<"$registered"
  for config in "${registered_configs[@]}"; do
    [[ " ${snapper_configs[*]} " == *" $config "* ]] || snapper_configs+=("$config")
  done
fi
printf 'SNAPPER_CONFIGS="%s"\n' "${snapper_configs[*]}" >"$SNAPPER_CONF_PATH"
chmod 0644 "$SNAPPER_CONF_PATH"

systemctl disable --now snapper-timeline.timer >/dev/null 2>&1 || true
# Limine lists snapshots through limine-snapper-sync. systemd-boot's snapshot
# entries come from omarchy-boot-sync instead.
units=(snapper-cleanup.timer)
if [[ $(omarchy-boot-backend) == "limine" ]]; then
  units+=(limine-snapper-sync.service)
fi
systemctl enable --now "${units[@]}" >/dev/null 2>&1 || true
