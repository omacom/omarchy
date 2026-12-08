# The installer and first-boot owner setup (omarchy-provision-owner) are drawn
# in kmscon: real fonts in place of the console's one bitmap font, so both read
# the same on every machine and in Chinese, Japanese and Korean too. The ISO
# vendors this very file beside its copy of setup-form.sh, so an install and
# the first boot that finishes it are drawn and typed in alike.
#
# kmscon takes its keyboard layout and its font once, at its start. Both
# callers ask for a layout and a language, so they have kmscon started again
# once either changes what kmscon was started with: OMARCHY_KMSCON_XKB and
# OMARCHY_KMSCON_FACE, which the command it runs finds in its environment
# beside OMARCHY_KMSCON=1.
#
#   omarchy_keymap_xkb <keymap>      XKB "layout model variant options" for a
#                                    console keymap, us for one nobody knows,
#                                    and US first for one with no Latin letters
#   omarchy_kmscon_face <lang>       the font family Han characters are drawn in
#   omarchy_kmscon <log> <keymap> <lang> <#rrggbb or ""> <command...>
#       run command in kmscon on this VT; returns when kmscon ends
#   omarchy_kmscon_cell_size <log>   "<width> <height>" of the cell kmscon
#                                    last started with, in pixels, or nothing
#
# omarchy_keymap_xkb reads the XKB layouts of the form's keymaps that systemd's
# kbd-model-map lacks from omarchy_keymap_xkb_extra in setup-form.sh, sourcing
# the sibling file when the caller has not already.
if ! declare -F omarchy_keymap_xkb_extra >/dev/null; then
  # shellcheck source=setup-form.sh
  source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/setup-form.sh"
fi

# kmscon reads keys through XKB, not the console keymap, and the password
# typed in it is typed again at boot under that keymap: the layouts must place
# keys alike. From systemd's table, the one localectl and the installed system
# use.
#
# A layout that types no Latin letters goes after US, a Shift+Shift away, as
# the console's keymaps for it start in Latin: the boot splash and the login
# screen start in US for it too, with the layout a click away
# (default/splash/layouts), and so does the desktop, so a password typed as
# kmscon starts types at each of them.
omarchy_keymap_xkb() {
  local keymap=${1:-us} layout="" model=- variant=- options=-
  local i moved=0 us_variant="" others="" other_variants=""
  local -a layouts variants

  if ! read -r layout variant options < <(omarchy_keymap_xkb_extra "$keymap"); then
    read -r layout model variant options < <(awk -v k="$keymap" '$1 == k { print $2, $3, $4, $5; exit }' /usr/share/systemd/kbd-model-map 2>/dev/null) || true
  fi
  layout=${layout:-us}

  # omarchy_hooks.conf's list. Serbian Latin (rs with a latin variant) types
  # Latin letters, so kmscon keeps it native.
  local first_variant=${variant%%,*}
  [[ ${layout%%,*} == "rs" && $first_variant == latin* && $first_variant != latinunicode* ]] ||
  case ${layout%%,*} in
    af | am | ara | bd | bg | by | et | ge | gr | il | in | iq | ir | kg | kh | kz | la | lk | mk | mm | mn | mv | np | rs | ru | sy | th | tj | ua)
      IFS=, read -ra layouts <<<"$layout"
      IFS=, read -ra variants <<<"${variant#-}"
      for i in "${!layouts[@]}"; do
        if ((!moved)) && [[ ${layouts[i]} == us ]]; then
          us_variant=${variants[i]:-} moved=1
        else
          others+=,${layouts[i]} other_variants+=,${variants[i]:-}
        fi
      done
      layout=us$others variant=$us_variant$other_variants
      [[ $variant == *[!,]* ]] || variant=-
      if [[ $options != *grp:* ]]; then
        [[ $options != "-" ]] || options=""
        options=${options:+$options,}grp:shifts_toggle
      fi
      ;;
  esac

  printf '%s %s %s %s\n' "$layout" "${model:--}" "${variant:--}" "${options:--}"
}

# Han characters take a different form in each CJK language, and Noto's
# collection carries every one of them: draw them as the language writes them.
omarchy_kmscon_face() {
  case $1 in
    ja) printf 'Noto Sans Mono CJK JP' ;;
    ko) printf 'Noto Sans Mono CJK KR' ;;
    zh-TW) printf 'Noto Sans Mono CJK TC' ;;
    *) printf 'Noto Sans Mono CJK SC' ;;
  esac
}

# Pixel height for about 180 columns (cells are 0.6 of the height wide), as
# many as the console's own font gives a laptop panel: the 81-column logo then
# spans under half the screen, as it did there. At least 44 rows (a row is 1.33
# of the height), so an ultrawide panel is sized by its height, and never under
# 14 px, which a small screen stays readable at.
omarchy_kmscon_font_size() {
  local w h size
  { IFS=, read -r w h </sys/class/graphics/fb0/virtual_size; } 2>/dev/null || { w=1280 h=800; }
  size=$((w / 108))
  ((h / 58 < size)) && size=$((h / 58))
  ((size < 14)) && size=14
  printf '%s' "$size"
}

