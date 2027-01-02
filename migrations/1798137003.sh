echo "Move /tmp from memory to disk"

(( EUID == 0 )) || [[ " $(id -nG) " == *" wheel "* ]] || exit 0

moved=$("$OMARCHY_PATH/bin/omarchy-apply-tmp")
if [[ -n $moved ]]; then
  echo "$moved"
  omarchy-state set reboot-required
fi
