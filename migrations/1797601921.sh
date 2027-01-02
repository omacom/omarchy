echo "Name the Antigravity agent launcher as a CLI"

# The launcher on the system is the copy in ~/.local/share/applications, made
# from the shipped template when the agent was installed. Refresh only a copy
# that still matches the old template exactly, so a launcher the user edited is
# left alone.
legacy_launcher() {
  cat <<'EOF'
[Desktop Entry]
Version=1.0
Name=Antigravity
Comment=Start Antigravity in a terminal
Exec=omarchy-agent --agent agy --app-id=org.omarchy.agy
Icon=omarchy-agent-agy
X-Omarchy-Titlebar-Icon=omarchy-agent-agy-logo
StartupWMClass=org.omarchy.agy
Terminal=false
Type=Application
Categories=Development;
X-Omarchy-Dock-Click=new
EOF
}

applications="$HOME/.local/share/applications"
launcher="$applications/omarchy-agent-agy.desktop"

[[ -f $launcher && ! -L $launcher ]] || exit 0
cmp -s "$launcher" <(legacy_launcher) || exit 0

# The migration removing launchers for uninstalled agents compares an installed
# copy against the shipped template. This rename would make an old copy look
# edited to it, so make the same decision here before refreshing the copy.
PATH="$PATH:${MISE_SHIMS_DIR:-${MISE_DATA_DIR:-${XDG_DATA_HOME:-$HOME/.local/share}/mise}/shims}"

if omarchy-default-agent --installed agy 2>/dev/null; then
  omarchy-agent-launcher agy
else
  rm -f "$launcher"
  update-desktop-database "$applications" 2>/dev/null || true
fi
