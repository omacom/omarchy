echo "Allow lone Shift to restore an input method after external deactivation"

# Update only installs still carrying the shipped ActivateKeys entry (`0=Henkan`)
# alongside `Shift_L` in AltTriggerKeys, leaving custom hotkey setups alone.
fcitx_config_path() {
  local fcitx_home="${FCITX_CONFIG_HOME:-}" xdg_home="${XDG_CONFIG_HOME:-}" home="${HOME:-}" cwd="$PWD"
  local pid=""

  if pid=$(busctl --user call org.freedesktop.DBus /org/freedesktop/DBus org.freedesktop.DBus GetConnectionUnixProcessID s org.fcitx.Fcitx5 2>/dev/null | awk '$1 == "u" { print $2 }') &&
     [[ $pid =~ ^[0-9]+$ && -r /proc/$pid/environ ]]; then
    local entry proc_cwd env_fcitx="" env_xdg="" env_home=""
    while IFS= read -r -d '' entry; do
      case "$entry" in
        FCITX_CONFIG_HOME=*) env_fcitx=${entry#FCITX_CONFIG_HOME=} ;;
        XDG_CONFIG_HOME=*) env_xdg=${entry#XDG_CONFIG_HOME=} ;;
        HOME=*) env_home=${entry#HOME=} ;;
      esac
    done < "/proc/$pid/environ"
    proc_cwd=$(readlink "/proc/$pid/cwd" 2>/dev/null) || proc_cwd=""
    fcitx_home="$env_fcitx"
    xdg_home="$env_xdg"
    [[ -n $env_home ]] && home="$env_home"
    [[ -n $proc_cwd ]] && cwd="$proc_cwd"
  fi

  local dir
  if [[ -n $fcitx_home ]]; then
    if [[ $fcitx_home == /* ]]; then
      dir="$fcitx_home"
    else
      dir="$cwd/$fcitx_home"
    fi
  else
    local base="${xdg_home:-.config}"
    if [[ $base == /* ]]; then
      dir="$base/fcitx5"
    else
      dir="$home/$base/fcitx5"
    fi
  fi

  while [[ $dir == */ && $dir != "/" ]]; do
    dir=${dir%/}
  done
  if [[ $dir == "/" ]]; then
    printf '/config\n'
  else
    printf '%s/config\n' "$dir"
  fi
}

config=$(fcitx_config_path)
if [[ -f $config ]] && awk '
  /^\[Hotkey\/ActivateKeys\]$/ { section = "activate"; next }
  /^\[Hotkey\/AltTriggerKeys\]$/ { section = "alt"; next }
  /^\[/ { section = ""; next }
  section == "activate" && /^[[:space:]]*[^#[:space:]]/ {
    if ($0 ~ /^0=Henkan$/) has_henkan = 1
    else has_other_activate = 1
  }
  section == "alt" && /^[[:space:]]*[0-9]+=Shift_L([[:space:]]|$)/ { has_alt_shift = 1 }
  END { exit !(has_alt_shift && has_henkan && !has_other_activate) }
' "$config"; then
  sed -i --follow-symlinks '/^\[Hotkey\/ActivateKeys\]$/,/^$/ s/^0=Henkan$/0=Henkan\n1=Shift_L/' "$config"
  busctl --user call org.fcitx.Fcitx5 /controller org.fcitx.Fcitx.Controller1 ReloadConfig 2>/dev/null || true
fi
