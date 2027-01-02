echo "Pause OWE video loops by default on occupied workspaces"

config_dir="${XDG_CONFIG_HOME:-$HOME/.config}/owe"
config_file="$config_dir/config.toml"

if [[ -e $config_file ]]; then
  exit 0
fi

mkdir -p "$config_dir"
cat >"$config_file" <<'EOF'
# Pause video wallpaper loops when every active display has a visible window.
[pause]
occupied_workspace = true
EOF

if command -v owe >/dev/null 2>&1 && systemctl --user is-active --quiet owed.service; then
  owe reload-config >/dev/null 2>&1 || true
fi
