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

# The longer names makers give themselves in USB descriptors, IEEE 1284 IDs and
# driver descriptions, each with the short one CUPS uses.
declare -gA cups_make_aliases=(
  ["hewlett-packard"]="hp"
  ["hewlett packard"]="hp"
  ["hp inc."]="hp"
  ["hp inc"]="hp"
  ["seiko epson"]="epson"
  ["seiko epson corp."]="epson"
  ["seiko epson corporation"]="epson"
  ["lexmark international"]="lexmark"
  ["lexmark international, inc."]="lexmark"
  ["canon inc."]="canon"
  ["canon inc"]="canon"
  ["canon europe"]="canon"
  ["brother industries"]="brother"
  ["brother industries, ltd."]="brother"
  ["samsung electronics"]="samsung"
  ["samsung electronics co., ltd."]="samsung"
)

normalize_cups_make() {
  local LC_ALL=C
  local make
  make=$(normalize_cups_text "$1")
  if [[ -n $make ]]; then
    make=${cups_make_aliases[$make]:-$make}
  fi
  printf '%s' "$make"
}

# Sets REPLY to the longest maker alias that lowercase <text> starts with, or to
# nothing. A variable rather than output, because driver matching asks this of
# every installed driver and a subshell for each would take seconds.
find_cups_make_alias() {
  local alias
  REPLY=""
  for alias in "${!cups_make_aliases[@]}"; do
    if ((${#alias} > ${#REPLY})) && [[ $1 == "$alias "* ]]; then
      REPLY=$alias
    fi
  done
}

# The maker a "<maker> <model>" name starts with; nothing for a single word.
leading_cups_make() {
  local LC_ALL=C
  local name REPLY
  name=$(normalize_cups_text "$1")
  [[ $name == *" "* ]] || return 0
  find_cups_make_alias "$name"
  normalize_cups_make "${REPLY:-${name%% *}}"
}

normalize_cups_model() {
  local LC_ALL=C
  local raw_make norm_make model REPLY
  raw_make=$(normalize_cups_text "$1")
  norm_make=$(normalize_cups_make "$1")
  model=$(normalize_cups_text "$2")
  if [[ -n $raw_make && $model == "$raw_make "* ]]; then
    model=${model#"$raw_make "}
  elif [[ -n $norm_make && $model == "$norm_make "* ]]; then
    model=${model#"$norm_make "}
  else
    find_cups_make_alias "$model"
    if [[ -n $REPLY && ${cups_make_aliases[$REPLY]} == "$norm_make" ]]; then
      model=${model#"$REPLY "}
    fi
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

# Lowercase words with hyphens and underscores read as spaces, since makers and
# drivers write the same model as "HL-L2350DW", "HL L2350DW" or "HL_L2350DW".
fold_cups_words() {
  local LC_ALL=C
  local text=${1,,}
  local words=()
  text=${text//[-_]/ }
  read -ra words <<<"$text"
  local IFS=" "
  printf '%s' "${words[*]}"
}

# normalize_cups_full_model <maker> <model>
# The whole model, folded, without the maker's names in front, which some
# devices repeat ("Hewlett-Packard HP LaserJet 5"), or "series" at the end.
normalize_cups_full_model() {
  local LC_ALL=C
  local raw_make norm_make model previous="" REPLY
  raw_make=$(fold_cups_words "$1")
  norm_make=$(normalize_cups_make "$1")
  model=$(fold_cups_words "$2")

  while [[ $model != "$previous" ]]; do
    previous=$model
    find_cups_make_alias "$model"
    if [[ -n $REPLY && ${cups_make_aliases[$REPLY]} == "$norm_make" ]]; then
      model=${model#"$REPLY "}
    elif [[ -n $raw_make && $model == "$raw_make "* ]]; then
      model=${model#"$raw_make "}
    elif [[ -n $norm_make && $model == "$norm_make "* ]]; then
      model=${model#"$norm_make "}
    fi
  done
  while [[ $model == *" series" ]]; do
    model=${model%" series"}
  done
  printf '%s' "$model"
}

# split_lpinfo_driver <lpinfo -m line> <device-make>
# Sets REPLY_MAKE and REPLY_MODEL to the maker and model that a "<ppd-uri>
# <description>" line names, in lowercase. The URI and the driver's name and
# version are dropped: they hold digits too, so "5" would match any Gutenprint
# v5.3.5. Variables rather than output, to spare each driver a subshell.
split_lpinfo_driver() {
  local LC_ALL=C
  local line=$1 dev_make=${2,,} desc REPLY
  local words=()
  REPLY_MAKE=""
  REPLY_MODEL=""
  [[ $line == *" "* ]] || return 1

  read -ra words <<<"${line#* }"
  local IFS=" "
  desc=${words[*],,}

  # The maker comes off first, since its name can hold a comma ("Lexmark
  # International, Inc."). The device's own covers other makers of two words.
  find_cups_make_alias "$desc"
  if [[ -n $REPLY ]]; then
    REPLY_MAKE=$REPLY
  elif [[ -n $dev_make && $desc == "$dev_make "* ]]; then
    REPLY_MAKE=$dev_make
  else
    REPLY_MAKE=${desc%% *}
  fi
  desc=${desc#"$REPLY_MAKE"}
  desc=${desc# }

  desc=${desc%% - cups+gutenprint*}
  desc=${desc%% - gutenprint*}
  desc=${desc%% - foomatic*}
  desc=${desc%% foomatic/*}
  desc=${desc%%, *}
  if [[ $desc =~ ^(.*)\ v(er)?\.?\ ?[0-9]+(\.[0-9]+)+$ ]]; then
    desc=${BASH_REMATCH[1]}
  fi
  REPLY_MODEL=$desc
}

# lpinfo_driver_matches <lpinfo -m line> <device-make> <model>
# Whether a driver line is for this maker and has the one-word <model> anywhere
# in its model. Enough to offer the driver, not to pick it: a DeskJet 5 driver
# matches a LaserJet 5.
lpinfo_driver_matches() {
  local LC_ALL=C
  local line=$1 dev_make=$2 model=${3,,} drv_make n_dev_make REPLY_MAKE REPLY_MODEL
  [[ -n $dev_make && -n $model ]] || return 1
  # Rules out most of the thousands of installed drivers before any parsing.
  [[ ${line,,} == *"$model"* ]] || return 1
  split_lpinfo_driver "$line" "$dev_make" || return 1

  # Quoted, the model is literal whatever it holds. This comes before the maker,
  # which takes subshells, so lines for other models cost none.
  [[ $REPLY_MODEL =~ (^|[^[:alnum:]])"$model"([^[:alnum:]]|$) ]] || return 1

  drv_make=$(normalize_cups_make "$REPLY_MAKE")
  n_dev_make=$(normalize_cups_make "$dev_make")
  [[ -n $drv_make && $drv_make == "$n_dev_make" ]]
}

# lpinfo_driver_matches_full_model <lpinfo -m line> <device-make> <raw-model>
# Whether a driver line names this maker's whole model, so that it can be used
# without asking.
lpinfo_driver_matches_full_model() {
  local LC_ALL=C
  local line=$1 dev_make=$2 raw_model=$3 drv_make n_dev_make full_model desc
  local REPLY_MAKE REPLY_MODEL
  split_lpinfo_driver "$line" "$dev_make" || return 1

  drv_make=$(normalize_cups_make "$REPLY_MAKE")
  n_dev_make=$(normalize_cups_make "$dev_make")
  [[ -n $drv_make && $drv_make == "$n_dev_make" ]] || return 1

  full_model=$(normalize_cups_full_model "$dev_make" "$raw_model")
  [[ $full_model == *[0-9]* ]] || return 1

  desc=$(fold_cups_words "$REPLY_MODEL")
  while [[ $desc == *" series" ]]; do
    desc=${desc%" series"}
  done
  # A plus is part of the model: a DeskJet 2700+ is not a DeskJet 2700.
  [[ $desc =~ ^"$full_model"([^[:alnum:]+]|$) ]]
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
