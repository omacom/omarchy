#!/bin/bash
set -euo pipefail
source "$(dirname "$0")/base-test.sh"
require_command lua
test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT
mkdir -p "$test_tmp/bin" "$test_tmp/dmi"

# Execute the production Lua module, recording actual compositor calls.
# Use a file rather than stdin: Lua 5.5 may report stdin errors as success.
cat >"$test_tmp/check.lua" <<'LUA'
local module = arg[1]
local product_name = arg[2]
local product_family = arg[3]
local calls = {}
local real_open = io.open

local function set_dmi(name, family)
  local function write(path, value)
    local file = assert(real_open(path, "w"))
    file:write(value)
    file:close()
  end
  write(product_name, name)
  write(product_family, family)
end

io.open = function(path, mode)
  if path == "/sys/class/dmi/id/product_name" then return real_open(product_name, mode) end
  if path == "/sys/class/dmi/id/product_family" then return real_open(product_family, mode) end
  return real_open(path, mode)
end

local function load_defaults()
  calls = {}
  hl = {
    monitor = function(config) calls[#calls + 1] = { "monitor", config } end,
    device = function(config) calls[#calls + 1] = { "device", config } end
  }
  dofile(module)
end

set_dmi("ThinkPad X1\n", "ThinkPad\n")
load_defaults()
assert(#calls == 0, "other hardware must remain untouched")
hl.monitor({ output = "eDP-1", transform = 1 })
assert(#calls == 1, "other laptops must keep their own touch settings")

set_dmi("G1628-04\n", "")
load_defaults()
assert(#calls == 2)
assert(calls[1][1] == "monitor" and calls[1][2].output == "eDP-1" and calls[1][2].transform == 3)
assert(calls[2][1] == "device" and calls[2][2].name == "nvtk0603:00-0603:f001" and calls[2][2].transform == 3)

for transform = 0, 3 do
  calls = {}
  hl.monitor({ output = "eDP-1", transform = transform })
  assert(#calls == 2 and calls[2][1] == "device" and calls[2][2].transform == transform, "touch must follow panel rotation")
end
calls = {}
hl.monitor({ output = "DP-1", transform = 1 })
hl.monitor({ output = "eDP-1", scale = 2 })
assert(#calls == 2, "external rotation and scale must leave touch alone")

load_defaults()
assert(#calls == 2 and calls[1][2].transform == calls[2][2].transform, "reload must restore matching transforms")

set_dmi("Other\n", "gpd pocket 4\n")
load_defaults()
assert(#calls == 2, "product family match is case-insensitive")

set_dmi("GPD Pocket 4\n", "Other\n")
load_defaults()
assert(#calls == 2, "product name Pocket 4 match is case-insensitive")
LUA
lua "$test_tmp/check.lua" "$ROOT/default/hypr/gpd-pocket-4.lua" \
  "$test_tmp/dmi/lua-product-name" "$test_tmp/dmi/lua-product-family"
pass "production session defaults rotate monitor and touch together, survive reload and skip other hardware"

cat >"$test_tmp/bin/omarchy-hw-match" <<'SH'
#!/bin/bash
grep -qi "$1" "$OMARCHY_TEST_DMI/product_name" || grep -qi "$1" "$OMARCHY_TEST_DMI/product_family"
SH
chmod +x "$test_tmp/bin/omarchy-hw-match"
printf 'G1628-04\n' >"$test_tmp/dmi/product_name"
printf 'GPD Pocket 4\n' >"$test_tmp/dmi/product_family"
PATH="$test_tmp/bin:$PATH" OMARCHY_TEST_DMI="$test_tmp/dmi" "$ROOT/bin/omarchy-hw-gpd-pocket-4"
printf 'ThinkPad X1\n' >"$test_tmp/dmi/product_name"
printf 'ThinkPad\n' >"$test_tmp/dmi/product_family"
if PATH="$test_tmp/bin:$PATH" OMARCHY_TEST_DMI="$test_tmp/dmi" "$ROOT/bin/omarchy-hw-gpd-pocket-4"; then fail "detector accepts unrelated hardware"; fi
pass "real detector accepts GPD DMI and rejects unrelated machines"

# Execute the hardware leaf with a privileged filesystem view. The boot file
# cannot be found by an ordinary lookup, but sudo can access its backing file,
# modelling /boot mounted with fmask=0077,dmask=0077 without requiring root.
boot_file=$test_tmp/root-boot/limine.conf
hidden_boot_file=$test_tmp/unprivileged-boot/limine.conf
limine_defaults=$test_tmp/limine-defaults
mkdir -p "$test_tmp/root-boot"
omarchy-hw-gpd-pocket-4() { return 0; }
omarchy-boot-backend() { echo limine; }
printf 'ESP_PATH="%s"\n' "${hidden_boot_file%/*}" >"$limine_defaults"
sudo() {
  local command=$1
  shift
  local args=() arg
  for arg in "$@"; do
    if [[ $arg == "/etc/default/limine" ]]; then
      args+=("$limine_defaults")
    elif [[ $arg == "$hidden_boot_file" || $arg == "$hidden_boot_file".* ]]; then
      args+=("${arg/$hidden_boot_file/$boot_file}")
    else
      args+=("$arg")
    fi
  done
  case "$command" in
    test|grep|sed|stat|df|cat|cmp)
      command "$command" "${args[@]}"
      ;;
    cp)
      if [[ ${OMARCHY_TEST_FAIL_CP:-} == 1 ]]; then
        return 1
      fi
      command cp "${args[@]}"
      ;;
    mv|rm)
      command "$command" "${args[@]}"
      ;;
    sync) return 0 ;;
    tee) cat >/dev/null ;;
    mkdir|omarchy-boot-cmdline) return 0 ;;
    udevadm) return 1 ;;
    *) fail "unexpected privileged command: $command" ;;
  esac
}
run_hardware_leaf() {
  source "$ROOT/install/hardware/gpd-pocket-4.sh"
}
printf 'timeout: 5\n' > "$boot_file"
run_hardware_leaf
grep -qx 'interface_rotation: 90' "$boot_file" || fail "root-only boot config must receive Limine rotation"
[[ ! -e ${boot_file}.omarchy-gpd.new ]] || fail "successful setup must remove its staging file"
run_hardware_leaf
[[ $(grep -c '^interface_rotation:' "$boot_file") == 1 ]] || fail "repeated setup must not duplicate rotation"
printf 'interface_rotation: 180\ntimeout: 5\n' > "$boot_file"
run_hardware_leaf
grep -qx 'interface_rotation: 180' "$boot_file" || fail "setup must preserve an existing Limine rotation"
[[ $(grep -c '^interface_rotation:' "$boot_file") == 1 ]] || fail "existing rotation must not be duplicated"
printf 'timeout: 5\n' > "$boot_file"
export OMARCHY_TEST_FAIL_CP=1
if run_hardware_leaf; then fail "a failed staged write must not report success"; fi
unset OMARCHY_TEST_FAIL_CP
[[ $(<"$boot_file") == "timeout: 5" ]] || fail "a failed staged write must leave the live Limine config unchanged"
[[ ! -e ${boot_file}.omarchy-gpd.new ]] || fail "a failed staged write must clean up its staging file"
rm "$boot_file"
run_hardware_leaf
[[ ! -e $boot_file ]] || fail "setup must not create a missing Limine config"
pass "privileged Limine checks handle root-only boot, repeat runs, existing rotation, missing config and failed staging"
