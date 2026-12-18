echo "Install and start VirtualBox guest utilities on x86 VirtualBox guests"

if omarchy-hw-x86 && omarchy-hw-virtualbox; then
  state=$(systemctl is-enabled vboxservice.service 2>/dev/null || true)
  case $state in
    masked | masked-runtime) exit 0 ;;
  esac

  if ! omarchy-pkg-present virtualbox-guest-utils-nox; then
    omarchy-pkg-add virtualbox-guest-utils
  fi

  if [[ $state != "enabled" ]] || ! systemctl is-active --quiet vboxservice.service; then
    sudo systemctl enable --now vboxservice.service
  fi
fi
