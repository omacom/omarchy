echo "Put the Circle icon beside the agents icon"

# Without its own layout the bar already follows the new default.
config_file="$HOME/.config/omarchy/shell.json"
[[ -s $config_file ]] || exit 0

# Replace the target atomically so an interrupted write keeps the layout and its symlink.
target=$(readlink -f "$config_file")
if [[ ! -w $target || ! -w ${target%/*} ]]; then
  echo "Add omarchy.circle to the bar yourself, since this can't be written: $config_file"
  exit 0
fi
tmp=$(mktemp "$target.XXXXXX")
trap 'rm -f "$tmp"' EXIT
jq '
  def entry_id: if type == "object" then .id else . end;
  select(.bar.layout | type == "object")
  | select(any(.bar.layout[] | arrays | .[]; entry_id == "omarchy.circle") | not)
  | .bar.layout |= (
      (first(to_entries[] | select(.value | arrays | map(entry_id) | index("omarchy.agents")) | .key) // "right") as $section
      | .[$section] |= (
          (arrays // []) | (map(entry_id) | index("omarchy.agents") // length) as $i
          | .[:$i] + [{ id: "omarchy.circle" }] + .[$i:]
        )
    )
' "$target" >"$tmp" || { echo "Left alone, since it isn't valid JSON: $config_file"; exit 0; }
if [[ -s $tmp ]]; then
  chmod --reference="$target" "$tmp"
  mv -T "$tmp" "$target"
fi
