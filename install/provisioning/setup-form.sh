# The setup form: every question Omarchy asks a human to describe their machine
# — language, keyboard, account, hostname, timezone — the table they are reviewed
# in, plus the rules those answers are checked against. Shared by the two places that ask them: the ISO
# configurator's user step and this package's first-boot owner setup
# (omarchy-provision-owner). Sourced by both, so the copies cannot drift the way
# the keyboard list already did.
#
# The form also holds the XKB layout of each keymap in that list that systemd's
# kbd-model-map lacks. The ISO, first-boot setup and Setup > Keyboard all read
# it from here, so the desktop types what the console does.
#
# Every prompt reports one of three statuses, and both callers read them the
# same way:
#
#   0    field is set, move on
#   1    Esc — unwind to the start of the form
#   130  Ctrl+C — a per-caller side channel (the installer arms deferred
#        provisioning or toggles encryption; first-boot setup offers a reboot)
#
# gum is the reason those two are the whole vocabulary: Esc and Ctrl+C are the
# only keys any gum widget exits on, and Ctrl+C arrives as a byte in raw mode,
# so it never reaches the shell as SIGINT. Act on the status, never on a trap.
#
# Callers supply `notice <message> <seconds>` for validation feedback, and set
# the variables these prompts write: language, keyboard, keyboard_label,
# keyboard_input_method, keyboard_xkb_layout, username,
# password, password_confirmation, full_name, email_address, hostname, timezone.
#
# Callers may also set OMARCHY_FORM_LANGUAGE (a language registry code for the
# form's text), OMARCHY_FORM_KEYBOARD_DEFAULT (a layout label to preselect),
# OMARCHY_FORM_TIMEZONE_DEFAULT (a timezone that beats the network's guess) and
# OMARCHY_FORM_TIMEZONE_FALLBACK (one used only when that guess fails).
# omarchy_prompt_language sets the first and, from the language picked, the
# second and fourth.

# The form is drawn on the Linux console, whose font (console-font.sh) covers
# Latin, Cyrillic and Greek. These are the languages it can be read in there;
# any other is listed under its English name and leaves the form in English.
OMARCHY_FORM_CONSOLE_LANGUAGES='bg ca cs da de el en es-MX et fi fil fr ga hr hu id is it lt lv ms nl no pl pt pt-BR ro ru sk sl sr sv sw tr uk uz'

OMARCHY_FORM_BACK=1
OMARCHY_FORM_SIGNAL=130

# How every screen of the form looks. gum's key hints ("enter submit") are
# hardcoded English and add nothing to prompts that already say what to do.
export GUM_CHOOSE_SHOW_HELP=false GUM_CONFIRM_SHOW_HELP=false GUM_FILTER_SHOW_HELP=false GUM_INPUT_SHOW_HELP=false
export GUM_CONFIRM_PROMPT_FOREGROUND="6"
export GUM_CONFIRM_SELECTED_FOREGROUND="0"
export GUM_CONFIRM_SELECTED_BACKGROUND="2"
export GUM_CONFIRM_UNSELECTED_FOREGROUND="7"
export GUM_CONFIRM_UNSELECTED_BACKGROUND="0"
# gum asks COLORTERM how many colours the console has. The installer's login
# shell says truecolor, so gum sends its colours as they are and the kernel
# settles each on the nearest of the console's sixteen: the palette's purple
# for prompts and selections. First-boot setup is a systemd unit with no
# COLORTERM, where gum picks from sixteen itself and lands on blue and red.
export COLORTERM=${COLORTERM:-yes}

# The English layouts lead, then everything else alphabetically. gum choose
# paginates in --height-sized pages and jumps to the page holding --selected,
# so an alphabetical English (US) landed deep enough to sit alone at the edge
# of a page of layouts nobody scanning for it reads. Up here the default and
# its variants are the first thing on screen no matter how the list grows.
OMARCHY_KEYBOARD_LAYOUTS=$'English (US)|us
English (UK)|uk
English (US, Dvorak)|dvorak
English (US, Colemak)|colemak
Belarusian|by
Belgian|be-latin1
Bulgarian|bg-cp1251
Chinese (Simplified, Pinyin)|us|pinyin
Croatian|croat
Czech|cz
Danish|dk-latin1
Dutch|nl
Estonian|et
Finnish|fi
French|fr-latin1
French (Canada)|cf
French (Switzerland)|fr_CH-latin1
Georgian|ge
German|de-latin1
German (Switzerland)|de_CH-latin1
Greek|gr
Hebrew|il
Hong Kong (Cangjie)|us|cangjie5
Hungarian|hu
Icelandic|is-latin1
Irish|ie
Italian|it
Japanese|jp106|mozc
Japanese (US keyboard)|us|mozc
Kazakh|kazakh
Korean|us|hangul|kr:kr104
Kyrgyz|kyrgyz
Lao|us||la
Latvian|lv
Lithuanian|lt
Macedonian|mk-utf
Norwegian|no-latin1
Polish|pl
Portuguese|pt-latin1
Portuguese (Brazil)|br-abnt2
Romanian|ro
Russian|ru
Serbian|sr-latin
Slovak|sk-qwertz
Slovenian|slovene
Spanish|es
Spanish (Latin American)|la-latin1
Swedish|sv-latin1
Taiwan (Zhuyin)|us|chewing
Tajik|tj_alt-UTF8
Turkish|trq
Ukrainian|ua'

