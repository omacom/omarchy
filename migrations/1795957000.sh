echo "Replace GNOME Keyring with RoSec Secret Service"

if ! omarchy-pkg-present rosec-bin; then
  echo "Waiting for rosec-bin to be available from the Omarchy package repository"
  exit 75
fi

if ! rosec provider list 2>/dev/null | awk '$1 == "local" { found = 1 } END { exit !found }'; then
  rosec provider add local --yes
fi

if [[ -d $HOME/.local/share/keyrings ]] && compgen -G "$HOME/.local/share/keyrings/*.keyring" >/dev/null; then
  if ! omarchy-pkg-present rosec-provider-gnome-keyring-bin; then
    echo "Waiting for rosec-provider-gnome-keyring-bin to be available from the Omarchy package repository"
    exit 75
  fi
  if ! rosec provider list 2>/dev/null | awk '$1 == "legacy_gnome" { found = 1 } END { exit !found }'; then
    rosec provider add gnome-keyring --id legacy_gnome --yes
  fi
fi

rosec enable
omarchy-pkg-drop gnome-keyring
