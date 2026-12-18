echo "Identify foot to shell previews with TERM_PROGRAM"

foot_config="$HOME/.config/foot/foot.ini"

[[ -f $foot_config ]] || exit 0
grep -Eq '^[[:space:]]*TERM_PROGRAM[[:space:]]*=' "$foot_config" && exit 0

if grep -Eq '^[[:space:]]*\[environment\][[:space:]]*$' "$foot_config"; then
  sed --follow-symlinks -i '0,/^[[:space:]]*\[environment\][[:space:]]*$/s/^\([[:space:]]*\[environment\][[:space:]]*\)$/\1\nTERM_PROGRAM=foot/' "$foot_config"
else
  printf '\n[environment]\nTERM_PROGRAM=foot\n' >>"$foot_config"
fi
