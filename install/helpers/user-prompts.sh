# Prompts shared by omarchy-user-add, -password and -delete, asked in the
# terminal they run in, or without one in the shell's menu, where how it went is
# said in a notification. Sourcing performs no setup.

# Passwords live in variables; never trace them.
set +x

user_say() {
  if [[ -t 0 ]]; then
    printf '%s\n' "$@" >&2
  else
    omarchy-notification-send -g 󰀄 "$@"
  fi
}

user_problem() {
  if [[ -t 0 ]]; then
    user_say "$@"
  else
    omarchy-notification-send -u critical -g 󰀄 "$@"
  fi
}

user_choose() {
  local prompt=$1
  shift
  if [[ -t 0 ]]; then
    gum choose --header "$prompt" "$@"
  else
    omarchy-menu-select "$prompt" "$@" -- --width 440
  fi
}

user_input() {
  if [[ -t 0 ]]; then
    gum input --header "$1" "${@:2}"
  else
    omarchy-menu-input "$1" "${@:2}" --width 440
  fi
}

# Asks for a new password twice and prints it. The helper checks its length and
# that nobody else has it.
user_new_password() {
  local password confirmation
  password=$(user_input "$1" --password) || return 1
  confirmation=$(user_input "$(omarchy-i18n users.confirmPassword)" --password) || return 1
  if [[ $password != "$confirmation" ]]; then
    user_problem "$(omarchy-i18n users.mismatch)"
    return 1
  fi
  printf '%s' "$password"
}

# Asks for the caller's own password, runs omarchy-user-helper with the
# arguments after $2, and says $1 when it worked or why it didn't. $2 is the new
# password, or empty. sudo takes the first line for itself, unless it asks for
# no password.
user_helper() {
  local done=$1 new=$2 mine output ask=()
  shift 2
  mine=$(user_input "$(omarchy-i18n users.yourPassword)" --password) || return 1
  user_say "$(omarchy-i18n users.working)"
  sudo -k -n true 2>/dev/null || ask=("$mine")
  if output=$(printf '%s\n' "${ask[@]}" "$mine" "$new" | sudo -k -S -p '' omarchy-user-helper "$@" 2>&1); then
    user_say "$done"
  else
    user_problem "$(omarchy-i18n users.notChanged)" "$(tail -n 1 <<<"$output")"
    return 1
  fi
}
