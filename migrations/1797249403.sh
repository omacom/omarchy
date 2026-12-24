echo "Disable Superwhisper keepMicrophoneReady on laptops to allow audio DSP suspend"

omarchy-battery-present || exit 0
omarchy-pkg-present superwhisper-bin || exit 0

config_home="${XDG_CONFIG_HOME:-$HOME/.config}"
data_home="${XDG_DATA_HOME:-$HOME/.local/share}"
superwhisper_prefs="$config_home/superwhisper/preferences.json"
[[ -f $superwhisper_prefs ]] || exit 0

pref_state=$(jq -r '
  if type != "object" then
    error("expected JSON object")
  elif (has("keepMicrophoneReady") | not) then
    "unset"
  elif .keepMicrophoneReady == false then
    "false"
  else
    "explicit"
  end
' "$superwhisper_prefs")

if [[ $pref_state == "explicit" ]]; then
  exit 0
fi

active_state=$(systemctl --user show -p ActiveState --value superwhisper.service)
if [[ $active_state == "active" ]]; then
  if [[ $pref_state == "unset" ]]; then
    superwhisper audio set keepMicrophoneReady false >/dev/null
  fi
  exit 0
elif [[ $active_state != "inactive" && $active_state != "failed" ]]; then
  echo "Superwhisper service is in state '$active_state'; retry later" >&2
  exit 75
fi

wp_changed=0
for wp_link in \
  "$config_home/wireplumber/wireplumber.conf.d/superwhisper-keep-inputs-ready.conf" \
  "$data_home/wireplumber/scripts/superwhisper"; do
  if [[ -L $wp_link ]]; then
    wp_target=$(readlink "$wp_link" 2>/dev/null || true)
    if [[ $wp_target == */superwhisper/* ]]; then
      rm -f "$wp_link"
      wp_changed=1
    fi
  fi
done

if (( wp_changed )); then
  wp_state=$(systemctl --user show -p ActiveState --value wireplumber.service)
  if [[ $wp_state == "active" ]]; then
    systemctl --user restart wireplumber.service
  fi
fi

if [[ $pref_state == "unset" ]]; then
  prefs_target=$(readlink -f "$superwhisper_prefs")
  tmp_prefs=$(
    umask 077
    mktemp "${prefs_target}.tmp.XXXXXX"
  )
  trap 'rm -f "$tmp_prefs"' EXIT
  jq '.keepMicrophoneReady = false' "$prefs_target" >"$tmp_prefs"
  mv "$tmp_prefs" "$prefs_target"
  trap - EXIT
fi
