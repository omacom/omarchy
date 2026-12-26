# Prompts shared by omarchy-user-add, -password and -delete, asked in the
# terminal they run in, or without one in the shell's menu, where how it went is
# said in a notification. Sourcing performs no setup.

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

# Asks for the caller's own password and runs omarchy-user-helper with the
# arguments after $6, giving it the new password $1, or none. One notification
# with the glyph $2 says $3 meanwhile, and then $5 and $6, or $4 and why. The
# first line is for sudo, which may not need it.
user_helper() {
  local new=$1 glyph=$2 doing=$3 failed=$4 done=$5 body=$6 mine output id
  shift 6
  mine=$(user_input "$(omarchy-i18n users.yourPassword)" --password) || return 1
  id=$(user_say -p -g "$glyph" "$doing" "$(omarchy-i18n users.working)")
  # Tried alone first: a typo would have sudo try the lines after it too, and
  # soon lock the account. Without wheel, sudo doesn't ask.
  if [[ " $(id -nG) " == *" wheel "* ]] && ! printf '%s\n' "$mine" | sudo -k -S -p '' true 2>/dev/null; then
    user_problem ${id:+-r "$id"} "$failed" "$(omarchy-i18n users.wrongPassword)"
    return 1
  elif output=$(printf '%s\n' "$mine" "$mine" "$new" | sudo -k -S -p '' omarchy-user-helper "$@" 2>&1); then
    user_say ${id:+-r "$id"} -g "$glyph" "$done" "$body"
  else
    user_problem ${id:+-r "$id"} "$failed" "$(tail -n 1 <<<"$output")"
    return 1
  fi
}
