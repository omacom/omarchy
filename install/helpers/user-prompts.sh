# Prompts shared by omarchy-user-add, -password, -role and -delete, asked in
# the terminal they run in, or without one in the shell's menu, where how it
# went is said in a notification. Sourcing performs no setup.

# Passwords live in variables; never trace them.
set +x

user_say() {
  if [[ -t 0 ]]; then
    printf '%s\n' "${@: -2}" >&2
  else
    omarchy-notification-send "$@"
  fi
}

user_problem() {
  user_say -u critical -g 󰀅 "$@"
}

user_choose() {
  local prompt=$1
  shift
  if [[ -t 0 ]]; then
    gum choose --header "$prompt" "$@"
  else
    omarchy-menu-select "$prompt" "$@"
  fi
}

user_input() {
  if [[ -t 0 ]]; then
    gum input --header "$1" "${@:2}"
  else
    omarchy-menu-input "$@"
  fi
}

# Asks for a new password twice and prints it. The helper checks its length and
# that nobody else has it.
user_new_password() {
  local password confirmation
  password=$(user_input "$1" --password) || return 1
  confirmation=$(user_input "$(omarchy-i18n users.confirmPassword)" --password) || return 1
  if [[ $password != "$confirmation" ]]; then
    user_problem "$(omarchy-i18n users.mismatch)" "$(omarchy-i18n users.mismatchBody)"
    return 1
  fi
  printf '%s' "$password"
}

user_is_admin() {
  local groups
  groups=$(id -nG "$1" 2>/dev/null) || return 1
  [[ " $groups " == *" wheel "* ]]
}

# The account changes immediately, but sudo also needs wheel in this session.
user_can_manage() {
  [[ " $(id -nG) " == *" wheel "* ]] && user_is_admin "$(id -un)"
}

user_require_admin() {
  if ! user_can_manage; then
    user_problem "$(omarchy-i18n users.adminRequired)" "$(omarchy-i18n users.adminRequiredBody)"
    exit 1
  fi
}

user_require_exists() {
  local name=$1 failed_title=$2
  grep -qxF -- "$name" < <(omarchy-user-list) || {
    user_problem "$failed_title" "$(omarchy-i18n users.notFound "$name")"
    exit 1
  }
}

# Asks for the caller's own password and runs omarchy-user-helper with the
# arguments after $6, giving it the new password $1, or none. One notification
# with the glyph $2 says $3 meanwhile, and then $5 and $6, or $4 and why.
# An optional $USER_AUTH_PROMPT replaces the default "Your password" header and
# uses a wider graphical prompt so the account and action are not clipped.
user_helper() {
  local new=$1 glyph=$2 doing=$3 failed=$4 done=$5 body=$6 mine output id prompt
  local -a extra=()
  shift 6
  if [[ -n ${USER_AUTH_PROMPT:-} ]]; then
    prompt=$USER_AUTH_PROMPT
    [[ -t 0 ]] || extra=(--width 800)
  else
    prompt=$(omarchy-i18n users.yourPassword)
  fi
  mine=$(user_input "$prompt" --password "${extra[@]}") || return 1
  id=$(user_say -p -g "$glyph" "$doing" "$(omarchy-i18n users.working)")
  if output=$(user_as_root "$mine" "$new" "$@" 2>&1); then
    user_say ${id:+-r "$id"} -g "$glyph" "$done" "$body"
  else
    user_problem ${id:+-r "$id"} "$failed" "$(tail -n 1 <<<"$output")"
    return 1
  fi
}

# An administrator's password is tried alone first: after a typo sudo would try
# the lines after it too, and soon lock the account. For anyone else sudo
# doesn't ask. Away from the terminal, what sudo is granted here is this
# subshell's alone, and the terminal keeps its own.
user_as_root() {
  local mine=$1 new=$2
  shift 2
  if user_can_manage && ! printf '%s\n' "$mine" | setsid -w sudo -S -p '' -v; then
    omarchy-i18n users.wrongPassword
    return 1
  fi
  printf '%s\n' "$mine" "$mine" "$new" | setsid -w sudo -S -p '' omarchy-user-helper "$@"
}
