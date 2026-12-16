echo "Install intel-lpmd wake-boost sleep hook on laptops with LP-E core confinement"

if ! omarchy-hw-intel || ! omarchy-battery-present; then
  exit 0
fi

cpu_model=$(grep -m1 "^model\s*:" /proc/cpuinfo 2>/dev/null | cut -d: -f2 | tr -d ' ')
if [[ ! $cpu_model =~ ^(189|197|204|213)$ ]]; then
  exit 0
fi

omarchy-pkg-present intel-lpmd || exit 0

src="$OMARCHY_PATH/default/systemd/system-sleep/omarchy-intel-lpmd-wake-boost"
dst=/usr/lib/systemd/system-sleep/omarchy-intel-lpmd-wake-boost

if [[ -f $dst && -x $dst ]] && cmp -s "$src" "$dst"; then
  exit 0
fi

sudo install -Dm755 -o root -g root "$src" "$dst"
