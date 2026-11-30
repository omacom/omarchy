echo "Rename the Cursor CLI launcher to Grok Build"

# The grok launcher is the Grok Build TUI, so the Cursor CLI launcher can take
# the Grok Build name. A copy that still has the name Omarchy shipped is
# updated. A name someone changed is left alone.
applications=$HOME/.local/share/applications

rename_shipped_launcher() {
  local installed=$1 from_name=$2 to_name=$3 from_comment=$4 to_comment=$5
  [[ -f $installed ]] || return 0
  grep -q "^Name=$from_name$" "$installed" || return 0
  sed -i \
    -e "s/^Name=$from_name$/Name=$to_name/" \
    -e "s/^Comment=$from_comment$/Comment=$to_comment/" \
    "$installed"
}

rename_shipped_launcher \
  "$applications/omarchy-agent-cursor-agent.desktop" \
  "Cursor CLI" "Grok Build" \
  "Start Cursor CLI in a terminal" "Start Grok Build in a terminal"

rename_shipped_launcher \
  "$applications/omarchy-agent-grok.desktop" \
  "Grok Build" "Grok Build TUI" \
  "Start Grok Build in a terminal" "Start Grok Build TUI in a terminal"

if [[ -d $applications ]]; then
  update-desktop-database "$applications" 2>/dev/null || true
fi
