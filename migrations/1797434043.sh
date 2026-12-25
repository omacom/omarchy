echo "Rename CLI launchers that share a name with their Desktop apps"

# Amp Desktop, Antigravity Desktop, Grok Build Desktop, Herdr Desktop, and
# OpenCode Desktop ship launchers using the bare product name, so giving the
# terminal launchers the same names puts duplicate entries under Apps. Existing
# copies whose Name still matches the old default get updated in place;
# customized launchers are left alone.
applications="$HOME/.local/share/applications"
updated=false

rename_launcher() {
  local launcher="$applications/$1"
  local old_name="$2"
  local new_name="$3"

  [[ -f $launcher ]] || return 0

  if grep -qx "Name=$old_name" "$launcher"; then
    sed --follow-symlinks -i \
      -e "s/^Name=$old_name$/Name=$new_name/" \
      -e "s/^Comment=Start $old_name in a terminal$/Comment=Start $new_name in a terminal/" \
      "$launcher"
    updated=true
  fi
}

rename_launcher omarchy-agent-agy.desktop "Antigravity" "Antigravity CLI"
rename_launcher omarchy-agent-amp.desktop "Amp" "Amp CLI"
rename_launcher omarchy-agent-grok.desktop "Grok Build" "Grok Build CLI"
rename_launcher omarchy-agent-opencode.desktop "OpenCode" "OpenCode CLI"
rename_launcher Herdr.desktop "Herdr" "Herdr CLI"

if $updated; then
  update-desktop-database "$applications" 2>/dev/null || true
fi
