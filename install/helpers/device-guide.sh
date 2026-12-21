# Shared helpers for omarchy-device-detect, omarchy-setup-device, and
# omarchy-device-watch so device hashing and CUPS USB URI matching cannot drift.

device_hash() {
  printf '%s' "$1" | sha256sum | cut -c1-16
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

normalize_cups_make() {
  local LC_ALL=C
  local make
  make=$(normalize_cups_text "$1")
  case $make in
  "hewlett-packard" | "hewlett packard") make="hp" ;;
  esac
  printf '%s' "$make"
}

normalize_cups_model() {
  local LC_ALL=C
  local raw_make norm_make model
  raw_make=$(normalize_cups_text "$1")
  norm_make=$(normalize_cups_make "$1")
  model=$(normalize_cups_text "$2")
  if [[ -n $raw_make && $model == "$raw_make "* ]]; then
    model=${model#"$raw_make "}
  elif [[ -n $norm_make && $model == "$norm_make "* ]]; then
    model=${model#"$norm_make "}
  fi
  model=${model# }
  printf '%s' "$model"
}

cups_make_model_matches() {
  local uri_make=$1 uri_model=$2 dev_make=$3 dev_model=$4
  local n_umake n_umodel n_dmake n_dmodel
  [[ -n $dev_make && -n $dev_model ]] || return 1
  n_umake=$(normalize_cups_make "$uri_make")
  n_dmake=$(normalize_cups_make "$dev_make")
  [[ -n $n_umake && $n_umake == "$n_dmake" ]] || return 1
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

cups_usb_uri_matches_make_model() {
  local LC_ALL=C
  local uri=$1 manufacturer=${2:-} product_name=${3:-} ieee_make=${4:-} ieee_model=${5:-} fallback_name=${6:-}
  local uri_body uri_make uri_model uri_name
  [[ $uri == *"usb://"* ]] || return 1
  uri_body=${uri#*"usb://"}
  uri_body=${uri_body%%[?[:space:]]*}
  [[ $uri_body == */* ]] || return 1
  uri_make=$(urldecode "${uri_body%%/*}")
  uri_model=$(urldecode "${uri_body#*/}")
  if [[ -n $ieee_make && -n $ieee_model ]] && cups_make_model_matches "$uri_make" "$uri_model" "$ieee_make" "$ieee_model"; then
    return 0
  fi
  if [[ -n $manufacturer && -n $product_name ]]; then
    cups_make_model_matches "$uri_make" "$uri_model" "$manufacturer" "$product_name"
  elif [[ -n $fallback_name ]]; then
    uri_name=$(normalize_cups_text "$(normalize_cups_make "$uri_make") $(normalize_cups_model "$uri_make" "$uri_model")")
    [[ $uri_name == "$(normalize_cups_text "$fallback_name")" ]]
  else
    return 1
  fi
}
