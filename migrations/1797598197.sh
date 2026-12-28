echo "Name the Grok Build agent launcher as a CLI"

# The launcher on the system is the copy in ~/.local/share/applications, made
# from the shipped template when the agent was installed or signed in. Refresh
# only a copy that still matches the old template exactly, so a launcher the
# user edited is left alone.
legacy_launcher() {
  cat <<'EOF'
[Desktop Entry]
Version=1.0
Name=Grok Build
Comment=Start Grok Build in a terminal
Exec=omarchy-agent --agent grok --app-id=org.omarchy.grok
Icon=omarchy-agent-grok
X-Omarchy-Titlebar-Icon=omarchy-agent-grok-logo
StartupWMClass=org.omarchy.grok
Terminal=false
Type=Application
Categories=Development;
X-Omarchy-Dock-Click=new
EOF
}

applications="$HOME/.local/share/applications"
launcher="$applications/omarchy-agent-grok.desktop"

[[ -f $launcher && ! -L $launcher ]] || exit 0
cmp -s "$launcher" <(legacy_launcher) || exit 0

# The migration removing launchers for uninstalled agents compares an installed
# copy against the shipped template. This rename would make an old copy look
# edited to it, so make the same decision here before refreshing the copy.
PATH="$PATH:${MISE_SHIMS_DIR:-${MISE_DATA_DIR:-${XDG_DATA_HOME:-$HOME/.local/share}/mise}/shims}"

# omarchy-agent-launcher skips a copy that sits beside Grok's desktop app, so
# refresh it here.
if omarchy-default-agent --installed grok 2>/dev/null; then
  install -m 644 "$OMARCHY_PATH/default/applications/omarchy-agent-grok.desktop" "$launcher" || exit 1
  update-desktop-database "$applications" 2>/dev/null || true
else
  rm -f "$launcher"
  update-desktop-database "$applications" 2>/dev/null || true
fi
