# Shared Bash i18n catalog cache for Omarchy scripts.
# Source this file; do not execute it directly.

if [[ ${BASH_SOURCE[0]} == "$0" ]]; then
  printf '%s\n' "default/lib/i18n.sh is a sourced library; do not execute it directly" >&2
  exit 1
fi

if [[ -n ${_OMARCHY_LIB_I18N_LOADED:-} ]]; then
  return 0
fi
_OMARCHY_LIB_I18N_LOADED=1

declare -gA _OMARCHY_I18N_STRINGS=()
declare -gA _OMARCHY_I18N_PLURAL=()
declare -gA _OMARCHY_I18N_PLURAL_LANG=()
_OMARCHY_I18N_CATALOG_LOADED=0
_OMARCHY_I18N_LANGUAGE="en"
_OMARCHY_I18N_DECIMAL="."
_OMARCHY_I18N_ZERO_DIGIT="0"
declare -ga _OMARCHY_I18N_DIGITS=(0 1 2 3 4 5 6 7 8 9)

_omarchy_i18n_resolve_language() {
  local i18n_dir="$1"
  local requested="${2:-}"
  local language_file="${OMARCHY_LANGUAGE_FILE:-${XDG_CONFIG_HOME:-$HOME/.config}/omarchy/language}"
  local candidate=""

  if [[ -n $requested ]]; then
    candidate="${requested//[[:space:]]/}"
  elif [[ -f $language_file ]]; then
    read -r candidate <"$language_file" || true
    candidate="${candidate//[[:space:]]/}"
  fi

  if [[ $candidate =~ ^[a-z]{2,3}(-[A-Za-z]{2})?$ && -f "$i18n_dir/$candidate/cli.json" ]]; then
    _OMARCHY_I18N_LANGUAGE="$candidate"
  else
    _OMARCHY_I18N_LANGUAGE="en"
  fi
}

