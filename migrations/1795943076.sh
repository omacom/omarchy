echo "Ensure installed pacman signing keyrings are trusted"

(( EUID == 0 )) || [[ " $(id -nG) " == *" wheel "* ]] || exit 0

if (( EUID != 0 )) && ! sudo -n true 2>/dev/null && [[ ! -t 0 ]]; then
  echo "Waiting for sudo authorization to verify pacman signing keyrings. Run omarchy update as a wheel user."
  exit 75
fi

"$OMARCHY_PATH/bin/omarchy-update-keyring" --local