# The XKB layout for each keymap in the list above that systemd's kbd-model-map
# lacks. The values come from the kbd-model-map rows of the nearest keymaps.
# kbd's cz is QWERTY, and bg-cp1251 is phonetic. A non-Latin layout keeps US as
# its second layout, so the shared password stays typeable. Prints "layout
# variant options" with "-" for an empty field, or returns 1 for other keymaps.
omarchy_keymap_xkb_extra() {
  local layout variant=- options=- switch=grp:shifts_toggle,grp_led:scroll
  case $1 in
    colemak) layout=us variant=colemak ;;
    bg-cp1251) layout=bg,us variant=phonetic, options=$switch ;;
    cz) layout=cz,us variant=qwerty, options=$switch ;;
    de_CH-latin1) layout=ch ;;
    kyrgyz) layout=kg,us options=$switch ;;
    no-latin1) layout=no ;;
    pl) layout=pl ;;
    ua) layout=ua,us options=$switch ;;
    *) return 1 ;;
  esac
  printf '%s %s %s\n' "$layout" "$variant" "$options"
}

# Prints the /etc/vconsole.conf XKB lines for a keymap that
# omarchy_keymap_xkb_extra knows, or returns 1. systemd-firstboot and localectl
# write XKB lines only for keymaps in kbd-model-map. Hyprland, the login screen
# and the boot splash read the layout from these lines. The ISO and first-boot
# setup add them when they write the keymap of the installed system, and the
# boot splash's migration on a machine set up before them.
omarchy_keymap_xkb_settings() {
  local layout variant options
  read -r layout variant options < <(omarchy_keymap_xkb_extra "$1") || return 1

  printf 'XKBLAYOUT=%s\nXKBMODEL=pc105\n' "$layout"
  [[ $variant == "-" ]] || printf 'XKBVARIANT=%s\n' "$variant"
  [[ $options != "-" ]] || options=""
  printf 'XKBOPTIONS=terminate:ctrl_alt_bksp%s\n' "${options:+,$options}"
}

OMARCHY_USERNAME_PATTERN='^[a-z_][a-z0-9_-]*[$]?$'
OMARCHY_RESERVED_USERNAMES='^(root|bin|daemon|mail|ftp|http|nobody|dbus|systemd-coredump|systemd-network|systemd-oom|systemd-journal-remote|systemd-resolve|systemd-timesync|tss|uuidd|alpm|git|avahi|cups|cups-browsed|lp|_talkd|polkitd|rtkit|qemu|brltty|gluster|rpc|libvirt-qemu|pcscd|nvidia-persistenced|sddm|greeter)$'
OMARCHY_HOSTNAME_PATTERN='^[A-Za-z0-9]([A-Za-z0-9-]{0,61}[A-Za-z0-9])?$'
OMARCHY_HOSTNAME_DEFAULT='omarchy'

# Installer targets are empty, so any account is fair game; first-boot setup
# overrides this because its machine already has users.
omarchy_username_taken() { return 1; }

# `x=$(gum ...) && status=0 || status=$?` rather than a bare assignment followed
# by `status=$?`: one caller runs under `set -e`, where a cancelled prompt is a
# failing assignment that would kill the script before the status is read.