# Load the active locale's cli.json (with English fallback) and number format
# metadata once into in-memory associative arrays.
# Usage: omarchy_i18n_load [language]
omarchy_i18n_load() {
  local requested="${1:-}"
  local i18n_dir="$OMARCHY_PATH/default/i18n"
  local language_catalog=""
  local english_catalog=""
  local registry=""

  _OMARCHY_I18N_STRINGS=()
  _OMARCHY_I18N_PLURAL=()
  _OMARCHY_I18N_PLURAL_LANG=()
  _OMARCHY_I18N_DECIMAL="."
  _OMARCHY_I18N_ZERO_DIGIT="0"
  _OMARCHY_I18N_DIGITS=(0 1 2 3 4 5 6 7 8 9)

  _omarchy_i18n_resolve_language "$i18n_dir" "$requested"

  language_catalog="$i18n_dir/$_OMARCHY_I18N_LANGUAGE/cli.json"
  [[ -f $language_catalog ]] || language_catalog=/dev/null
  english_catalog="$i18n_dir/en/cli.json"
  [[ -f $english_catalog ]] || english_catalog=/dev/null
  registry="$i18n_dir/locales.json"
  [[ -f $registry ]] || registry=/dev/null

  local kind field1 field2 field3 d
  while IFS= read -r -d '' kind; do
    case "$kind" in
    M)
      IFS= read -r -d '' _OMARCHY_I18N_DECIMAL
      IFS= read -r -d '' _OMARCHY_I18N_ZERO_DIGIT
      _OMARCHY_I18N_DIGITS=()
      for (( d = 0; d < 10; d++ )); do
        IFS= read -r -d '' field1
        _OMARCHY_I18N_DIGITS[d]="$field1"
      done
      ;;
    S)
      IFS= read -r -d '' field1
      IFS= read -r -d '' field2
      _OMARCHY_I18N_STRINGS["$field1"]="$field2"
      ;;
    P)
      IFS= read -r -d '' field1
      IFS= read -r -d '' field2
      _OMARCHY_I18N_PLURAL_LANG["$field1"]="$field2"
      ;;
    F)
      IFS= read -r -d '' field1
      IFS= read -r -d '' field2
      IFS= read -r -d '' field3
      _OMARCHY_I18N_PLURAL["$field1"$'\x1f'"$field2"]="$field3"
      if [[ $field2 == "other" ]]; then
        _OMARCHY_I18N_STRINGS["$field1"]="$field3"
      fi
      ;;
    esac
  done < <(
    jq -j -n \
      --arg language "$_OMARCHY_I18N_LANGUAGE" \
      --slurpfile lang "$language_catalog" \
      --slurpfile en "$english_catalog" \
      --slurpfile registry "$registry" '
      def present: . != null and . != "";
      ($lang[0] // {}) as $l | ($en[0] // {}) as $e | ($registry[0][$language] // {}) as $r
      | ($r.zeroDigit // "0") as $zero
      | ($zero | explode[0]) as $z
      | ([range(10) | [$z + .] | implode] | join("\u0000")) as $digits
      | ("M\u0000" + ($r.decimal // ".") + "\u0000" + $zero + "\u0000" + $digits + "\u0000"),
        ((($e + $l) | keys_unsorted[]) as $k
         | (if ($l[$k] | present) then [$l[$k], $language]
            elif ($e[$k] | present) then [$e[$k], "en"]
            else empty end) as [$entry, $from]
         | if ($entry | type) == "object" then
             ("P\u0000" + $k + "\u0000" + $from + "\u0000"),
             ($entry | to_entries[] | select(.value | present)
              | "F\u0000" + $k + "\u0000" + .key + "\u0000" + (.value | tostring) + "\u0000")
           else
             ("S\u0000" + $k + "\u0000" + ($entry | tostring) + "\u0000")
           end)
    ' 2>/dev/null || true
  )

  _OMARCHY_I18N_CATALOG_LOADED=1
}

# Mirrors CLDR cardinal plural rules in default/i18n/plural.jq.
_omarchy_i18n_plural_category() {
  local code="$1"
  local count="$2"
  local n=$(( count < 0 ? -count : count ))
  local n10=$(( n % 10 ))
  local n100=$(( n % 100 ))
  local millions=0
  if (( n != 0 && n % 1000000 == 0 )); then
    millions=1
  fi

  case "$code" in
  ja | ko | zh-CN | zh-TW | th | vi | id | ms)
    _OMARCHY_I18N_CAT="other"
    ;;
  hi | bn | fa | si)
    if (( n <= 1 )); then _OMARCHY_I18N_CAT="one"; else _OMARCHY_I18N_CAT="other"; fi
    ;;
  fr | pt-BR)
    if (( n <= 1 )); then _OMARCHY_I18N_CAT="one"
    elif (( millions )); then _OMARCHY_I18N_CAT="many"
    else _OMARCHY_I18N_CAT="other"
    fi
    ;;
  ca | es-MX | it | pt)
    if (( n == 1 )); then _OMARCHY_I18N_CAT="one"
    elif (( millions )); then _OMARCHY_I18N_CAT="many"
    else _OMARCHY_I18N_CAT="other"
    fi
    ;;
  fil)
    if (( n10 == 4 || n10 == 6 || n10 == 9 )); then _OMARCHY_I18N_CAT="other"; else _OMARCHY_I18N_CAT="one"; fi
    ;;
  is)
    if (( n10 == 1 && n100 != 11 )); then _OMARCHY_I18N_CAT="one"; else _OMARCHY_I18N_CAT="other"; fi
    ;;
  cs | sk)
    if (( n == 1 )); then _OMARCHY_I18N_CAT="one"
    elif (( n >= 2 && n <= 4 )); then _OMARCHY_I18N_CAT="few"
    else _OMARCHY_I18N_CAT="other"
    fi
    ;;
  pl)
    if (( n == 1 )); then _OMARCHY_I18N_CAT="one"
    elif (( n10 >= 2 && n10 <= 4 && (n100 < 12 || n100 > 14) )); then _OMARCHY_I18N_CAT="few"
    else _OMARCHY_I18N_CAT="many"
    fi
    ;;
  ru | uk)
    if (( n10 == 1 && n100 != 11 )); then _OMARCHY_I18N_CAT="one"
    elif (( n10 >= 2 && n10 <= 4 && (n100 < 12 || n100 > 14) )); then _OMARCHY_I18N_CAT="few"
    else _OMARCHY_I18N_CAT="many"
    fi
    ;;
  hr | sr)
    if (( n10 == 1 && n100 != 11 )); then _OMARCHY_I18N_CAT="one"
    elif (( n10 >= 2 && n10 <= 4 && (n100 < 12 || n100 > 14) )); then _OMARCHY_I18N_CAT="few"
    else _OMARCHY_I18N_CAT="other"
    fi
    ;;
  sl)
    if (( n100 == 1 )); then _OMARCHY_I18N_CAT="one"
    elif (( n100 == 2 )); then _OMARCHY_I18N_CAT="two"
    elif (( n100 >= 3 && n100 <= 4 )); then _OMARCHY_I18N_CAT="few"
    else _OMARCHY_I18N_CAT="other"
    fi
    ;;
  lt)
    if (( n100 >= 11 && n100 <= 19 )); then _OMARCHY_I18N_CAT="other"
    elif (( n10 == 1 )); then _OMARCHY_I18N_CAT="one"
    elif (( n10 >= 2 )); then _OMARCHY_I18N_CAT="few"
    else _OMARCHY_I18N_CAT="other"
    fi
    ;;
  lv)
    if (( n10 == 0 || (n100 >= 11 && n100 <= 19) )); then _OMARCHY_I18N_CAT="zero"
    elif (( n10 == 1 )); then _OMARCHY_I18N_CAT="one"
    else _OMARCHY_I18N_CAT="other"
    fi
    ;;
  ro)
    if (( n == 1 )); then _OMARCHY_I18N_CAT="one"
    elif (( n == 0 || (n100 >= 1 && n100 <= 19) )); then _OMARCHY_I18N_CAT="few"
    else _OMARCHY_I18N_CAT="other"
    fi
    ;;
  ar)
    if (( n == 0 )); then _OMARCHY_I18N_CAT="zero"
    elif (( n == 1 )); then _OMARCHY_I18N_CAT="one"
    elif (( n == 2 )); then _OMARCHY_I18N_CAT="two"
    elif (( n100 >= 3 && n100 <= 10 )); then _OMARCHY_I18N_CAT="few"
    elif (( n100 >= 11 )); then _OMARCHY_I18N_CAT="many"
    else _OMARCHY_I18N_CAT="other"
    fi
    ;;
  he)
    if (( n == 1 )); then _OMARCHY_I18N_CAT="one"
    elif (( n == 2 )); then _OMARCHY_I18N_CAT="two"
    else _OMARCHY_I18N_CAT="other"
    fi
    ;;
  ga)
    if (( n == 1 )); then _OMARCHY_I18N_CAT="one"
    elif (( n == 2 )); then _OMARCHY_I18N_CAT="two"
    elif (( n >= 3 && n <= 6 )); then _OMARCHY_I18N_CAT="few"
    elif (( n >= 7 && n <= 10 )); then _OMARCHY_I18N_CAT="many"
    else _OMARCHY_I18N_CAT="other"
    fi
    ;;
  *)
    if (( n == 1 )); then _OMARCHY_I18N_CAT="one"; else _OMARCHY_I18N_CAT="other"; fi
    ;;
  esac
}

