echo "Give existing TUI launchers distinct dock identities"

for launcher in "$HOME/.local/share/applications/"{*,.*}.desktop; do
  [[ -f $launcher && ! -L $launcher ]] || continue
  grep -qE '^Exec=xdg-terminal-exec --app-id=TUI\.(float|tile) -e ' "$launcher" || continue

  name=${launcher##*/}
  app_hash=$(printf '%s' "${name%.desktop}" | sha256sum)
  sed -Ei "s/^(Exec=xdg-terminal-exec --app-id=TUI\.(float|tile)) -e /\1.app-${app_hash:0:16} -e /" -- "$launcher"
done
