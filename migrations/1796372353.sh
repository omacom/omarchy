echo "Install intel-lpmd wake-boost sleep hook on laptops using intel-lpmd"

omarchy-pkg-present intel-lpmd || exit 0

src="$OMARCHY_PATH/default/systemd/system-sleep/intel-lpmd-wake-boost"
dst=/usr/lib/systemd/system-sleep/intel-lpmd-wake-boost

if [[ -f $dst ]] && cmp -s "$src" "$dst"; then
  exit 0
fi

sudo install -Dm755 -o root -g root "$src" "$dst"
