echo "Keep hibernation available across kernel updates where the boot loader allows"

grep -qs '^HOOKS+=(resume)$' /etc/mkinitcpio.conf.d/omarchy_resume.conf || exit 0

default=$OMARCHY_PATH/default
if [[ ! -f $default/libalpm/hooks/95-omarchy-hibernation-resume.hook ||
  ! -f $default/systemd/system-sleep/omarchy-hibernation-resume-kernel ||
  ! -f $default/systemd/system/omarchy-hibernation-reconcile.path ||
  ! -f $default/systemd/system/omarchy-hibernation-reconcile.service ||
  ! -x /usr/bin/omarchy-hibernation-kernel-reconcile || ! -x /usr/bin/omarchy-hibernation-resume-entry ]]; then
  echo "Waiting for the Omarchy package that ships the hibernation resume hooks" >&2
  exit 75
fi

# Write beside the destination, then rename, so an interrupted copy leaves the live file intact.
install_atomic() {
  local source=$1 destination=$2 mode=$3 stage

  stage=$(sudo mktemp -- "${destination%/*}/.${destination##*/}.XXXXXX") || return 1
  if sudo install -m"$mode" "$source" "$stage" && sudo mv -fT -- "$stage" "$destination"; then
    return 0
  else
    sudo rm -f -- "$stage"
    return 1
  fi
}

sudo mkdir -p /etc/pacman.d/hooks /etc/systemd/system
install_atomic "$default/systemd/system-sleep/omarchy-hibernation-resume-kernel" /usr/lib/systemd/system-sleep/omarchy-hibernation-resume-kernel 755
install_atomic "$default/systemd/system/omarchy-hibernation-reconcile.service" /etc/systemd/system/omarchy-hibernation-reconcile.service 644
install_atomic "$default/systemd/system/omarchy-hibernation-reconcile.path" /etc/systemd/system/omarchy-hibernation-reconcile.path 644
install_atomic "$default/libalpm/hooks/95-omarchy-hibernation-resume.hook" /etc/pacman.d/hooks/95-omarchy-hibernation-resume.hook 644

# The path unit watches /boot/limine.conf; follow the ESP when it is mounted elsewhere.
# /etc/default/limine is absent on systemd-boot installs.
esp=""
if [[ -f /etc/default/limine ]]; then
  esp=$(sed -n 's/^ESP_PATH=["'\'']\?\([^"'\'']*\).*/\1/p' /etc/default/limine | tail -1)
fi
if [[ -n $esp && $esp != /boot ]]; then
  dropin=$(mktemp)
  printf '[Path]\nPathChanged=\nPathChanged=%s/limine.conf\n' "$esp" >"$dropin"
  sudo mkdir -p /etc/systemd/system/omarchy-hibernation-reconcile.path.d
  install_atomic "$dropin" /etc/systemd/system/omarchy-hibernation-reconcile.path.d/esp.conf 644
  rm -f "$dropin"
fi

sudo systemctl enable --now omarchy-hibernation-reconcile.path
sudo /usr/bin/omarchy-hibernation-kernel-reconcile
