# Prompts shared by omarchy-user-add, -password and -delete, asked in the
# shell's menu. There is no terminal behind them, so how it went is said in a
# notification. Sourcing performs no setup.

# Passwords live in variables; never trace them.
set +x

user_problem() {
  omarchy-notification-send -u critical -g 󰀄 "$@"
}

user_choose() {
  local prompt=$1
  shift
  omarchy-menu-select "$prompt" "$@" -- --width 440
}

user_secret() {
  omarchy-menu-input "$1" --password --width 440
}

# Asks for a new password twice and prints it. The helper checks its length and
# that nobody else has it.
user_new_password() {
  local password confirmation
  password=$(user_secret "$1") || return 1
  confirmation=$(user_secret "$(omarchy-i18n users.confirmPassword)") || return 1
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
  mine=$(user_secret "$(omarchy-i18n users.yourPassword)") || return 1
  omarchy-notification-send --transient -g 󰀄 "$(omarchy-i18n users.working)"
  sudo -k -n true 2>/dev/null || ask=("$mine")
  if output=$(printf '%s\n' "${ask[@]}" "$mine" "$new" | sudo -k -S -p '' omarchy-user-helper "$@" 2>&1); then
    omarchy-notification-send -g 󰀄 "$done"
  else
    user_problem "$(omarchy-i18n users.notChanged)" "$(tail -n 1 <<<"$output")"
    return 1
  fi
}