# Install media for one market can leave its keyboard and timezone choices for
# a first-boot owner setup: plain KEY=value lines, read as data. The live
# installer sets the same defaults in its environment instead.
omarchy_form_defaults=${OMARCHY_FORM_DEFAULTS:-/etc/omarchy/form-defaults}
if [[ -r $omarchy_form_defaults ]]; then
  while IFS='=' read -r omarchy_form_key omarchy_form_value; do
    case "$omarchy_form_key" in
      KEYBOARD) : "${OMARCHY_FORM_KEYBOARD_DEFAULT:=$omarchy_form_value}" ;;
      TIMEZONE) : "${OMARCHY_FORM_TIMEZONE_DEFAULT:=$omarchy_form_value}" ;;
    esac
  done <"$omarchy_form_defaults"
  unset omarchy_form_key omarchy_form_value
fi
# A layout the caller or the install media named: the one a language's own
# layout does not replace.
omarchy_form_keyboard_preset=${OMARCHY_FORM_KEYBOARD_DEFAULT:-}

# The form's strings live in Omarchy's CLI catalogs, which the live ISO carries
# too. The caller names the language in OMARCHY_FORM_LANGUAGE; English fills in.
omarchy_form_i18n=${OMARCHY_PATH:-$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)}/default/i18n

# omarchy_form_text <key> [args...]: the string, %1.. filled from the arguments.
omarchy_form_text() {
  local language=${OMARCHY_FORM_LANGUAGE:-en} text key=$1 arg i=1
  local -a catalogs=("$omarchy_form_i18n/en/cli.json")
  [[ $language =~ ^[a-z]{2,3}(-[A-Z]{2})?$ && -r $omarchy_form_i18n/$language/cli.json ]] &&
    catalogs=("$omarchy_form_i18n/$language/cli.json" "${catalogs[@]}")
  text=$(jq -rn --arg key "$1" 'first(inputs | .[$key] // empty) // empty' "${catalogs[@]}" 2>/dev/null) || text=""
  text=${text:-$key}
  shift
  for arg in "$@"; do
    text=${text//"%$i"/"$arg"}
    i=$((i + 1))
  done
  printf '%s' "$text"
}

# Beside this file in the runtime, and beside the copy the ISO vendors.
omarchy_form_language_defaults=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/language-defaults.json

omarchy_form_language_drawn() {
  [[ " $OMARCHY_FORM_CONSOLE_LANGUAGES " == *" $1 "* ]]
}

omarchy_form_language_label() {
  local field=englishName
  omarchy_form_language_drawn "$1" && field=name
  jq -r --arg code "$1" --arg field "$field" '.[$code][$field] // $code' "$omarchy_form_i18n/locales.json" 2>/dev/null || printf '%s' "$1"
}

# What follows from the language: the form's own text, the layout preselected
# in the keyboard step and, for when the network cannot guess one, its
# country's timezone. A layout the install media preset wins. A language with
# no single country (English, Arabic, Swahili, Tamil) falls back to UTC.
omarchy_form_use_language() {
  local defaults=$omarchy_form_language_defaults keyboard_default="" timezone_default=""
  language=$1
  OMARCHY_FORM_LANGUAGE=en
  omarchy_form_language_drawn "$language" && OMARCHY_FORM_LANGUAGE=$language

  if [[ -r $defaults ]]; then
    keyboard_default=$(jq -r --arg code "$language" '.[$code].keyboard // empty' "$defaults" 2>/dev/null) || keyboard_default=""
    timezone_default=$(jq -r --arg code "$language" '.[$code].timezone // empty' "$defaults" 2>/dev/null) || timezone_default=""
  fi
  OMARCHY_FORM_KEYBOARD_DEFAULT=${omarchy_form_keyboard_preset:-${keyboard_default:-English (US)}}
  OMARCHY_FORM_TIMEZONE_FALLBACK=${timezone_default:-UTC}
}

# Every Omarchy language, English first and the rest alphabetical by what is
# shown, with the current one selected.
omarchy_prompt_language() {
  local choice status drawn languages
  drawn=$(jq -Rn --arg s "$OMARCHY_FORM_CONSOLE_LANGUAGES" '$s | split(" ")')
  languages=$(jq -r --argjson drawn "$drawn" '
      to_entries
      | map({code: .key, label: (if (.key | IN($drawn[])) then .value.name else .value.englishName end)})
      | sort_by(.code != "en", (.label | sub("^Í"; "I") | sub("^Č"; "C") | ascii_downcase))
      | .[] | "\(.label)\t\(.code)"
    ' "$omarchy_form_i18n/locales.json")
  choice=$(gum choose --height 10 --label-delimiter $'\t' --selected "$(omarchy_form_language_label "${language:-en}")" \
    --header "$(omarchy_form_text setupForm.languageHeader)" <<<"$languages") && status=0 || status=$?
  ((status == 0)) || return $status
  [[ -n $choice ]] || return 1

  omarchy_form_use_language "$choice"
}

omarchy_prompt_keyboard() {
  local choice status layouts default=${OMARCHY_FORM_KEYBOARD_DEFAULT:-English (US)}
  layouts=$(cut -d'|' -f1 <<<"$OMARCHY_KEYBOARD_LAYOUTS")
  # gum splits --selected on commas, so "Chinese (Simplified, Pinyin)" needs them escaped.
  choice=$(gum choose --height 10 --selected "${default//,/\\,}" \
    --header "$(omarchy_form_text setupForm.keyboardHeader)" <<<"$layouts") && status=0 || status=$?
  ((status == 0)) || return $status

  local line selection=""
  while IFS= read -r line; do
    if [[ ${line%%|*} == "$choice" ]]; then
      selection=$line
      break
    fi
  done <<<"$OMARCHY_KEYBOARD_LAYOUTS"
  [[ -n $selection ]] || return 1
  IFS='|' read -r keyboard_label keyboard keyboard_input_method keyboard_xkb_layout <<< "$selection"
  keyboard_input_method=${keyboard_input_method:-none}
  keyboard_xkb_layout=${keyboard_xkb_layout:-}
}

# Root-side persistence. Console keymaps remain real keymaps; the input
# preference survives separately for every user of the installed system.
omarchy_persist_input_selection() {
  local target_root=${1:-} method=${keyboard_input_method:-none} layout=${keyboard_xkb_layout:-}
  case "$method" in none | mozc | hangul | pinyin | chewing | cangjie5) ;; *) return 1 ;; esac
  case "$layout" in "" | kr | kr:kr104 | la) ;; *) return 1 ;; esac
  mkdir -p "$target_root/etc/omarchy"
  printf 'INPUT_METHOD=%s\nXKB_LAYOUT=%s\n' "$method" "$layout" > "$target_root/etc/omarchy/input-method"
}

