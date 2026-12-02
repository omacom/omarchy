# Shared helpers for isolated web app profiles (sourced by bin/omarchy-webapp-*).

webapp_profile_valid_slug() {
  [[ $1 =~ ^[a-z0-9][a-z0-9-]*$ ]]
}

webapp_profile_default_file() {
  printf '%s/omarchy/defaults/webapp-profile\n' "${XDG_CONFIG_HOME:-$HOME/.config}"
}

webapp_profile_application_dirs() {
  local extra=${1:-}
  local home_apps="$HOME/.local/share/applications"
  local xdg_apps="${XDG_DATA_HOME:-$HOME/.local/share}/applications"
  local -a dirs=()

  if [[ -n $extra ]]; then
    extra=${extra%/}
    dirs+=("$extra")
  fi
  if [[ -z $extra || $home_apps != "$extra" ]]; then
    dirs+=("$home_apps")
  fi
  if [[ $xdg_apps != "$home_apps" && (-z $extra || $xdg_apps != "$extra") ]]; then
    dirs+=("$xdg_apps")
  fi

  printf '%s\n' "${dirs[@]}"
}

webapp_profile_extract_flag() {
  local file=$1 flag=$2 exec_line pattern
  [[ -f $file ]] || return 1
  exec_line=$(grep -m1 '^Exec=' "$file" 2>/dev/null || true)
  pattern="${flag}(=|[[:space:]]+)['\"]?([^'\"[:space:]]+)['\"]?([[:space:]]|$)"
  if [[ $exec_line =~ $pattern ]]; then
    printf '%s' "${BASH_REMATCH[2]}"
    return 0
  fi
  return 1
}

webapp_profile_field() {
  local marker="$1/.omarchy-profile" key=$2 line
  [[ -r $marker ]] || return 1
  while IFS= read -r line || [[ -n $line ]]; do
    if [[ $line == "${key}="* ]]; then
      printf '%s' "${line#"${key}="}"
      return 0
    fi
  done <"$marker"
  return 1
}

webapp_profile_matches_owner() {
  local profile_dir=$1 app_name=$2 browser_key=${3:-} owner="" recorded_browser=""
  owner=$(webapp_profile_field "$profile_dir" "owner" || true)
  [[ $owner == "$app_name" ]] || return 1
  recorded_browser=$(webapp_profile_field "$profile_dir" "browser" || true)
  if [[ -n $recorded_browser && -n $browser_key && $recorded_browser != "$browser_key" ]]; then
    return 1
  fi
  return 0
}

webapp_profile_launchers() {
  local wanted=$1 exclude=${2:-} extra_dir=${3:-} app_dir file exec_line pattern
  pattern="--profile(=|[[:space:]]+)['\"]?${wanted}['\"]?([[:space:]]|$)"
  while IFS= read -r app_dir; do
    [[ -d $app_dir ]] || continue
    while IFS= read -r -d '' file; do
      [[ -n $exclude && $file == "$exclude" ]] && continue
      exec_line=$(grep -m1 '^Exec=' "$file" 2>/dev/null || true)
      if [[ $exec_line == *omarchy-launch-webapp* && $exec_line =~ $pattern ]]; then
        basename "${file%.desktop}"
      fi
    done < <(find "$app_dir" -name '*.desktop' -print0 2>/dev/null)
  done < <(webapp_profile_application_dirs "$extra_dir") | sort -u
}

webapp_profile_referenced() {
  [[ -n $(webapp_profile_launchers "$@") ]]
}

# Return 0 when Hyprland has an open web app window belonging to profile $1.
# Root-URL windows carry `__-<profile>` (exact match). Path-URL windows carry
# `__<path>-<profile>`, which is disambiguated against known profiles in $2
# (longest suffix match wins) so an open `my-work` window never blocks `work`.
webapp_profile_has_open_window() {
  local slug=$1 data_dir=${2:-} known_json="[]" dir name
  local -a known=()
  [[ -n ${HYPRLAND_INSTANCE_SIGNATURE:-} ]] || return 1

  known+=("$slug")
  if [[ -n $data_dir && -d $data_dir ]]; then
    for dir in "$data_dir"/*/; do
      [[ -d $dir ]] || continue
      name=$(basename "$dir")
      if webapp_profile_valid_slug "$name" && [[ $name != "$slug" ]] && [[ -f $dir/.omarchy-profile || -f $dir/Preferences ]]; then
        known+=("$name")
      fi
    done
  fi
  known_json=$(printf '%s\n' "${known[@]}" | jq -R . | jq -s 'sort_by(-(length))')

  hyprctl clients -j 2>/dev/null | jq -e \
    --arg slug "$slug" \
    --argjson known "$known_json" '
    any(.[]; (.class // "") as $c |
      ($c | test("^(chrome|brave|msedge)-")) and (
        if ($c | contains("__-")) then
          ($c | split("__-")[1]) == $slug
        elif ($c | contains("__")) then
          (($known | map(select(. as $p | $c | endswith("-" + $p))) | first) // "") == $slug
        else
          false
        end
      )
    )
  ' >/dev/null 2>&1
}
