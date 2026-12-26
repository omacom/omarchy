echo "Put the Circle icon beside the agents icon"

# Without a shell.json of its own, or a layout in it, the bar follows the
# default layout, which has Circle already.
config_file="$HOME/.config/omarchy/shell.json"
[[ -s $config_file ]] || exit 0

# Written through, so a shell.json linked from dotfiles stays a link.
tmp=$(mktemp)
trap 'rm -f "$tmp"' EXIT
jq '
  def entry_id: if type == "object" then (.id // "") elif type == "string" then . else "" end;
  def ids: [.bar.layout[]? | arrays | .[] | entry_id];

  if (.bar.layout | type) != "object" or (ids | index("omarchy.circle")) != null then
    .
  elif (ids | index("omarchy.agents")) != null then
    .bar.layout[] |= (if type == "array" then [.[] | if entry_id == "omarchy.agents" then { id: "omarchy.circle" }, . else . end] else . end)
  else
    .bar.layout.right = ((.bar.layout.right // []) + [{ id: "omarchy.circle" }])
  end
' "$config_file" >"$tmp" || { echo "Left alone, since it isn't valid JSON: $config_file"; exit 0; }
cmp -s "$tmp" "$config_file" || cat "$tmp" >"$config_file" || echo "Add omarchy.circle to the bar yourself, since this can't be written: $config_file"