omarchy_prompt_username() {
  local status
  while true; do
    username=$(gum input --placeholder "$(omarchy_form_text setupForm.usernamePlaceholder)" --prompt.foreground="#845DF9" --prompt "$(omarchy_form_text setupForm.usernamePrompt)") && status=0 || status=$?
    ((status == 0)) || return $status

    if [[ "$username" =~ $OMARCHY_USERNAME_PATTERN ]]; then
      if [[ "$username" =~ $OMARCHY_RESERVED_USERNAMES ]]; then
        notice "$(omarchy_form_text setupForm.usernameReserved)" 1
      elif omarchy_username_taken "$username"; then
        notice "$(omarchy_form_text setupForm.usernameTaken)" 1
      else
        return 0
      fi
    else
      notice "$(omarchy_form_text setupForm.usernameInvalid)" 1
    fi
  done
}

omarchy_prompt_password() {
  local status
  while true; do
    password=$(gum input --placeholder "$(omarchy_form_text setupForm.passwordPlaceholder)" --prompt.foreground="#845DF9" --password --prompt "$(omarchy_form_text setupForm.passwordPrompt)") && status=0 || status=$?
    ((status == 0)) || return $status
    password_confirmation=$(gum input --placeholder "$(omarchy_form_text setupForm.confirmPlaceholder)" --prompt.foreground="#845DF9" --password --prompt "$(omarchy_form_text setupForm.confirmPrompt)") && status=0 || status=$?
    ((status == 0)) || return $status

    if [[ -n "$password" && "$password" == "$password_confirmation" ]]; then
      return 0
    elif [[ -z "$password" ]]; then
      notice "$(omarchy_form_text setupForm.passwordBlank)" 1
    else
      notice "$(omarchy_form_text setupForm.passwordMismatch)" 1
    fi
  done
}

# Only ISO configurators from before omarchy-setup-git still call this.
# Both fields are skippable with Return, so an empty value is a real answer and
# only Esc/Ctrl+C end the prompt early.
omarchy_prompt_identity() {
  local status
  full_name=$(gum input --placeholder "Used for git authentication (hit return to skip)" --prompt.foreground="#845DF9" --prompt "Full name> ") && status=0 || status=$?
  ((status == 0)) || return $status
  email_address=$(gum input --placeholder "Used for git authentication (hit return to skip)" --prompt.foreground="#845DF9" --prompt "Email address> ") && status=0 || status=$?
  return $status
}

