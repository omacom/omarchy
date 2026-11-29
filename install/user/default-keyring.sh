# Configure RoSec as Omarchy's Secret Service implementation.
# Seed a writable local provider without entering or storing credentials;
# rosec-prompt requests the vault password when an application first needs it.
if ! rosec provider list 2>/dev/null | awk '$1 == "local" { found = 1 } END { exit !found }'; then
  rosec provider add local --yes
fi

if [[ -d $HOME/.local/share/keyrings ]] && compgen -G "$HOME/.local/share/keyrings/*.keyring" >/dev/null; then
  if ! rosec provider list 2>/dev/null | awk '$1 == "legacy_gnome" { found = 1 } END { exit !found }'; then
    rosec provider add gnome-keyring --id legacy_gnome --yes
  fi
fi

omarchy-theme-set-rosec
rosec enable
