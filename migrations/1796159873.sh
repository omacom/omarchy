echo "Enable Apple Silicon GPU support in btop"

btop_conf="$HOME/.config/btop/btop.conf"

if [[ -f $btop_conf ]]; then
  current=$(sed -n 's/^[[:space:]]*shown_gpus[[:space:]]*=[[:space:]]*"\([^"]*\)".*/\1/p' "$btop_conf" | head -n 1)
  if grep -Eq '^[[:space:]]*shown_gpus[[:space:]]*=' "$btop_conf" && [[ " $current " != *" apple "* ]]; then
    if [[ -n $current ]]; then
      updated="$current apple"
    else
      updated="apple"
    fi
    sed -i --follow-symlinks -E "s|^([[:space:]]*shown_gpus[[:space:]]*=[[:space:]]*\")[^\"]*(\".*)|\1${updated}\2|" "$btop_conf"
  fi
fi