# Lowercase letters and digits, every other run of characters one dash, none at
# either end: "Dell Inc." is "dell-inc".
omarchy_hostname_slug() {
  sed -E 's/[^a-z0-9]+/-/g; s/^-+//; s/-+$//' <<<"${1,,}"
}

# The machine's maker and model, "dell xps14", from the firmware's DMI tables,
# or from the device tree on ARM machines that have none ("Apple MacBook Pro
# (14-inch, M2 Pro, 2023)"). The model is its first two words run together,
# which is the name people know: XPS 14 9440, EliteBook 840 G10 Notebook PC,
# Laptop 13 (AMD Ryzen 7040Series). Virtual machines are "vm", and placeholders
# from boards nobody filled in are nothing.
omarchy_hardware_name() {
  local dmi=${OMARCHY_DMI_DIR:-/sys/class/dmi/id} tree=${OMARCHY_DEVICE_TREE_MODEL:-/proc/device-tree/model}
  local vendor="" model="" maker first words

  if [[ -r $dmi/sys_vendor ]]; then
    vendor=$(<"$dmi/sys_vendor")
    # Lenovo's product_name is a part number (21KC003FUS); the name on the lid
    # is its product_version.
    if [[ ${vendor,,} == "lenovo" ]]; then
      model=$(cat "$dmi/product_version" 2>/dev/null) || model=""
    else
      model=$(cat "$dmi/product_name" 2>/dev/null) || model=""
    fi
  elif [[ -r $tree ]]; then
    model=$(tr -d '\0' <"$tree")
    vendor=${model%% *}
    model=${model#"$vendor"}
  fi

  case "${vendor,,} ${model,,}" in
    *qemu* | *virtualbox* | *vmware* | *"virtual machine"* | *kvm* | *parallels* | *bochs* | "xen "*)
      echo vm
      return
      ;;
  esac
  case ${vendor,,} in *"to be filled"* | *"system manufacturer"* | *"default string"* | *"not applicable"*) vendor="" ;; esac
  case ${model,,} in *"to be filled"* | *"system product name"* | *"default string"* | *"not applicable"*) model="" ;; esac

  first=$(omarchy_hostname_slug "${vendor%% *}")
  case $first in
    asustek) maker=asus ;;
    micro-star) maker=msi ;;
    hewlett-packard) maker=hp ;;
    *) maker=$first ;;
  esac

  # Drop what's in parentheses, and the maker's name where the model repeats
  # it (HP EliteBook, ASUS Zenbook).
  read -ra words <<<"$(omarchy_hostname_slug "$(sed -E 's/\([^)]*\)//g' <<<"$model")" | tr - ' ')"
  [[ -n ${words[0]:-} && (${words[0]} == "$maker" || ${words[0]} == "$first") ]] && words=("${words[@]:1}")
  model="${words[0]:-}${words[1]:-}"

  echo "${maker:0:12} ${model:0:16}"
}

