echo "Add Open in Agentic Work Surface to the Files menu"

mkdir -p "$HOME/.local/share/nautilus-python/extensions"
cp -f "$OMARCHY_PATH/default/nautilus-python/extensions/work_surface.py" "$HOME/.local/share/nautilus-python/extensions/"