_omarchy_i18n_localize_number() {
  local value="$1"
  local d

  if [[ ! $value =~ ^-?[0-9]+([.][0-9]+)?$ ]]; then
    _OMARCHY_I18N_NUM="$value"
    return 0
  fi

  if [[ $_OMARCHY_I18N_ZERO_DIGIT != "0" ]]; then
    for (( d = 0; d < 10; d++ )); do
      value="${value//$d/${_OMARCHY_I18N_DIGITS[d]}}"
    done
  fi

  if [[ $_OMARCHY_I18N_DECIMAL != "." && $value == *.* ]]; then
    value="${value/./$_OMARCHY_I18N_DECIMAL}"
  fi

  _OMARCHY_I18N_NUM="$value"
}

# Look up a localized CLI string from the in-memory catalog cache.
# Usage:
#   omarchy_i18n [-v <var>] [--count <n>] <key> [args... | k=v...]
#   omarchy_i18n [-v <var>] --number <value>
omarchy_i18n() {
  local __omarchy_out_var=""
  local __omarchy_count=""
  local __omarchy_number_only=0

  if [[ ${1:-} == "-v" ]]; then
    if [[ -z ${2:-} ]]; then
      echo "Usage: omarchy_i18n [-v <var>] [--count <n>] <key> [args...]" >&2
      return 1
    fi
    __omarchy_out_var="$2"
    shift 2
  fi

  if [[ ${1:-} == "--number" ]]; then
    if [[ ! ${2:-} =~ ^-?[0-9]+([.][0-9]+)?$ ]]; then
      echo "Usage: omarchy_i18n --number <value>" >&2
      return 1
    fi
    __omarchy_number_only=1
    set -- __number "$2"
  elif [[ ${1:-} == "--count" ]]; then
    if [[ ! ${2:-} =~ ^-?[0-9]+$ ]]; then
      echo "Usage: omarchy_i18n [--count <n>] <key> [args...]" >&2
      return 1
    fi
    __omarchy_count="$2"
    shift 2
  fi

  local __omarchy_key="${1:-}"
  if [[ -z $__omarchy_key ]]; then
    echo "Usage: omarchy_i18n [--count <n>] <key> [args...]" >&2
    return 1
  fi
  shift

  if (( _OMARCHY_I18N_CATALOG_LOADED != 1 )); then
    omarchy_i18n_load
  fi

  local __omarchy_string=""
  if (( __omarchy_number_only )); then
    _omarchy_i18n_localize_number "$1"
    __omarchy_string="$_OMARCHY_I18N_NUM"
  else
    if [[ -n $__omarchy_count && -n ${_OMARCHY_I18N_PLURAL_LANG[$__omarchy_key]:-} ]]; then
      _omarchy_i18n_plural_category "${_OMARCHY_I18N_PLURAL_LANG[$__omarchy_key]}" "$__omarchy_count"
      if [[ -n ${_OMARCHY_I18N_PLURAL["$__omarchy_key"$'\x1f'"$_OMARCHY_I18N_CAT"]:-} ]]; then
        __omarchy_string="${_OMARCHY_I18N_PLURAL["$__omarchy_key"$'\x1f'"$_OMARCHY_I18N_CAT"]}"
      elif [[ -n ${_OMARCHY_I18N_PLURAL["$__omarchy_key"$'\x1f'"other"]:-} ]]; then
        __omarchy_string="${_OMARCHY_I18N_PLURAL["$__omarchy_key"$'\x1f'"other"]}"
      else
        __omarchy_string="$__omarchy_key"
      fi
    elif [[ -n ${_OMARCHY_I18N_STRINGS[$__omarchy_key]:-} ]]; then
      __omarchy_string="${_OMARCHY_I18N_STRINGS[$__omarchy_key]}"
    else
      __omarchy_string="$__omarchy_key"
    fi

    if (( $# > 0 )); then
      local -a __omarchy_raw_args=("$@")
      local -a __omarchy_localized_args=()
      local -a __omarchy_named_keys=()
      local -a __omarchy_named_vals=()
      local __omarchy_arg="" __omarchy_k="" __omarchy_v="" __omarchy_i=0

      for __omarchy_arg in "${__omarchy_raw_args[@]}"; do
        _omarchy_i18n_localize_number "$__omarchy_arg"
        __omarchy_localized_args+=("$_OMARCHY_I18N_NUM")

        if [[ $__omarchy_arg =~ ^([A-Za-z_][A-Za-z0-9_]*)=(.*)$ ]]; then
          __omarchy_k="${BASH_REMATCH[1]}"
          __omarchy_v="${BASH_REMATCH[2]}"
          _omarchy_i18n_localize_number "$__omarchy_v"
          __omarchy_named_keys+=("$__omarchy_k")
          __omarchy_named_vals+=("$_OMARCHY_I18N_NUM")
        fi
      done

      # Positional %1..%N substitution through sentinels so an argument
      # containing %N is never substituted twice and & stays literal.
      for (( __omarchy_i = 1; __omarchy_i <= ${#__omarchy_localized_args[@]}; __omarchy_i++ )); do
        __omarchy_string="${__omarchy_string//%$__omarchy_i/$'\001'"$__omarchy_i"$'\002'}"
      done
      for (( __omarchy_i = 1; __omarchy_i <= ${#__omarchy_localized_args[@]}; __omarchy_i++ )); do
        __omarchy_string="${__omarchy_string//$'\001'"$__omarchy_i"$'\002'/"${__omarchy_localized_args[__omarchy_i - 1]}"}"
      done

      # Named {k} substitution for k=v arguments when present in the template.
      if (( ${#__omarchy_named_keys[@]} > 0 )) && [[ $__omarchy_string == *'{'*'}'* ]]; then
        for (( __omarchy_i = 0; __omarchy_i < ${#__omarchy_named_keys[@]}; __omarchy_i++ )); do
          __omarchy_k="${__omarchy_named_keys[__omarchy_i]}"
          __omarchy_string="${__omarchy_string//"{$__omarchy_k}"/$'\003'"$__omarchy_i"$'\004'}"
        done
        for (( __omarchy_i = 0; __omarchy_i < ${#__omarchy_named_keys[@]}; __omarchy_i++ )); do
          __omarchy_string="${__omarchy_string//$'\003'"$__omarchy_i"$'\004'/"${__omarchy_named_vals[__omarchy_i]}"}"
        done
      fi
    fi
  fi

  REPLY="$__omarchy_string"
  if [[ -n $__omarchy_out_var ]]; then
    local -n __omarchy_out="$__omarchy_out_var"
    __omarchy_out="$__omarchy_string"
  else
    printf '%s' "$__omarchy_string"
  fi
}
