echo "Hide AMD GPUs in btop until its suspended-card crash is fixed upstream"

# btop 1.4.8's amdgpu sysfs backend pushes no gpu-pwr-totals sample for a
# runtime-suspended card (its hwmon reads answer EBUSY), and the CPU box
# then aborts on deque::back() at launch. Removing "amd" from shown_gpus
# avoids the crash; re-add it once a fixed btop ships.
btop_conf="$HOME/.config/btop/btop.conf"

if [[ -f $btop_conf ]]; then
  current=$(sed -n '/^[[:space:]]*shown_gpus[[:space:]]*=[[:space:]]*"\([^"]*\)".*/{s//\1/p;q;}' "$btop_conf")
  if grep -Eq '^[[:space:]]*shown_gpus[[:space:]]*=' "$btop_conf" && [[ " $current " == *" amd "* ]]; then
    updated=""
    read -ra tokens <<<"$current"
    for token in "${tokens[@]}"; do
      [[ $token == "amd" ]] || updated+="${updated:+ }$token"
    done
    sed -i --follow-symlinks -E "s|^([[:space:]]*shown_gpus[[:space:]]*=[[:space:]]*\")[^\"]*(\".*)|\1${updated}\2|" "$btop_conf"
  fi
fi
