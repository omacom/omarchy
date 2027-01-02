echo "Install the voice Omi speaks English with"

omarchy-pkg-missing omarchy-voice || exit 0

if ! LC_ALL=C pacman -Si omarchy-voice >/dev/null 2>&1; then
  echo "Waiting for omarchy-voice to land in the configured repositories"
  exit 75
fi

omarchy-pkg-add omarchy-voice
