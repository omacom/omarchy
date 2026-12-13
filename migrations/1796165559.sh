echo "Switch NVIDIA 580xx machines on linux-omarchy from DKMS to prebuilt modules"

# linux-omarchy-nvidia-580xx ships the modules built and signed with each
# kernel, so kernel updates no longer compile them through DKMS. It only
# covers linux-omarchy, so a machine with another kernel installed stays on
# DKMS. A transient marker keeps a failed boot-image rebuild retryable without
# repeating rebuilds for other users on the same machine.
pending="/var/lib/omarchy/migrations/1796165559.rebuild"

if omarchy-pkg-present nvidia-580xx-dkms linux-omarchy &&
  [[ $(cat /usr/lib/modules/*/pkgbase 2>/dev/null | sort -u) == "linux-omarchy" ]]; then
  if ! info=$(LC_ALL=C pacman -Si linux-omarchy-nvidia-580xx 2>&1); then
    if [[ $info == "error: package 'linux-omarchy-nvidia-580xx' was not found" ]]; then
      echo "Waiting for linux-omarchy-nvidia-580xx to reach this machine's packages"
      exit 75
    fi
    printf '%s\n' "$info" >&2
    exit 1
  fi

  deps=$(awk '/^Depends On/{sub(/^[^:]*:[[:space:]]*/, ""); p=1; printf "%s ", $0; next} p && /^[[:space:]]/{printf "%s ", $0; next} {p=0}' <<<"$info")
  read -ra reqs <<<"$deps"
  if (( ! ${#reqs[@]} )) || [[ ${reqs[0]} == "None" ]]; then
    echo "Could not parse linux-omarchy-nvidia-580xx dependencies" >&2
    exit 1
  fi

  dep_err=$(mktemp)
  dep_rc=0
  LC_ALL=C pacman -T "${reqs[@]}" >/dev/null 2>"$dep_err" || dep_rc=$?
  if (( dep_rc == 127 )) && [[ ! -s $dep_err ]]; then
    rm -f "$dep_err"
    echo "Waiting for matching linux-omarchy-nvidia-580xx (${reqs[*]}) to reach this machine's packages"
    exit 75
  elif (( dep_rc != 0 )); then
    cat "$dep_err" >&2
    rm -f "$dep_err"
    exit "$dep_rc"
  fi
  rm -f "$dep_err"

  sudo install -Dm644 /dev/null "$pending"
  sudo pacman -S --noconfirm --ask 4 linux-omarchy-nvidia-580xx
  sudo omarchy-boot-rebuild linux-omarchy
  omarchy-state set reboot-required
  sudo rm -f "$pending"
elif [[ -e $pending ]] && omarchy-pkg-present linux-omarchy-nvidia-580xx linux-omarchy; then
  sudo omarchy-boot-rebuild linux-omarchy
  omarchy-state set reboot-required
  sudo rm -f "$pending"
fi
