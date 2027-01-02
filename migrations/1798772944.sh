echo "Start the webcam relay with the graphical session instead of background PipeWire"

units="${XDG_CONFIG_HOME:-$HOME/.config}/systemd/user"
changed=false
for unit in omarchy-camera-relay.service omarchy-camera-guard.service; do
  old="$units/pipewire.service.wants/$unit"
  [[ -f $units/$unit && ! -L $units/$unit ]] || continue

  if grep -qxF 'WantedBy=pipewire.service' "$units/$unit"; then
    # Live tuning compares both rendered units byte-for-byte before hot-applying.
    sed -i -e '/^Description=/a PartOf=graphical-session.target' \
      -e 's/^WantedBy=pipewire\.service$/WantedBy=graphical-session.target/' "$units/$unit"
    changed=true
  fi
  [[ -L $old && $old -ef $units/$unit ]] || continue
  if grep -qxF 'WantedBy=graphical-session.target' "$units/$unit"; then
    mkdir -p "$units/graphical-session.target.wants"
    ln -sfn "../$unit" "$units/graphical-session.target.wants/$unit"
    unlink "$old"
    changed=true
  fi
done

if [[ $changed == "true" ]]; then
  systemctl --user daemon-reload
fi
