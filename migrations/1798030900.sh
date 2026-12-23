echo "Update keyboard-backlight sleep hook to save and restore across suspend and hibernate"

hook="/usr/lib/systemd/system-sleep/keyboard-backlight"
source_hook="$OMARCHY_PATH/default/systemd/system-sleep/keyboard-backlight"
previous_sha256="79215eed4da8036e25cd70ad09276823aad92d386a68c69d589d587c93b79c60"

[[ -f $hook && ! -L $hook && -f $source_hook ]] || exit 0
[[ $(sha256sum "$hook" | awk '{print $1}') == "$previous_sha256" ]] || exit 0

stage=$(sudo /usr/bin/mktemp "/usr/lib/systemd/system-sleep/.keyboard-backlight.omarchy.XXXXXX") || exit 1
if sudo /usr/bin/install -m 0755 -o root -g root -T "$source_hook" "$stage" &&
  sudo /usr/bin/mv -Tf -- "$stage" "$hook"; then
  exit 0
else
  sudo /usr/bin/rm -f -- "$stage"
  exit 1
fi
