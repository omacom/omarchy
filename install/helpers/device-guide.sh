# Shared helpers for omarchy-device-detect, omarchy-setup-device, and
# omarchy-device-watch so device hashing and CUPS USB URI matching cannot drift.

device_hash() {
  printf '%s' "$1" | sha256sum | cut -c1-16
}

read_usb_attr() {
  local value=""
  [[ -r $1 ]] && value=$(tr -d '\0\r\n' <"$1")
  printf '%s' "$value"
}

urldecode() {
  local s=${1//\\/\\\\}
  printf '%b' "${s//%/\\x}"
}

normalize_cups_text() {
  local LC_ALL=C
  local s=${1,,}
  s=$(tr -s '[:space:]' ' ' <<<"$s")
  s=${s# }
  s=${s% }
  printf '%s' "$s"
}

fold_hplip_text() {
  local s=$1
  s=${s//_/ }
  s=${s//\// }
  printf '%s' "$s"
}

normalize_cups_make() {
  local LC_ALL=C
  local make
  make=$(normalize_cups_text "$1")
  case $make in
  "hewlett-packard" | "hewlett packard" | "hp inc." | "hp inc") make="hp" ;;
  "lexmark international" | "lexmark international, inc.") make="lexmark" ;;
  esac
  printf '%s' "$make"
}

normalize_cups_model() {
  local LC_ALL=C
  local raw_make norm_make model alias
  raw_make=$(normalize_cups_text "$1")
  norm_make=$(normalize_cups_make "$1")
  model=$(normalize_cups_text "$2")
  if [[ -n $raw_make && $model == "$raw_make "* ]]; then
    model=${model#"$raw_make "}
  elif [[ -n $norm_make && $model == "$norm_make "* ]]; then
    model=${model#"$norm_make "}
  elif [[ $norm_make == "hp" ]]; then
    for alias in "hewlett-packard" "hewlett packard" "hp inc." "hp inc" "hp"; do
      if [[ $model == "$alias "* ]]; then
        model=${model#"$alias "}
        break
      fi
    done
  fi
  model=${model# }
  printf '%s' "$model"
}

cups_make_model_matches() {
  local uri_make=$1 uri_model=$2 dev_make=$3 dev_model=$4 fold=${5:-0}
  local n_umake n_umodel n_dmake n_dmodel
  [[ -n $dev_make && -n $dev_model ]] || return 1
  n_umake=$(normalize_cups_make "$uri_make")
  n_dmake=$(normalize_cups_make "$dev_make")
  [[ -n $n_umake && $n_umake == "$n_dmake" ]] || return 1
  if ((fold)); then
    uri_model=$(fold_hplip_text "$uri_model")
    dev_model=$(fold_hplip_text "$dev_model")
  fi
  n_umodel=$(normalize_cups_model "$uri_make" "$uri_model")
  n_dmodel=$(normalize_cups_model "$dev_make" "$dev_model")
  [[ -n $n_umodel && $n_umodel == "$n_dmodel" ]]
}

read_ieee1284_make_model() {
  local dev=$1 file raw part key val mfg="" mdl=""
  local parts=()
  for file in "$dev/ieee1284_id" "$dev"/*/ieee1284_id; do
    [[ -r $file ]] || continue
    raw=$(tr -d '\0\r\n' <"$file")
    [[ -n $raw ]] || continue
    local LC_ALL=C
    IFS=';' read -ra parts <<<"$raw"
    for part in "${parts[@]}"; do
      [[ $part == *:* ]] || continue
      key=${part%%:*}
      val=${part#*:}
      key=$(normalize_cups_text "$key")
      case $key in
      mfg | manufacturer) [[ -z $mfg ]] && mfg=$val ;;
      mdl | model) [[ -z $mdl ]] && mdl=$val ;;
      esac
    done
    if [[ -n $mfg && -n $mdl ]]; then
      printf '%s\t%s\n' "$mfg" "$mdl"
      return 0
    fi
  done
  return 1
}

read_ieee1284_serial() {
  local dev=$1 file raw part key val sn=""
  local parts=()
  for file in "$dev/ieee1284_id" "$dev"/*/ieee1284_id; do
    [[ -r $file ]] || continue
    raw=$(tr -d '\0\r\n' <"$file")
    [[ -n $raw ]] || continue
    local LC_ALL=C
    IFS=';' read -ra parts <<<"$raw"
    for part in "${parts[@]}"; do
      [[ $part == *:* ]] || continue
      key=${part%%:*}
      val=${part#*:}
      key=$(normalize_cups_text "$key")
      case $key in
      sn | sern | serialnumber)
        if [[ -z $sn && -n $val ]]; then
          sn=$val
        fi
        ;;
      esac
    done
    if [[ -n $sn ]]; then
      printf '%s' "$sn"
      return 0
    fi
  done
  return 1
}

# cups_uri_matches_usb_printer <uri> <usb-device-path>
# Accepts CUPS usb://<make>/<model>[?...] and HPLIP hp:/usb/<model>[?...] URIs
# for the printer at <usb-device-path>, requiring both serial and make/model
# agreement so setup and detect always agree.
cups_uri_matches_usb_printer() {
  local LC_ALL=C
  local uri=${1%%[[:space:]]*} dev=$2 body query="" fold=0
  local uri_make uri_model uri_serial="" param params=()
  local sysfs_serial ieee_serial="" manufacturer product_name
  local ieee_pair="" ieee_make="" ieee_model="" prod_clean split_make="" split_model=""

  [[ -n $dev && -d $dev ]] || return 1

  case $uri in
  usb://*) body=${uri#usb://} ;;
  hp:/usb/*)
    body="HP/${uri#hp:/usb/}"
    fold=1
    ;;
  *) return 1 ;;
  esac

  if [[ $body == *\?* ]]; then
    query=${body#*\?}
    body=${body%%\?*}
  fi
  [[ $body == ?*/?* ]] || return 1

  uri_make=$(urldecode "${body%%/*}")
  uri_model=$(urldecode "${body#*/}")

  if [[ -n $query ]]; then
    IFS='&' read -ra params <<<"$query"
    for param in "${params[@]}"; do
      if [[ $param == serial=* ]]; then
        uri_serial=$(urldecode "${param#serial=}")
        break
      fi
    done
  fi

  sysfs_serial=$(read_usb_attr "$dev/serial")
  ieee_serial=$(read_ieee1284_serial "$dev" || true)

  if [[ -n $sysfs_serial || -n $ieee_serial ]]; then
    [[ -n $uri_serial ]] || return 1
    if [[ -n $sysfs_serial && $uri_serial == "$sysfs_serial" ]]; then
      :
    elif [[ -n $ieee_serial && $uri_serial == "$ieee_serial" ]]; then
      :
    else
      return 1
    fi
  else
    [[ -z $uri_serial ]] || return 1
  fi

  if ieee_pair=$(read_ieee1284_make_model "$dev"); then
    ieee_make=${ieee_pair%%$'\t'*}
    ieee_model=${ieee_pair#*$'\t'}
    if cups_make_model_matches "$uri_make" "$uri_model" "$ieee_make" "$ieee_model" "$fold"; then
      return 0
    fi
  fi

  manufacturer=$(read_usb_attr "$dev/manufacturer")
  product_name=$(read_usb_attr "$dev/product")

  if [[ -n $manufacturer && -n $product_name ]]; then
    cups_make_model_matches "$uri_make" "$uri_model" "$manufacturer" "$product_name" "$fold"
    return $?
  fi

  if [[ -z $manufacturer && -n $product_name ]]; then
    prod_clean=$(normalize_cups_text "$product_name")
    if [[ $prod_clean == "hewlett packard "* ]]; then
      split_make="hewlett packard"
      split_model=${prod_clean#"hewlett packard "}
    elif [[ $prod_clean == *" "* ]]; then
      split_make=${prod_clean%% *}
      split_model=${prod_clean#* }
    fi
    if [[ -n $split_make && -n $split_model ]]; then
      cups_make_model_matches "$uri_make" "$uri_model" "$split_make" "$split_model" "$fold"
      return $?
    fi
  fi

  return 1
}
