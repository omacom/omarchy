echo "Replace the theme's hex gum colors in the session environment with palette colors"

# Gum used to be styled from per-theme hex values that Hyprland exported at login,
# and uwsm carried them into the systemd user environment every app launches from.
# Gum now takes ANSI palette numbers from default/hypr/gum.lua. Until the next
# login, the running session would keep painting the login-time theme's hex
# colors, backgrounds included, so swap them out now.
systemctl --user show-environment >/dev/null 2>&1 || exit 0

stale=()
while IFS='=' read -r key value; do
  if [[ $key =~ ^(GUM_[A-Z_]+|FOREGROUND|BACKGROUND|BORDER_FOREGROUND|BORDER_BACKGROUND)$ && $value == "#"* ]]; then
    stale+=("$key")
  fi
done < <(systemctl --user show-environment)

if (( ${#stale[@]} > 0 )); then
  systemctl --user unset-environment "${stale[@]}"
fi

palette=()
while IFS=$'\t' read -r key value; do
  palette+=("$key=$value")
done < <(awk -F'"' '/^ *GUM_[A-Z_]+ = "[0-9]+",/ { gsub(/[ =]/, "", $1); print $1 "\t" $2 }' "$OMARCHY_PATH/default/hypr/gum.lua")

if (( ${#palette[@]} > 0 )); then
  systemctl --user set-environment "${palette[@]}"
fi
