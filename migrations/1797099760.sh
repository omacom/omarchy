echo "Disable spurious FPMCU USB wakeup on the Dell XPS 13 9345 Googlebook"

if ! omarchy-hw-aarch64-qualcomm ||
  ! omarchy-hw-match-device-tree "google,mica"; then
  exit 0
fi

sudo env PATH="$PATH" OMARCHY_PATH="$OMARCHY_PATH" bash -euo pipefail -c '
  source "$OMARCHY_PATH/install/hardware/dell/fix-dell-xps-13-googlebook-sleep.sh"
'
