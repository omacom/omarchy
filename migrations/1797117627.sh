echo "Enable Qualcomm GPU and NPU support in btop"

btop_conf="$HOME/.config/btop/btop.conf"

if [[ -f $btop_conf ]]; then
  current=$(sed -n '/^[[:space:]]*shown_gpus[[:space:]]*=[[:space:]]*"\([^"]*\)".*/{s//\1/p;q;}' "$btop_conf")
  if grep -Eq '^[[:space:]]*shown_gpus[[:space:]]*=[[:space:]]*"[^"]*"' "$btop_conf" && [[ ! $current =~ (^|[[:space:]])qualcomm([[:space:]]|$) ]]; then
    if [[ -n $current ]]; then
      updated="$current qualcomm"
    else
      updated="qualcomm"
    fi
    updated_escaped=${updated//\\/\\\\}
    updated_escaped=${updated_escaped//&/\\&}
    updated_escaped=${updated_escaped//|/\\|}
    sed -i --follow-symlinks -E "s|^([[:space:]]*shown_gpus[[:space:]]*=[[:space:]]*\")[^\"]*(\".*)|\1${updated_escaped}\2|" "$btop_conf"
  fi
fi
