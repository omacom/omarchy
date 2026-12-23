echo "Repair Sunshine Admin web app launcher"

# omarchy-install-service-sunshine used to build the admin shortcut as
#   omarchy-launch-webapp https://localhost:47990 --ignore-certificate-errors
# and omarchy-webapp-install writes that command verbatim into the .desktop
# Exec. The flag is not scoped to localhost: it disables certificate validation
# for the whole browser process, and Chromium is a singleton per profile, so
# opening this entry before the browser was running turned off TLS enforcement
# for every origin in that session.
#
# omarchy-launch-webapp now refuses the flag, which would leave an existing
# entry failing to launch. Strip it so the shortcut keeps working, and only
# from the exact generated command, so a hand-edited entry is left alone.
desktop_file="$HOME/.local/share/applications/Sunshine Admin.desktop"

[[ -f $desktop_file ]] || return 0 2>/dev/null || exit 0

generated='^Exec=omarchy-launch-webapp (https://localhost:47990) --ignore-certificate-errors$'
exec_line=$(grep -m1 '^Exec=' "$desktop_file" 2>/dev/null || true)

if [[ $exec_line =~ $generated ]]; then
  url=${BASH_REMATCH[1]}
  # Stage the rewrite next to the original so the final mv is an atomic
  # same-filesystem rename: an interrupted run leaves either the intact original
  # or the finished replacement, never a truncated file a retry would read as
  # already-stripped and skip (leaving the shortcut broken and the migration
  # marked done). mktemp makes the stage 0600, so the original's permissions
  # are copied onto it below; the rename then keeps them along with the owner,
  # so the earlier mv-from-/tmp plus chmod +x that forced it to 0700 is no
  # longer needed.
  tmp=$(mktemp "$desktop_file.XXXXXX")
  trap 'rm -f "$tmp"' EXIT
  # Carry the original's metadata onto the stage before it is written, so the
  # rename keeps it: --preserve=mode carries the permission bits and the access
  # control list, --preserve=xattr the remaining extended attributes. chmod
  # alone would drop an ACL or an attribute the user or an administrator set on
  # the shortcut. Timestamps are deliberately not preserved: the contents
  # change, and the desktop database notices by mtime. Where the filesystem or
  # cp cannot do extended attributes, the mode still has to follow.
  cp --attributes-only --preserve=mode,xattr "$desktop_file" "$tmp" 2>/dev/null ||
    chmod --reference="$desktop_file" "$tmp"
  # Only the entry's own Exec line. A .desktop file may also carry
  # [Desktop Action] sections with their own Exec lines, and those are not what
  # was inspected above; rewriting them too would repoint unrelated actions.
  sed "0,/^Exec=/s|^Exec=.*|Exec=omarchy-launch-webapp $url|" "$desktop_file" >"$tmp"
  mv -f "$tmp" "$desktop_file"
  echo "Removed --ignore-certificate-errors from the Sunshine Admin shortcut."
  echo "The self-signed page now asks once instead of disabling TLS checks browser-wide."
elif [[ $exec_line == *--ignore-certificate-errors* ]]; then
  echo "Sunshine Admin shortcut carries --ignore-certificate-errors but has been edited;"
  echo "leaving it alone. Remove that flag by hand: $desktop_file"
fi