# The hostname, made from the owner and the machine (dhh-dell-xps14) rather
# than asked for; Setup > Network > Hostname changes it after install.
omarchy_generate_hostname() {
  local hardware
  hardware=$(omarchy_hardware_name)
  [[ -n ${hardware// /} ]] || hardware=$OMARCHY_HOSTNAME_DEFAULT
  hostname=$(omarchy_hostname_slug "${username:0:30} $hardware")
  [[ $hostname =~ $OMARCHY_HOSTNAME_PATTERN ]] || hostname=$OMARCHY_HOSTNAME_DEFAULT
}

# Every timezone as "<label><TAB><zone>". The label is what the picker shows and
# searches: the zone's city and country with its US or Canadian name, such as "Los
# Angeles, United States (Pacific)". Zone names alone answer "Pacific" with the
# Pacific islands and "Los Angeles" with nothing.
#
# zone.tab is one row per country per zone, without the backward-compatible
# names tzdata.zi carries. UTC and the fixed Etc/GMT offsets are not in it.
omarchy_timezones() {
  (
    cd /usr/share/zoneinfo
    awk -F '\t' -v OFS='\t' '
      BEGIN { print "UTC", "UTC" }
      /^#/ { next }
      FILENAME == "iso3166.tab" { country[$1] = $2; next }
      FILENAME == "tzdata.zi" {
        split($0, field, " ")
        if (field[1] == "Z" && field[2] ~ /^Etc\/GMT[+-]/) print field[2], field[2]
        if (field[1] == "L" && field[3] ~ /^(US|Canada)\//) {
          name = field[3]
          sub(/^[^\/]*\//, "", name)
          names[field[2]] = names[field[2]] (names[field[2]] ? ", " : "") name
        }
        next
      }
      {
        zone = $3
        gsub("_", " ", $3)
        depth = split($3, part, "/")
        label = part[depth]
        if (depth == 3 && part[2] != country[$1]) label = label ", " part[2]
        if (label != country[$1]) label = label ", " country[$1]
        if (zone in names) label = label " (" names[zone] ")"
        print label, zone
      }
    ' iso3166.tab tzdata.zi zone.tab
  ) | LC_ALL=C sort
}

# A fresh machine often hasn't joined a network yet, so the geo guess fails
# often; guard it or a `set -e` caller dies before the picker opens.
#
# The picker is always gum filter, so a city can be typed. The guess leads the
# list with the search left empty: Enter takes it, and the first key typed
# searches every zone. Neither --value nor --selected does this. --value puts
# the guess in the search, so typing "london" searches "Amsterdam, Netherlandslondon".
# At limit 1, --selected prints that entry even after another one was picked.
omarchy_prompt_timezone() {
  local guess lead="" target label status rows
  # A preset install media names its timezone; otherwise ask geo.omarchy.org,
  # Omarchy's own lookup of where this network is, and failing that take the
  # caller's fallback, like the language's capital.
  guess=${OMARCHY_FORM_TIMEZONE_DEFAULT:-}
  [[ -n $guess ]] || guess=$(curl -fsS --max-time 5 https://geo.omarchy.org/ 2>/dev/null | jq -r '.timezone // empty' 2>/dev/null) || guess=""
  [[ -n $guess ]] || guess=${OMARCHY_FORM_TIMEZONE_FALLBACK:-}

  timezone=""
  rows=$(omarchy_timezones)
  if [[ $guess != *$'\n'* ]]; then
    # geo.omarchy.org and install media can name a backward-compatible zone like
    # Asia/Calcutta, which leads the list as the zone it links to.
    target=$(awk -v tz="$guess" '$1 == "L" && $3 == tz { print $2; exit }' /usr/share/zoneinfo/tzdata.zi)
    lead=$(awk -F '\t' -v tz="$guess" -v target="$target" '$2 == tz { exact = $0 } $2 == target { linked = $0 } END { print exact ? exact : linked }' <<<"$rows")
  fi
  # With no guess the list has, Enter takes UTC and not its first city.
  lead=${lead:-UTC$'\t'UTC}
  rows=$(printf '%s\n' "$lead"; grep -vxF -- "$lead" <<<"$rows")

  # Fuzzy matching ranks "Eastern" as Toronto, Western Sahara, New York. Exact
  # matching keeps the list's order. A search that finds nothing returns nothing,
  # so ask again.
  while [[ -z $timezone ]]; do
    label=$(gum filter --no-fuzzy --height 10 --header "$(omarchy_form_text setupForm.timezoneHeader)" \
      --placeholder "$(omarchy_form_text setupForm.timezonePlaceholder)" <<<"$(cut -f 1 <<<"$rows")") && status=0 || status=$?
    ((status == 0)) || return $status

    timezone=$(awk -F '\t' -v label="$label" '$1 == label { print $2; exit }' <<<"$rows")
  done
}

# The answers in one table, and the question that ends the form: 0 they are
# right, 1 they are to be changed (or Esc), 130 Ctrl+C. gum table ignores gum's
# padding, so the caller passes the indent its other widgets get.
omarchy_form_review() {
  local indent=${1:-}
  printf '%s\t%s\n' \
    "$(omarchy_form_text setupForm.reviewField)" "$(omarchy_form_text setupForm.reviewValue)" \
    "$(omarchy_form_text setupForm.reviewLanguage)" "$(omarchy_form_language_label "${language:-en}")" \
    "$(omarchy_form_text setupForm.reviewKeyboard)" "${keyboard_label:-$keyboard}" \
    "$(omarchy_form_text setupForm.reviewTimezone)" "$timezone" \
    "$(omarchy_form_text setupForm.reviewUsername)" "$username" \
    "$(omarchy_form_text setupForm.reviewPassword)" "$(printf "%${#password}s" | tr ' ' '*')" \
    "$(omarchy_form_text setupForm.reviewHostname)" "$hostname" |
    gum table -s $'\t' -p | sed "s/^/$indent/"

  echo
  gum confirm --affirmative "$(omarchy_form_text setupForm.reviewYes)" --negative "$(omarchy_form_text setupForm.reviewChange)" \
    "$(omarchy_form_text setupForm.reviewPrompt)"
}
