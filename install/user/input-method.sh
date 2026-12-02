omarchy-input-method configure --seed

# Read the installer's persisted layouts before a graphical session exists.
config_home="${XDG_CONFIG_HOME:-$HOME/.config}"
layouts=$(sed -n 's/^XKBLAYOUT=//p' "$config_home/omarchy/keyboard-layouts" "${OMARCHY_VCONSOLE:-/etc/vconsole.conf}" 2>/dev/null | head -n 1 || true)
layouts=${layouts//\"/}
language=$(omarchy-language)
if [[ $language == "fa" ]] || [[ ,$layouts, == *,ir,* && ,$layouts, != *,ara,* ]]; then
  omarchy-font-persian --seed on
fi
