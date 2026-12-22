echo "Use deep sleep on the LG gram 14Z90P"

# See install/hardware/lg/fix-lg-gram-14z90p-sleep.sh. The leaf is idempotent and
# only writes a sleep.conf.d drop-in, so a rerun for a second user is a no-op.
if ! omarchy-hw-x86 || ! omarchy-hw-match "14Z90P"; then
  exit 0
fi

sudo env PATH="$PATH" OMARCHY_PATH="$OMARCHY_PATH" bash -euo pipefail -c '
  source "$OMARCHY_PATH/install/hardware/lg/fix-lg-gram-14z90p-sleep.sh"
'
