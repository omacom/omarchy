echo "Replace GNOME Keyring with RoSec Secret Service"

packages=(rosec-bin)
has_legacy_keyrings=false
if [[ -d $HOME/.local/share/keyrings ]] && compgen -G "$HOME/.local/share/keyrings/*.keyring" >/dev/null; then
  has_legacy_keyrings=true
  packages+=(rosec-provider-gnome-keyring-bin)
fi

missing_packages=()
for package in "${packages[@]}"; do
  if ! omarchy-pkg-present "$package"; then
    if ! pacman -Si "$package" &>/dev/null; then
      echo "Waiting for $package to be available from the Omarchy package repository"
      exit 75
    fi
    missing_packages+=("$package")
  fi
done

if (( ${#missing_packages[@]} > 0 )); then
  omarchy-pkg-add "${missing_packages[@]}"
fi

if ! rosec provider list 2>/dev/null | awk '$1 == "local" { found = 1 } END { exit !found }'; then
  rosec provider add local --yes
fi

if [[ $has_legacy_keyrings == "true" ]]; then
  if ! rosec provider list 2>/dev/null | awk '$1 == "legacy_gnome" { found = 1 } END { exit !found }'; then
    rosec provider add gnome-keyring --id legacy_gnome --yes
  fi
fi

omarchy-theme-set-rosec
rosec enable
omarchy-pkg-drop gnome-keyring
