echo "Remove Phone's launchers and the omarchy-phone agent skill"

applications="$HOME/.local/share/applications"

# Only the entries Phone wrote. They hid scrcpy's own, which come back, as
# scrcpy itself stays installed.
for entry in scrcpy.desktop scrcpy-phone-apps.desktop scrcpy-console.desktop; do
  if grep -qsx "X-Omarchy-Phone=true" "$applications/$entry"; then
    rm -f "$applications/$entry"
    update-desktop-database "$applications" &>/dev/null || true
  fi
done

"$OMARCHY_PATH/bin/omarchy-agent-skills-link"
