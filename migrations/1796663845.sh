echo "Open Foot in directories with colons in their paths"

launcher=$HOME/.local/share/applications/foot.desktop
if [[ -f $launcher && ! -L $launcher ]] && grep -Fxq 'X-TerminalArgDir=--working-directory=' "$launcher"; then
  sed -i '/^\[Desktop Entry\]$/,/^\[/{ /^X-TerminalArgDir=--working-directory=$/d; }' "$launcher"
fi
