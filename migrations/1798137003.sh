echo "Move /tmp from memory to disk"

moved=$(omarchy-apply-tmp)
[[ -z $moved ]] || omarchy-state set reboot-required
