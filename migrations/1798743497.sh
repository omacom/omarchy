echo "Install the model that lets Omi do quick commands by itself"

omarchy-pkg-missing omarchy-voice-commands || exit 0

if ! LC_ALL=C pacman -Si omarchy-voice-commands >/dev/null 2>&1; then
  echo "Waiting for omarchy-voice-commands to land in the configured repositories"
  exit 75
fi

omarchy-pkg-add omarchy-voice-commands
