echo "Wake the MacBook Pro (Mid 2015) without a black screen when the lid opens"

# See install/hardware/apple/fix-resume-cpus.sh.
if ! omarchy-hw-match "MacBookPro11,4"; then
  exit 0
fi

hook=/usr/lib/systemd/system-sleep/apple-fast-resume
[[ -f $hook ]] && exit 0

source_hook="$OMARCHY_PATH/default/systemd/system-sleep/apple-fast-resume"
if [[ ! -f $source_hook ]]; then
  echo "Waiting for the omarchy-settings package that ships the MacBook Pro resume hook" >&2
  exit 75
fi

sudo install -Dm755 "$source_hook" "$hook"
