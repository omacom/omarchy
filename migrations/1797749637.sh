echo "Match LocalSend's running window to its launcher"

# The packaged localsend.desktop ships no StartupWMClass, so the dock cannot
# match the window's app id org.localsend.localsend_app. Shadow only LocalSend
# here rather than running omarchy-refresh-applications, which would restore
# removed regional launchers and overwrite customized ones.
user_applications="${XDG_DATA_HOME:-$HOME/.local/share}/applications"
system_dirs=()
if [[ -n ${XDG_DATA_DIRS-} ]]; then
  IFS=: read -ra system_dirs <<<"$XDG_DATA_DIRS"
else
  system_dirs=(/usr/local/share /usr/share)
fi

system_localsend=""
for dir in "${system_dirs[@]}"; do
  [[ $dir/applications == "$user_applications" ]] && continue
  if [[ -f $dir/applications/localsend.desktop ]]; then
    system_localsend="$dir/applications/localsend.desktop"
    break
  fi
done
user_localsend="$user_applications/localsend.desktop"

if [[ -n $system_localsend ]] && ! grep -q '^StartupWMClass=' "$system_localsend"; then
  if [[ ! -f $user_localsend ]] || grep -q '^X-Omarchy-Managed=' "$user_localsend"; then
    mkdir -p "$user_applications"
    awk -v key1=StartupWMClass -v value1=org.localsend.localsend_app \
        -v key2=X-Omarchy-Managed -v value2=true '
      {
        if (in_entry && /^\[/) {
          if (!done1) print key1 "=" value1
          if (!done2) print key2 "=" value2
          in_entry = 0
        }
        if ($0 == "[Desktop Entry]") in_entry = 1
        if (in_entry) {
          if (index($0, key1 "=") == 1) done1 = 1
          if (index($0, key2 "=") == 1) done2 = 1
        }
        print
      }
      END {
        if (in_entry) {
          if (!done1) print key1 "=" value1
          if (!done2) print key2 "=" value2
        }
      }
    ' "$system_localsend" >"$user_localsend"
    update-desktop-database "$user_applications" &>/dev/null || true
  fi
fi
