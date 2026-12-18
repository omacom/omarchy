echo "Guard hibernation when updating the running kernel"

grep -qs '^HOOKS+=(resume)$' /etc/mkinitcpio.conf.d/omarchy_resume.conf || exit 0

hook=90-omarchy-hibernation-kernel.hook
if [[ ! -f $OMARCHY_PATH/default/libalpm/hooks/$hook || ! -x /usr/bin/omarchy-hibernation-kernel-guard ]]; then
  echo "Waiting for the Omarchy package that ships the kernel upgrade hook" >&2
  exit 75
fi

hooks=/etc/pacman.d/hooks
sudo mkdir -p "$hooks"
stage=$(sudo mktemp -- "$hooks/.$hook.XXXXXX")
trap 'sudo rm -f -- "$stage"' EXIT
sudo install -m644 "$OMARCHY_PATH/default/libalpm/hooks/$hook" "$stage"
sudo mv -fT -- "$stage" "$hooks/$hook"
trap - EXIT
sudo /usr/bin/omarchy-hibernation-kernel-guard --check-installed