# kmscon logs the cell its font makes each time it starts ("font_pango: Using
# [...] size 14 -> cell size 8x19"); the terminal it runs can't ask.
omarchy_kmscon_cell_size() {
  sed -n 's/.* cell size \([1-9][0-9]*\)x\([1-9][0-9]*\)$/\1 \2/p' "$1" 2>/dev/null | tail -n 1
}

# Return 0 only when kmscon's seat0 config chain (kmscon.conf, then
# seat0.seat.conf) is guaranteed to disable connector $1 in config_get_screen().
# Fail closed (return 1 -> emit CLI --screen) on any ambiguity, unreadable or
# non-regular file, configdir redirection, no-screen/malformed screen rule,
# Pass-1 GPU-qualified rule for [$1], or earlier non-disabled Pass-2 match.
# Note: Pass-3 global `screen=disabled` disables all screens and triggers
# kmscon's term_force_enable() fallback (re-enabling the Touch Bar), so only a
# Pass-2 connector-specific `[$1]disabled` rule counts as coverage.
omarchy_kmscon_conf_disables_connector() {
  local LC_ALL=C conn=$1 conf_dir=${OMARCHY_KMSCON_CONF_DIR:-/etc/kmscon}
  local file line key val gpu_part conn_part cfg first_conn_cfg=""
  local ws=$' \t\r'
  for file in "$conf_dir/kmscon.conf" "$conf_dir/seat0.seat.conf"; do
    [[ -e $file || -L $file ]] || continue
    [[ -f $file && -r $file ]] || return 1
    while IFS= read -r line || [[ -n $line ]]; do
      line=${line%%#*}
      key=${line%%=*}
      key=${key#"${key%%[!$ws]*}"}
      key=${key%"${key##*[!$ws]}"}
      [[ -n $key ]] || continue
      if [[ $file == "$conf_dir/kmscon.conf" && ($key == "configdir" || $key == "no-configdir") ]]; then
        return 1
      fi
      if [[ $key == "no-screen" ]]; then
        return 1
      fi
      [[ $key == "screen" ]] || continue
      [[ $line == *=* ]] || return 1
      val=${line#*=}
      val=${val#"${val%%[!$ws]*}"}
      val=${val%"${val##*[!$ws]}"}
      [[ -n $val ]] || return 1
      gpu_part="" conn_part=""
      if [[ $val == \[* ]]; then
        [[ $val == *\]* ]] || return 1
        conn_part=${val#\[}
        conn_part=${conn_part%%\]*}
        (( ${#conn_part} >= 1 && ${#conn_part} <= 63 )) || return 1
        cfg=${val#*\]}
        cfg=${cfg#"${cfg%%[!$ws]*}"}
      elif [[ $val == *\[* ]]; then
        [[ $val == *\[*\]* ]] || return 1
        gpu_part=${val%%\[*}
        conn_part=${val#*\[}
        conn_part=${conn_part%%\]*}
        (( ${#gpu_part} >= 1 && ${#gpu_part} <= 63 && ${#conn_part} >= 1 && ${#conn_part} <= 63 )) || return 1
        cfg=${val#*\]}
        cfg=${cfg#"${cfg%%[!$ws]*}"}
      else
        cfg=$val
      fi
      case $cfg in
        normal | left | right | upside-down | disabled) ;;
        *) return 1 ;;
      esac
      if [[ -n $gpu_part && $conn_part == "$conn" ]]; then
        return 1
      fi
      if [[ -z $gpu_part && $conn_part == "$conn" && -z $first_conn_cfg ]]; then
        first_conn_cfg=$cfg
        [[ $first_conn_cfg == "disabled" ]] || return 1
      fi
    done <"$file"
  done
  [[ $first_conn_cfg == "disabled" ]]
}

# Touch Bar Macs expose a narrow auxiliary display (Apple Silicon `adp` ->
# `DSI-1`, Intel T2 `appletbdrm` -> `USB-*`). kmscon's default
# `multi-monitor=scaled` sizes every monitor to the smallest screen's column
# count (~4 columns), breaking setup forms. Disable Touch Bar connectors on
# the CLI while leaving normal internal/external displays on `scaled`, unless
# kmscon's config files already disable every detected Touch Bar connector
# (avoiding CLI option locking that would shadow other seat `screen=` rules).
omarchy_kmscon_touchbar_args() {
  local drm_dir=${OMARCHY_KMSCON_DRM_DIR:-/sys/class/drm}
  local card card_name driver_link driver conn conn_name all_covered=1
  local -a conns=()
  for card in "$drm_dir"/card[0-9]*; do
    [[ -d $card ]] || continue
    card_name=${card##*/}
    [[ $card_name =~ ^card[0-9]+$ ]] || continue
    driver_link=$(readlink -f "$card/device/driver" 2>/dev/null) || continue
    driver=${driver_link##*/}
    [[ $driver == "adp" || $driver == "appletbdrm" ]] || continue
    for conn in "$drm_dir"/"$card_name"-*; do
      [[ -e $conn ]] || continue
      conn_name=${conn#"$drm_dir/$card_name"-}
      [[ -n $conn_name ]] || continue
      conns+=("$conn_name")
    done
  done
  (( ${#conns[@]} )) || return 0
  for conn_name in "${conns[@]}"; do
    if ! omarchy_kmscon_conf_disables_connector "$conn_name"; then
      all_covered=0
      break
    fi
  done
  (( all_covered )) && return 0
  for conn_name in "${conns[@]}"; do
    printf -- '--screen=[%s]disabled\n' "$conn_name"
  done
}

omarchy_kmscon() {
  local log=$1 keymap=$2 language=$3 color=${4#\#}
  local layout model variant options bright_red="247, 118, 142"
  shift 4

  # An OEM's colour stands in for the palette's bright red.
  [[ $color =~ ^[0-9a-fA-F]{6}$ ]] && bright_red="$((16#${color:0:2})), $((16#${color:2:2})), $((16#${color:4:2}))"

  (
    export OMARCHY_KMSCON=1 OMARCHY_KMSCON_XKB OMARCHY_KMSCON_FACE
    OMARCHY_KMSCON_XKB=$(omarchy_keymap_xkb "$keymap")
    OMARCHY_KMSCON_FACE=$(omarchy_kmscon_face "$language")
    read -r layout model variant options <<<"$OMARCHY_KMSCON_XKB"
    [[ $model == "-" ]] && model=""
    [[ $variant == "-" ]] && variant=""
    [[ $options == "-" ]] && options=""

    # C.UTF-8: bash string lengths count characters, and gum's width tables
    # stay on narrow ambiguous-width glyphs, as kmscon draws them. The
    # console's size would stand in for kmscon's grid: tput reads COLUMNS and
    # LINES first. The palette is Tokyo Night. --no-issue: kmscon would
    # print /etc/issue, a line naming the system, ahead of the command.
    export LANG=C.UTF-8
    unset LC_ALL COLUMNS LINES
    # On Qualcomm Snapdragon (msm DRM), kmscon's atomic DRM backend fails
    # with EINVAL (-22) when switching a plane across CRTCs when an external
    # display is attached, leaving the external screen blank and spamming
    # adreno_request_fw. Fall back to fbdev (--no-drm) on msmdrmfb only.
    # Keep i915drmfb on DRM: kmscon's fbdev backend issues no flush ioctls on
    # i915's direct GEM mmap, so eDP PSR panels stop repainting. kmscon
    # 10.1.3 fixes the DRM EBUSY redraw bug instead.
    local fb_name=${OMARCHY_KMSCON_FB_NAME-}
    if [[ -z $fb_name && -r /sys/class/graphics/fb0/name ]]; then
      read -r fb_name </sys/class/graphics/fb0/name 2>/dev/null || true
    fi
    local -a drm_args=()
    if [[ $fb_name == "msmdrmfb" ]]; then
      drm_args=(--no-drm)
    else
      local tb_arg
      while IFS= read -r tb_arg; do
        [[ -n $tb_arg ]] && drm_args+=("$tb_arg")
      done < <(omarchy_kmscon_touchbar_args)
    fi

    exec kmscon \
      "${drm_args[@]}" \
      --vt="$(tty)" \
      --oneshot \
      --no-reset-env \
      --no-issue \
      --no-mouse \
      --dpms-timeout=0 \
      --font-engine=pango \
      --font-name="JetBrainsMono Nerd Font,$OMARCHY_KMSCON_FACE,monospace" \
      --font-size="$(omarchy_kmscon_font_size)" \
      --xkb-layout="$layout" \
      ${model:+--xkb-model="$model"} \
      ${variant:+--xkb-variant="$variant"} \
      ${options:+--xkb-options="$options"} \
      --palette=custom \
      --palette-black="26, 27, 38" \
      --palette-red="247, 118, 142" \
      --palette-green="158, 206, 106" \
      --palette-yellow="224, 175, 104" \
      --palette-blue="122, 162, 247" \
      --palette-magenta="187, 154, 247" \
      --palette-cyan="125, 207, 255" \
      --palette-light-grey="169, 177, 214" \
      --palette-dark-grey="65, 72, 104" \
      --palette-light-red="$bright_red" \
      --palette-light-green="158, 206, 106" \
      --palette-light-yellow="224, 175, 104" \
      --palette-light-blue="122, 162, 247" \
      --palette-light-magenta="187, 154, 247" \
      --palette-light-cyan="125, 207, 255" \
      --palette-white="192, 202, 245" \
      --palette-foreground="169, 177, 214" \
      --palette-background="26, 27, 38" \
      --login -- "$@" >>"$log" 2>&1
  ) || true
}
