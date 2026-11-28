#!/bin/bash

set -euo pipefail

source "$(dirname "${BASH_SOURCE[0]}")/base-test.sh"

# Reload this session's Hyprland, as a desktop does, even when run over ssh.
export HYPRLAND_INSTANCE_SIGNATURE=test

tmpdir=$(mktemp -d)
bg_pids=()
cleanup() {
  if (( ${#bg_pids[@]} > 0 )); then
    kill "${bg_pids[@]}" 2>/dev/null || true
    wait "${bg_pids[@]}" 2>/dev/null || true
  fi
  rm -rf "$tmpdir"
}
trap cleanup EXIT

stub_dir="$tmpdir/bin"
home_dir="$tmpdir/home"
state_home="$tmpdir/state"
toggles_dir="$state_home/omarchy/toggles/hypr"
mkdir -p "$stub_dir" "$home_dir"

for command in hyprctl omarchy-notification-send omarchy-restart-terminal omarchy-theme-set-foot omarchy-restart-btop; do
  printf '#!/bin/bash\nprintf "%%s\\n" "%s $*" >>"%s/commands.log"\n' "$command" "$tmpdir" >"$stub_dir/$command"
done
chmod +x "$stub_dir"/*

run() {
  HOME="$home_dir" XDG_RUNTIME_DIR="$tmpdir" XDG_STATE_HOME="$state_home" XDG_CONFIG_HOME="$home_dir/.config" OMARCHY_PATH="$ROOT" PATH="$stub_dir:$ROOT/bin:$PATH" "$@"
}

[[ $(run omarchy-hyprland-window-transparency) == "transparent" ]] || fail "windows start out transparent"
pass "windows start out transparent"

run omarchy-hyprland-window-transparency glassy
[[ $(run omarchy-hyprland-window-transparency) == "glassy" ]] || fail "glassy windows are reported"
cmp -s "$ROOT/default/hypr/toggles/window-glassy.lua" "$toggles_dir/window-glassy.lua" || fail "glassy windows are loaded after the theme"
grep -qx 'hyprctl reload' "$tmpdir/commands.log" || fail "new transparency reloads Hyprland"
grep -q '^omarchy-restart-btop ' "$tmpdir/commands.log" || fail "new transparency reloads running btop windows"
! grep -q '^omarchy-notification-send' "$tmpdir/commands.log" || fail "new transparency is shown, not announced"
pass "glassy windows override the theme"

run omarchy-hyprland-window-transparency opaque
[[ $(run omarchy-hyprland-window-transparency) == "opaque" ]] || fail "opaque windows are reported"
[[ ! -e $toggles_dir/window-glassy.lua ]] || fail "opaque windows replace glassy ones"
pass "opaque windows replace glassy ones"

run omarchy-hyprland-window-transparency transparent
[[ $(run omarchy-hyprland-window-transparency) == "transparent" ]] || fail "transparent windows are reported"
[[ ! -e $toggles_dir/window-opaque.lua ]] || fail "transparent windows drop the override"
pass "transparent windows drop the override"

if run omarchy-hyprland-window-transparency frosted 2>/dev/null; then
  fail "unknown transparency is refused"
fi
pass "unknown transparency is refused"

# A failed save keeps the transparency already chosen.
run omarchy-hyprland-window-transparency glassy
chmod a-w "$toggles_dir"
if run omarchy-hyprland-window-transparency opaque 2>/dev/null; then
  chmod u+w "$toggles_dir"
  fail "a failed save is reported"
fi
chmod u+w "$toggles_dir"
[[ $(run omarchy-hyprland-window-transparency) == "glassy" ]] || fail "a failed save keeps the transparency already chosen"
run omarchy-hyprland-window-transparency transparent
pass "a failed save keeps the transparency already chosen"

# GTK apps only ask Hyprland for blur under a CSS backdrop-filter, so glassy
# imports one into the user's gtk.css, leaving the rest of it alone.
gtk_css="$home_dir/.config/gtk-4.0/gtk.css"
mkdir -p "${gtk_css%/*}"
printf 'label { color: red; }\n' >"$gtk_css"
run omarchy-hyprland-window-transparency glassy
grep -qxF "@import url(\"file://$ROOT/default/gtk/glass.css\");" "$gtk_css" || fail "glassy GTK apps import the backdrop blur"
grep -qx 'label { color: red; }' "$gtk_css" || fail "glassy keeps the user's own GTK CSS"
run omarchy-hyprland-window-transparency glassy
(( $(grep -c 'omarchy-glass begin' "$gtk_css") == 1 )) || fail "glassy GTK apps import the backdrop blur once"
run omarchy-hyprland-window-transparency transparent
[[ $(<"$gtk_css") == 'label { color: red; }' ]] || fail "leaving glassy restores the user's GTK CSS"
printf 'label { color: red; }' >"$gtk_css"
run omarchy-hyprland-window-transparency glassy
run omarchy-hyprland-window-transparency transparent
[[ $(od -An -c "$gtk_css" | tr -d ' \n') == 'label{color:red;}' ]] || fail "leaving glassy restores GTK CSS without a final newline"

# A GTK config that cannot be written fails the change.
printf 'label { color: red; }\n' >"$gtk_css"
chmod a-w "$gtk_css"
: >"$tmpdir/commands.log"
if run omarchy-hyprland-window-transparency glassy 2>/dev/null; then
  chmod u+w "$gtk_css"
  fail "a GTK config that cannot be written fails the change"
fi
chmod u+w "$gtk_css"
[[ $(run omarchy-hyprland-window-transparency) == "transparent" ]] || fail "a failed change keeps the previous choice"
run omarchy-hyprland-window-transparency transparent
pass "glassy GTK apps get a backdrop blur, and leaving glassy takes it out"

# Glassy fades terminals with the window, so their theme files only ask for
# the blur behind them, and keep their own background solid.
theme_dir="$tmpdir/theme"
mkdir -p "$theme_dir"
printf '[colors.primary]\nbackground = "#000000"\n' >"$theme_dir/alacritty.toml"
printf '[colors-dark] # mine\nbackground=000000\n' >"$theme_dir/foot.ini"
printf 'background #000000\n' >"$theme_dir/kitty.conf"
printf 'background = #000000' >"$theme_dir/ghostty.conf"
printf 'theme[main_bg]="#102030"\n' >"$theme_dir/btop.theme"
cp -r "$theme_dir" "$tmpdir/theme-before"

run omarchy-hyprland-window-transparency glassy
run omarchy-theme-set-glass "$theme_dir"
run omarchy-theme-set-glass "$theme_dir"
grep -qx 'blur=yes' "$theme_dir/foot.ini" || fail "glassy foot asks for blur"
(( $(grep -c '^\[colors-dark\]' "$theme_dir/foot.ini") == 1 )) || fail "glassy foot joins the section the theme already has"
(( $(grep -c 'omarchy-glass begin' "$theme_dir/foot.ini") == 1 )) || fail "glassy terminals get the glass once"
! grep -q '^alpha' "$theme_dir/foot.ini" || fail "glassy foot keeps a solid background, as the window fades it"
grep -qx "gtk-custom-css = $ROOT/default/gtk/glass.css" "$theme_dir/ghostty.conf" || fail "glassy ghostty loads the GTK backdrop blur"
grep -qx 'background = #000000' "$theme_dir/ghostty.conf" || fail "glassy ends the line before its block"
! grep -q 'background-opacity' "$theme_dir/ghostty.conf" || fail "glassy ghostty keeps a solid background, as the window fades it"
for file in alacritty.toml kitty.conf btop.theme; do
  cmp -s "$tmpdir/theme-before/$file" "$theme_dir/$file" || fail "glassy leaves $file alone"
done
if command -v foot >/dev/null; then
  foot --check-config -c "$theme_dir/foot.ini" || fail "glassy foot config is valid"
fi
pass "glassy terminals ask for blur and leave their background to the window"

# A see-through background an earlier glassy gave a terminal would double up
# with the window fade, so it comes out.
printf '# omarchy-glass begin\n[window]\nopacity = 0.65\n# omarchy-glass end\n' >>"$theme_dir/alacritty.toml"
run omarchy-theme-set-glass "$theme_dir"
cmp -s "$tmpdir/theme-before/alacritty.toml" "$theme_dir/alacritty.toml" || fail "an earlier glassy background comes out"
pass "an earlier glassy background comes out"

# A file without a final newline gets one with the glass, and loses it again
# when the glass comes out, so leaving glassy restores every file byte for byte.
run omarchy-hyprland-window-transparency transparent
run omarchy-theme-set-glass "$theme_dir"
diff -r "$tmpdir/theme-before" "$theme_dir" || fail "leaving glassy restores the terminal files"
pass "leaving glassy restores the terminal files byte for byte"

# Symlinked gtk.css and theme files stay linked through glassy on and off.
dot_dir="$tmpdir/dotfiles"
mkdir -p "$dot_dir"
printf 'label { color: blue; }\n' >"$dot_dir/gtk.css"
printf '[colors-dark]\nbackground=000000\n' >"$dot_dir/foot.ini"
rm -f "$gtk_css" "$theme_dir/foot.ini"
ln -s "$dot_dir/gtk.css" "$gtk_css"
ln -s "$dot_dir/foot.ini" "$theme_dir/foot.ini"
run omarchy-hyprland-window-transparency glassy
run omarchy-theme-set-glass "$theme_dir"
[[ -L $gtk_css && -L $theme_dir/foot.ini ]] || fail "glassy keeps symlinked gtk.css and theme files linked"
grep -qx 'blur=yes' "$dot_dir/foot.ini" || fail "glassy writes through symlinked foot.ini"
run omarchy-hyprland-window-transparency transparent
run omarchy-theme-set-glass "$theme_dir"
[[ -L $gtk_css && -L $theme_dir/foot.ini ]] || fail "leaving glassy keeps symlinked gtk.css and theme files linked"
[[ $(<"$dot_dir/gtk.css") == 'label { color: blue; }' ]] || fail "leaving glassy restores symlinked gtk.css"
! grep -q 'omarchy-glass' "$dot_dir/foot.ini" || fail "leaving glassy cleans symlinked foot.ini"
pass "glassy preserves symlinked gtk.css and theme files"

# Running foot terminals take the theme's background alpha over OSC, so a
# change of transparency reaches them without a restart. script stands in for
# foot: its child sits on a real pty, and whatever reaches the pty lands in the
# typescript.
if command -v script >/dev/null; then
  foot_home="$tmpdir/foot-home"
  foot_theme="$foot_home/.local/state/omarchy/current/theme"
  mkdir -p "$foot_theme" "$tmpdir/foot-bin"
  printf 'background = "#102030"\nforeground = "#ffffff"\n' >"$foot_theme/colors.toml"
  printf '[colors-dark]\nbackground=102030\n' >"$foot_theme/foot.ini"

  script -qfc "sleep 30" "$tmpdir/typescript" >/dev/null 2>&1 &
  script_pid=$!
  bg_pids+=("$script_pid")
  for _ in {1..50}; do pgrep -P "$script_pid" >/dev/null && break; sleep 0.1; done

  # Only the foot lookup is faked; anything else goes to the real pgrep. Every
  # call is logged, since each one scans the whole process table.
  real_pgrep=$(command -v pgrep)
  printf '#!/bin/bash\necho "$*" >>%q\nif [[ $1 == "-x" && $2 == "foot" ]]; then echo %s; else exec %q "$@"; fi\n' "$tmpdir/pgrep.log" "$script_pid" "$real_pgrep" >"$tmpdir/foot-bin/pgrep"
  chmod +x "$tmpdir/foot-bin/pgrep"

  set_foot() {
    : >"$tmpdir/pgrep.log"
    HOME="$foot_home" PATH="$tmpdir/foot-bin:$ROOT/bin:$PATH" omarchy-theme-set-foot
    sleep 0.3
    # Reading tty-index from foot's own fdinfo needs only the initial pgrep;
    # a kernel without tty-index or CONFIG_PROC_CHILDREN needs a second scan.
    scans=1
    if ! grep -q '^tty-index:' "/proc/$script_pid/fdinfo"/* 2>/dev/null && [[ ! -e /proc/$script_pid/task/$script_pid/children ]]; then
      scans=2
    fi
    (( $(wc -l <"$tmpdir/pgrep.log") == scans )) || fail "a foot retint scans the processes once" "$(cat "$tmpdir/pgrep.log")"
  }

  set_foot
  grep -qF $'\e]11;[100]#102030' "$tmpdir/typescript" || fail "running foot terminals stay opaque without glass"
  printf '# omarchy-glass begin\n[colors-dark]\nalpha=0.65\nblur=yes\n# omarchy-glass end\n' >>"$foot_theme/foot.ini"
  set_foot
  grep -qF $'\e]11;[65]#102030' "$tmpdir/typescript" || fail "running foot terminals turn glassy"
  pass "running foot terminals take the theme's background alpha, found in one process scan"

  # A child that redirects stdin, stdout, and stderr away from the PTY cannot
  # be reached through child fds at all, exercising foot's /proc fdinfo path.
  script -qfc "exec </dev/null >$tmpdir/all-redir.log 2>&1; sleep 30" "$tmpdir/typescript-fdinfo" >/dev/null 2>&1 &
  fdinfo_pid=$!
  bg_pids+=("$fdinfo_pid")
  for _ in {1..50}; do
    fdinfo_child=$(pgrep -P "$fdinfo_pid" | head -1 || true)
    if [[ -n $fdinfo_child && -e $tmpdir/all-redir.log ]] && [[ $(readlink "/proc/$fdinfo_child/fd/0" 2>/dev/null || true) == "/dev/null" ]]; then
      break
    fi
    sleep 0.1
  done
  if grep -q '^tty-index:' "/proc/$fdinfo_pid/fdinfo"/* 2>/dev/null; then
    mkdir -p "$tmpdir/fdinfo-bin"
    printf '#!/bin/bash\nif [[ $1 == "-x" && $2 == "foot" ]]; then echo %s; else exec %q "$@"; fi\n' \
      "$fdinfo_pid" "$real_pgrep" >"$tmpdir/fdinfo-bin/pgrep"
    chmod +x "$tmpdir/fdinfo-bin/pgrep"
    printf 'background = "#304050"\nforeground = "#ffffff"\n' >"$foot_theme/colors.toml"
    HOME="$foot_home" PATH="$tmpdir/fdinfo-bin:$ROOT/bin:$PATH" omarchy-theme-set-foot
    sleep 0.3
    grep -qF '#304050' "$tmpdir/typescript-fdinfo" || fail "foot terminals retint via /proc fdinfo even when the child redirects stdin/stdout/stderr"
    pass "foot terminals retint via /proc fdinfo when the child redirects all stdio"
  else
    skip "foot terminals retint via /proc fdinfo: kernel does not expose tty-index"
  fi

  # A kernel without tty-index or CONFIG_PROC_CHILDREN falls back to pgrep -P
  # and child fds (checking fd/0 when a child like agy redirects fd/1 and fd/2).
  script -qfc "exec >$tmpdir/child.log 2>&1; sleep 30" "$tmpdir/typescript-redirected" >/dev/null 2>&1 &
  redir_pid=$!
  bg_pids+=("$redir_pid")
  for _ in {1..50}; do
    shell_pid=$(pgrep -P "$redir_pid" | head -1 || true)
    if [[ -n $shell_pid && -e $tmpdir/child.log ]] && [[ $(readlink "/proc/$shell_pid/fd/1" 2>/dev/null || true) == "$tmpdir/child.log" ]]; then
      break
    fi
    sleep 0.1
  done
  missing_pid=4194303
  if [[ ! -e /proc/$missing_pid ]]; then
    mkdir -p "$tmpdir/no-children-bin"
    printf '#!/bin/bash\nif [[ $1 == "-x" && $2 == "foot" ]]; then echo %s; elif [[ $1 == "-P" && $2 == %s ]]; then echo %s; else exit 1; fi\n' \
      "$missing_pid" "$missing_pid" "$shell_pid" >"$tmpdir/no-children-bin/pgrep"
    chmod +x "$tmpdir/no-children-bin/pgrep"
    printf 'background = "#203040"\nforeground = "#ffffff"\n' >"$foot_theme/colors.toml"
    HOME="$foot_home" PATH="$tmpdir/no-children-bin:$ROOT/bin:$PATH" omarchy-theme-set-foot
    sleep 0.3
    grep -qF '#203040' "$tmpdir/typescript-redirected" || fail "foot terminals retint via child-fd fallback when stdout/stderr are redirected"
    pass "foot terminals retint via child-fd fallback with redirected stdout/stderr"
  else
    skip "foot terminals retint without the kernel's children list: pid $missing_pid exists"
  fi
  kill "$script_pid" "$fdinfo_pid" "$redir_pid" 2>/dev/null || true
else
  skip "script is not installed"
fi

# Signal-based app reloaders must match exact process names (never substring
# pkill) and tolerate processes that are absent or exit mid-signal (exit 1).
sig_bin="$tmpdir/sig-bin"
sig_log="$tmpdir/pkill.log"
mkdir -p "$sig_bin"
cat >"$sig_bin/pgrep" <<'FAKE'
#!/bin/bash
exit 0
FAKE
cat >"$sig_bin/killall" <<'FAKE'
#!/bin/bash
exit 1
FAKE
cat >"$sig_bin/pkill" <<'FAKE'
#!/bin/bash
printf '%s\n' "$*" >>"$SIG_LOG"
exit 1
FAKE
chmod +x "$sig_bin/pgrep" "$sig_bin/killall" "$sig_bin/pkill"
for cmd in omarchy-restart-helix omarchy-restart-opencode omarchy-restart-terminal; do
  : >"$sig_log"
  HOME="$home_dir" SIG_LOG="$sig_log" PATH="$sig_bin:$ROOT/bin:$PATH" "$ROOT/bin/$cmd" ||
    fail "$cmd succeeds when no matching process is running or exits mid-signal"
  [[ -s $sig_log ]] || fail "$cmd invokes pkill directly"
  while IFS= read -r args; do
    [[ " $args " == *" -x "* ]] || fail "$cmd passes -x to pkill (got: $args)"
  done <"$sig_log"
done
pass "signal reloaders use exact pkill -x and tolerate absent/exiting processes"

# Per-window transparency (SUPER + BACKSPACE, +transparent tag) must override
# Opaque mode for both plain windows and default-transparent windows like
# terminals, while preserving Opaque, Transparent, and Glassy defaults.
if command -v lua >/dev/null; then
  eval_opacity_rules() {
    local mode="$1"
    local rule_state="$tmpdir/rules-$mode"
    local rule_toggles="$rule_state/omarchy/toggles/hypr"
    mkdir -p "$rule_toggles"
    if [[ $mode == "opaque" ]]; then
      cp "$ROOT/default/hypr/toggles/window-opaque.lua" "$rule_toggles/"
    elif [[ $mode == "glassy" ]]; then
      cp "$ROOT/default/hypr/toggles/window-glassy.lua" "$rule_toggles/"
    fi

    HOME="$home_dir" XDG_CONFIG_HOME="$home_dir/.config" XDG_STATE_HOME="$rule_state" OMARCHY_PATH="$ROOT" lua - <<'LUA'
package.path = os.getenv("OMARCHY_PATH") .. "/?.lua;" .. package.path

local rules = {}
local function proxy()
  return setmetatable({}, {
    __index = function(self, key)
      local value = proxy()
      rawset(self, key, value)
      return value
    end,
    __call = function()
      return {}
    end,
  })
end

hl = setmetatable({
  dsp = proxy(),
  plugin = proxy(),
  window_rule = function(rule) table.insert(rules, rule) end,
  workspace_rule = function() end,
  layer_rule = function() end,
  bind = function() end,
  config = function() end,
  env = function() end,
  monitor = function() end,
  gesture = function() end,
  animation = function() end,
  curve = function() end,
  exec_cmd = function() end,
  dispatch = function() end,
  on = function() end,
  timer = function() end,
  get_config = function() return nil end,
  get_active_window = function() return nil end,
}, {
  __index = function()
    return function()
      return {}
    end
  end,
})

require("default.hypr.helpers")
require("default.hypr.windows")
require("default.hypr.toggles")

local function class_matches(class, pattern)
  if pattern == ".*" then
    return true
  end
  if pattern:sub(1, 1) == "(" and pattern:sub(-1) == ")" then
    for alt in pattern:sub(2, -2):gmatch("[^|]+") do
      local lua_pat = alt:gsub("%%%.", "%%."):gsub("\\%.", "%%."):gsub("%[pP%]", "[pP]")
      if class:match("^" .. lua_pat .. "$") then
        return true
      end
    end
    return false
  end
  return class:match("^" .. pattern .. "$") ~= nil
end

local function eval_window(class, initial_tags)
  local tags = {}
  for _, tag in ipairs(initial_tags) do
    tags[tag] = true
  end
  local opacity = "1 1"
  for _, rule in ipairs(rules) do
    local match = rule.match or {}
    local ok = true
    if match.tag and not tags[match.tag] then
      ok = false
    end
    if match.class and not class_matches(class, match.class) then
      ok = false
    end
    if ok then
      if type(rule.tag) == "string" and rule.tag:sub(1, 1) == "+" then
        tags[rule.tag:sub(2)] = true
      end
      if rule.opacity then
        opacity = rule.opacity
      end
    end
  end
  return opacity
end

print("plain=" .. eval_window("chromium", {}))
print("plain_toggled=" .. eval_window("chromium", { "transparent" }))
print("terminal=" .. eval_window("foot", { "terminal" }))
print("terminal_toggled=" .. eval_window("foot", { "terminal", "transparent" }))
print("nautilus=" .. eval_window("org.gnome.Nautilus", {}))
print("nautilus_toggled=" .. eval_window("org.gnome.Nautilus", { "transparent" }))
LUA
  }

  opaque_rules=$(eval_opacity_rules opaque)
  [[ $opaque_rules == $'plain=1 1\nplain_toggled=0.985 0.96\nterminal=1 1\nterminal_toggled=0.985 0.96\nnautilus=1 1\nnautilus_toggled=0.985 0.96' ]] ||
    fail "per-window transparency overrides Opaque mode without affecting untoggled windows" "$opaque_rules"
  pass "per-window transparency overrides Opaque mode for plain and default-transparent windows"

  transparent_rules=$(eval_opacity_rules transparent)
  [[ $transparent_rules == $'plain=1 1\nplain_toggled=0.985 0.96\nterminal=0.985 0.96\nterminal_toggled=0.985 0.96\nnautilus=0.985 0.96\nnautilus_toggled=0.985 0.96' ]] ||
    fail "Transparent mode preserves default and toggled window opacity" "$transparent_rules"
  pass "Transparent mode preserves default and toggled window opacity"

  glassy_rules=$(eval_opacity_rules glassy)
  [[ $glassy_rules == $'plain=0.75 0.75\nplain_toggled=0.75 0.75\nterminal=0.75 0.75\nterminal_toggled=0.75 0.75\nnautilus=0.75 0.75\nnautilus_toggled=0.75 0.75' ]] ||
    fail "Glassy mode keeps all windows at 0.75 opacity even when tagged transparent" "$glassy_rules"
  pass "Glassy mode keeps all windows at 0.75 opacity even when tagged transparent"
else
  skip "lua is not installed"
fi

# omarchy-hyprland-window-transparency-toggle opts 1/1 windows into +transparent
# and toggles the opaque prop once the window has non-1 opacity.
toggle_bin="$tmpdir/toggle-bin"
toggle_log="$tmpdir/toggle.log"
mkdir -p "$toggle_bin"
cat >"$toggle_bin/hyprctl" <<'FAKE'
#!/bin/bash
if [[ $1 == "activewindow" && $2 == "-j" ]]; then
  printf '{"address":"0x1234"}\n'
elif [[ $1 == "getprop" && $3 == "opacity" ]]; then
  printf '%s\n' "$FAKE_OPACITY"
elif [[ $1 == "getprop" && $3 == "opacity_inactive" ]]; then
  printf '%s\n' "$FAKE_INACTIVE_OPACITY"
else
  printf '%s\n' "$*" >>"$TOGGLE_LOG"
fi
FAKE
chmod +x "$toggle_bin/hyprctl"

: >"$toggle_log"
FAKE_OPACITY=1 FAKE_INACTIVE_OPACITY=1 TOGGLE_LOG="$toggle_log" PATH="$toggle_bin:$ROOT/bin:$PATH" omarchy-hyprland-window-transparency-toggle
grep -Fq 'tag = "+transparent"' "$toggle_log" || fail "toggling a 1/1 window adds +transparent" "$(cat "$toggle_log")"
grep -Fq 'prop = "opaque", value = "false"' "$toggle_log" || fail "toggling a 1/1 window clears opaque" "$(cat "$toggle_log")"

: >"$toggle_log"
FAKE_OPACITY=0.985 FAKE_INACTIVE_OPACITY=0.96 TOGGLE_LOG="$toggle_log" PATH="$toggle_bin:$ROOT/bin:$PATH" omarchy-hyprland-window-transparency-toggle
grep -Fq 'prop = "opaque", value = "toggle"' "$toggle_log" || fail "toggling a transparent window flips opaque" "$(cat "$toggle_log")"
! grep -Fq '+transparent' "$toggle_log" || fail "toggling a transparent window does not re-tag it" "$(cat "$toggle_log")"
pass "window transparency toggle opts 1/1 windows into +transparent and flips opaque thereafter"
