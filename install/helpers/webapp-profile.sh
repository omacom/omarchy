# Shared helpers for isolated web app profiles (sourced by bin/omarchy-webapp-*).

webapp_profile_valid_slug() {
  local LC_ALL=C
  [[ $1 =~ ^[a-z0-9][a-z0-9-]*$ ]]
}

webapp_profile_canonical_browser_key() {
  case $1 in
  chromium | chromium.desktop) echo "chromium" ;;
  chrome | google-chrome.desktop) echo "chrome" ;;
  brave | brave-browser.desktop) echo "brave" ;;
  brave-origin | brave-origin.desktop) echo "brave-origin" ;;
  edge | microsoft-edge.desktop) echo "edge" ;;
  *) return 1 ;;
  esac
}

webapp_profile_is_reserved() {
  case $1 in
  none | clear | browser) return 0 ;;
  *) return 1 ;;
  esac
}

webapp_profile_default_file() {
  printf '%s/omarchy/defaults/webapp-profile\n' "${XDG_CONFIG_HOME:-$HOME/.config}"
}

webapp_profile_application_dirs() {
  local extra=${1:-}
  local home_apps="$HOME/.local/share/applications"
  local xdg_data=${XDG_DATA_HOME:-$HOME/.local/share}
  xdg_data=${xdg_data%/}
  local xdg_apps="$xdg_data/applications"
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

# Read-only launcher scan directories: user application directories plus all
# XDG_DATA_DIRS/applications entries, deduplicated in search order.
webapp_profile_search_dirs() {
  local extra=${1:-} d app_dir
  local -A seen=()
  local -a dirs=() xdg_dirs=()

  while IFS= read -r app_dir; do
    [[ -n $app_dir ]] || continue
    app_dir=${app_dir%/}
    if [[ -z ${seen[$app_dir]+x} ]]; then
      seen[$app_dir]=1
      dirs+=("$app_dir")
    fi
  done < <(webapp_profile_application_dirs "$extra")

  IFS=: read -ra xdg_dirs <<<"${XDG_DATA_DIRS:-/usr/local/share:/usr/share}"
  for d in "${xdg_dirs[@]}"; do
    d=${d%/}
    [[ -n $d ]] || continue
    app_dir="$d/applications"
    if [[ -z ${seen[$app_dir]+x} ]]; then
      seen[$app_dir]=1
      dirs+=("$app_dir")
    fi
  done

  printf '%s\n' "${dirs[@]}"
}

# Tokenize a desktop entry Exec= value (unescaping desktop-entry string escapes
# first, then freedesktop Exec quoting) into the global array WEBAPP_EXEC_ARGS.
webapp_profile_tokenize_exec() {
  local raw=$1 unescaped="" i len ch next arg="" in_quote="" started=false
  WEBAPP_EXEC_ARGS=()

  len=${#raw}
  for ((i = 0; i < len; i++)); do
    ch=${raw:i:1}
    if [[ $ch == "\\" ]] && ((i + 1 < len)); then
      next=${raw:i+1:1}
      case $next in
      s) unescaped+=" "; ((i++)); continue ;;
      n) unescaped+=$'\n'; ((i++)); continue ;;
      t) unescaped+=$'\t'; ((i++)); continue ;;
      r) unescaped+=$'\r'; ((i++)); continue ;;
      "\\") unescaped+="\\"; ((i++)); continue ;;
      esac
    fi
    unescaped+=$ch
  done

  len=${#unescaped}
  for ((i = 0; i < len; i++)); do
    ch=${unescaped:i:1}
    if [[ $in_quote == '"' ]]; then
      if [[ $ch == "\\" ]] && ((i + 1 < len)); then
        next=${unescaped:i+1:1}
        case $next in
        '"' | '`' | '$' | "\\") arg+=$next; ((i++)) ;;
        *) arg+=$ch ;;
        esac
      elif [[ $ch == "%" ]] && ((i + 1 < len)) && [[ ${unescaped:i+1:1} == "%" ]]; then
        arg+="%"
        ((i++))
      elif [[ $ch == '"' ]]; then
        in_quote=""
      else
        arg+=$ch
      fi
    elif [[ $in_quote == "'" ]]; then
      if [[ $ch == "'" ]]; then
        in_quote=""
      else
        arg+=$ch
      fi
    else
      case $ch in
      '"' | "'")
        in_quote=$ch
        started=true
        ;;
      "\\")
        if ((i + 1 < len)); then
          ((i++))
          arg+=${unescaped:i:1}
          started=true
        fi
        ;;
      "%")
        if ((i + 1 < len)) && [[ ${unescaped:i+1:1} == "%" ]]; then
          arg+="%"
          ((i++))
        else
          arg+=$ch
        fi
        started=true
        ;;
      " " | $'\t' | $'\n' | $'\r')
        if [[ $started == "true" ]]; then
          WEBAPP_EXEC_ARGS+=("$arg")
          arg=""
          started=false
        fi
        ;;
      *)
        arg+=$ch
        started=true
        ;;
      esac
    fi
  done
  if [[ $started == "true" ]]; then
    WEBAPP_EXEC_ARGS+=("$arg")
  fi
}

