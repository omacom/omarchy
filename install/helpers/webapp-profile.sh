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

# Return 0 when the running browser for $2 currently holds an open file inside
# profile directory $1. This catches both --app windows (regardless of URL path
# or overlapping profile names) and full browser windows opened via
# `omarchy webapp profile open`.
webapp_profile_has_open_files() {
  local profile_dir=$1 data_dir=$2 lock_target="" main_pid="" real_dir pid fd target
  local -a pids=()
  [[ -d $profile_dir && -L $data_dir/SingletonLock ]] || return 1

  lock_target=$(readlink "$data_dir/SingletonLock" 2>/dev/null) || return 1
  main_pid=${lock_target##*-}
  [[ $main_pid =~ ^[0-9]+$ ]] && kill -0 "$main_pid" 2>/dev/null || return 1

  pids=("$main_pid")
  while IFS= read -r pid; do
    [[ -n $pid ]] && pids+=("$pid")
  done < <(pgrep -P "$main_pid" 2>/dev/null || true)

  real_dir=$(realpath -m "$profile_dir")
  for pid in "${pids[@]}"; do
    for fd in /proc/"$pid"/fd/*; do
      target=$(readlink "$fd" 2>/dev/null) || continue
      if [[ $target == "$real_dir"/* ]]; then
        return 0
      fi
    done
  done
  return 1
}

# Return 0 when Hyprland has an open web app window belonging to profile $1.
# Web app window classes have the form `<browser>-<host>__<path>-<profile>`
# (where <path> may itself start with or contain `-`). Disambiguate against
# `"Default"` and every known profile on disk by longest `-<profile>` suffix so
# an open `my-work` or `Default` window never blocks `work`, while dash-prefixed
# paths like `https://example.com/-foo` in `work` still match `work`.
webapp_profile_has_open_window() {
  local slug=$1 data_dir=${2:-} known_json="[]" dir browser_dir name
  local webapps_root="${XDG_DATA_HOME:-$HOME/.local/share}/omarchy/webapps"
  local -a known=("Default" "$slug")
  local -a scan_dirs=()
  [[ -n ${HYPRLAND_INSTANCE_SIGNATURE:-} ]] || return 1

  if [[ -n $data_dir && -d $data_dir ]]; then
    scan_dirs+=("$data_dir")
  fi
  if [[ -d $webapps_root ]]; then
    for browser_dir in "$webapps_root"/*/; do
      [[ -d $browser_dir ]] || continue
      browser_dir=${browser_dir%/}
      if [[ $browser_dir != "${data_dir%/}" ]]; then
        scan_dirs+=("$browser_dir")
      fi
    done
  fi

  for browser_dir in "${scan_dirs[@]}"; do
    for dir in "$browser_dir"/*/; do
      [[ -d $dir ]] || continue
      name=$(basename "$dir")
      if webapp_profile_valid_slug "$name" && [[ -f $dir/.omarchy-profile || -f $dir/Preferences ]]; then
        known+=("$name")
      fi
    done
  done
  known_json=$(printf '%s\n' "${known[@]}" | jq -R . | jq -s 'unique | sort_by(-(length))')

  hyprctl clients -j 2>/dev/null | jq -e \
    --arg slug "$slug" \
    --argjson known "$known_json" '
    any(.[]; (.class // "") as $c |
      ($c | test("^(chrome|brave|msedge)-.*__")) and
      ((($known | map(select(. as $p | $c | endswith("-" + $p))) | first) // "") == $slug)
    )
  ' >/dev/null 2>&1
}

webapp_profile_in_use() {
  local slug=$1 data_dir=$2
  webapp_profile_has_open_files "$data_dir/$slug" "$data_dir" ||
    webapp_profile_has_open_window "$slug" "$data_dir"
}
