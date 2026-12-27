echo "Move the bar indicators to the left of the clock"

config_file="$HOME/.config/omarchy/shell.json"

if [[ -s $config_file ]]; then
  tmp=$(mktemp)
  jq '
    def entry_id:
      if type == "string" then
        .
      elif type == "object" then
        (.id // "")
      else
        ""
      end;

    def entry_index($id):
      [range(0; length) as $i | select((.[$i] | entry_id) == $id) | $i][0];

    def place_indicators_before_clock:
      if type != "array" then
        .
      else
        (entry_index("omarchy.clock")) as $clock_index |
        (entry_index("omarchy.indicators")) as $indicators_index |
        if $clock_index == null or $indicators_index == null or $indicators_index < $clock_index then
          .
        else
          . as $entries |
          ($entries[$indicators_index]) as $indicators_entry |
          ($entries | del(.[$indicators_index])) as $without_indicators |
          ($without_indicators | entry_index("omarchy.clock")) as $new_clock_index |
          $without_indicators[0:$new_clock_index] + [$indicators_entry] + $without_indicators[$new_clock_index:]
        end
      end;

    .bar.layout.center |= place_indicators_before_clock
  ' "$config_file" >"$tmp" || {
    status=$?
    rm -f "$tmp"
    # jq reports bad input with 4 or 5. A failed write needs a retry.
    if [[ -r $config_file ]] && (( status != 4 && status != 5 )); then
      exit "$status"
    fi
    echo "Warning: unreadable JSON in $config_file, leaving it unchanged" >&2
    exit 0
  }
  if ! jq -e --slurpfile new "$tmp" '. == $new[0]' "$config_file" >/dev/null; then
    omarchy-config-replace "$tmp" "$config_file" || { rm -f "$tmp"; exit 1; }
  fi
  rm -f "$tmp"
fi
