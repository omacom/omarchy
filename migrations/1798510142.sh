echo "Install the voice Omi speaks English with"

omarchy-pkg-missing omarchy-omi-voice || exit 0

if ! LC_ALL=C pacman -Si omarchy-omi-voice >/dev/null 2>&1; then
  echo "Waiting for omarchy-omi-voice to land in the configured repositories"
  exit 75
fi

omarchy-pkg-add omarchy-omi-voice
