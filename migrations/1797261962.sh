echo "Save the history of your Omarchy configs (omarchy dots)"

# Stands down quietly when another dotfile manager keeps these files, when the
# user turned dots off, or when mise was removed; never stops the update. A
# mise that is too old exits 75. An update brings a newer one only to a mise
# that a package owns, so only then does this migration stay pending; a mise
# the user installed some other way would keep it, and every later migration,
# waiting for good.
status=0
omarchy-dots-enable --auto || status=$?
if (( status == 75 )) && pacman -Qo "$(command -v mise)" &>/dev/null; then
  exit 75
elif (( status != 0 )); then
  echo "Omarchy dots stayed off; turn them on later with: omarchy dots enable"
fi
