echo "Save the history of your Omarchy configs (omarchy dots)"

# Stands down quietly when another dotfile manager keeps these files or when the
# user turned dots off; never stops the update. A mise that is too old exits
# 75, which leaves this migration pending until the newer mise lands.
status=0
omarchy-dots-enable --auto || status=$?
if (( status == 75 )); then
  exit 75
elif (( status != 0 )); then
  echo "Omarchy dots stayed off; turn them on later with: omarchy dots enable"
fi
