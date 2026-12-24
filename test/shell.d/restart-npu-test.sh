#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
mkdir -p "$tmp/bin" "$tmp/remoteproc0" "$tmp/remoteproc7"
echo adsp > "$tmp/remoteproc0/name"
echo cdsp > "$tmp/remoteproc7/name"
echo running > "$tmp/remoteproc7/state"
touch "$tmp/fastrpc-cdsp" "$tmp/fastrpc-cdsp-secure"

# Use ordinary files so fuser checks real open descriptors without hardware.
sed -e "s|/sys/class/remoteproc/|$tmp/|g" -e "s|/dev/fastrpc-|$tmp/fastrpc-|g" \
  -e 's/-c \//-e \//g' -e 's/echo stop >/echo stop >>/' -e 's/echo start >/echo start >>/' \
  "$ROOT/bin/omarchy-restart-npu" > "$tmp/restart"
printf '#!/bin/bash\nexit 0\n' > "$tmp/bin/omarchy-hw-aarch64-qualcomm"
printf '#!/bin/bash\nexit 0\n' > "$tmp/bin/gum"
printf '#!/bin/bash\nexec "$@"\n' > "$tmp/bin/sudo"
cat > "$tmp/bin/udevadm" <<'SH'
#!/bin/bash
state="${0%/bin/udevadm}/remoteproc7/state"
[[ $(<"$state") == $'running\nstop\nstart' ]] || exit 1
echo running > "$state"
SH
chmod +x "$tmp/bin/"*
export PATH="$tmp/bin:$ROOT/bin:$PATH"

for device in "$tmp"/fastrpc-*; do
  if bash "$tmp/restart" 9<"$device"; then
    fail "NPU restart accepted a busy device"
  fi
  [[ $(<"$tmp/remoteproc7/state") == "running" ]] || fail "busy NPU was stopped"
done
pass "NPU restart protects secure and nonsecure clients"

bash "$tmp/restart" || fail "idle NPU did not restart"
[[ ! -e $tmp/remoteproc0/state ]] || fail "restart touched the audio DSP"
pass "NPU restart cycles only the named compute DSP"
