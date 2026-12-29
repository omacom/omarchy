echo "Save the history of your Omarchy configs (omarchy dots)"

# Stands down quietly, with dots off, wherever they do not belong or cannot
# work. It exits 75 only while an update can still bring the newer mise it
# needs, so only then does this migration stay pending.
status=0
omarchy-dots-enable --auto || status=$?
if (( status == 75 )); then
  exit 75
elif (( status != 0 )); then
  echo "Omarchy dots stayed off; turn them on later with: omarchy dots enable"
fi
