echo "Update the sleep-lock service lifetime on upgraded installs"

unit="${XDG_CONFIG_HOME:-$HOME/.config}/systemd/user/omarchy-sleep-lock.service"
drop_in="$unit.d/90-omarchy-session-environment.conf"

if [[ ! -f $unit && ! -f $drop_in ]]; then
  exit 0
fi

# A retained unit and the earlier migration's drop-in can each contribute
# PartOf=. Systemd adds dependency entries together, so replace the old
# target at its source while leaving the rest of the unit and drop-in intact.
for file in "$unit" "$drop_in"; do
  if [[ -f $file ]] && grep -qxF 'PartOf=graphical-session.target' "$file"; then
    sed -i --follow-symlinks 's/^PartOf=graphical-session\.target$/PartOf=graphical-session-pre.target/' "$file"
  fi
done

if [[ -S ${XDG_RUNTIME_DIR:-/run/user/$UID}/systemd/private ]]; then
  systemctl --user daemon-reload
fi