webapp_profile_extract_flag() {
  local file=$1 flag=$2 exec_line i found=false value="" arg
  [[ -f $file ]] || return 1
  exec_line=$(grep -m1 '^Exec=' "$file" 2>/dev/null || true)
  [[ -n $exec_line ]] || return 1
  webapp_profile_tokenize_exec "${exec_line#Exec=}"
  for ((i = 0; i < ${#WEBAPP_EXEC_ARGS[@]}; i++)); do
    arg=${WEBAPP_EXEC_ARGS[$i]}
    if [[ $arg == "--" ]]; then
      break
    elif [[ $arg == "${flag}="* ]]; then
      value=${arg#"${flag}="}
      found=true
    elif [[ $arg == "$flag" ]] && ((i + 1 < ${#WEBAPP_EXEC_ARGS[@]})); then
      value=${WEBAPP_EXEC_ARGS[$((i + 1))]}
      found=true
      ((i++))
    fi
  done
  if [[ $found == "true" && -n $value ]]; then
    printf '%s' "$value"
    return 0
  fi
  return 1
}

webapp_profile_exec_has_flag() {
  local exec_value=$1 i arg flag
  shift
  webapp_profile_tokenize_exec "$exec_value"
  for ((i = 0; i < ${#WEBAPP_EXEC_ARGS[@]}; i++)); do
    arg=${WEBAPP_EXEC_ARGS[$i]}
    [[ $arg == "--" ]] && break
    for flag in "$@"; do
      if [[ $arg == "$flag" || $arg == "${flag}="* ]]; then
        return 0
      fi
    done
  done
  return 1
}

# Resolve a web app browser's data directory for profile inspection/removal.
# Falls back to the canonical on-disk directory when a known browser was
# uninstalled (so orphaned profiles can still be listed or cleaned up).
webapp_profile_data_dir() {
  local browser=${1:-} dir="" key=""
  if [[ -n $browser ]]; then
    if dir=$(omarchy-cmd-webapp-browser --data-dir "$browser" 2>/dev/null) && [[ -n $dir ]]; then
      printf '%s\n' "$dir"
      return 0
    fi
    key=$(webapp_profile_canonical_browser_key "$browser") || return 1
    dir="${XDG_DATA_HOME:-$HOME/.local/share}/omarchy/webapps/$key"
    if [[ -d $dir ]]; then
      printf '%s\n' "$dir"
      return 0
    fi
    return 1
  fi
  omarchy-cmd-webapp-browser --data-dir 2>/dev/null
}

# Ensure Omarchy's Chromium native messaging hosts are installed inside a
# managed web app --user-data-dir so Copy URL (Alt+Shift+L) and yt-dlp work
# inside isolated and named web app profiles.
webapp_profile_sync_native_hosts() {
  local data_dir=$1 host_name host_path template template_content rendered target tmp
  [[ -n $data_dir && -n ${OMARCHY_PATH:-} ]] || return 0
  for host_name in com.omarchy.copy_url com.omarchy.ytdlp; do
    template="$OMARCHY_PATH/default/chromium/native-messaging-hosts/$host_name.json"
    [[ -r $template ]] || continue
    case $host_name in
    com.omarchy.copy_url) host_path="$OMARCHY_PATH/bin/omarchy-chromium-copy-url-host" ;;
    com.omarchy.ytdlp) host_path="$OMARCHY_PATH/bin/omarchy-chromium-ytdlp-host" ;;
    esac
    template_content=$(<"$template")
    rendered=${template_content//__HOST_PATH__/$host_path}
    target="$data_dir/NativeMessagingHosts/$host_name.json"
    if [[ -f $target && $(<"$target") == "$rendered" ]]; then
      continue
    fi
    mkdir -p "$data_dir/NativeMessagingHosts"
    if tmp=$(mktemp "$data_dir/NativeMessagingHosts/.$host_name.XXXXXX"); then
      if printf '%s\n' "$rendered" >"$tmp"; then
        mv -fT -- "$tmp" "$target"
      else
        rm -f -- "$tmp"
      fi
    fi
  done
}

webapp_profile_field() {
  local marker="$1/.omarchy-profile" key=$2 line value="" out="" i len ch next
  [[ -r $marker ]] || return 1
  while IFS= read -r line || [[ -n $line ]]; do
    if [[ $line == "${key}="* ]]; then
      value=${line#"${key}="}
      len=${#value}
      for ((i = 0; i < len; i++)); do
        ch=${value:i:1}
        if [[ $ch == "\\" ]] && ((i + 1 < len)); then
          next=${value:i+1:1}
          case $next in
          n) out+=$'\n'; ((i++)); continue ;;
          r) out+=$'\r'; ((i++)); continue ;;
          "\\") out+="\\"; ((i++)); continue ;;
          esac
        fi
        out+=$ch
      done
      printf '%s' "$out"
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

# List desktop launcher names referencing profile $1. When $4 (target_browser)
# is set, only launchers targeting that browser (explicitly via --browser or
# implicitly via the active default web app browser) are included.
webapp_profile_launchers() {
  local wanted=$1 exclude=${2:-} extra_dir=${3:-} target_browser=${4:-}
  local app_dir file exec_line is_webapp launcher_profile launcher_browser effective_browser default_browser_key=""
  local default_profile_file="" default_profile="" configured_default="" has_custom_dir_or_profile=false
  if [[ -n $target_browser ]]; then
    default_browser_key=$(omarchy-cmd-webapp-browser --key 2>/dev/null || true)
  fi
  default_profile_file=$(webapp_profile_default_file)
  if [[ -r $default_profile_file ]]; then
    read -r configured_default <"$default_profile_file" || true
    if webapp_profile_valid_slug "${configured_default:-}"; then
      default_profile=$configured_default
    fi
  fi
  while IFS= read -r app_dir; do
    [[ -d $app_dir ]] || continue
    while IFS= read -r -d '' file; do
      [[ -n $exclude && $file == "$exclude" ]] && continue
      exec_line=$(grep -m1 '^Exec=' "$file" 2>/dev/null || true)
      [[ $exec_line == *omarchy-launch-webapp* ]] || continue
      webapp_profile_tokenize_exec "${exec_line#Exec=}"
      is_webapp=false
      local tok
      for tok in "${WEBAPP_EXEC_ARGS[@]}"; do
        [[ $tok == "--" ]] && break
        if [[ ${tok##*/} == "omarchy-launch-webapp" ]]; then
          is_webapp=true
          break
        fi
      done
      [[ $is_webapp == "true" ]] || continue

      launcher_profile=""
      launcher_browser=""
      has_custom_dir_or_profile=false
      local i arg
      for ((i = 0; i < ${#WEBAPP_EXEC_ARGS[@]}; i++)); do
        arg=${WEBAPP_EXEC_ARGS[$i]}
        if [[ $arg == "--" ]]; then
          break
        elif [[ $arg == --profile=* ]]; then
          launcher_profile=${arg#--profile=}
        elif [[ $arg == "--profile" ]] && ((i + 1 < ${#WEBAPP_EXEC_ARGS[@]})); then
          launcher_profile=${WEBAPP_EXEC_ARGS[$((i + 1))]}
          ((i++))
        elif [[ $arg == --browser=* ]]; then
          launcher_browser=${arg#--browser=}
        elif [[ $arg == "--browser" ]] && ((i + 1 < ${#WEBAPP_EXEC_ARGS[@]})); then
          launcher_browser=${WEBAPP_EXEC_ARGS[$((i + 1))]}
          ((i++))
        elif [[ $arg == --user-data-dir || $arg == --user-data-dir=* || $arg == --profile-directory || $arg == --profile-directory=* ]]; then
          has_custom_dir_or_profile=true
        fi
      done
      if [[ -z $launcher_profile && $has_custom_dir_or_profile == "false" && -n $default_profile ]]; then
        launcher_profile=$default_profile
      fi
      [[ $launcher_profile == "$wanted" ]] || continue

      if [[ -n $target_browser ]]; then
        if [[ -n $launcher_browser ]]; then
          effective_browser=$(omarchy-cmd-webapp-browser --key "$launcher_browser" 2>/dev/null ||
            webapp_profile_canonical_browser_key "$launcher_browser" ||
            printf '%s' "$launcher_browser")
        else
          effective_browser=$default_browser_key
        fi
        if [[ -n $effective_browser && $effective_browser != "$target_browser" ]]; then
          continue
        fi
      fi

      basename -- "${file%.desktop}"
    done < <(find "$app_dir" -name '*.desktop' -print0 2>/dev/null)
  done < <(webapp_profile_search_dirs "$extra_dir") | sort -u
}

webapp_profile_referenced() {
  [[ -n $(webapp_profile_launchers "$@") ]]
}

# Return 0 when the running browser for $2 currently holds an open file inside
# profile directory $1. Walks the full descendant process tree (including
# Chromium zygote grandchildren) and verifies the SingletonLock hostname matches
# this host.
webapp_profile_has_open_files() {
  local profile_dir=$1 data_dir=$2 lock_target="" lock_host="" local_host="" main_pid="" real_dir pid child fd target
  local -a queue=() pids=()
  [[ -d $profile_dir && -L $data_dir/SingletonLock ]] || return 1

  lock_target=$(readlink "$data_dir/SingletonLock" 2>/dev/null) || return 1
  [[ $lock_target == *-* ]] || return 1
  lock_host=${lock_target%-*}
  main_pid=${lock_target##*-}
  local_host=${HOSTNAME:-$(uname -n)}
  if [[ -n $lock_host && -n $local_host && $lock_host != "$local_host" ]]; then
    return 1
  fi
  [[ $main_pid =~ ^[0-9]+$ ]] && kill -0 "$main_pid" 2>/dev/null || return 1

  queue=("$main_pid")
  while ((${#queue[@]} > 0)); do
    pid=${queue[0]}
    queue=("${queue[@]:1}")
    pids+=("$pid")
    while IFS= read -r child; do
      [[ -n $child ]] && queue+=("$child")
    done < <(pgrep -P "$pid" 2>/dev/null || true)
  done

  real_dir=$(realpath -m "$profile_dir")
  for pid in "${pids[@]}"; do
    for fd in /proc/"$pid"/fd/*; do
      target=$(readlink "$fd" 2>/dev/null) || continue
      if [[ $target == "$real_dir" || $target == "$real_dir"/* ]]; then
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

  local matching_pids real_data_dir=""
  matching_pids=$(hyprctl clients -j 2>/dev/null | jq -r \
    --arg slug "$slug" \
    --argjson known "$known_json" '
    .[] | (.class // "") as $c |
      select(($c | test("^(chrome|brave|msedge)-.*__")) and
        ((($known | map(select(. as $p | $c | endswith("-" + $p))) | first) // "") == $slug)) |
      (.pid // 0)
  ' 2>/dev/null || true)

  [[ -n $matching_pids ]] || return 1
  if [[ -n $data_dir ]]; then
    real_data_dir=$(realpath -m "$data_dir")
  fi

  local pid cur ppid is_child proc_dir i arg
  local -a cmdargs=()
  while IFS= read -r pid; do
    [[ -n $pid ]] || continue
    if [[ -z $real_data_dir ]] || ((pid == 0)) || [[ ! -r /proc/$pid/cmdline ]]; then
      return 0
    fi

    cur=$pid
    while ((cur > 1)) && [[ -r /proc/$cur/cmdline ]]; do
      cmdargs=()
      while IFS= read -r -d '' arg; do
        cmdargs+=("$arg")
      done <"/proc/$cur/cmdline"

      is_child=false
      proc_dir=""
      for ((i = 0; i < ${#cmdargs[@]}; i++)); do
        arg=${cmdargs[$i]}
        if [[ $arg == --type=* ]]; then
          is_child=true
        elif [[ $arg == --user-data-dir=* ]]; then
          proc_dir=${arg#--user-data-dir=}
        elif [[ $arg == "--user-data-dir" ]] && ((i + 1 < ${#cmdargs[@]})); then
          proc_dir=${cmdargs[$((i + 1))]}
          ((i++))
        fi
      done

      if [[ -n $proc_dir ]]; then
        if [[ $(realpath -m "$proc_dir") == "$real_data_dir" ]]; then
          return 0
        fi
        break
      fi

      if [[ $is_child == "false" ]]; then
        break
      fi

      ppid=$(awk '/^PPid:/ { print $2; exit }' "/proc/$cur/status" 2>/dev/null || true)
      [[ $ppid =~ ^[0-9]+$ ]] && ((ppid > 1)) || break
      cur=$ppid
    done
  done <<<"$matching_pids"

  return 1
}

webapp_profile_in_use() {
  local slug=$1 data_dir=$2
  webapp_profile_has_open_files "$data_dir/$slug" "$data_dir" ||
    webapp_profile_has_open_window "$slug" "$data_dir"
}
