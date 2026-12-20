echo "Restore Foot mouse selection in Antigravity CLI"

# Migration 1796128215 set altScreenMode to always, which makes Foot forward
# drags to agy. Put the mode back to default when it is still that value.
settings="$HOME/.gemini/antigravity-cli/settings.json"
[[ -f $settings || -L $settings ]] || exit 0
command -v jq >/dev/null || exit 0

current=$(jq -r '.altScreenMode // empty' "$settings" 2>/dev/null || true)
[[ $current == "always" ]] || exit 0

target=$(realpath "$settings")
# Leave read-only dotfiles alone so they don't block later migrations.
[[ -w $target && -w ${target%/*} ]] || exit 0

tmp=$(mktemp "$target.XXXXXX")
jq '.altScreenMode = "default"' "$target" >"$tmp" && mv "$tmp" "$target"
