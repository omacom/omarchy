echo "Install and enable intel-lpmd on Arrow Lake-H Intel laptops"

if ! omarchy-hw-intel || ! omarchy-battery-present; then
  exit 0
fi

cpu_model=$(grep -m1 "^model\s*:" /proc/cpuinfo 2>/dev/null | cut -d: -f2 | tr -d ' ')
if [[ $cpu_model != "197" ]]; then
  exit 0
fi

state=$(systemctl is-enabled intel_lpmd.service 2>/dev/null || true)
case $state in
  masked | masked-runtime) exit 0 ;;
esac

omarchy-pkg-add intel-lpmd

state=$(systemctl is-enabled intel_lpmd.service 2>/dev/null || true)
case $state in
  masked | masked-runtime) exit 0 ;;
  enabled | enabled-runtime)
    if ! systemctl is-active --quiet intel_lpmd.service 2>/dev/null; then
      sudo systemctl start intel_lpmd.service
    fi
    exit 0
    ;;
esac

sudo systemctl enable --now intel_lpmd.service
