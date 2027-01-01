#!/bin/bash
# Security regression coverage for the Windows VM compose/mount boundary.

set -euo pipefail
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

# This machine may already have a USB device list. Compose assertions have to
# see an empty one, including after the mount-namespace re-exec below.
export OMARCHY_WINDOWS_USB_CONF="/tmp/omarchy-windows-usb-absent-$$.conf"
rm -f -- "$OMARCHY_WINDOWS_USB_CONF"

if [[ ${OMARCHY_WINDOWS_TEST_NAMESPACE:-0} != 1 ]]; then
  (
    architecture_tmp=$(mktemp -d)
    trap 'rm -rf "$architecture_tmp"' EXIT
    export OMARCHY_WINDOWS_DIR="$architecture_tmp"
    mkdir "$architecture_tmp/bin"
    printf '#!/bin/bash\nprintf "%%s\\n" "$TEST_MACHINE"\n' >"$architecture_tmp/bin/uname"
    chmod +x "$architecture_tmp/bin/uname"
    export PATH="$architecture_tmp/bin:$ROOT/bin:$PATH"
    export TEST_MACHINE=armv7l

    output=$("$ROOT/bin/omarchy-windows-vm" --help 2>&1) &&
      fail "Windows VM refuses CPUs without a native guest"
    [[ $output == *"needs an x86_64 or aarch64 machine"* ]] ||
      fail "Windows VM explains which host CPUs it supports" "$output"

    export TEST_MACHINE=aarch64
    export HOME="$architecture_tmp"
    vm="$ROOT/bin/omarchy-windows-vm"
    usage=$("$vm" --help)
    output=$("$vm" status --help) && [[ $output == "$usage" ]] || fail "status --help shows usage" "$output"
    output=$("$vm" launch -k -h) && [[ $output == "$usage" ]] || fail "launch finds help after -k" "$output"
    output=$("$vm" status -- --help) && fail "status intercepted help after --"
    [[ $output == "Windows VM not configured."* ]] || fail "status runs after --" "$output"
    pass "Windows VM subcommands honor help flags only before --"

    set -- help
    source "$ROOT/bin/omarchy-windows-vm" >/dev/null
    EXPECTED_STORAGE="$architecture_tmp/storage"
    EXPECTED_SHARED="$architecture_tmp/shared"

    write_compose_atomically 4G 2 64G alice test UTC
    [[ $(read_compose_value ARGUMENTS "$COMPOSE_FILE") == "-rtc base=localtime,clock=host -device usb-host,vendorid=0x091e,id=garmin_boot" ]] ||
      fail "Windows VM on aarch64 keeps Garmin and omits the x86 RTC option" \
        "$(read_compose_value ARGUMENTS "$COMPOSE_FILE")"
    if grep -q ich9 "$COMPOSE_FILE"; then
      fail "Windows VM on aarch64 added an ICH9 USB controller"
    fi

    export TEST_MACHINE=x86_64
    write_compose_atomically 4G 2 64G alice test UTC
    [[ $(read_compose_value ARGUMENTS "$COMPOSE_FILE") == "-rtc base=localtime,clock=host,driftfix=slew -device usb-host,vendorid=0x091e,id=garmin_boot" ]] ||
      fail "Windows VM on x86_64 keeps RTC drift correction and Garmin" \
        "$(read_compose_value ARGUMENTS "$COMPOSE_FILE")"
    if grep -q ich9 "$COMPOSE_FILE"; then
      fail "an empty USB config added an ICH9 USB controller"
    fi
  )
  pass "Windows VM writes architecture-specific RTC arguments for native guests"

  (
    usb_tmp=$(mktemp -d)
    trap 'rm -rf "$usb_tmp"' EXIT
    mkdir -p "$usb_tmp/win" "$usb_tmp/bin" "$usb_tmp/home"
    printf '#!/bin/bash\nprintf "%%s\\n" "$TEST_MACHINE"\n' >"$usb_tmp/bin/uname"
    chmod +x "$usb_tmp/bin/uname"
    export PATH="$usb_tmp/bin:$ROOT/bin:$PATH"
    export TEST_MACHINE=x86_64
    export OMARCHY_WINDOWS_DIR="$usb_tmp/win"
    export OMARCHY_WINDOWS_USB_CONF="$usb_tmp/windows-usb.conf"
    export HOME="$usb_tmp/home"
    set -- help
    source "$ROOT/bin/omarchy-windows-vm" >/dev/null
    EXPECTED_STORAGE="$usb_tmp/storage"
    EXPECTED_SHARED="$usb_tmp/shared"

    args_of() { read_compose_value ARGUMENTS "$COMPOSE_FILE"; }
    count_of() {
      local n
      n=$(grep -o -F "$1" <<<"$2" | wc -l)
      printf '%s\n' "$n"
    }

    cat >"$COMPOSE_FILE" <<'EOF'
services:
  windows:
    image: dockurr/windows
    container_name: omarchy-windows
    environment:
      VERSION: "11"
      RAM_SIZE: "8G"
      CPU_CORES: "2"
      DISK_SIZE: "64G"
      USERNAME: "user"
      PASSWORD: "not-the-real-secret"
      PROTECT: "Y"
      TZ: "America/Chicago"
      ARGUMENTS: "-rtc base=localtime,clock=host,driftfix=slew -device usb-tablet,id=tablet -device usb-host,vendorid=0x091e,id=garmin_boot"
    devices:
      - /dev/kvm
      - /dev/net/tun
    cap_add:
      - NET_ADMIN
    ports:
      - 127.0.0.1:8006:8006
      - 127.0.0.1:3389:3389/tcp
      - 127.0.0.1:3389:3389/udp
    volumes:
      - /var/lib/omarchy/windows/mounts/users/1000/storage:/storage
      - /var/lib/omarchy/windows/mounts/users/1000/shared:/shared
    restart: "no"
    stop_grace_period: 2m
EOF
    chmod 0640 "$COMPOSE_FILE"
    windows_usb_write_conf \
      "04f9:2201|ehci|brother_pte310bt|Brother PT-E310BT" \
      "04c5:128d|xhci|fujitsu_scanner|Fujitsu scanner"
    windows_usb_refresh_compose
    args=$(args_of)
    [[ $args == *"-rtc base=localtime,clock=host,driftfix=slew"* ]] || fail "USB refresh kept the RTC arguments" "$args"
    [[ $args == *"-device usb-tablet,id=tablet"* ]] || fail "USB refresh kept a non-passthrough USB device" "$args"
    [[ $args == *"-device usb-host,vendorid=0x091e,id=garmin_boot"* ]] || fail "USB refresh kept Garmin" "$args"
    (( $(count_of "ich9-usb-ehci1,id=ehci" "$args") == 1 )) || fail "USB refresh added one EHCI controller" "$args"
    [[ $args == *"ich9-usb-uhci1,id=uhci1,masterbus=ehci.0,firstport=0,multifunction=on,addr=1d.0"* ]] ||
      fail "USB refresh added the UHCI companions" "$args"
    [[ $args == *"-device usb-host,bus=ehci.0,vendorid=0x04f9,productid=0x2201,id=brother_pte310bt"* ]] ||
      fail "full-speed devices attach on ehci.0" "$args"
    [[ $args == *"-device usb-host,vendorid=0x04c5,productid=0x128d,id=fujitsu_scanner"* ]] ||
      fail "xhci devices keep the default controller" "$args"
    [[ $args != *"bus=ehci.0,vendorid=0x04c5"* && $args != *"bus=uhci1.0"* ]] ||
      fail "USB refresh put a device on a bus that does not exist" "$args"
    ehci_prefix=${args%%ich9-usb-ehci1,id=ehci*}
    bus_prefix=${args%%bus=ehci.0*}
    (( ${#ehci_prefix} < ${#bus_prefix} )) || fail "the EHCI controller is created before its devices" "$args"
    grep -qxF '      PASSWORD: "not-the-real-secret"' "$COMPOSE_FILE" || fail "USB refresh rewrote the VM password"
    grep -q 'Brother PT-E310BT' "$COMPOSE_FILE" && fail "USB refresh copied a device description into the compose file"
    (( $(count_of "/dev/bus/usb:/dev/bus/usb" "$(cat "$COMPOSE_FILE")") == 1 )) || fail "USB bus mount was not added once"
    (( $(count_of "189:*" "$(cat "$COMPOSE_FILE")") == 1 )) || fail "USB device cgroup rule was not added once"
    grep -q -- '- /run/udev:/run/udev:ro' "$COMPOSE_FILE" || fail "USB refresh did not mount udev for hotplug"
    cp "$COMPOSE_FILE" "$usb_tmp/once.yml"
    windows_usb_refresh_compose
    cmp -s "$COMPOSE_FILE" "$usb_tmp/once.yml" || fail "a second USB refresh changed the compose file"

    windows_usb_write_conf "04f9:2201|xhci|brother_pte310bt|Brother PT-E310BT"
    windows_usb_refresh_compose
    args=$(args_of)
    [[ $args != *ich9-usb-ehci1* && $args != *bus=ehci.0* && $args != *usb-ehci,id=ehci* ]] ||
      fail "dropping the last EHCI device left the controller behind" "$args"
    (( $(count_of "vendorid=0x04f9" "$args") == 1 )) || fail "mode change left both USB tokens" "$args"
    [[ $args == *"-device usb-host,vendorid=0x04f9,productid=0x2201,id=brother_pte310bt"* ]] ||
      fail "xhci mode omitted the bus" "$args"
    [[ $args == *"vendorid=0x091e,id=garmin_boot"* && $args == *"-rtc base=localtime,clock=host,driftfix=slew"* ]] ||
      fail "mode change dropped Garmin or the RTC arguments" "$args"

    windows_usb_write_conf
    windows_usb_refresh_compose
    args=$(args_of)
    [[ $args != *ich9-usb-ehci1* && $args != *0x04f9* && $args == *"vendorid=0x091e,id=garmin_boot"* ]] ||
      fail "an empty USB config did not return to Garmin only" "$args"

    printf '%s\n' \
      '# VID:PID|BUS_MODE|ID_PREFIX|DESCRIPTION' \
      'not-a-device' \
      '091e:4a1a|ehci|garmin_watch|Garmin watch' \
      '04f9:2201|ehci|brother_pte310bt|Brother PT-E310BT' \
      >"$WINDOWS_USB_CONF"
    windows_usb_refresh_compose
    args=$(args_of)
    (( $(count_of "vendorid=0x091e" "$args") == 1 )) || fail "a Garmin config line added a second QEMU token" "$args"
    [[ $args != *garmin_watch* && $args != *not-a-device* && $args == *brother_pte310bt* ]] ||
      fail "USB refresh emitted an invalid or Garmin config line" "$args"

    rules="$usb_tmp/99-omarchy-windows-usb.rules"
    units="$usb_tmp/units"
    windows_usb_write_rules "$rules"
    windows_usb_write_units "$units"
    head -n 3 "$rules" >"$usb_tmp/rules-head"
    cat >"$usb_tmp/rules-expected" <<'EOF'
# Automatically hotplug Garmin USB devices (vendor 091e) into the Omarchy Windows VM
ACTION=="add", SUBSYSTEM=="usb", ENV{DEVTYPE}=="usb_device", ENV{PRODUCT}=="91e/*", RUN+="/usr/bin/systemctl start --no-block omarchy-windows-usb@add-$env{BUSNUM}-$env{DEVNUM}.service"
ACTION=="remove", SUBSYSTEM=="usb", ENV{DEVTYPE}=="usb_device", ENV{PRODUCT}=="91e/*", RUN+="/usr/bin/systemctl start --no-block omarchy-windows-usb@remove-$env{BUSNUM}-$env{DEVNUM}.service"
EOF
    cmp -s "$usb_tmp/rules-head" "$usb_tmp/rules-expected" || fail "Garmin udev rules changed" "$(cat "$usb_tmp/rules-head")"
    grep -F 'ATTR{idVendor}=="091e"' "$rules" && fail "Garmin gained a second udev rule"
    grep -F 'ATTR{idVendor}=="04f9"' "$rules" >/dev/null || fail "configured devices did not get a udev rule"
    grep -F 'omarchy-windows-usb@add-04f9-2201-$env{BUSNUM}-$env{DEVNUM}' "$rules" >/dev/null ||
      fail "udev rule did not keep the bus and device literal"
    remove_line=$(grep 'remove-04f9-2201' "$rules")
    [[ $remove_line == *'ENV{PRODUCT}=="4f9/2201/*"'* && $remove_line != *ATTR* ]] ||
      fail "unplugging a configured device still depends on sysfs attributes" "$remove_line"
    grep -F 'SYMLINK+="omarchy-windows-usb-04f9-2201"' "$rules" >/dev/null || fail "udev rule did not name the device symlink"
    grep -q 'Brother' "$rules" && fail "udev rules copied the device description"
    grep -F 'ExecStart=/usr/bin/omarchy-windows-usb-hotplug %i' "$units/omarchy-windows-usb@.service" >/dev/null ||
      fail "USB hotplug unit does not start the packaged helper"
    grep -F 'ExecStart=/usr/bin/omarchy-windows-usb-hotplug watch' "$units/omarchy-windows-usb-prepare.service" >/dev/null ||
      fail "USB prepare unit does not watch for VM start"
    [[ $(stat -c '%a' "$rules" "$units/omarchy-windows-usb@.service" | sort -u) == 644 ]] ||
      fail "USB rules or units are not mode 0644"
    windows_usb_write_conf "00ab:0010|xhci|p|Pad controller"
    windows_usb_write_rules "$rules"
    remove_line=$(grep 'remove-00ab-0010' "$rules")
    [[ $remove_line == *'ENV{PRODUCT}=="ab/10/*"'* ]] ||
      fail "unplug rule kept leading zeros in the USB product id" "$remove_line"
    [[ $remove_line == *'omarchy-windows-usb@remove-00ab-0010-$env{BUSNUM}-$env{DEVNUM}'* ]] ||
      fail "unplug rule dropped the device instance" "$remove_line"
    [[ $remove_line != *ATTR* ]] || fail "unplug rule still reads sysfs attributes" "$remove_line"

    windows_usb_write_conf \
      "04c5:128d|xhci|fujitsu_scanner|Fujitsu scanner" \
      "04f9:2201|ehci|brother_pte310bt|Brother PT-E310BT"
    windows_usb_upsert 04f9 220 ehci brother "Brother" && fail "short USB pid accepted"
    windows_usb_upsert 04f9 2201 ohci brother "Brother" && fail "unknown USB mode accepted"
    windows_usb_upsert 04f9 2201 ehci ehci "Brother" && fail "reserved USB id ehci accepted"
    windows_usb_upsert 04f9 2201 ehci uhci1 "Brother" && fail "reserved USB id uhci1 accepted"
    windows_usb_upsert 04f9 2201 ehci garmin_boot "Brother" && fail "reserved USB id garmin_boot accepted"
    windows_usb_upsert 04f9 2201 ehci garmin_watch "Brother" && fail "reserved USB id garmin_* accepted"
    windows_usb_upsert 04f9 2201 ehci brother 'has|pipe' && fail "USB description with a pipe accepted"
    cp "$WINDOWS_USB_CONF" "$usb_tmp/conf.bak"
    windows_usb_upsert 04c5 128d xhci brother_pte310bt "Fujitsu scanner" && fail "duplicate USB id accepted"
    cmp -s "$WINDOWS_USB_CONF" "$usb_tmp/conf.bak" || fail "rejected USB id changed the config"
    windows_usb_upsert 04f9 2201 xhci label_printer "P-touch"
    windows_usb_read_conf loaded
    (( ${#loaded[@]} == 2 )) || fail "replacing a USB device duplicated it" "${loaded[*]}"
    [[ ${loaded[0]} == "04c5:128d|xhci|fujitsu_scanner|Fujitsu scanner" ]] || fail "USB replace reordered another device" "${loaded[0]}"
    [[ ${loaded[1]} == "04f9:2201|xhci|label_printer|P-touch" ]] || fail "USB replace did not update the same device" "${loaded[1]}"
    windows_usb_remove_record 04f9 2201
    windows_usb_read_conf loaded
    (( ${#loaded[@]} == 1 )) || fail "USB remove left the device configured"
    windows_usb_remove_record 04c5 128d
    windows_usb_read_conf loaded
    (( ${#loaded[@]} == 0 )) || fail "removing the last USB device left a record"
    grep -q 'VID:PID|BUS_MODE|ID_PREFIX|DESCRIPTION' "$WINDOWS_USB_CONF" || fail "empty USB config lost its header"

    export TEST_MACHINE=aarch64
    windows_usb_write_conf "04f9:2201|ehci|brother_pte310bt|Brother PT-E310BT"
    write_compose_atomically 4G 2 64G alice test UTC
    args=$(args_of)
    [[ $args == "-rtc base=localtime,clock=host -device usb-host,vendorid=0x091e,id=garmin_boot -device usb-host,vendorid=0x04f9,productid=0x2201,id=brother_pte310bt" ]] ||
      fail "aarch64 EHCI mode uses the default controller" "$args"
    [[ $args != *ich9* && $args != *bus=* ]] || fail "aarch64 compose named an x86 USB bus" "$args"

    export TEST_MACHINE=x86_64
    write_compose_atomically 4G 2 64G alice test UTC
    args=$(args_of)
    [[ $args == "-rtc base=localtime,clock=host,driftfix=slew -device usb-host,vendorid=0x091e,id=garmin_boot -device ich9-usb-ehci1,id=ehci,addr=1d.7 -device ich9-usb-uhci1,id=uhci1,masterbus=ehci.0,firstport=0,multifunction=on,addr=1d.0 -device ich9-usb-uhci2,id=uhci2,masterbus=ehci.0,firstport=2,addr=1d.1 -device ich9-usb-uhci3,id=uhci3,masterbus=ehci.0,firstport=4,addr=1d.2 -device usb-host,bus=ehci.0,vendorid=0x04f9,productid=0x2201,id=brother_pte310bt" ]] ||
      fail "a fresh VM install keeps the saved USB devices" "$args"

    missing=$("$ROOT/bin/omarchy-windows-usb-hotplug" add-ffff-0001-009-009 2>&1) ||
      fail "hotplug ignores a device that is not configured"
    [[ $missing == *"is not in"* ]] || fail "hotplug did not say the device is unconfigured" "$missing"
    help_out=$("$ROOT/bin/omarchy-windows-usb" --help)
    [[ $help_out == *"open the menu"* ]] || fail "USB command help does not mention the menu" "$help_out"

    docker() { return 1; }
    dc() { printf 'dc %s\n' "$*" >>"$usb_tmp/events"; }
    windows_usb_hotplug_bin() { printf '%s\n' "$usb_tmp/bin/hotplug-stub"; }
    cat >"$usb_tmp/bin/hotplug-stub" <<EOF
#!/bin/bash
printf '%s\n' "\$*" >>"$usb_tmp/events"
if [[ \$1 == list ]]; then
  cat "$usb_tmp/qemu-usb.txt"
fi
EOF
    chmod +x "$usb_tmp/bin/hotplug-stub"
    : >"$usb_tmp/qemu-usb.txt"
    : >"$usb_tmp/events"
    __priv_usb add 04f9 && fail "incomplete usb add accepted"
    cp "$WINDOWS_USB_CONF" "$usb_tmp/conf.bak"
    rc=0
    __priv_usb add 04f9 2201 ehci ehci "Brother" --restart no || rc=$?
    ((rc != 0)) || fail "an invalid USB id was reported as saved"
    cmp -s "$WINDOWS_USB_CONF" "$usb_tmp/conf.bak" || fail "a rejected USB id changed the config"
    rc=0
    __priv_usb remove 1111 2222 --restart no || rc=$?
    ((rc != 0)) || fail "removing an unconfigured USB device was reported as success"
    cmp -s "$WINDOWS_USB_CONF" "$usb_tmp/conf.bak" || fail "a rejected USB removal changed the config"
    __priv_usb sync --restart yes
    [[ ! -s $usb_tmp/events ]] || fail "usb sync recreated a VM that is not installed" "$(cat "$usb_tmp/events")"

    docker() {
      if [[ $1 == inspect && ${2:-} == --format ]]; then
        printf 'running\n'
        return 0
      fi
      [[ $1 == inspect ]] && return 0
      printf 'docker %s\n' "$*" >>"$usb_tmp/events"
      return 1
    }
    mkdir -p "$usb_tmp/sys/1-5" "$usb_tmp/sys/2-1"
    printf '04f9\n' >"$usb_tmp/sys/1-5/idVendor"
    printf '2201\n' >"$usb_tmp/sys/1-5/idProduct"
    printf '010\n' >"$usb_tmp/sys/1-5/busnum"
    printf '018\n' >"$usb_tmp/sys/1-5/devnum"
    printf '00\n' >"$usb_tmp/sys/1-5/bDeviceClass"
    printf '04c5\n' >"$usb_tmp/sys/2-1/idVendor"
    printf '128d\n' >"$usb_tmp/sys/2-1/idProduct"
    printf '2\n' >"$usb_tmp/sys/2-1/busnum"
    printf '4\n' >"$usb_tmp/sys/2-1/devnum"
    printf '00\n' >"$usb_tmp/sys/2-1/bDeviceClass"
    export OMARCHY_USB_SYSFS="$usb_tmp/sys"
    : >"$usb_tmp/events"
    cat >"$COMPOSE_FILE" <<'EOF'
services:
  windows:
    environment:
      PASSWORD: "not-the-real-secret"
      ARGUMENTS: "-rtc base=localtime,clock=host,driftfix=slew -device usb-host,vendorid=0x091e,id=garmin_boot"
    devices:
      - /dev/kvm
    volumes:
      - /storage:/storage
EOF
    windows_usb_write_conf "04f9:2201|ehci|brother_pte310bt|Brother PT-E310BT"
    notice=$(__priv_usb sync --restart no 2>&1)
    [[ $notice == *"Full-speed devices attach after the Windows VM is restarted."* ]] ||
      fail "adding EHCI to a running VM did not say a restart is required" "$notice"
    grep -qxF 'add-04f9-2201-010-018' "$usb_tmp/events" ||
      fail "a running VM did not hotplug the device that is plugged in but not attached" "$(cat "$usb_tmp/events")"
    if grep -q '^dc ' "$usb_tmp/events"; then
      fail "usb sync restarted the VM without being asked"
    fi
    grep -qxF '      PASSWORD: "not-the-real-secret"' "$COMPOSE_FILE" || fail "usb sync rewrote the VM password"

    printf '%s\n' '  Device 1.0, Speed 12 Mb/s, Product PT-E310BT, ID: brother_pte310bt' >"$usb_tmp/qemu-usb.txt"
    : >"$usb_tmp/events"
    __priv_usb sync --restart no
    if grep -q '^add-' "$usb_tmp/events" || grep -q '^detach ' "$usb_tmp/events"; then
      fail "sync reattached a USB device whose settings did not change" "$(cat "$usb_tmp/events")"
    fi
    grep -qxF list "$usb_tmp/events" || fail "sync did not ask which USB devices QEMU already has"

    : >"$usb_tmp/events"
    __priv_usb remove 04f9 2201 --restart no
    grep -qxF 'detach brother_pte310bt' "$usb_tmp/events" ||
      fail "removing a USB device left it attached to the running VM" "$(cat "$usb_tmp/events")"
    if grep -q '^add-' "$usb_tmp/events"; then
      fail "removing a USB device attached it again" "$(cat "$usb_tmp/events")"
    fi

    : >"$usb_tmp/qemu-usb.txt"
    : >"$usb_tmp/events"
    __priv_usb add 04f9 2201 ehci brother_pte310bt "Brother PT-E310BT" --restart no
    __priv_usb remove 04f9 2201 --restart no
    if grep -q '^detach ' "$usb_tmp/events"; then
      fail "removed a QEMU id that was not attached" "$(cat "$usb_tmp/events")"
    fi

    printf '%s\n' '  Device 1.0, Speed 12 Mb/s, Product PT-E310BT, ID: brother_pte310bt' >"$usb_tmp/qemu-usb.txt"
    : >"$usb_tmp/events"
    __priv_usb add 04f9 2201 ehci brother_pte310bt "Brother PT-E310BT" --restart no
    : >"$usb_tmp/events"
    __priv_usb add 04f9 2201 ehci p "P-touch" --restart no
    grep -qxF 'detach brother_pte310bt' "$usb_tmp/events" ||
      fail "renaming a USB id left the old QEMU device attached" "$(cat "$usb_tmp/events")"
    grep -qxF 'add-04f9-2201-010-018' "$usb_tmp/events" ||
      fail "renaming a USB id did not attach the new one" "$(cat "$usb_tmp/events")"

    printf '%s\n' '  Device 1.0, Speed 12 Mb/s, Product PT-E310BT, ID: p' >"$usb_tmp/qemu-usb.txt"
    : >"$usb_tmp/events"
    __priv_usb add 04c5 128d xhci fujitsu_scanner "Fujitsu scanner" --restart no
    grep -qxF 'add-04c5-128d-002-004' "$usb_tmp/events" ||
      fail "a new USB device was not attached" "$(cat "$usb_tmp/events")"
    if grep -q '^add-04f9' "$usb_tmp/events" || grep -q '^detach ' "$usb_tmp/events"; then
      fail "adding a USB device reattached one that was already connected" "$(cat "$usb_tmp/events")"
    fi

    # info usb names the id. The following bus/dev lines are the qtree parent
    # of that same device, which sync has to compare with the saved mode.
    write_qemu() {
      local ident="$1" bus="$2"
      cat >"$usb_tmp/qemu-usb.txt" <<EOF
  Device 1.1, Port 1, Speed 12 Mb/s, Product PT-E310BT, ID: ${ident}
    bus: ${bus}
      type usb-bus
      dev: usb-host, id "${ident}"
EOF
    }

    windows_usb_write_conf "04f9:2201|xhci|brother_pte310bt|Brother PT-E310BT"
    write_qemu brother_pte310bt ehci.0
    : >"$usb_tmp/events"
    __priv_usb sync --restart no
    grep -qxF 'add-04f9-2201-010-018' "$usb_tmp/events" ||
      fail "sync left a device on EHCI after the config moved to xHCI" "$(cat "$usb_tmp/events")"
    if grep -q '^detach ' "$usb_tmp/events"; then
      fail "moving a device between controllers detached a different id" "$(cat "$usb_tmp/events")"
    fi

    write_qemu brother_pte310bt usb.0
    : >"$usb_tmp/events"
    __priv_usb sync --restart no
    if grep -q '^add-' "$usb_tmp/events" || grep -q '^detach ' "$usb_tmp/events"; then
      fail "sync reattached a device that was already on xHCI" "$(cat "$usb_tmp/events")"
    fi
    grep -qxF list "$usb_tmp/events" || fail "sync did not read the QEMU USB tree"

    windows_usb_write_conf "04f9:2201|ehci|brother_pte310bt|Brother PT-E310BT"
    write_qemu brother_pte310bt ehci.0
    : >"$usb_tmp/events"
    __priv_usb sync --restart no
    if grep -q '^add-' "$usb_tmp/events" || grep -q '^detach ' "$usb_tmp/events"; then
      fail "sync reattached a device that was already on EHCI" "$(cat "$usb_tmp/events")"
    fi

    write_qemu brother_pte310bt usb.0
    : >"$usb_tmp/events"
    __priv_usb sync --restart no
    grep -qxF 'add-04f9-2201-010-018' "$usb_tmp/events" ||
      fail "sync left a device on xHCI after the config moved to EHCI" "$(cat "$usb_tmp/events")"

    # The helper and uname disagree. A raw uname -m check would still see
    # x86_64 from TEST_MACHINE and demand ehci.0.
    omarchy-hw-x86() { return 1; }
    : >"$usb_tmp/events"
    __priv_usb sync --restart no
    if grep -q '^add-' "$usb_tmp/events" || grep -q '^detach ' "$usb_tmp/events"; then
      fail "an aarch64 sync moved a device that has only the default USB controller" "$(cat "$usb_tmp/events")"
    fi
    unset -f omarchy-hw-x86

    cat >"$usb_tmp/qemu-usb.txt" <<'EOF'
  Device 1.1, Port 1, Speed 12 Mb/s, Product Printer, ID: brother-printer
    bus: ehci.0
      type usb-bus
      dev: usb-host, id "brother-printer"
EOF
    windows_usb_write_conf "04f9:2201|ehci|brother|Brother printer"
    : >"$usb_tmp/events"
    __priv_usb sync --restart no
    grep -qxF 'add-04f9-2201-010-018' "$usb_tmp/events" ||
      fail "sync treated brother as the attached id brother-printer" "$(cat "$usb_tmp/events")"
    if grep -q '^detach ' "$usb_tmp/events"; then
      fail "sync detached brother-printer while adding brother" "$(cat "$usb_tmp/events")"
    fi

    cat >"$usb_tmp/qemu-usb.txt" <<'EOF'
  Device 1.1, Port 1, Speed 12 Mb/s, Product P, ID: p-
    bus: ehci.0
      type usb-bus
      dev: usb-host, id "p-"
EOF
    windows_usb_write_conf "04f9:2201|ehci|p-|P-touch"
    : >"$usb_tmp/events"
    __priv_usb sync --restart no
    if grep -q '^add-' "$usb_tmp/events" || grep -q '^detach ' "$usb_tmp/events"; then
      fail "sync missed an attached id that ends with a hyphen" "$(cat "$usb_tmp/events")"
    fi
    : >"$usb_tmp/events"
    __priv_usb remove 04f9 2201 --restart no
    grep -qxF 'detach p-' "$usb_tmp/events" ||
      fail "removing an id that ends with a hyphen left it attached" "$(cat "$usb_tmp/events")"

    chmod 640 "$COMPOSE_FILE"
    : >"$usb_tmp/events"
    rc=0
    notice=$(__priv_usb sync --restart yes 2>&1) || rc=$?
    ((rc != 0)) || fail "a USB restart skipped the VM start checks" "$notice"
    if grep -q '^dc ' "$usb_tmp/events"; then
      fail "a USB restart started Compose without pinning the VM disks" "$(cat "$usb_tmp/events")"
    fi
    [[ $notice == *"refusing duplicate or missing VM mounts"* ]] ||
      fail "a USB restart did not use the VM start path" "$notice"
    grep -qxF '      PASSWORD: "not-the-real-secret"' "$COMPOSE_FILE" || fail "usb restart rewrote the VM password"

    : >"$usb_tmp/events"
    __priv_down
    grep -qxF 'dc down' "$usb_tmp/events" || fail "stopping the VM did not go through Compose" "$(cat "$usb_tmp/events")"
    grep -qxF release "$usb_tmp/events" ||
      fail "stopping the VM did not return printers to Linux" "$(cat "$usb_tmp/events")"

    cat >"$COMPOSE_FILE" <<'EOF'
services:
  windows:
    environment:
      PASSWORD: "not-the-real-secret"
      ARGUMENTS: "-rtc base=localtime,clock=host,driftfix=slew -device usb-tablet,id=tablet"
    devices:
      - /dev/kvm
    volumes:
      - /storage:/storage
EOF
    docker() {
      if [[ $1 == inspect && ${2:-} == --format ]]; then
        printf 'running\n'
        return 0
      fi
      return 1
    }
    notice=$(windows_usb_prepare_stopped 2>&1)
    [[ $notice == *"Stop Windows and launch it again"* ]] ||
      fail "a running VM installed before USB support was not told to restart" "$notice"
    [[ $(read_compose_value ARGUMENTS "$COMPOSE_FILE") != *garmin_boot* ]] ||
      fail "a running VM was rewritten to add Garmin"
    docker() {
      if [[ $1 == inspect && ${2:-} == --format ]]; then
        printf 'exited\n'
        return 0
      fi
      return 1
    }
    windows_usb_prepare_stopped
    args=$(read_compose_value ARGUMENTS "$COMPOSE_FILE")
    [[ $args == *"-device usb-tablet,id=tablet"* && $args == *vendorid=0x091e,id=garmin_boot* ]] ||
      fail "a stopped VM installed before USB support did not gain Garmin" "$args"
    grep -q '/dev/bus/usb:/dev/bus/usb' "$COMPOSE_FILE" ||
      fail "a stopped VM installed before USB support did not gain the USB bus mount"
    grep -q '189:\*' "$COMPOSE_FILE" ||
      fail "a stopped VM installed before USB support did not gain the USB device rule"
    grep -qxF '      PASSWORD: "not-the-real-secret"' "$COMPOSE_FILE" ||
      fail "preparing an old VM rewrote its password"

    rm -f -- "$WINDOWS_USB_CONF"
    cat >"$COMPOSE_FILE" <<'EOF'
services:
  windows:
    environment:
      PASSWORD: "not-the-real-secret"
      ARGUMENTS: "-rtc base=localtime,clock=host,driftfix=slew -device usb-ehci,id=ehci -device usb-host,bus=ehci.0,vendorid=0x1234,productid=0x5678"
    devices:
      - /dev/kvm
    volumes:
      - /storage:/storage
EOF
    windows_usb_prepare_stopped
    args=$(read_compose_value ARGUMENTS "$COMPOSE_FILE")
    [[ $args == *"-device usb-ehci,id=ehci"* && $args == *"-device usb-host,bus=ehci.0,vendorid=0x1234,productid=0x5678"* && $args == *vendorid=0x091e,id=garmin_boot* ]] ||
      fail "upgrading an older VM without a saved USB list dropped hand-added passthrough" "$args"

    mkdir -p "$usb_tmp/lock"
    VM_LOCK_DIR="$usb_tmp/lock"
    docker_needs_sudo() { return 1; }
    compose_needs_security_migration() { return 1; }
    mounts_ready() { return 0; }
    priv_target() { printf '%s\n' /usr/bin/omarchy-windows-vm; }
    with_vm_lock() { printf 'direct %s\n' "$*" >>"$usb_tmp/priv-events"; }
    pkexec() { printf 'pkexec %s\n' "$*" >>"$usb_tmp/priv-events"; }

    cat >"$COMPOSE_FILE" <<'EOF'
services:
  windows:
    environment:
      PASSWORD: "not-the-real-secret"
      ARGUMENTS: "-rtc base=localtime,clock=host,driftfix=slew"
    devices:
      - /dev/kvm
    volumes:
      - /storage:/storage
EOF
    : >"$usb_tmp/priv-events"
    docker() {
      [[ $1 == inspect && ${2:-} == --format ]] && { printf 'exited\n'; return 0; }
      return 1
    }
    priv up
    priv up_wait
    grep -qxF 'pkexec /usr/bin/omarchy-windows-vm __priv up' "$usb_tmp/priv-events" ||
      fail "sudoless Docker did not elevate priv up to upgrade an older stopped VM" "$(cat "$usb_tmp/priv-events")"
    grep -qxF 'pkexec /usr/bin/omarchy-windows-vm __priv up_wait' "$usb_tmp/priv-events" ||
      fail "sudoless Docker did not elevate priv up_wait to upgrade an older stopped VM" "$(cat "$usb_tmp/priv-events")"

    : >"$usb_tmp/priv-events"
    docker() {
      [[ $1 == inspect && ${2:-} == --format ]] && { printf 'running\n'; return 0; }
      return 1
    }
    priv up_wait
    grep -qxF 'direct __priv_up_wait' "$usb_tmp/priv-events" ||
      fail "sudoless Docker elevated priv up_wait while an older VM was already running" "$(cat "$usb_tmp/priv-events")"

    windows_usb_refresh_compose
    : >"$usb_tmp/priv-events"
    docker() {
      [[ $1 == inspect && ${2:-} == --format ]] && { printf 'exited\n'; return 0; }
      return 1
    }
    priv up
    grep -qxF 'direct __priv_up' "$usb_tmp/priv-events" ||
      fail "sudoless Docker still elevated priv up after the compose gained USB access" "$(cat "$usb_tmp/priv-events")"
  )
  pass "Windows VM USB config preserves Garmin, secrets, and full-speed devices"

  (
    cli_tmp=$(mktemp -d)
    trap 'rm -rf "$cli_tmp"' EXIT
    mkdir -p "$cli_tmp/bin" "$cli_tmp/sys/1-5" "$cli_tmp/sys/1-5:1.0" "$cli_tmp/sys/usb2"
    for cmd in awk grep cat chmod rm dirname touch tr sed; do
      ln -s "$(command -v "$cmd")" "$cli_tmp/bin/$cmd"
    done
    # usbutils is not a base package. The picker has to work with lsusb absent.
    export PATH="$cli_tmp/bin"
    export OMARCHY_USB_SYSFS="$cli_tmp/sys"
    export OMARCHY_WINDOWS_USB_CONF="$cli_tmp/windows-usb.conf"
    # shellcheck disable=SC1091
    source "$ROOT/bin/omarchy-windows-usb"

    docker() { return 1; }
    ps_called=0
    ps() { ps_called=1; printf '%s\n' "qemu-system-aarch64 -machine virt"; }
    vm_running || fail "an aarch64 Windows VM was treated as stopped"
    ps() { ps_called=1; printf '%s\n' "qemu-system-x86_64 -machine q35"; }
    vm_running || fail "an x86_64 Windows VM was treated as stopped"
    ps() { ps_called=1; printf '%s\n' "sleep 30"; }
    vm_running && fail "a machine without the Windows VM looked like it was running"
    docker() {
      [[ $1 == inspect ]] || return 1
      printf 'running\n'
    }
    rm -f "$cli_tmp/ps_called"
    # ps sits on the left of a pipeline, so a variable set inside this
    # function never reaches the parent shell. A marker file does.
    ps() { touch "$cli_tmp/ps_called"; return 1; }
    vm_running || fail "docker already reported the Windows VM running"
    [[ ! -e $cli_tmp/ps_called ]] || fail "ps was consulted after docker reported the VM running"

    docker() { return 1; }
    ps() { printf '%s\n' "sleep 30"; }
    restart_err="$cli_tmp/restart.err"
    restart_out=$(ask_restart 2>"$restart_err")
    [[ $restart_out == no ]] || fail "the restart answer included the notice" "$restart_out"
    [[ $(<"$restart_err") == *"Windows VM is not running"* ]] ||
      fail "a stopped VM did not explain that the change waits for the next start" "$(<"$restart_err")"

    printf 'ff\n' >"$cli_tmp/sys/1-5:1.0/bInterfaceClass"
    printf '480\n' >"$cli_tmp/sys/1-5/speed"
    [[ $(recommend_mode "$cli_tmp/sys/1-5") == xhci ]] ||
      fail "a 480 Mbps device was sent to EHCI" "$(recommend_mode "$cli_tmp/sys/1-5")"
    printf '12\n' >"$cli_tmp/sys/1-5/speed"
    [[ $(recommend_mode "$cli_tmp/sys/1-5") == ehci ]] || fail "a 12 Mbps device was sent to xHCI"
    rm -f "$cli_tmp/sys/1-5/speed"
    [[ $(recommend_mode "$cli_tmp/sys/1-5") == xhci ]] || fail "a missing speed file was treated as full-speed"
    printf '07\n' >"$cli_tmp/sys/1-5:1.0/bInterfaceClass"
    printf '480\n' >"$cli_tmp/sys/1-5/speed"
    [[ $(recommend_mode "$cli_tmp/sys/1-5") == ehci ]] || fail "a printer interface was not kept on EHCI"

    printf '04f9\n' >"$cli_tmp/sys/1-5/idVendor"
    printf '2201\n' >"$cli_tmp/sys/1-5/idProduct"
    printf '10\n' >"$cli_tmp/sys/1-5/busnum"
    printf '18\n' >"$cli_tmp/sys/1-5/devnum"
    printf '00\n' >"$cli_tmp/sys/1-5/bDeviceClass"
    printf 'Brother\n' >"$cli_tmp/sys/1-5/manufacturer"
    printf 'PT-E310BT\n' >"$cli_tmp/sys/1-5/product"
    printf '1d6b\n' >"$cli_tmp/sys/usb2/idVendor"
    printf '0003\n' >"$cli_tmp/sys/usb2/idProduct"
    printf '2\n' >"$cli_tmp/sys/usb2/busnum"
    printf '1\n' >"$cli_tmp/sys/usb2/devnum"
    printf '09\n' >"$cli_tmp/sys/usb2/bDeviceClass"
    printf 'xHCI Host Controller\n' >"$cli_tmp/sys/usb2/product"
    listed=$(enumerate_usb)
    [[ $listed == *"04f9:2201	010	018	Brother PT-E310BT"* ]] ||
      fail "USB listing required lsusb" "$listed"
    if [[ $listed == *1d6b* ]]; then
      fail "USB listing included a root hub" "$listed"
    fi

    cat >"$cli_tmp/bin/lsusb" <<'EOF'
#!/bin/bash
echo "Bus 010 Device 018: ID 04f9:2201 Brother Industries, Ltd PT-E310BT"
echo "Bus 002 Device 001: ID 1d6b:0003 xHCI Host Controller"
EOF
    chmod +x "$cli_tmp/bin/lsusb"
    listed=$(enumerate_usb)
    [[ $listed == *"04f9:2201	010	018	Brother Industries, Ltd PT-E310BT"* ]] ||
      fail "USB bus 10 device 18 was read as octal" "$listed"
    if [[ $listed == *1d6b* || $listed == *008* ]]; then
      fail "USB listing kept a hub or an octal bus number" "$listed"
    fi

    cat >"$cli_tmp/vm-stub" <<EOF
#!/bin/bash
printf '%s\\n' "\$*" >"$cli_tmp/vm-args"
EOF
    chmod +x "$cli_tmp/vm-stub"
    VM_BIN="$cli_tmp/vm-stub"
    printf '1\n\n\n' | cmd_add >"$cli_tmp/add.out" 2>"$cli_tmp/add.err" ||
      fail "choosing a USB device aborted" "$(<"$cli_tmp/add.err")"
    [[ $(<"$cli_tmp/vm-args") == *" brother_pt_e310bt "* ]] ||
      fail "the suggested id ignored the sysfs manufacturer and product" "$(<"$cli_tmp/vm-args")"
    if [[ $(<"$cli_tmp/vm-args") == *brother_industries* ]]; then
      fail "the suggested id kept the long lsusb vendor string" "$(<"$cli_tmp/vm-args")"
    fi

    rm -f "$cli_tmp/sys/1-5/manufacturer"
    printf '1\n\n\n' | cmd_add >"$cli_tmp/add.out" 2>"$cli_tmp/add.err" ||
      fail "a missing manufacturer file aborted the USB picker" "$(<"$cli_tmp/add.err")"
    [[ $(<"$cli_tmp/vm-args") == *" pt_e310bt "* ]] ||
      fail "a missing manufacturer file ignored the product name" "$(<"$cli_tmp/vm-args")"

    rm -f "$cli_tmp/sys/1-5/product"
    printf '1\n\n\n' | cmd_add >"$cli_tmp/add.out" 2>"$cli_tmp/add.err" ||
      fail "missing sysfs names aborted the USB picker" "$(<"$cli_tmp/add.err")"
    [[ $(<"$cli_tmp/vm-args") == *" brother_industries_ltd_pt_e310b "* ]] ||
      fail "missing sysfs names did not fall back to the lsusb description" "$(<"$cli_tmp/vm-args")"

    cat >"$cli_tmp/bin/hotplug-list" <<'EOF'
#!/bin/bash
[[ $1 == list ]] || exit 1
cat <<'ROWS'
  Device 1.1, Port 1, Speed 12 Mb/s, Product Printer, ID: brother-printer
  Device 1.0, Port 1, Speed 12 Mb/s, Product P, ID: p-
ROWS
EOF
    chmod +x "$cli_tmp/bin/hotplug-list"
    HOTPLUG="$cli_tmp/bin/hotplug-list"
    printf '%s\n' \
      '04f9:2201|ehci|brother|Brother printer' \
      '04f9:2202|ehci|p-|P-touch' >"$OMARCHY_WINDOWS_USB_CONF"
    listed=$(cmd_list)
    [[ $(awk '$3 == "brother" { print $6 }' <<<"$listed") == absent ]] ||
      fail "list reported brother attached because brother-printer was" "$listed"
    [[ $(awk '$3 == "p-" { print $6 }' <<<"$listed") == attached ]] ||
      fail "list missed an attached id that ends with a hyphen" "$listed"
  )
  pass "Windows USB picker reads sysfs, speed, and both QEMU builds"

  (
    hot_tmp=$(mktemp -d)
    trap 'rm -rf "$hot_tmp"' EXIT
    mkdir -p "$hot_tmp/bin" "$hot_tmp/sys/1-5" "$hot_tmp/state" "$hot_tmp/dev/001"
    ln -s /dev/null "$hot_tmp/dev/001/005"
    printf '04f9\n' >"$hot_tmp/sys/1-5/idVendor"
    printf '2201\n' >"$hot_tmp/sys/1-5/idProduct"
    printf '1\n' >"$hot_tmp/sys/1-5/busnum"
    printf '5\n' >"$hot_tmp/sys/1-5/devnum"
    printf '00\n' >"$hot_tmp/sys/1-5/bDeviceClass"
    printf '#!/bin/bash\nprintf "%%s\\n" "$TEST_MACHINE"\n' >"$hot_tmp/bin/uname"
    chmod +x "$hot_tmp/bin/uname"
    export PATH="$hot_tmp/bin:$PATH"
    export TEST_MACHINE=x86_64
    export OMARCHY_WINDOWS_USB_CONF="$hot_tmp/windows-usb.conf"
    export OMARCHY_WINDOWS_USB_STATE="$hot_tmp/state"
    export OMARCHY_USB_SYSFS="$hot_tmp/sys"
    export OMARCHY_USB_DEV="$hot_tmp/dev"
    export OMARCHY_USB_DRIVERS="$hot_tmp/drivers"
    mkdir -p "$hot_tmp/drivers/usblp" "$hot_tmp/sys/1-5:1.0"
    ln -s "$hot_tmp/drivers/usblp" "$hot_tmp/sys/1-5:1.0/driver"
    : >"$hot_tmp/drivers/usblp/unbind"
    qlog="$hot_tmp/q.log"
    docker() {
      if [[ $1 == inspect ]]; then
        printf 'running\n'
        return 0
      fi
      printf '%s\n' "$*" >>"$qlog"
      return 0
    }
    sleep() { :; }
    # The helper and uname disagree on purpose. A raw uname -m check would
    # follow the kernel and pick the wrong USB controller.
    omarchy-hw-x86() { return 1; }
    # shellcheck disable=SC1091
    source "$ROOT/bin/omarchy-windows-usb-hotplug"
    printf '%s\n' '04f9:2201|ehci|p|Brother PT-E310BT' >"$OMARCHY_WINDOWS_USB_CONF"

    : >"$hot_tmp/drivers/usblp/unbind"
    : >"$qlog"
    docker() {
      if [[ $1 == inspect ]]; then
        printf 'exited\n'
        return 0
      fi
      printf '%s\n' "$*" >>"$qlog"
      return 0
    }
    managed_add 04f9 2201 001 005
    [[ ! -s $hot_tmp/drivers/usblp/unbind ]] ||
      fail "hotplug unbound usblp while the Windows VM was stopped" "$(<"$hot_tmp/drivers/usblp/unbind")"
    if grep -q 'device_add ' "$qlog"; then
      fail "hotplug attached a device while the Windows VM was stopped" "$(cat "$qlog")"
    fi
    prepare_usblp
    [[ ! -s $hot_tmp/drivers/usblp/unbind ]] ||
      fail "preparing USB unbound usblp while the Windows VM was stopped" "$(<"$hot_tmp/drivers/usblp/unbind")"

    docker() {
      if [[ $1 == inspect ]]; then
        printf 'running\n'
        return 0
      fi
      printf '%s\n' "$*" >>"$qlog"
      return 0
    }
    : >"$qlog"
    managed_add 04f9 2201 001 005
    add_line=$(grep 'device_add ' "$qlog")
    [[ $add_line == *"hostdevice=${hot_tmp}/dev/001/005,id=p"* ]] ||
      fail "a one-character USB id was not hotplugged" "$add_line"
    grep -qxF '1-5:1.0' "$hot_tmp/drivers/usblp/unbind" ||
      fail "a running VM did not release usblp" "$(<"$hot_tmp/drivers/usblp/unbind")"
    [[ $add_line != *'bus=ehci.0'* ]] ||
      fail "ARM hotplug still targeted ehci.0 while the platform helper said this is not x86" "$add_line"

    omarchy-hw-x86() { return 0; }
    export TEST_MACHINE=aarch64
    : >"$qlog"
    managed_add 04f9 2201 001 005
    add_line=$(grep 'device_add ' "$qlog")
    [[ $add_line == *"bus=ehci.0,hostdevice=${hot_tmp}/dev/001/005,id=p"* ]] ||
      fail "x86 hotplug left the EHCI bus off while uname reported aarch64" "$add_line"

    printf '%s\n' '04f9:2201|xhci|p|Brother PT-E310BT' >"$OMARCHY_WINDOWS_USB_CONF"
    : >"$qlog"
    managed_add 04f9 2201 001 005
    add_line=$(grep 'device_add ' "$qlog")
    [[ $add_line == *"device_add usb-host,hostdevice=${hot_tmp}/dev/001/005,id=p"* && $add_line != *bus=* ]] ||
      fail "xHCI hotplug named a USB bus" "$add_line"

    printf '%s\n' '04f9:2201|ehci|p|Brother PT-E310BT' >"$OMARCHY_WINDOWS_USB_CONF"
    : >"$qlog"
    managed_remove 04f9 2201
    remove_line=$(grep 'device_del ' "$qlog")
    [[ $remove_line == *'device_del p' && $remove_line != *'device_del p'[A-Za-z0-9_-]* ]] ||
      fail "unplugging did not detach the one-character id" "$remove_line"

    printf '%s\n' '04f9:2201|ehci|9|Not an id' >"$OMARCHY_WINDOWS_USB_CONF"
    : >"$qlog"
    managed_add 04f9 2201 001 005
    if grep -q 'device_add ' "$qlog"; then
      fail "a USB id that does not start with a letter was attached" "$(cat "$qlog")"
    fi

    qemu_info=""
    qemu_qtree=""
    docker() {
      if [[ $1 == inspect ]]; then
        printf 'running\n'
        return 0
      fi
      printf '%s\n' "$*" >>"$qlog"
      case "${!#}" in
        "info usb") printf '%s\n' "$qemu_info" ;;
        "info qtree") printf '%s\n' "$qemu_qtree" ;;
      esac
      return 0
    }
    printf '%s\n' '04f9:2201|ehci|brother|Brother printer' >"$OMARCHY_WINDOWS_USB_CONF"
    qemu_info='  Device 1.1, Port 1, Speed 12 Mb/s, Product Printer, ID: brother-printer'
    qemu_qtree='      dev: usb-host, id "brother-printer"'
    : >"$qlog"
    managed_add 04f9 2201 001 005
    if grep -Eq '(^|[[:space:]])device_del brother([[:space:]]|$)' "$qlog"; then
      fail "hotplug detached brother because brother-printer was attached" "$(cat "$qlog")"
    fi
    grep -q 'device_add usb-host,bus=ehci.0,hostdevice='"$hot_tmp"'/dev/001/005,id=brother' "$qlog" ||
      fail "hotplug did not attach brother while brother-printer was the other id" "$(cat "$qlog")"

    printf '%s\n' '04f9:2201|ehci|p-|P-touch' >"$OMARCHY_WINDOWS_USB_CONF"
    qemu_info='  Device 1.0, Port 1, Speed 12 Mb/s, Product P, ID: p-'
    qemu_qtree=""
    : >"$qlog"
    managed_add 04f9 2201 001 005
    grep -q 'device_del p-' "$qlog" ||
      fail "hotplug missed an attached id that ends with a hyphen" "$(cat "$qlog")"
    grep -q 'id=p-' "$qlog" ||
      fail "hotplug did not reattach an id that ends with a hyphen" "$(cat "$qlog")"

    printf '%s\n' '04f9:2201|ehci|brother_pte310bt|Brother PT-E310BT' >"$OMARCHY_WINDOWS_USB_CONF"
    qemu_info='  Device 1.0, Speed 12 Mb/s, Product PT-E310BT, ID: brother_pte310bt'
    qemu_qtree='    bus: usb.0
      dev: usb-host, id "brother_pte310bt"'
    : >"$qlog"
    : >"$hot_tmp/drivers/usblp/unbind"
    managed_add 04f9 2201 001 005 &&
      fail "hotplug tried EHCI while the running VM has no EHCI bus"
    if grep -q 'device_del ' "$qlog" || grep -q 'device_add ' "$qlog"; then
      fail "hotplug dropped a live device when EHCI was not loaded" "$(cat "$qlog")"
    fi
    [[ ! -s $hot_tmp/drivers/usblp/unbind ]] ||
      fail "hotplug unbound usblp when EHCI was not loaded" "$(<"$hot_tmp/drivers/usblp/unbind")"

    rm -f "$hot_tmp/sys/1-5:1.0/driver"
    printf '07\n' >"$hot_tmp/sys/1-5:1.0/bInterfaceClass"
    : >"$hot_tmp/drivers/usblp/bind"
    docker() {
      if [[ $1 == inspect ]]; then
        printf 'exited\n'
        return 0
      fi
      return 0
    }
    release_printers
    grep -qxF '1-5:1.0' "$hot_tmp/drivers/usblp/bind" ||
      fail "a stopped VM did not return the printer to usblp" "$(<"$hot_tmp/drivers/usblp/bind")"
    : >"$hot_tmp/drivers/usblp/bind"
    docker() {
      if [[ $1 == inspect ]]; then
        printf 'running\n'
        return 0
      fi
      return 0
    }
    release_printers
    [[ ! -s $hot_tmp/drivers/usblp/bind ]] ||
      fail "a running VM gave the printer back to Linux" "$(<"$hot_tmp/drivers/usblp/bind")"
  )
  pass "Windows USB hotplug follows the platform helper and one-character ids"
fi

# Bind mounts need CAP_SYS_ADMIN in a private mount namespace. Keep the
# caller's uid so the non-root development path is exercised.
if [[ ${OMARCHY_WINDOWS_TEST_NAMESPACE:-0} != 1 ]]; then
  if unshare --user --map-current-user --keep-caps --mount true 2>/dev/null; then
    exec env OMARCHY_WINDOWS_TEST_NAMESPACE=1 \
      unshare --user --map-current-user --keep-caps --mount --propagation private bash "$0"
  fi
  skip "unprivileged mount namespaces unavailable; skipping Windows VM mount runtime tests"
  exit 0
fi

TMPDIR=$(mktemp -d)
export OMARCHY_WINDOWS_DIR="$TMPDIR/win"
export HOME="$TMPDIR/home"
mkdir -p "$HOME"

PATH="$ROOT/bin:$PATH"

set -- help
source "$ROOT/bin/omarchy-windows-vm" >/dev/null 2>&1

host_usb_fingerprint() {
  local path
  for path in \
    /etc/udev/rules.d/99-omarchy-windows-usb.rules \
    /etc/systemd/system/omarchy-windows-usb@.service \
    /etc/systemd/system/omarchy-windows-usb-prepare.service \
    /etc/omarchy/windows-usb.conf
  do
    if [[ -e $path ]]; then
      sha256sum -- "$path"
    else
      printf 'absent %s\n' "$path"
    fi
  done
}
COMPOSE="$OMARCHY_WINDOWS_DIR/docker-compose.yml"

unmount_all() {
  local path
  resolve_caller >/dev/null 2>&1 || return 0
  for path in "$EXPECTED_SHARED" "$EXPECTED_STORAGE"; do
    while mountpoint -q -- "$path" 2>/dev/null; do umount -- "$path" || break; done
  done
}

cleanup() {
  set +e
  unmount_all
  rm -rf "$TMPDIR"
}
trap cleanup EXIT

write() { # RAM CORES DISK USER PASS TZ
  printf 'RAM=%s\nCORES=%s\nDISK=%s\nUSERNAME=%s\nPASSWORD=%s\nTZ=%s\n' \
    "$@" | __priv_write_compose
}

# Counted by this shell itself. A command substitution would read the table
# while this shell may still hold the write end of the substitution's pipe,
# which bash closes only after the fork, and count it one time in a few.
fd_count() {
  local fds=("/proc/$$/fd"/*)
  FD_COUNT=${#fds[@]}
}

reset_case() {
  unmount_all
  rm -rf "$OMARCHY_WINDOWS_DIR" "$HOME/.windows" "$HOME/Windows"
  mkdir -p "$HOME"
}

# Fixed protected anchors consume the pinned source inodes.
prepare_user_mount_sources
write 4G 2 64G alice s3cret Europe/Copenhagen
resolve_caller
[[ -f $COMPOSE ]] || fail "writer produced a compose file"
grep -q 'image: dockurr/windows' "$COMPOSE" || fail "image is pinned"
grep -q -- '- NET_ADMIN' "$COMPOSE" || fail "cap_add is pinned"
grep -q -- "- $EXPECTED_STORAGE:/storage" "$COMPOSE" || fail "storage uses the protected anchor"
grep -q -- "- $EXPECTED_SHARED:/shared" "$COMPOSE" || fail "shared uses the protected anchor"
grep -q 'PROTECT: "Y"' "$COMPOSE" || fail "web console is not password protected"
[[ ! -L $HOME/.windows && ! -L $HOME/Windows ]] || fail "fresh sources stay real directories"
[[ $(stat -Lc '%d:%i' "$HOME/.windows") == $(stat -Lc '%d:%i' "$EXPECTED_STORAGE") ]] || fail "storage bind did not pin source"
[[ $(stat -Lc '%d:%i' "$HOME/Windows") == $(stat -Lc '%d:%i' "$EXPECTED_SHARED") ]] || fail "shared bind did not pin source"
[[ $(stat -Lc '%a' "$EXPECTED_STORAGE") == 700 && $(stat -Lc '%a' "$EXPECTED_SHARED") == 700 ]] || fail "mount leaves are not private"
grep -q -- '- /:/' "$COMPOSE" && fail "compose contains host-root bind"
pass "writer emits fixed anchors bound to exact private source inodes"

# Input cannot widen a mount or compose field.
rm -f "$COMPOSE"
write 4G 2 64G 'x -v /:/h' p UTC 2>/dev/null && fail "malicious username accepted"
[[ ! -f $COMPOSE ]] || fail "bad input wrote compose"
printf 'RAM=4G\nCORES=2\nDISK=64G\nUSERNAME=ok\nPASSWORD=p\nTZ=UTC\nSTORAGE=/\nSHARED=/etc\n' | __priv_write_compose
grep -q -- "- $EXPECTED_STORAGE:/storage" "$COMPOSE" || fail "caller storage affected compose"
grep -q -- '- /:/storage' "$COMPOSE" && fail "host root accepted as storage"
write '4G; rm -rf /' 2 64G ok p UTC 2>/dev/null && fail "malicious RAM accepted"
pass "input cannot inject a host path or compose field"

tricky='p@$$w:rd$HOME"x\y'
write 8G 4 64G bob "$tricky" UTC
grep -q 'PASSWORD: ".*\$\$.*"' "$COMPOSE" || fail "dollar not escaped"
[[ $(unescape "$(read_compose_value PASSWORD "$COMPOSE")") == "$tricky" ]] || fail "password did not round-trip"
pass "password with quote, backslash, and dollar round-trips"

for action in write_compose up up_wait down status remove usb; do
  valid_priv_action "$action" || fail "known action rejected: $action"
done
for action in '/../evil/x' bogus 'up;rm' '' '__priv_up'; do
  valid_priv_action "$action" && fail "action whitelist accepted: [$action]"
done
pass "privileged action dispatch is allowlisted"

# A PATH symlink to bash must never become the pkexec target. Hide the packaged
# file from priv_target's stat checks to exercise the historical fallback.
attack_bin="$TMPDIR/attack-bin"
mkdir -p "$attack_bin"
ln -s /bin/bash "$attack_bin/omarchy-windows-vm"
printf 'printf exploited >"$TMPDIR/exploited"\n' >"$TMPDIR/__priv"
stat() {
  [[ ${!#} == /usr/bin/omarchy-windows-vm ]] && return 1
  command stat "$@"
}
PATH="$attack_bin:$PATH" priv_target >/dev/null 2>&1 && fail "PATH symlink became a privileged target"
unset -f stat
[[ ! -e $TMPDIR/exploited ]] || fail "attacker __priv script executed"
pass "pkexec target is only the canonical packaged regular file, never a PATH symlink"

# Legacy migration keeps directories and legitimate symlinks in place.
reset_case
external_shared="$TMPDIR/external-shared"
mkdir -m 0755 -p "$HOME/.windows" "$external_shared" "$HOME/.config/windows"
# dockur leaves an initially empty share setgid, which a numeric chmod keeps.
chmod 2777 "$external_shared"
ln -s "$external_shared" "$HOME/Windows"
touch "$HOME/.windows/existing-disk" "$external_shared/existing-shared-file"
LEGACY_COMPOSE_FILE="$HOME/.config/windows/docker-compose.yml"
COMPOSE_FILE="$COMPOSE"
cat >"$LEGACY_COMPOSE_FILE" <<'LEG'
services:
  windows:
    environment:
      RAM_SIZE: "16G"
      CPU_CORES: "6"
      DISK_SIZE: "128G"
      USERNAME: "legacyuser"
      PASSWORD: "legacy\\pa\"ss$$1"
      TZ: "America/New_York"
    volumes:
      - /./:/storage
      - /etc:/shared
LEG
priv() { local action=$1; shift; "__priv_$action" "$@"; }
migrate_legacy_compose
resolve_caller
[[ -f $COMPOSE ]] || fail "migration did not write compose"
grep -q 'USERNAME: "legacyuser"' "$COMPOSE" || fail "migration lost settings"
[[ $(read_credential PASSWORD) == 'legacy\pa"ss$1' ]] || fail "migration kept the legacy compose escaping in the RDP password"
[[ $(unescape "$(read_compose_value PASSWORD "$COMPOSE")") == 'legacy\pa"ss$1' ]] || fail "migration changed the guest password"
[[ -f $HOME/.windows/existing-disk && -f $external_shared/existing-shared-file ]] || fail "migration lost data"
[[ ! -L $HOME/.windows && $(readlink "$HOME/Windows") == "$external_shared" ]] || fail "migration consumed source path"
[[ $(stat -Lc '%a' "$HOME/.windows") == 700 && $(stat -Lc '%a' "$external_shared") == 700 ]] || fail "migration did not harden legacy directories"
grep -q -- '- /:/' "$COMPOSE" && fail "migration copied malicious storage"
grep -q -- '- /etc:/shared' "$COMPOSE" && fail "migration copied malicious share"
[[ ! -f $LEGACY_COMPOSE_FILE ]] || fail "migration left legacy compose"
pass "migration preserves data and symlinks while hardening permissions"

# Bring-up re-proves compose trust, cardinality, and mounted identities.
assert_mounts_safe || fail "verified sources rejected"
sed -i "s|$EXPECTED_SHARED:/shared|/etc:/shared|" "$COMPOSE"
assert_mounts_safe 2>/dev/null && fail "tampered host path accepted"
sed -i "s|/etc:/shared|$EXPECTED_SHARED:/shared|" "$COMPOSE"
printf '      - %s:/storage\n' "$EXPECTED_STORAGE" >>"$COMPOSE"
assert_mounts_safe 2>/dev/null && fail "duplicate destination accepted"
write 16G 6 128G legacyuser legacypass America/New_York
sed -i 's/PROTECT: "Y"/PROTECT: "N"/' "$COMPOSE"
assert_mounts_safe 2>/dev/null && fail "unprotected web console accepted"
sed -i 's/PROTECT: "N"/PROTECT: "Y"/' "$COMPOSE"
printf '      PROTECT: "N"\n' >>"$COMPOSE"
assert_mounts_safe 2>/dev/null && fail "duplicate web protection setting accepted"
sed -i '$d' "$COMPOSE"
chmod 0666 "$COMPOSE"
assert_mounts_safe 2>/dev/null && fail "writable compose accepted"
chmod 0640 "$COMPOSE"
pass "bring-up rejects tampered, duplicate, unprotected, and writable compose inputs"

# Both sources are pinned before a bind; bad symlinks stay untouched.
reset_case
mkdir -p "$HOME/.windows"
ln -s / "$HOME/Windows"
fd_count; before_fds=$FD_COUNT
prepare_user_mount_sources 2>/dev/null && fail "root symlink passed user preflight"
[[ -L $HOME/Windows && $(readlink "$HOME/Windows") == / ]] || fail "rejected symlink consumed"
printf 'RAM=4G\nCORES=2\nDISK=64G\nUSERNAME=x\nPASSWORD=p\nTZ=UTC\n' | __priv_write_compose 2>/dev/null && fail "root symlink passed privileged preflight"
resolve_caller
[[ $(mount_layer_count "$EXPECTED_STORAGE") == 0 && $(mount_layer_count "$EXPECTED_SHARED") == 0 ]] || fail "one source mounted before other failed"
fd_count; (( FD_COUNT == before_fds )) || fail "source preflight leaked FD"
find "$CALLER_DATA_ROOT" -name 'rejected-*' -print -quit | grep -q . && fail "source was quarantined"
pass "invalid second source leaves paths and anchors untouched and leaks no FD"

# Distinct caller-owned symlink targets are supported and remain links.
reset_case
external_storage="$TMPDIR/external-storage"
external_shared2="$TMPDIR/external-shared-2"
mkdir -p "$external_storage" "$external_shared2"
ln -s "$external_storage" "$HOME/.windows"
ln -s "$external_shared2" "$HOME/Windows"
prepare_user_mount_sources
write 4G 2 64G symlinked pw UTC
resolve_caller
[[ $(readlink "$HOME/.windows") == "$external_storage" && $(readlink "$HOME/Windows") == "$external_shared2" ]] || fail "writer replaced symlinks"
[[ $(stat -Lc '%d:%i' "$EXPECTED_STORAGE") == $(stat -Lc '%d:%i' "$external_storage") ]] || fail "symlink target not pinned"
pass "legitimate caller-owned symlinks remain in place"

# Reproduce the original post-validation race at the last possible moment:
# replace the familiar shared path with / only after the final guard returns,
# inside the mocked Docker Compose invocation. Compose must still consume the
# protected anchor bound to the inode that was validated earlier.
raced_shared="$HOME/Windows.before-race"
shared_id_before_race=$(stat -Lc '%d:%i' "$external_shared2")
race_ran=0
dc() {
  [[ $1 == up && ${2:-} == -d ]] || return 1
  mv -T -- "$HOME/Windows" "$raced_shared"
  ln -s / "$HOME/Windows"
  race_ran=1
  [[ $(get_mount_source /shared) == "$EXPECTED_SHARED" ]] || return 1
  [[ $(stat -Lc '%d:%i' "$EXPECTED_SHARED") == "$shared_id_before_race" ]] || return 1
}
__priv_up || fail "post-validation home-path swap changed the Docker mount source"
(( race_ran == 1 )) || fail "post-validation race hook did not run"
[[ -L $HOME/Windows && $(readlink "$HOME/Windows") == / ]] || fail "race did not replace the familiar shared path"
rm "$HOME/Windows"
mv -T -- "$raced_shared" "$HOME/Windows"
unset -f dc
pass "a post-validation path swap cannot redirect Docker away from the pinned shared inode"

# Run the same attack as a genuinely concurrent process. A successful bring-up
# deliberately waits inside the Docker boundary until the attacker has replaced
# the familiar path with /, then verifies that the real bind anchor still names
# the caller-owned directory that was pinned before the race.
reset_case
prepare_user_mount_sources
touch "$HOME/Windows/safe-marker"
write 4G 2 64G concurrent pw UTC
resolve_caller
concurrent_shared_id=$(stat -Lc '%d:%i' "$HOME/Windows")
host_root_id=$(stat -Lc '%d:%i' /)
race_source="$HOME/Windows.race-source"
race_stop="$TMPDIR/stop-concurrent-race"
race_swaps="$TMPDIR/concurrent-race-swaps"
(
  set +e
  while [[ ! -e $race_stop ]]; do
    if [[ -d $HOME/Windows && ! -L $HOME/Windows ]] && mv -T -- "$HOME/Windows" "$race_source" 2>/dev/null; then
      ln -s / "$HOME/Windows" 2>/dev/null || true
      printf x >>"$race_swaps"
      sleep 0.002
    fi
    if [[ -L $HOME/Windows ]]; then
      rm -f -- "$HOME/Windows"
      mv -T -- "$race_source" "$HOME/Windows" 2>/dev/null || true
      sleep 0.005
    fi
  done
) >/dev/null &
racer_pid=$!
concurrent_dc_calls=0
dc() {
  local attempt
  [[ $1 == up && ${2:-} == -d ]] || return 1
  for ((attempt = 0; attempt < 20000; attempt++)); do
    if [[ -L $HOME/Windows && $(readlink "$HOME/Windows" 2>/dev/null) == / ]]; then
      break
    fi
  done
  [[ -L $HOME/Windows && $(readlink "$HOME/Windows" 2>/dev/null) == / ]] || return 1
  ((concurrent_dc_calls++))
  [[ $(get_mount_source /shared) == "$EXPECTED_SHARED" ]] || return 1
  [[ $(stat -Lc '%d:%i' "$EXPECTED_SHARED") == "$concurrent_shared_id" ]] || return 1
  [[ $(stat -Lc '%d:%i' "$EXPECTED_SHARED") != "$host_root_id" ]] || return 1
  [[ -f $EXPECTED_SHARED/safe-marker ]]
}
for ((attempt = 0; attempt < 200; attempt++)); do
  if __priv_up 2>/dev/null; then break; fi
done
touch "$race_stop"
wait "$racer_pid"
unset -f dc
if [[ -L $HOME/Windows ]]; then rm -f -- "$HOME/Windows"; fi
if [[ ! -e $HOME/Windows && -d $race_source ]]; then mv -T -- "$race_source" "$HOME/Windows"; fi
[[ -s $race_swaps ]] || fail "concurrent attacker never swapped the shared path"
((concurrent_dc_calls > 0)) || fail "concurrent race never reached Docker while the familiar path named host root"
[[ $(stat -Lc '%d:%i' "$EXPECTED_SHARED") == "$concurrent_shared_id" ]] || fail "concurrent race changed the protected shared inode"
pass "a concurrent home-path swap cannot redirect Docker away from the pinned shared inode"

# Same-inode sources fail before mounting and close both descriptors.
reset_case
same="$TMPDIR/same-source"
mkdir -p "$same"
ln -s "$same" "$HOME/.windows"
ln -s "$same" "$HOME/Windows"
fd_count; before_fds=$FD_COUNT
prepare_user_mount_sources 2>/dev/null && fail "same source passed user preflight"
printf 'RAM=4G\nCORES=2\nDISK=64G\nUSERNAME=x\nPASSWORD=p\nTZ=UTC\n' | __priv_write_compose 2>/dev/null && fail "same source passed root preflight"
resolve_caller
[[ $(mount_layer_count "$EXPECTED_STORAGE") == 0 && $(mount_layer_count "$EXPECTED_SHARED") == 0 ]] || fail "same source left mount"
fd_count; (( FD_COUNT == before_fds )) || fail "same source leaked FDs"
pass "storage and shared must differ and failure closes FDs"

# Ancestor/descendant aliases are just as destructive as same-inode aliases:
# removal must never recurse from storage into shared (or accept the inverse).
reset_case
shared_inside="$TMPDIR/shared-inside-storage"
mkdir -p "$shared_inside/storage/shared"
ln -s "$shared_inside/storage" "$HOME/.windows"
ln -s "$shared_inside/storage/shared" "$HOME/Windows"
prepare_user_mount_sources
fd_count; before_fds=$FD_COUNT
write 4G 2 64G nested pw UTC 2>/dev/null && fail "shared-inside-storage sources were accepted"
resolve_caller
[[ $(mount_layer_count "$EXPECTED_STORAGE") == 0 && $(mount_layer_count "$EXPECTED_SHARED") == 0 ]] || fail "shared-inside-storage failure left a mount"
fd_count; (( FD_COUNT == before_fds )) || fail "shared-inside-storage failure leaked FDs"

reset_case
storage_inside="$TMPDIR/storage-inside-shared"
mkdir -p "$storage_inside/shared/storage"
ln -s "$storage_inside/shared/storage" "$HOME/.windows"
ln -s "$storage_inside/shared" "$HOME/Windows"
prepare_user_mount_sources
fd_count; before_fds=$FD_COUNT
write 4G 2 64G nested pw UTC 2>/dev/null && fail "storage-inside-shared sources were accepted"
resolve_caller
[[ $(mount_layer_count "$EXPECTED_STORAGE") == 0 && $(mount_layer_count "$EXPECTED_SHARED") == 0 ]] || fail "storage-inside-shared failure left a mount"
fd_count; (( FD_COUNT == before_fds )) || fail "storage-inside-shared failure leaked FDs"
pass "pinned-FD ancestry checks reject overlap in both directions before mounting"

# Exact bind-alias bypass regression: the shared FD's visible parent is the
# alias directory, but its inode is still reachable below storage.
reset_case
alias_under="$TMPDIR/bind-alias-under"
alias_shared="$TMPDIR/bind-alias-shared"
mkdir -p "$alias_under/storage/shared" "$alias_shared"
mount --no-canonicalize --bind "$alias_under/storage/shared" "$alias_shared"
ln -s "$alias_under/storage" "$HOME/.windows"
ln -s "$alias_shared" "$HOME/Windows"
prepare_user_mount_sources
fd_count; before_fds=$FD_COUNT
resolve_caller
open_mount_source "$LEGACY_STORAGE" storage
alias_storage_fd=$OPENED_MOUNT_FD
alias_storage_id=$OPENED_MOUNT_ID
open_mount_source "$LEGACY_SHARED" shared
alias_shared_fd=$OPENED_MOUNT_FD
pinned_dir_contains "$alias_storage_id" "$alias_shared_fd" && fail "bind-alias repro unexpectedly shared the underlying parent walk"
pinned_tree_contains "$alias_storage_fd" "$alias_shared_fd" || fail "tree-rooted discovery missed the bind-alias inode"
exec {alias_storage_fd}<&-
exec {alias_shared_fd}<&-
write 4G 2 64G alias pw UTC
resolve_caller
touch "$HOME/.windows/disk.img" "$HOME/Windows/keep.txt"
dc() { :; }
docker() { [[ $1 == inspect ]] && return 1; :; }
__priv_remove 2>/dev/null && fail "removal accepted a shared bind alias into storage"
[[ -f $HOME/.windows/disk.img && -f $HOME/Windows/keep.txt && -f $COMPOSE ]] || fail "bind-alias removal refusal changed state"
[[ $(mount_layer_count "$EXPECTED_STORAGE") == 1 && $(mount_layer_count "$EXPECTED_SHARED") == 1 ]] || fail "bind-alias removal refusal changed mounts"
fd_count; (( FD_COUNT == before_fds )) || fail "bind-alias removal refusal leaked FDs"
unmount_all
umount -- "$alias_shared"
pass "cheap startup permits a bind alias, but bounded removal discovery refuses it"

# A late writer failure rolls back both newly-created binds.
reset_case
prepare_user_mount_sources
mv() { return 1; }
write 4G 2 64G rollback pw UTC 2>/dev/null && fail "forced writer failure succeeded"
unset -f mv
resolve_caller
[[ $(mount_layer_count "$EXPECTED_STORAGE") == 0 && $(mount_layer_count "$EXPECTED_SHARED") == 0 ]] || fail "writer failure left binds"
[[ ! -f $COMPOSE ]] || fail "writer failure replaced compose"
pass "atomic writer failure rolls back both new bind mounts"

# Revalidate ancestry during removal: move the already-bound shared inode below
# storage, keep its familiar path as a symlink, and prove nothing is deleted.
reset_case
prepare_user_mount_sources
write 4G 2 64G moved pw UTC
touch "$HOME/.windows/disk.img" "$HOME/Windows/keep.txt"
mv "$HOME/Windows" "$HOME/.windows/moved-shared"
ln -s "$HOME/.windows/moved-shared" "$HOME/Windows"
dc() { :; }
docker() { [[ $1 == inspect ]] && return 1; :; }
__priv_remove 2>/dev/null && fail "removal accepted a shared inode moved below storage"
[[ -f $HOME/.windows/disk.img && -f $HOME/.windows/moved-shared/keep.txt && -f $COMPOSE ]] || fail "overlap rejection changed disk, shared data, or compose"
pass "removal revalidates pinned ancestry and leaves moved shared data untouched"

# Even when both familiar paths remain disjoint, a same-filesystem bind of the
# pinned shared inode introduced below storage must stop removal before change.
reset_case
prepare_user_mount_sources
write 4G 2 64G removal-alias pw UTC
touch "$HOME/.windows/disk.img" "$HOME/Windows/keep.txt"
mkdir "$HOME/.windows/shared-bind-alias"
mount --no-canonicalize --bind "$HOME/Windows" "$HOME/.windows/shared-bind-alias"
__priv_remove 2>/dev/null && fail "removal missed a shared bind alias introduced below storage"
[[ -f $HOME/.windows/disk.img && -f $HOME/Windows/keep.txt && -f $COMPOSE ]] || fail "removal bind-alias rejection changed state"
umount -- "$HOME/.windows/shared-bind-alias"
pass "removal tree discovery catches a shared alias not used by either home path"

# A direct alias on another filesystem is still visited by find -xdev at its
# mountpoint and must be rejected, while unrelated separate filesystems remain
# supported by the root suite.
reset_case
prepare_user_mount_sources
mount -t tmpfs -o uid="$(id -u)",gid="$(id -g)",mode=0700,size=8m crossdev-shared "$HOME/Windows"
touch "$HOME/Windows/keep.txt"
write 4G 2 64G crossdev-alias pw UTC
touch "$HOME/.windows/disk.img"
mkdir "$HOME/.windows/crossdev-shared-alias"
mount --no-canonicalize --bind "$HOME/Windows" "$HOME/.windows/crossdev-shared-alias"
__priv_remove 2>/dev/null && fail "removal missed a different-device shared alias below storage"
[[ -f $HOME/.windows/disk.img && -f $HOME/Windows/keep.txt && -f $COMPOSE ]] || fail "cross-device alias rejection changed state"
umount -- "$HOME/.windows/crossdev-shared-alias"
unmount_all
umount -- "$HOME/Windows"
pass "removal catches a direct different-filesystem shared alias at the xdev boundary"

# Recursive alias discovery is destructive-removal-only and bounded. A hung or
# failing scanner must fail closed before the disk, share, compose, or mounts
# are changed.
reset_case
prepare_user_mount_sources
write 4G 2 64G scan-failure pw UTC
touch "$HOME/.windows/disk.img" "$HOME/Windows/keep.txt"
scan_helper="$TMPDIR/tree-scan-helper"
saved_tree_scan_find=$TREE_SCAN_FIND
saved_tree_scan_timeout=$TREE_SCAN_TIMEOUT_SECONDS
saved_tree_scan_kill_after=$TREE_SCAN_KILL_AFTER_SECONDS
printf '#!/bin/bash\n/bin/sleep 10\n' >"$scan_helper"
chmod 0700 "$scan_helper"
TREE_SCAN_FIND=$scan_helper
TREE_SCAN_TIMEOUT_SECONDS=0.05
TREE_SCAN_KILL_AFTER_SECONDS=0.05
__priv_remove 2>/dev/null && fail "removal continued after its containment scan timed out"
[[ -f $HOME/.windows/disk.img && -f $HOME/Windows/keep.txt && -f $COMPOSE ]] || fail "timed-out containment scan changed state"
[[ $(mount_layer_count "$EXPECTED_STORAGE") == 1 && $(mount_layer_count "$EXPECTED_SHARED") == 1 ]] || fail "timed-out containment scan changed mounts"

printf '#!/bin/bash\nexit 42\n' >"$scan_helper"
__priv_remove 2>/dev/null && fail "removal continued after its containment scanner failed"
[[ -f $HOME/.windows/disk.img && -f $HOME/Windows/keep.txt && -f $COMPOSE ]] || fail "failed containment scan changed state"
[[ $(mount_layer_count "$EXPECTED_STORAGE") == 1 && $(mount_layer_count "$EXPECTED_SHARED") == 1 ]] || fail "failed containment scan changed mounts"
TREE_SCAN_FIND=$saved_tree_scan_find
TREE_SCAN_TIMEOUT_SECONDS=$saved_tree_scan_timeout
TREE_SCAN_KILL_AFTER_SECONDS=$saved_tree_scan_kill_after
pass "removal scan timeout and errors fail closed without changing VM state"

# Removal rejects stacks, then deletes disk only through verified binds.
reset_case
prepare_user_mount_sources
write 4G 2 64G remove pw UTC
resolve_caller
touch "$HOME/.windows/disk.img" "$HOME/Windows/keep.txt"
mount --no-canonicalize --bind "$HOME/.windows" "$EXPECTED_STORAGE"
dc() { :; }
docker() { [[ $1 == inspect ]] && return 1; :; }
__priv_remove 2>/dev/null && fail "removal accepted stacked storage mount"
[[ -f $HOME/.windows/disk.img && -f $HOME/Windows/keep.txt && -f $COMPOSE ]] || fail "rejected removal changed state"
umount -- "$EXPECTED_STORAGE"
dc() { return 1; }
usb_root="$TMPDIR/usb-system"
mkdir -p "$usb_root/udev/rules.d" "$usb_root/systemd/system"
printf 'RULE\n' >"$usb_root/udev/rules.d/99-omarchy-windows-usb.rules"
printf 'UNIT\n' >"$usb_root/systemd/system/omarchy-windows-usb@.service"
printf 'PREP\n' >"$usb_root/systemd/system/omarchy-windows-usb-prepare.service"
export OMARCHY_WINDOWS_USB_SYSTEM_ROOT="$usb_root"
host_before=$(host_usb_fingerprint)
__priv_remove 2>/dev/null && fail "removal deleted data after docker-compose down failed"
[[ -f $HOME/.windows/disk.img && -f $HOME/Windows/keep.txt && -f $COMPOSE ]] || fail "failed down changed data or compose"
[[ -f $usb_root/udev/rules.d/99-omarchy-windows-usb.rules ]] || fail "a failed removal deleted the USB udev rule"
[[ -f $usb_root/systemd/system/omarchy-windows-usb@.service ]] || fail "a failed removal deleted the USB hotplug unit"
[[ -f $usb_root/systemd/system/omarchy-windows-usb-prepare.service ]] || fail "a failed removal deleted the USB prepare unit"
dc() { :; }
__priv_remove
[[ ! -e $HOME/.windows/disk.img ]] || fail "removal preserved disk data"
[[ -e $HOME/Windows/keep.txt ]] || fail "removal deleted shared data"
[[ ! -f $COMPOSE ]] || fail "removal left compose"
[[ ! -e $usb_root/udev/rules.d/99-omarchy-windows-usb.rules ]] || fail "removing the VM left its USB udev rule"
[[ ! -e $usb_root/systemd/system/omarchy-windows-usb@.service ]] || fail "removing the VM left the USB hotplug unit"
[[ ! -e $usb_root/systemd/system/omarchy-windows-usb-prepare.service ]] || fail "removing the VM left the USB prepare unit"
[[ $(host_usb_fingerprint) == "$host_before" ]] || fail "removing a test VM changed the host USB files"
unset OMARCHY_WINDOWS_USB_SYSTEM_ROOT
resolve_caller
[[ $(mount_layer_count "$EXPECTED_STORAGE") == 0 && $(mount_layer_count "$EXPECTED_SHARED") == 0 ]] || fail "removal left binds"
pass "removal rejects stacks, deletes disk, and preserves shared files"

# Credentials replace a planted link rather than following it, and a failed
# atomic rename preserves the last complete private file.
credentials_dir="$TMPDIR/credentials"
CREDENTIALS_FILE="$credentials_dir/credentials"
credentials_victim="$TMPDIR/credentials-victim"
mkdir -m 0755 -p "$credentials_dir"
printf 'victim\n' >"$credentials_victim"
ln -s "$credentials_victim" "$CREDENTIALS_FILE"
write_credentials carol 'p=a$$w"x'
[[ -f $CREDENTIALS_FILE && ! -L $CREDENTIALS_FILE ]] || fail "credentials did not replace a planted symlink"
[[ $(stat -c '%a' "$credentials_dir") == 700 && $(stat -c '%a' "$CREDENTIALS_FILE") == 600 ]] || fail "credentials path is not private"
[[ $(cat "$credentials_victim") == victim ]] || fail "credentials write changed a symlink victim"
[[ $(read_credential USERNAME) == carol && $(read_credential PASSWORD) == 'p=a$$w"x' ]] || fail "credentials did not round-trip"
credentials_before=$(cat "$CREDENTIALS_FILE")
mv() { return 1; }
write_credentials changed replacement 2>/dev/null && fail "forced credentials rename failure succeeded"
unset -f mv
[[ $(cat "$CREDENTIALS_FILE") == "$credentials_before" ]] || fail "failed credentials rename replaced the live file"
! find "$credentials_dir" -name '.credentials.*' -print -quit | grep -q . || fail "failed credentials write left a temporary file"
pass "credentials are atomically replaced as a private regular file"

# Free-space accounting follows the real storage target.
reset_case
mkdir -p "$external_storage" "$HOME/Windows"
ln -s "$external_storage" "$HOME/.windows"
prepare_user_mount_sources
df_log="$TMPDIR/df-path"
df() {
  printf '%s\n' "${!#}" >"$df_log"
  printf 'Filesystem 1024-blocks Used Available Capacity Mounted on\nmock 104857600 0 94371840 0%% /mock\n'
}
[[ $(available_storage_gb) == 90 ]] || fail "free-space parsed wrong value"
unset -f df
[[ $(cat "$df_log") == "$external_storage" ]] || fail "free-space used home filesystem"
pass "disk-space checks follow the storage symlink target"
