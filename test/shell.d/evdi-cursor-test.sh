#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

OMARCHY_EVDI_MODULE_PATH="$test_tmp" lua - <<'LUA' || fail "DisplayLink cursor defaults follow driver availability"
local path = os.getenv("ROOT") .. "/default/hypr/displaylink-cursor.lua"
local initstate = os.getenv("OMARCHY_EVDI_MODULE_PATH") .. "/initstate"
local events, software_cursors, reloads

local function load_config()
  events, software_cursors, reloads = {}, nil, 0
  hl = {
    config = function(config) software_cursors = config.cursor.no_hardware_cursors end,
    on = function(event, callback) events[event] = callback end,
    exec_cmd = function() reloads = reloads + 1 end,
  }
  dofile(path)
end

load_config()
events["hyprland.start"]()
events["monitor.added"]()
assert(software_cursors == nil and reloads == 0)

assert(io.open(initstate, "w")):close()
events["monitor.added"]()
events["monitor.added"]()
assert(reloads == 1)

load_config()
assert(software_cursors == true and reloads == 0)

assert(os.remove(initstate))
events["monitor.removed"]()
assert(reloads == 1)
load_config()
assert(software_cursors == nil)
LUA
pass "DisplayLink cursor defaults follow driver availability"
