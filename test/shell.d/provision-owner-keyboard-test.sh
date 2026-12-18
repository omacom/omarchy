#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

# First-boot setup's keyboard step. The owner types the disk password at boot in
# the layout /etc/vconsole.conf names, so a layout that did not load, did not
# persist, or does not read back must be asked for again before the password
# form. keyboard_form and apply_keyboard run as omarchy-provision-owner defines
# them, against a fixture root, with loadkeys, localectl and systemd-firstboot
# faked.

tmp=$(cd -- "$(mktemp -d)" && pwd -P)
trap 'rm -rf "$tmp"' EXIT

root=$tmp/root
stub_bin=$tmp/bin
conf=$root/etc/vconsole.conf
mkdir -p "$stub_bin"

# Each fake takes its next behaviour from a queue file, and behaves normally
# once the queue is empty.
cat >"$stub_bin/next-mode" <<'SH'
#!/bin/bash
queue=$1
[[ -s $queue ]] || { echo normal; exit 0; }
head -n1 "$queue"
sed -i 1d "$queue"
SH
cat >"$stub_bin/tty" <<SH
#!/bin/bash
[[ -e "$tmp/no-tty" ]] && { echo "not a tty"; exit 1; }
echo /dev/tty1
SH
cat >"$stub_bin/loadkeys" <<SH
#!/bin/bash
echo "loadkeys \$*" >>"$tmp/calls"
[[ \$("$stub_bin/next-mode" "$tmp/loadkeys-modes") == normal ]] || { echo "cannot open file \$1" >&2; exit 1; }
SH
cat >"$stub_bin/localectl" <<SH
#!/bin/bash
args=("\$@")
[[ \${args[0]} == --no-pager ]] && args=("\${args[@]:1}")
case \${args[0]} in
  list-keymaps)
    [[ \$("$stub_bin/next-mode" "$tmp/list-modes") == normal ]] || { echo "Failed to connect to bus" >&2; exit 1; }
    printf '%s\n' bg-cp1251 colemak cz de-latin1 dk fr pl ua us
    ;;
  set-keymap)
    echo "localectl set-keymap \${args[1]}" >>"$tmp/calls"
    [[ \$("$stub_bin/next-mode" "$tmp/localectl-modes") == normal ]] || exit 1
    printf 'KEYMAP=%s\nXKBLAYOUT=%s\n' "\${args[1]}" "\${args[1]}" >"$conf"
    ;;
  *) exit 1 ;;
esac
SH
cat >"$stub_bin/systemd-firstboot" <<SH
#!/bin/bash
keymap=\${1#--keymap=}
echo "systemd-firstboot \$*" >>"$tmp/calls"
case \$("$stub_bin/next-mode" "$tmp/firstboot-modes") in
  normal) printf 'KEYMAP=%s\nXKBLAYOUT=%s\nXKBMODEL=pc105\n' "\$keymap" "\$keymap" >"$conf" ;;
  nothing) ;;
  mismatch) printf 'KEYMAP=us\nXKBLAYOUT=us\n' >"$conf" ;;
  no-xkb) printf 'KEYMAP=%s\n' "\$keymap" >"$conf" ;;
  fail) echo "Failed to write vconsole.conf" >&2; exit 1 ;;
esac
SH
chmod +x "$stub_bin"/*
export PATH="$stub_bin:$PATH"

{
  sed -n '/^keyboard_form() {/,/^}/p; /^apply_keyboard() {/,/^}/p' "$ROOT/bin/omarchy-provision-owner"
  sed -n '/^omarchy_persist_input_selection() {/,/^}/p' "$ROOT/install/provisioning/setup-form.sh"
  cat "$ROOT/install/provisioning/kmscon.sh"
} | sed "s|/etc/|$root/etc/|g" >"$tmp/keyboard.sh"
grep -q '^keyboard_form() {' "$tmp/keyboard.sh" && grep -q '^apply_keyboard() {' "$tmp/keyboard.sh" ||
  fail "omarchy-provision-owner defines the keyboard step"

# The owner's answers, one "label|keymap" per prompt. Running out means the step
# asked once more than the test answered.
cat >"$tmp/form.sh" <<SH
set -euo pipefail
LOG_FILE=$tmp/log
OMARCHY_PATH=$ROOT
OMARCHY_FORM_DEFAULTS=$tmp/no-defaults
source "$ROOT/install/provisioning/setup-form.sh"
source "$tmp/keyboard.sh"
language=en
clear_logo() { echo "prompt" >>"$tmp/screen"; }
step() { clear_logo; }
notice() { echo "notice: \$1" >>"$tmp/screen"; }
log_step() { echo "\$1" >>"\$LOG_FILE"; }
confirm_reboot() { exit 5; }
omarchy_prompt_keyboard() {
  local answer
  answer=\$("$stub_bin/next-mode" "$tmp/answers")
  [[ \$answer != normal ]] || { echo "asked again" >>"$tmp/screen"; exit 9; }
  keyboard_label=\${answer%%|*}
  keyboard=\${answer#*|}
}
keyboard_form
echo "password form" >>"$tmp/screen"
SH

# A fresh deferred install: the placeholder US layout from the image build.
fresh_root() {
  rm -rf "$root" "$tmp"/*-modes "$tmp/answers" "$tmp/calls" "$tmp/screen" "$tmp/log" "$tmp/no-tty"
  mkdir -p "$root/etc"
  printf 'KEYMAP=us\nXKBLAYOUT=us\n' >"$conf"
  : >"$tmp/calls"
  : >"$tmp/log"
}

answers() {
  printf '%s\n' "$@" >"$tmp/answers"
}

form() {
  local status=0
  bash "$tmp/form.sh" || status=$?
  return "$status"
}

prompts() {
  grep -cx prompt "$tmp/screen" || true
}

assert_layout() {
  grep -qx "KEYMAP=$1" "$conf" && grep -q '^XKBLAYOUT=.' "$conf" || fail "$2: vconsole.conf holds $1" "$(cat "$conf")"
}

# Asked once more after the failure, with the reason on the screen and in the
# log, and only the second answer reaches the password form.
assert_asked_again() {
  local context=$1 log_line=$2
  [[ $(prompts) == 2 ]] || fail "$context: the keyboard is asked for again" "$(cat "$tmp/screen")"
  [[ $(sed -n 2p "$tmp/screen") == "notice: Could not set the Danish keyboard layout. Choose it again." ]] ||
    fail "$context: the owner is told the layout did not take" "$(cat "$tmp/screen")"
  [[ $(tail -n1 "$tmp/screen") == "password form" && $(grep -c 'password form' "$tmp/screen") == 1 ]] ||
    fail "$context: the password form comes only after a layout took" "$(cat "$tmp/screen")"
  grep -q "$log_line" "$tmp/log" || fail "$context: the log records the failure" "$(cat "$tmp/log")"
}

fresh_root
answers 'Danish|dk'
form || fail "a known layout is set" "$(cat "$tmp/screen" "$tmp/log")"
[[ $(prompts) == 1 ]] && ! grep -q '^notice' "$tmp/screen" || fail "a layout that takes is asked for once" "$(cat "$tmp/screen")"
grep -qx 'loadkeys dk' "$tmp/calls" && grep -qx 'systemd-firstboot --keymap=dk --force' "$tmp/calls" ||
  fail "the layout is loaded on the console and persisted" "$(cat "$tmp/calls")"
assert_layout dk "a known layout"
[[ $(<"$root/etc/omarchy/input-method") == $'INPUT_METHOD=none\nXKB_LAYOUT=' ]] ||
  fail "a known layout records no input method" "$(cat "$root/etc/omarchy/input-method" 2>&1)"
pass "a layout that loads, persists and reads back goes straight to the password form"

# systemd-firstboot writes only KEYMAP= for a keymap kbd-model-map lacks, as it
# does for Polish, Ukrainian and Colemak. Setup supplies the XKB layout.
fresh_root
answers 'Polish|pl'
echo no-xkb >"$tmp/firstboot-modes"
form || fail "a keymap firstboot has no XKB layout for is set" "$(cat "$tmp/screen" "$tmp/log")"
[[ $(prompts) == 1 ]] && ! grep -q '^notice' "$tmp/screen" || fail "Polish is asked for once" "$(cat "$tmp/screen")"
grep -qx 'XKBLAYOUT=pl' "$conf" || fail "Polish gets the pl XKB layout" "$(cat "$conf")"

fresh_root
answers 'Ukrainian|ua'
echo no-xkb >"$tmp/firstboot-modes"
form || fail "Ukrainian is set" "$(cat "$tmp/screen" "$tmp/log")"
grep -qx 'KEYMAP=ua' "$conf" && grep -qx 'XKBLAYOUT=ua,us' "$conf" &&
  grep -qx 'XKBOPTIONS=terminate:ctrl_alt_bksp,grp:shifts_toggle,grp_led:scroll' "$conf" ||
  fail "a non-Latin layout keeps a US layout to switch to" "$(cat "$conf")"

fresh_root
answers 'English (US, Colemak)|colemak'
echo no-xkb >"$tmp/firstboot-modes"
form || fail "Colemak is set" "$(cat "$tmp/screen" "$tmp/log")"
grep -qx 'XKBLAYOUT=us' "$conf" && grep -qx 'XKBVARIANT=colemak' "$conf" ||
  fail "Colemak is the us layout's colemak variant" "$(cat "$conf")"
# The desktop must type what the console does, or the shared password differs:
# kbd's cz is QWERTY and bg-cp1251 phonetic, unlike XKB's defaults.
fresh_root
answers 'Czech|cz'
echo no-xkb >"$tmp/firstboot-modes"
form || fail "Czech is set" "$(cat "$tmp/screen" "$tmp/log")"
grep -qx 'XKBLAYOUT=cz,us' "$conf" && grep -qx 'XKBVARIANT=qwerty,' "$conf" ||
  fail "Czech is QWERTY on the desktop as on the console" "$(cat "$conf")"

fresh_root
answers 'Bulgarian|bg-cp1251'
echo no-xkb >"$tmp/firstboot-modes"
form || fail "Bulgarian is set" "$(cat "$tmp/screen" "$tmp/log")"
grep -qx 'XKBLAYOUT=bg,us' "$conf" && grep -qx 'XKBVARIANT=phonetic,' "$conf" ||
  fail "Bulgarian is phonetic on the desktop as on the console" "$(cat "$conf")"
pass "a keymap systemd-firstboot has no XKB layout for gets one from setup"

# Every layout the form offers must end with an XKB layout: kbd-model-map's, or
# the form's own. The ISO reads the form's own from setup-form.sh alone, so look
# it up there in a clean shell. A keymap in neither could never finish the
# keyboard step, and an ISO install with it would type US on the desktop.
model_map=/usr/share/systemd/kbd-model-map
if [[ -r $model_map ]]; then
  source "$ROOT/install/provisioning/setup-form.sh"
  while IFS='|' read -r label keymap _; do
    awk -v k="$keymap" '$1 == k { found = 1 } END { exit !found }' "$model_map" ||
      bash -c 'source "$1" && omarchy_keymap_xkb_settings "$2"' bash "$ROOT/install/provisioning/setup-form.sh" "$keymap" >/dev/null ||
      fail "the $label layout ($keymap) gets an XKB layout from setup-form.sh"
  done <<<"$OMARCHY_KEYBOARD_LAYOUTS"
  pass "every layout the form offers gets an XKB layout from setup-form.sh"
else
  echo "ok - # SKIP no $model_map to check the form's layouts against"
fi

fresh_root
answers 'Danish|dk' 'Danish|dk'
echo fail >"$tmp/loadkeys-modes"
form || fail "loadkeys failing once, then the retry" "$(cat "$tmp/screen" "$tmp/log")"
assert_asked_again "loadkeys fails" "loadkeys could not load keymap dk"
[[ $(grep -c '^systemd-firstboot' "$tmp/calls") == 1 ]] || fail "a layout the console refused is not persisted" "$(cat "$tmp/calls")"
assert_layout dk "after loadkeys failed once"
pass "a layout loadkeys refuses is asked for again"

fresh_root
answers 'Danish|dk' 'Danish|dk'
echo nothing >"$tmp/firstboot-modes"
form || fail "firstboot writing nothing, then the retry" "$(cat "$tmp/screen" "$tmp/log")"
assert_asked_again "firstboot writes nothing" "does not read back as keymap dk"
assert_layout dk "after firstboot wrote nothing once"
pass "a systemd-firstboot that writes nothing is asked for again"

for mode in mismatch no-xkb; do
  fresh_root
  answers 'Danish|dk' 'Danish|dk'
  echo "$mode" >"$tmp/firstboot-modes"
  form || fail "readback $mode, then the retry" "$(cat "$tmp/screen" "$tmp/log")"
  assert_asked_again "readback $mode" "does not read back as keymap dk"
  assert_layout dk "after readback $mode"
done
pass "a vconsole.conf that reads back another keymap, or no XKB layout, is asked for again"

# The readback runs in a clean shell: values this process exports never stand
# in for the file.
fresh_root
answers 'Danish|dk' 'Danish|dk'
echo nothing >"$tmp/firstboot-modes"
: >"$conf"
KEYMAP=dk XKBLAYOUT=dk form || fail "an exported layout, then the retry" "$(cat "$tmp/screen" "$tmp/log")"
assert_asked_again "exported KEYMAP" "does not read back as keymap dk"
pass "the readback ignores KEYMAP and XKBLAYOUT in the environment"

fresh_root
answers 'Danish|xx' 'Danish|dk'
form || fail "an unknown keymap, then the retry" "$(cat "$tmp/screen" "$tmp/log")"
assert_asked_again "unknown keymap" "keymap xx unknown to localectl"
! grep -q 'keymap=xx\|set-keymap xx' "$tmp/calls" || fail "an unknown keymap is never persisted" "$(cat "$tmp/calls")"
assert_layout dk "after an unknown keymap"
pass "a keymap localectl does not know is asked for again rather than keeping the default"

fresh_root
answers 'Danish|DK' 'Danish|dk'
form || fail "a keymap in the wrong case, then the retry" "$(cat "$tmp/screen" "$tmp/log")"
assert_asked_again "keymap case" "keymap DK unknown to localectl"
assert_layout dk "after a keymap in the wrong case"
pass "a keymap matches localectl's list exactly, case included"

fresh_root
answers 'Danish|dk' 'Danish|dk'
echo fail >"$tmp/list-modes"
form || fail "localectl failing to list keymaps, then the retry" "$(cat "$tmp/screen" "$tmp/log")"
assert_asked_again "localectl list fails" "localectl could not list keymaps to check dk"
[[ $(grep -c '^systemd-firstboot' "$tmp/calls") == 1 ]] || fail "a keymap that could not be checked is not persisted" "$(cat "$tmp/calls")"
pass "a keymap list localectl cannot produce is a failure, logged apart from an unknown keymap"

fresh_root
answers 'Danish|dk'
echo fail >"$tmp/firstboot-modes"
form || fail "localectl persists when firstboot fails" "$(cat "$tmp/screen" "$tmp/log")"
[[ $(prompts) == 1 ]] && grep -qx 'localectl set-keymap dk' "$tmp/calls" || fail "the localectl fallback persists the layout" "$(cat "$tmp/calls")"
assert_layout dk "the localectl fallback"
pass "a failed systemd-firstboot falls back to localectl, checked the same way"

fresh_root
answers 'Danish|dk' 'Danish|dk'
echo fail >"$tmp/firstboot-modes"
echo fail >"$tmp/localectl-modes"
form || fail "both persisting paths failing, then the retry" "$(cat "$tmp/screen" "$tmp/log")"
assert_asked_again "firstboot and localectl fail" "could not persist keymap dk"
pass "a layout neither systemd-firstboot nor localectl persists is asked for again"

# A layout that never takes keeps the owner at the keyboard step.
fresh_root
answers 'Danish|dk' 'Danish|dk'
printf 'fail\nfail\n' >"$tmp/loadkeys-modes"
if form; then fail "a layout that never loads does not end the keyboard step"; fi
[[ $(tail -n1 "$tmp/screen") == "asked again" ]] && ! grep -q 'password form' "$tmp/screen" ||
  fail "the password form is never reached while the layout fails" "$(cat "$tmp/screen")"
grep -qx 'KEYMAP=us' "$conf" || fail "the install's layout is left alone" "$(cat "$conf")"
pass "while the layout fails the owner never reaches the password form"

# A machine that can't set any layout (localectl gone for good) must not keep the
# owner at the keyboard step: after three failures in a row the attempt fails,
# and setup's own retry-or-console screen takes over.
fresh_root
answers 'Danish|dk' 'German|de-latin1' 'Danish|dk' 'Danish|dk'
printf 'fail\nfail\nfail\nfail\n' >"$tmp/list-modes"
status=0
form || status=$?
(( status == 1 )) || fail "a layout that can never be set fails the attempt" "status $status: $(cat "$tmp/screen")"
[[ $(prompts) == 3 ]] && [[ $(tail -n1 "$tmp/screen") == "notice: Setup could not set a keyboard layout on this machine." ]] ||
  fail "the keyboard step gives up after three failures, and says so" "$(cat "$tmp/screen")"
! grep -q 'password form' "$tmp/screen" || fail "a layout that can never be set never reaches the password form" "$(cat "$tmp/screen")"
grep -q 'no keyboard layout could be set after 3 attempts' "$tmp/log" || fail "the log records giving up" "$(cat "$tmp/log")"
sed -n '/^run_setup() {/,/^}/p' "$ROOT/bin/omarchy-provision-owner" | grep -qE '^ +keyboard_form \|\| return 1$' ||
  fail "a failed keyboard step fails the setup attempt, which offers retry or a console"
pass "a machine that can't set any layout fails the attempt after three tries, reaching setup's retry-or-console screen"

fresh_root
answers 'Danish|dk'
touch "$tmp/no-tty"
form || fail "off a console the layout is only persisted" "$(cat "$tmp/screen" "$tmp/log")"
! grep -q '^loadkeys' "$tmp/calls" || fail "loadkeys runs only on a virtual console" "$(cat "$tmp/calls")"
assert_layout dk "off a console"
pass "off a virtual console the layout is persisted and checked without loadkeys"

# First-boot setup's progress screen, which the ISO install dashboard draws too:
# install/provisioning/progress-icon.sh. It runs in a subshell so its globals and
# stubs stay out of the keyboard tests.
(
  # shellcheck disable=SC1091
  source "$ROOT/install/provisioning/progress-icon.sh"

  # The Linux VT draws a bright background (SGR 100-107) as the normal one
  # (40-47), so a frame must never ask for one: the grey half of a cell under
  # the green tip would vanish. Trace every step at every size the screen draws.
  for scale in 1 2 3; do
    progress_icon_build "$scale"
    for ((pm = 1; pm <= 1000; pm++)); do
      progress_icon_render "$pm"
    done >"$tmp/trace"
    ! grep -qaE $'\033\\[[0-9]+;10[0-7]m' "$tmp/trace" ||
      fail "the icon at scale $scale never asks for a bright background" "$(grep -aoE $'\033\\[[0-9]+;10[0-7]m.' "$tmp/trace" | sort -u | cat -v)"
  done
  pass "the traced icon never asks the VT for a bright background"

  # The icon is sized to the console font's real cell, which first boot can set
  # to sun12x22. Every grid column must still get the same whole number of
  # screen columns, or the icon loses its right edge or draws some strokes half
  # as wide. Its second grid row is three strokes one grid column wide.
  for cell in "8 16" "12 22" "9 19" "16 32"; do
    read -r CELL_WIDTH CELL_HEIGHT <<<"$cell"
    for scale in 1 2 3; do
      progress_icon_build "$scale"
      row=""
      for ((x = 0; x < ICON_WIDTH; x++)); do
        row+=${ICON_FILL[scale * ICON_WIDTH + x]}
      done
      read -ra strokes <<<"${row//0/ }"
      (( ${#strokes[@]} == 3 )) && [[ ${strokes[0]} == "${strokes[1]}" && ${strokes[1]} == "${strokes[2]}" ]] ||
        fail "a ${cell/ /x} font at scale $scale draws all three strokes of the icon's second row, equally wide" "$row"
    done
  done
  pass "every console font draws the whole icon with equally wide strokes"

  # Setup draws ten frames a second while it works the disk, so a frame must not
  # start processes: only every fifth reads the console size, and none runs sed.
  stty() { echo stty >>"$tmp/started"; echo "40 120"; }
  sed() { echo sed >>"$tmp/started"; command sed "$@"; }
  progress_icon_cell_size() { echo "8 16"; }
  progress_icon_layout /dev/null 78
  : >"$tmp/started"
  for ((frame = 1; frame <= 10; frame++)); do
    progress_icon_frame "$((frame * 50))" "Setting up your machine" "Tip: one of the tips"
  done >/dev/null
  ! grep -q '^sed$' "$tmp/started" && (( $(grep -c '^stty$' "$tmp/started") <= 2 )) ||
    fail "ten frames read the console size at most twice and run no sed" "$(sort "$tmp/started" | uniq -c)"
  pass "a frame starts no process except the console size check on every fifth"

  # The ISO draws this screen in Chinese inside kmscon, where a CJK character
  # takes two columns: lines center and cut by columns, not characters.
  ICON_COLS=40 ICON_TEXT_WIDTH=12
  line=$(LC_ALL=C.UTF-8 progress_icon_line "提示：中文")
  [[ $line == *$'\e[2K'"$(printf '%15s' '')"'提示：中文'* ]] ||
    fail "a ten-column Chinese line centers fifteen columns in" "$(cat -v <<<"$line")"
  # An icon-font glyph from the private use area stays one column.
  glyph=$(LC_ALL=C.UTF-8 printf '\ue900')
  line=$(LC_ALL=C.UTF-8 progress_icon_line "${glyph}abc")
  [[ $line == *$'\e[2K'"$(printf '%18s' '')$glyph"* ]] ||
    fail "a four-column icon line centers eighteen columns in" "$(cat -v <<<"$line")"
  LC_ALL=C.UTF-8 progress_icon_truncate cut "提示：中文宽度测试"
  [[ $cut == "提示：中文…" ]] || fail "Chinese text is cut to twelve columns" "$cut"
  ICON_TEXT_WIDTH=0
  LC_ALL=C.UTF-8 progress_icon_truncate cut "提示"
  [[ $cut == "…" ]] || fail "a console with no room for text shows only the ellipsis" "$cut"
  pass "Chinese lines center and cut by the columns they take"

  # Calling progress_icon_layout followed by progress_icon_static must not run
  # layout (and its python3 cell-size probe) a second time, while a later resize
  # still rebuilds at the new geometry.
  : >"$tmp/layout-calls"
  eval "$(declare -f progress_icon_term_size | command sed '1s/progress_icon_term_size/_orig_progress_icon_term_size/')"
  cur_size="40 120"
  progress_icon_term_size() { echo "$cur_size"; }
  progress_icon_cell_size() { echo cell >>"$tmp/layout-calls"; echo "8 16"; }
  ICON_STEPS=0 ICON_SIZE="" ICON_FRAMES=0 ICON_DISPLAY_PM=0 ICON_TARGET_PM=0
  progress_icon_layout /dev/null 78
  progress_icon_static >/dev/null
  (( $(wc -l <"$tmp/layout-calls") == 1 )) ||
    fail "progress_icon_static reuses the layout just computed" "$(wc -l <"$tmp/layout-calls") layout calls"
  cur_size="50 140"
  ICON_FRAMES=0
  progress_icon_frame 200 "Working" "Tip" >/dev/null
  (( $(wc -l <"$tmp/layout-calls") == 2 )) && [[ $ICON_SIZE == "50 140" ]] ||
    fail "a terminal resize still rebuilds the icon layout" "calls=$(wc -l <"$tmp/layout-calls") size=$ICON_SIZE"
  pass "progress_icon_static reuses a fresh layout and rebuilds on resize"

  # progress_icon_finish sweeps the remaining trace smoothly in a bounded
  # number of frames (<= 6 draws, <= 0.20s sleep) instead of crawling
  # asymptotically 1/4 at a time down to 999, and starts no stty/sed processes.
  eval "$(declare -f _orig_progress_icon_term_size | command sed '1s/_orig_progress_icon_term_size/progress_icon_term_size/')"
  : >"$tmp/finish-sleeps"
  : >"$tmp/finish-started"
  : >"$tmp/finish-pms"
  sleep() { echo "$1" >>"$tmp/finish-sleeps"; }
  stty() { echo stty >>"$tmp/finish-started"; echo "50 140"; }
  sed() { echo sed >>"$tmp/finish-started"; command sed "$@"; }
  ICON_FRAMES=0 ICON_DISPLAY_PM=500 ICON_TARGET_PM=500
  # Wrap progress_icon_render to record each pm rendered during finish.
  eval "$(declare -f progress_icon_render | command sed '1s/progress_icon_render/_orig_progress_icon_render/')"
  progress_icon_render() { echo "$1" >>"$tmp/finish-pms"; _orig_progress_icon_render "$@"; }
  progress_icon_finish "" "Tip: done" >"$tmp/finish-out"
  out=$(cat "$tmp/finish-out")
  unset -f sleep
  draws=$(wc -l <"$tmp/finish-pms")
  total_sleep=$(awk '{s+=$1} END {printf "%.3f", s+0}' "$tmp/finish-sleeps")
  last_pm=$(tail -n1 "$tmp/finish-pms")
  (( draws >= 2 && draws <= 6 )) ||
    fail "progress_icon_finish finishes in 2-6 frames from 50%" "draws=$draws pms=$(tr '\n' ' ' <"$tmp/finish-pms")"
  awk -v s="$total_sleep" 'BEGIN { exit !(s <= 0.201) }' ||
    fail "progress_icon_finish sleeps at most 0.20s total" "sleep=${total_sleep}s"
  [[ $last_pm == "1000" && $ICON_DISPLAY_PM == "1000" && $out == *"100%"* ]] ||
    fail "progress_icon_finish ends solid at 100%" "last_pm=$last_pm display=$ICON_DISPLAY_PM"
  [[ ! -s "$tmp/finish-started" ]] ||
    fail "progress_icon_finish spawns no stty or sed" "$(cat "$tmp/finish-started")"
  pass "progress_icon_finish completes swiftly in bounded frames without spawning helpers"

  # The startup cover redraws the finished icon where kmscon drew it, so its
  # pixels are measured as kmscon lays out cells: whole ones, centered. A
  # 1280 x 800 console of 160 x 42 cells (8 x 19) draws it at 520,210.
  progress_icon_term_size() { echo "42 160"; }
  progress_icon_cell_size() { echo "8 16"; }
  progress_icon_layout /dev/null 78
  [[ $(progress_icon_pixels 1280 800) == "520 210 16 19" ]] ||
    fail "the icon's pixels on a 1280 x 800 kmscon console" "$(progress_icon_pixels 1280 800)"
  # At scale 3 a grid row is three half cells, here 28.5 pixels.
  progress_icon_term_size() { echo "60 200"; }
  progress_icon_layout /dev/null 78
  (( ICON_SCALE == 3 )) && [[ $(progress_icon_pixels 2000 1140) == *" 28.5" ]] ||
    fail "a grid row of three half cells keeps its half pixel" "scale=$ICON_SCALE $(progress_icon_pixels 2000 1140)"
  ! progress_icon_pixels 100 30 >/dev/null || fail "a console smaller than its grid has no pixels to give"
  # A 3840 x 2160 console of 45 rows of 47-pixel cells leaves 45 pixels over,
  # which the size alone would take for a 48th pixel a row: kmscon's own cell
  # puts the icon where kmscon drew it.
  progress_icon_term_size() { echo "45 160"; }
  progress_icon_layout /dev/null 78
  [[ $(progress_icon_pixels 3840 2160 24 47) == "1560 586 48 47" ]] ||
    fail "kmscon's cell places the icon on a tall console" "$(progress_icon_pixels 3840 2160 24 47)"
  ! progress_icon_pixels 3840 2160 24 49 >/dev/null || fail "a cell the console has no room for has no pixels to give"
  pass "the finished icon's place is measured in kmscon's pixels"
)

# The steps around the keyboard: the language first boot opens in and applies,
# the order of the account questions, and the console font that decides what
# can be read. Functions as omarchy-provision-owner defines them, unrewritten.
lang=$tmp/language
mkdir -p "$lang"
export OMARCHY_FORM_DEFAULTS=$lang/no-defaults
source "$ROOT/install/provisioning/setup-form.sh"
# No kmscon here: setup is on the console, with no relaunch to carry on from.
KMSCON_RESUME=$tmp/no-kmscon-resume
source <(sed -n '/^fit_console_font() {/,/^}/p; /^initial_language() {/,/^}/p; /^configure_language() {/,/^}/p; /^keyboard_form() {/,/^}/p; /^user_form() {/,/^}/p; /^clear_logo() {/,/^}/p; /^brand_logo() {/,/^}/p; /^brand_console_font() {/,/^}/p; /^confirm_shutdown() {/,/^}/p; /^eula_form() {/,/^}/p; /^run_setup() {/,/^}/p' \
  "$ROOT/bin/omarchy-provision-owner")

LANGUAGE_FILE=$lang/attempt-language
LANGUAGE_MARKER=$lang/etc/omarchy/language
mkdir -p "${LANGUAGE_MARKER%/*}"
initial_language
[[ $language == "en" ]] || fail "no earlier choice or media marker means English"
printf 'ja\n' >"$LANGUAGE_MARKER"
initial_language
[[ $language == "ja" && $OMARCHY_FORM_LANGUAGE == "en" ]] || fail "the install media supplies the initial language"
printf 'de\n' >"$LANGUAGE_FILE"
initial_language
[[ $language == "de" && $OMARCHY_FORM_LANGUAGE == "de" ]] || fail "an earlier attempt wins over the media marker"
printf 'unknown\n' >"$LANGUAGE_FILE"
initial_language
[[ $language == "en" ]] || fail "an unknown earlier choice falls back to English"
rm "$LANGUAGE_FILE"
printf '../de\n' >"$LANGUAGE_MARKER"
initial_language
[[ $language == "en" ]] || fail "an unknown media choice falls back to English"
pass "initial language prefers the earlier attempt, then media, then English, validating both files"

mkdir -p "$lang/runtime/bin" "$lang/home/.config/omarchy" "$lang/home/.config/uwsm/env.d"
cat >"$lang/runtime/bin/omarchy-locale-generate" <<'EOF'
#!/bin/bash
printf '%s\n' "$*" >>"$LOCALE_CALLS"
[[ ! -e $LOCALE_CALLS.fail ]]
EOF
chmod +x "$lang/runtime/bin/omarchy-locale-generate"
export LOCALE_CALLS=$lang/locale-calls
(
  OMARCHY_PATH=$lang/runtime
  username=owner
  getent() { echo "owner:x:1000:1000::$lang/home:/bin/bash"; }
  log_step() { echo "$1" >>"$lang/language-log"; }
  language=de
  configure_language
  [[ $(<"$LANGUAGE_MARKER") == "de" && $(<"$LOCALE_CALLS") == "de" ]] || fail "a non-English choice generates its locale and writes its marker"

  # An attempt that got as far as seeding German, then a retry that picks English.
  echo de >"$lang/home/.config/omarchy/language"
  echo 'export LANG=de_DE.UTF-8' >"$lang/home/.config/uwsm/env.d/50-omarchy-language"
  : >"$LOCALE_CALLS"
  language=en
  configure_language
  [[ ! -e $LANGUAGE_MARKER && ! -s $LOCALE_CALLS ]] || fail "English removes the marker without generating a locale"
  [[ ! -e $lang/home/.config/omarchy/language && ! -e $lang/home/.config/uwsm/env.d/50-omarchy-language ]] ||
    fail "a retry in another language forgets what the earlier attempt seeded for the account"

  # A locale that cannot be generated must not be named as anyone's language.
  # Called bare, as run_provisioning calls it: an `||` here would switch
  # errexit off inside the function and hide a failure it let through.
  touch "$LOCALE_CALLS.fail"
  language=fr
  set +e
  (set -e; configure_language)
  status=$?
  set -e
  ((status == 0)) || fail "a locale that cannot be generated does not fail setup"
  [[ ! -e $LANGUAGE_MARKER ]] || fail "a locale that cannot be generated leaves no marker"
  grep -q "could not generate the locale for fr" "$lang/language-log" || fail "the log says why the desktop stays English"
)
pass "language configuration generates before it persists, forgets an earlier attempt's seed, and survives a locale that cannot be generated"

(
  clear_logo() { :; }
  step() { :; }
  say() { printf '%s\n' "$*" >>"$lang/screen"; }
  log_step() { :; }
  notice() { fail "keyboard prompt unexpectedly failed" "$*"; }
  confirm_reboot() { fail "keyboard Esc must return to language selection"; }
  omarchy_persist_input_selection() { :; }
  apply_keyboard() { printf 'apply %s\n' "$1" >>"$lang/order"; }
  language_form() { echo language >>"$lang/order"; omarchy_form_use_language ja; }
  omarchy_prompt_keyboard() {
    echo keyboard >>"$lang/order"
    if [[ ! -f $lang/escaped ]]; then
      touch "$lang/escaped"
      return "$OMARCHY_FORM_BACK"
    fi
    keyboard=jp106
  }
  omarchy_form_use_language de
  keyboard_form >"$lang/output"
  [[ $(<"$lang/order") == $'keyboard\nlanguage\nkeyboard\napply jp106' ]] || fail "Esc visits the language picker before asking for the keyboard again" "$(cat "$lang/order")"
  [[ $(<"$lang/screen") == '--foreground 8 Setup stays in English. Omarchy will be in Japanese once set up.' ]] || fail "only the undrawn language gets the English notice" "$(cat "$lang/screen")"
  : >"$lang/screen"
  omarchy_form_use_language de
  keyboard_form >"$lang/output"
  [[ ! -s $lang/screen ]] || fail "a drawn language has no English notice"
)
pass "keyboard Esc returns to the language picker and only undrawn languages get the English notice"

(
  PROVISIONING_DIR=$lang/provisioning
  mkdir -p "$PROVISIONING_DIR"
  step() { :; }
  say() { printf '%s\n' "$*" >"$lang/continuing"; }
  omarchy_prompt_timezone() { echo timezone >>"$lang/questions"; }
  omarchy_prompt_username() { echo username >>"$lang/questions"; username=chosen; }
  omarchy_prompt_password() { echo password >>"$lang/questions"; }
  omarchy_generate_hostname() { echo hostname >>"$lang/questions"; }
  user_form >"$lang/output"
  [[ $(<"$lang/questions") == $'timezone\nusername\npassword\nhostname' ]] || fail "account questions follow the installer's order" "$(cat "$lang/questions")"
  : >"$lang/questions"
  printf 'pinned-owner\n' >"$PROVISIONING_DIR/setup-user"
  user_form >"$lang/output"
  [[ $username == "pinned-owner" && $(<"$lang/questions") == $'timezone\npassword\nhostname' ]] || fail "a pinned username bypasses only its own question"
  grep -qF pinned-owner "$lang/continuing" || fail "the owner is told which account is being continued"
)
pass "account questions ask timezone, username, password, hostname and preserve a pinned username"

# Translated prompts are only readable in the font that draws them. Each case
# is a console (tty's answer) and whether Terminus could be set on it.
drawn_languages() {
  local console=$1 terminus=$2
  (
    tty() { echo "$console"; }
    omarchy_console_font() { return "$terminus"; }
    fit_console_font
    echo "$OMARCHY_FORM_CONSOLE_LANGUAGES"
  )
}
[[ $(drawn_languages /dev/tty1 0) == *" de "* ]] || fail "Terminus on the console keeps every language it draws"
[[ $(drawn_languages /dev/tty1 1) == "en" ]] || fail "a console left in the kernel's font reads English only"
[[ $(drawn_languages /dev/pts/3 1) == *" de "* ]] || fail "a terminal that is not the console is not limited by the console font"
(
  tty() { echo /dev/tty1; }
  omarchy_console_font() { return 1; }
  fit_console_font
  omarchy_form_use_language ru
  [[ $language == "ru" && $OMARCHY_FORM_LANGUAGE == "en" && $(omarchy_form_language_label ru) == "Russian" ]] ||
    fail "without Terminus a language is still chosen, but listed and asked in English"
)
pass "setup is translated only on a console set in the font that draws the translation"

(
  platform_ready() { :; }
  fit_console_font() { echo font >>"$lang/setup-order"; }
  initial_language() { echo initial >>"$lang/setup-order"; }
  language_form() { echo language >>"$lang/setup-order"; }
  keyboard_form() { echo keyboard >>"$lang/setup-order"; }
  user_form() { echo account >>"$lang/setup-order"; }
  confirm_form() {
    echo review >>"$lang/setup-order"
    [[ -e $lang/reviewed ]] && return 0
    touch "$lang/reviewed"
    return 1
  }
  rekey_accepts_password() { return 0; }
  # Esc on the agreement the first time it is shown.
  eula_form() {
    echo agreement >>"$lang/setup-order"
    [[ -e $lang/agreed ]] && return 0
    touch "$lang/agreed"
    return "$OMARCHY_FORM_BACK"
  }
  load_tips() { exit 0; }
  run_setup
)
[[ $(<"$lang/setup-order") == $'font\ninitial\nlanguage\nkeyboard\naccount\nreview\nlanguage\nkeyboard\naccount\nreview\nagreement\nkeyboard\naccount\nreview\nagreement' ]] ||
  fail "declining review returns to the language, and Esc on the agreement that follows it to the keyboard" "$(cat "$lang/setup-order")"
(
  platform_ready() { :; }
  fit_console_font() { :; }
  initial_language() { :; }
  language_form() { :; }
  keyboard_form() { return 1; }
  user_form() { fail "a failed keyboard step must stop setup before account questions"; }
  status=0
  run_setup || status=$?
  (( status == 1 )) || fail "a failed keyboard step fails the setup attempt"
)
pass "setup asks language, keyboard, account, review, then the agreement, and preserves its keyboard failure gate"

# The OEM's part of first boot: what its bundle names for setup's screens, and
# its agreement, read and answered with keys the test queues.
oem=$tmp/oem
mkdir -p "$oem/bundle" "$oem/state"
source "$ROOT/install/provisioning/oem.sh"
source <(sed -n '/^record_eula() {/,/^}/p' "$ROOT/bin/omarchy-provision-owner" | sed "s|/var/lib/omarchy/oem|$oem/state|g")
export OMARCHY_OEM_DIR=$oem/bundle
omarchy_oem_tty=/dev/null

omarchy_oem_load
[[ -z $OMARCHY_OEM_NAME$OMARCHY_OEM_COLOR$OMARCHY_OEM_LOGO$OMARCHY_OEM_EULA ]] || fail "a machine no OEM prepared has no branding and no agreement"
printf '{"name":"Acme","tagline":"Built by Acme","color":"#ff6a00","eula_title":"Acme Agreement"}\n' >"$oem/bundle/oem.json"
printf 'ACME\n' >"$oem/bundle/logo.txt"
{
  printf 'Line %d\n' {1..39}
  printf 'wrapped %.0s' {1..40}
  printf '\nLine 40\n'
} >"$oem/bundle/eula.txt"
omarchy_oem_load
[[ $OMARCHY_OEM_NAME == "Acme" && $OMARCHY_OEM_TAGLINE == "Built by Acme" && $OMARCHY_OEM_COLOR == "#ff6a00" && $OMARCHY_OEM_EULA_TITLE == "Acme Agreement" ]] ||
  fail "the bundle names the OEM, its tagline, its colour and its agreement's title"
[[ $OMARCHY_OEM_LOGO == "$oem/bundle/logo.txt" && $OMARCHY_OEM_EULA == "$oem/bundle/eula.txt" ]] || fail "the bundle's logo and agreement are found beside it"
# The colour is written into a console escape, so only a colour may pass.
printf '{"name":"Acme","color":"#ff6a00]P0000000","eula_title":"Acme Agreement"}\n' >"$oem/bundle/oem.json"
omarchy_oem_load
[[ -z $OMARCHY_OEM_COLOR ]] || fail "a colour that is not #RRGGBB is not used"
pass "the OEM bundle supplies setup's branding and agreement, and only a real colour"

# A 24-row console: the logo gives way, leaving 13 rows of the agreement, whose
# 45 wrapped lines end "Line 40".
agreement() {
  local status=0
  (
    LINES=24 LOGO_WIDTH=81 LOGO_HEIGHT=10 PADDING_LEFT=0
    measure_terminal() { :; }
    clear_logo() { fail "a 24-row console has no room for the logo above the agreement"; }
    keys=("$@")
    omarchy_oem_read_key() {
      ((${#keys[@]})) || fail "the agreement waited for a key the test did not send"
      OMARCHY_OEM_KEY=${keys[0]}
      keys=("${keys[@]:1}")
    }
    omarchy_oem_eula >"$oem/screen"
  ) || status=$?
  return "$status"
}
shown() { grep -oF -- "$1" "$oem/screen" | wc -l; }

agreement enter || fail "Return on the agreement accepts it, the answer in focus"
(($(shown "Line 13") == 1 && $(shown "Line 14") == 0)) || fail "the agreement opens on its first rows"
grep -qF "Acme Agreement" "$oem/screen" || fail "the agreement is shown under the OEM's title"
OMARCHY_OEM_EULA_TITLE="" agreement enter
grep -qF "Acme License Agreement" "$oem/screen" || fail "an agreement without a title is named for the OEM"
agreement up pagedown enter || fail "paging keeps the agreement accepted on Return"
(($(shown "Line 25") == 1 && $(shown "Line 26") == 0)) || fail "a page down keeps one row of the page before, and up stops at the top"
agreement end pagedown down enter || fail "reading to the end and past it still accepts on Return"
(($(shown "Line 40") == 3 && $(shown "Line 33") == 3)) || fail "the end shows the last rows and stops there" "$(shown "Line 40") $(shown "Line 33")"
! grep -qE '(wrapped ){11}' "$oem/screen" || fail "a long paragraph is wrapped to the column"

status=0; agreement tab enter || status=$?
((status == OMARCHY_OEM_DECLINED)) || fail "Tab then Return declines" "$status"
agreement right left enter || fail "moving to Decline and back accepts"
status=0; agreement down escape || status=$?
((status == OMARCHY_FORM_BACK)) || fail "Esc goes back, as on every other step"
status=0; agreement interrupt || status=$?
((status == OMARCHY_FORM_SIGNAL)) || fail "Ctrl+C is the form's signal, not the end of setup"
pass "the agreement scrolls within its text, wraps it, and reports accept, decline, Esc and Ctrl+C"

# The keys as the Linux console sends them, through the reader itself: the
# arrows and paging keys, Tab, Space and Return, a function key it has no use
# for, and Esc with nothing after it.
(
  read_keys() {
    local names=() count=$1
    exec 9< <(printf "$2")
    omarchy_oem_tty=/dev/fd/9
    while ((count-- > 0)); do
      omarchy_oem_read_key
      names+=("${OMARCHY_OEM_KEY:-none}")
    done
    exec 9<&-
    echo "${names[*]}"
  }
  [[ $(read_keys 12 '\033[A\033[B\033[5~\033[6~\033[1~\033[4~\033[C\033[D\t \n\033[[A') == "up down pageup pagedown home end right left tab pagedown enter other" ]] ||
    fail "the console's keys are read by name"
  [[ $(read_keys 2 '\033') == "escape none" ]] || fail "Esc with nothing after it is Esc, and no key is none"
)
# Ctrl+C reaches the agreement as SIGINT, since bash's read keeps the
# console's signals on: it is the form's signal, and the caller's own trap is
# back afterwards.
(
  LINES=24 LOGO_WIDTH=81 LOGO_HEIGHT=10 PADDING_LEFT=0
  measure_terminal() { :; }
  eval "typed_$(declare -f omarchy_oem_read_key)"
  omarchy_oem_read_key() {
    kill -INT "$BASHPID"
    typed_omarchy_oem_read_key
  }
  trap : INT
  status=0
  omarchy_oem_eula >/dev/null || status=$?
  [[ $status == "$OMARCHY_FORM_SIGNAL" && $(trap -p INT) == "trap -- ':' SIGINT" ]] ||
    fail "Ctrl+C on the agreement is its signal status, and leaves the caller's trap in place" "$status $(trap -p INT)"
)
pass "the agreement reads the console's own key sequences, and takes Ctrl+C as a signal"

# A logo is art, and art can open with dashes: it is drawn, not read as an option.
if command -v gum >/dev/null; then
  (
    measure_terminal() { PADDING_LEFT=0; }
    LOGO_COLOR=2 LOGO_PATH=$oem/dashes.txt
    printf -- '--ACME--\n' >"$LOGO_PATH"
    clear_logo | grep -qF -- '--ACME--' || fail "a logo that opens with dashes is drawn"
  )
  pass "a logo that opens with dashes is drawn"
else
  skip "gum is not installed; a logo that opens with dashes is drawn"
fi

# Declining is not a dead end and not an accident: the owner goes back to the
# agreement unless they choose to shut down, and only accepting moves on.
cat >"$stub_bin/systemctl" <<SH
#!/bin/bash
echo "systemctl \$*" >>"$oem/calls"
SH
chmod +x "$stub_bin/systemctl"
# eula_form as setup runs it, with the console's font left alone.
agreement_form() {
  PADDING_LEFT=0 LOGO_WIDTH=81 LOGO_PATH=$oem/omarchy-logo.txt LOGO_HEIGHT=10 LOGO_COLOR=2 EULA_ACCEPTED_AT=""
  BRAND_LOGO_PATH=$OMARCHY_OEM_LOGO BRAND_LOGO_HEIGHT=1 BRAND_LOGO_COLOR=9
  brand_console_font() { :; }
  fit_console_font() { echo form-font >>"$oem/calls"; }
}
(
  agreement_form
  fit_console_font() { :; }
  clear_logo() { :; }
  step() { :; }
  say() { :; }
  answers=("$OMARCHY_OEM_DECLINED" "$OMARCHY_OEM_DECLINED" 0)
  omarchy_oem_eula() {
    local answer=${answers[0]}
    answers=("${answers[@]:1}")
    return "$answer"
  }
  # Ctrl+C while the screen after the agreement is being drawn.
  say() { kill -INT "$BASHPID"; }
  gum() {
    [[ " $* " == *" --default=false "* ]] || fail "shutting down must not be the answer in focus"
    echo ask >>"$oem/calls"
    return 1
  }
  eula_form >/dev/null
  [[ -z $(trap -p INT) ]] || fail "the agreement's Ctrl+C handling ends with it"
  [[ -n $EULA_ACCEPTED_AT && $(<"$oem/calls") == $'ask\nask' ]] || fail "a declined agreement is shown again until it is accepted" "$(cat "$oem/calls")"

  username=owner
  record_eula
  [[ $(jq -r '.accepted_by, .oem, .sha256' "$oem/state/eula-accepted.json") == $'owner\nAcme\n'"$(sha256sum <"$OMARCHY_OEM_EULA" | cut -d' ' -f1)" ]] ||
    fail "accepting records who accepted whose agreement"
)
: >"$oem/calls"
(
  agreement_form
  fit_console_font() { :; }
  clear_logo() { :; }
  step() { :; }
  say() { :; }
  omarchy_oem_eula() { return "$OMARCHY_OEM_DECLINED"; }
  gum() { return 0; }
  eula_form >/dev/null
  fail "choosing to shut down ends setup"
)
[[ $(<"$oem/calls") == "systemctl poweroff" ]] || fail "declining and choosing to shut down powers the machine off" "$(cat "$oem/calls")"
(
  # Ctrl+C offers the reboot every step offers; turned down, the agreement is
  # back, and Esc from it is the form's step back with nothing accepted.
  agreement_form
  fit_console_font() { :; }
  answers=("$OMARCHY_FORM_SIGNAL" "$OMARCHY_FORM_BACK")
  omarchy_oem_eula() {
    local answer=${answers[0]}
    answers=("${answers[@]:1}")
    return "$answer"
  }
  confirm_reboot() { echo reboot-offered >>"$oem/calls"; return 1; }
  status=0
  eula_form >/dev/null || status=$?
  [[ $status == "$OMARCHY_FORM_BACK" && -z $EULA_ACCEPTED_AT && $(<"$oem/calls") == $'systemctl poweroff\nreboot-offered' ]] ||
    fail "Ctrl+C on the agreement offers a reboot and Esc goes back, accepting nothing" "$status $(cat "$oem/calls")"
)
(
  agreement_form
  OMARCHY_OEM_EULA=""
  omarchy_oem_eula() { fail "a machine without an agreement is not asked to accept one"; }
  eula_form
  rm -f "$oem/state/eula-accepted.json"
  record_eula
  [[ ! -e $oem/state/eula-accepted.json ]] || fail "nothing is recorded where nothing was accepted"
)
pass "a declined agreement comes back until it is accepted or the machine is shut down, and acceptance is recorded"

# The brand is on the screens setup opens and ends on. The steps between are
# under Omarchy's logo, and the form's own font is back once the agreement is
# answered.
printf 'OMARCHY\n' >"$oem/omarchy-logo.txt"
printf '⣿⣷⣄ ⢀⣴⣿\n' >"$oem/bundle/logo.txt"
(
  agreement_form
  : >"$oem/calls"
  gum() { printf '%s\n' "${*: -1}" >>"$oem/drawn"; }
  measure_terminal() { :; }
  omarchy_oem_eula() { clear_logo >/dev/null; }

  clear_logo >/dev/null
  eula_form >/dev/null
  clear_logo >/dev/null
  [[ $(<"$oem/drawn") == $'OMARCHY\n⣿⣷⣄ ⢀⣴⣿\nOMARCHY' ]] || fail "only the agreement is under the OEM's logo" "$(cat "$oem/drawn")"
  [[ $(<"$oem/calls") == "form-font" ]] || fail "the form's font is back after the agreement" "$(cat "$oem/calls")"
)
# A logo in braille dots needs them added to the console font, beside the text
# that screen shows. A console that cannot take them shows Omarchy's logo.
(
  agreement_form
  source <(sed -n '/^brand_console_font() {/,/^}/p' "$ROOT/bin/omarchy-provision-owner")
  OMARCHY_PATH=$ROOT OMARCHY_FORM_LANGUAGE=de
  tty() { echo /dev/tty1; }
  omarchy_console_font() { printf '%s\n' "$@" >"$oem/font-asked"; return "$font_status"; }

  font_status=0
  brand_logo "$OMARCHY_OEM_LOGO"
  brand_console_font
  [[ $BRAND_LOGO_PATH == "$OMARCHY_OEM_LOGO" && $BRAND_LOGO_WIDTH == 7 ]] || fail "a console given the dots draws the OEM's logo"
  [[ $(<"$oem/font-asked") == "/dev/tty1"$'\n'"$OMARCHY_OEM_LOGO"$'\n'"$OMARCHY_OEM_DIR/oem.json"$'\n'"$OMARCHY_OEM_EULA"$'\n'"$ROOT/default/i18n/en/cli.json"$'\n'"$ROOT/default/i18n/de/cli.json" ]] ||
    fail "the font keeps what the branded screens say: the bundle's text and setup's own in this language" "$(cat "$oem/font-asked")"

  font_status=1
  brand_console_font
  [[ $BRAND_LOGO_PATH == "$LOGO_PATH" && $BRAND_LOGO_WIDTH == 7 ]] || fail "a console that cannot draw the dots shows Omarchy's logo"

  printf '█▀█\n' >"$oem/bundle/logo.txt"
  rm "$oem/font-asked"
  brand_logo "$OMARCHY_OEM_LOGO"
  brand_console_font
  [[ ! -e $oem/font-asked && $BRAND_LOGO_PATH == "$OMARCHY_OEM_LOGO" ]] || fail "a logo the font already draws needs nothing added to it"
)
pass "the OEM's logo heads the greeter and the agreement only, with its dots added to the console font for them"

# The font itself: the dot patterns a logo uses are drawn in glyphs that
# neither the logo nor the text beside it needs, and a font with no room says so.
python3 - "$ROOT/install/provisioning/console-font.py" "$oem" <<'PYTHON' || fail "console-font.py adds a logo's braille dots to the font"
import importlib.util, subprocess, sys
from pathlib import Path

tool, work = sys.argv[1], Path(sys.argv[2])
spec = importlib.util.spec_from_file_location("console_font", tool)
font = importlib.util.module_from_spec(spec)
spec.loader.exec_module(font)

def build(codepoints, width=8, height=16):
    # Each glyph is its own code point's low byte, so a redrawn one shows.
    glyphs = [bytes([codepoint & 0xFF]) * ((width + 7) // 8 * height) for codepoint in codepoints]
    path = work / "source.psf"
    path.write_bytes(font.write_psf2(width, height, glyphs, [[codepoint] for codepoint in codepoints]))
    return path

def run(source, *files):
    return subprocess.run([sys.executable, tool, str(source), str(work / "out.psf"), *map(str, files)], capture_output=True)

(work / "art.txt").write_text("⣿⠁ ⠈⡀\n")
(work / "text.txt").write_text("Жюль ΩΨ")
text = [ord(char) for char in "Жюль ΩΨ" if char != " "]
spare = [0x0429, 0x042E, 0x042F, 0x0401]
# The text's glyphs come last, where a tool that forgot the text would take them first.
source = build([0xFFFD, *range(0x20, 0x7F), 0x0149, 0x20A7, 0x2588, *spare, *text])
assert run(source, work / "art.txt", work / "text.txt").returncode == 0
width, height, glyphs, table = font.read_font((work / "out.psf").read_bytes())
owner = {codepoint: index for index, codepoints in enumerate(table) for codepoint in codepoints}
assert all(ord(char) in owner for char in "⣿⠁⠈⡀"), "the art's patterns are drawn"
assert not any(codepoint in owner for codepoint in spare), "they take the glyphs nothing needs"
assert all(glyphs[owner[codepoint]] == bytes([codepoint & 0xFF]) * 16 for codepoint in [*text, *range(0x20, 0x7F)]), "text beside the art keeps its glyphs"
full, one = glyphs[owner[0x28FF]], glyphs[owner[0x2801]]
# All eight dots: two columns, four rows, two pixels square in an 8x16 cell.
assert [row for row in full] == [0, 0x66, 0x66, 0] * 4, full.hex()
assert [row for row in one] == [0, 0x60, 0x60] + [0] * 13, one.hex()
# Dot 4 heads the right column and dot 7 ends the left, as Unicode numbers them.
assert list(glyphs[owner[0x2808]]) == [0, 0x06, 0x06] + [0] * 13
assert list(glyphs[owner[0x2840]]) == [0] * 13 + [0x60, 0x60, 0]

wide = build([0xFFFD, *range(0x20, 0x7F), 0x0149, 0x20A7, *spare], width=16, height=32)
assert run(wide, work / "art.txt").returncode == 0
_, _, glyphs, table = font.read_font((work / "out.psf").read_bytes())
owner = {codepoint: index for index, codepoints in enumerate(table) for codepoint in codepoints}
assert glyphs[owner[0x28FF]] == (bytes(4) + bytes([0x3C, 0x3C] * 4) + bytes(4)) * 4, "a 16x32 cell has dots four pixels square"

# Four patterns, three glyphs to spare.
assert run(build([0xFFFD, *range(0x20, 0x7F), 0x0149, 0x20A7, *spare[:3]]), work / "art.txt").returncode != 0
PYTHON
pass "the console font draws a logo's dots in glyphs the screen has no other use for"

# Ctrl+C while the greeter waits must stop the animation, restore the terminal,
# offer a reboot, and continue setup when declined instead of dying on SIGINT.
greeter=$tmp/greeter
mkdir -p "$greeter/bin"
mkfifo "$greeter/tty" "$greeter/redrawn"
sed -n '/^greeter_screen() {/,/^}/p' "$ROOT/bin/omarchy-provision-owner" |
  sed "s|/dev/tty|$greeter/tty|g" >"$greeter/greeter.sh"
grep -q '^greeter_screen() {' "$greeter/greeter.sh" ||
  fail "omarchy-provision-owner defines greeter_screen"

cat >"$greeter/bin/ttfx" <<'SH'
#!/bin/bash
redrawing=0
[[ ! -s $GREETER_DIR/ttfx-pids ]] || redrawing=1
printf '%s\n' "$$" >>"$GREETER_DIR/ttfx-pids"
if (( redrawing )); then
  printf '\n' >"$GREETER_DIR/redrawn"
fi
exec sleep 30
SH
cat >"$greeter/bin/stty" <<'SH'
#!/bin/bash
if [[ ${1:-} == "size" ]]; then
  echo "40 120"
else
  printf 'stty %s\n' "$*" >>"$GREETER_DIR/events"
fi
SH
cat >"$greeter/bin/systemctl" <<'SH'
#!/bin/bash
printf 'systemctl %s\n' "$*" >>"$GREETER_DIR/events"
SH
chmod +x "$greeter/bin/"*

# Not under ||, which would switch off the set -e the greeter runs under.
set +e
(
  set -euo pipefail
  PATH="$greeter/bin:$PATH"
  export GREETER_DIR="$greeter"
  CSI=$'\033[' RESET="${CSI}0m" DIM="${CSI}2m" HIDE_CURSOR="${CSI}?25l" SHOW_CURSOR="${CSI}?25h" CLEAR="${CSI}2J${CSI}H"
  BRAND_LOGO_PATH="$oem/omarchy-logo.txt" BRAND_LOGO_WIDTH=7 BRAND_LOGO_HEIGHT=1 BRAND_LOGO_SGR="" BRAND_LOGO_COLOR=2 BRAND_SHIMMER=(2)
  term_cols() { echo 120; }
  left_padding() { printf ''; }
  wait_console_stable() { return 0; }
  # The console sends Ctrl+C to everything on it, so the greeter's own $(...)
  # dies with it: delivered once the animation is up, from inside the one running.
  console_signature() {
    if [[ -s $greeter/ttfx-pids && ! -e $greeter/interrupted ]]; then
      : >"$greeter/interrupted"
      kill -INT "$target" "$BASHPID"
    fi
    echo "40 120||"
  }
  fit_console_font() {
    echo "fit_console_font" >>"$greeter/events"
    if [[ -e $greeter/interrupted && ! -e $greeter/repeated ]]; then
      : >"$greeter/repeated"
      kill -INT "$target"
    fi
  }
  brand_console_font() { echo "brand_console_font" >>"$greeter/events"; }
  confirm_reboot() {
    local first_pid
    first_pid=$(head -n1 "$greeter/ttfx-pids")
    ! kill -0 "$first_pid" 2>/dev/null || echo "anim-still-running" >>"$greeter/events"
    printf 'confirm_reboot trap=%s\n' "$(trap -p INT)" >>"$greeter/events"
    return 1
  }
  source "$greeter/greeter.sh"
  exec 8<>"$greeter/tty" 9<>"$greeter/redrawn"
  target=$BASHPID
  (
    if IFS= read -r -t 30 -u 9; then
      printf '\n' >&8
    else
      printf 'greeter redraw timed out\n' >>"$greeter/events"
      kill -TERM "$target"
    fi
  ) >/dev/null 2>&1 &
  driver=$!
  trap 'kill "$driver" 2>/dev/null || true; wait "$driver" 2>/dev/null || true' EXIT
  greeter_screen >"$greeter/out"
  printf 'after_trap=%s\n' "$(trap -p INT)" >>"$greeter/events"
  wait "$driver"
  trap - EXIT
  if IFS= read -r -t 0 -u 8; then
    printf 'greeter did not read Return\n' >>"$greeter/events"
    exit 1
  fi
)
greeter_status=$?
set -e

greeter_pids=()
if [[ -f $greeter/ttfx-pids ]]; then
  mapfile -t greeter_pids <"$greeter/ttfx-pids"
  for pid in "${greeter_pids[@]}"; do
    if kill -0 "$pid" 2>/dev/null; then
      printf 'anim-left-running\n' >>"$greeter/events"
      kill "$pid" 2>/dev/null || true
    fi
  done
fi

(( greeter_status == 0 )) ||
  fail "Ctrl+C on the greeter does not abort setup when reboot is declined" "status $greeter_status: $(cat "$greeter/events" 2>/dev/null)"
(( ${#greeter_pids[@]} == 2 )) ||
  fail "declining a reboot redraws the greeter once after repeated Ctrl+C"
! grep -qx "anim-left-running" "$greeter/events" ||
  fail "Return stops the redrawn greeter animation"
! grep -qx "anim-still-running" "$greeter/events" ||
  fail "Ctrl+C stops the greeter animation before offering a reboot"
(( $(grep -cx "confirm_reboot trap=trap -- ':' SIGINT" "$greeter/events") == 1 )) ||
  fail "repeated Ctrl+C on the greeter offers a reboot once with SIGINT ignored during the prompt" "$(cat "$greeter/events")"
! grep -q "^systemctl " "$greeter/events" ||
  fail "declining the reboot offer does not reboot the machine" "$(cat "$greeter/events")"
(( $(grep -cx "stty sane" "$greeter/events") >= 2 )) ||
  fail "Ctrl+C and continuing both restore the terminal with stty sane" "$(cat "$greeter/events")"
grep -qF $'\033[?25h' "$greeter/out" ||
  fail "Ctrl+C restores the cursor before the reboot prompt"
grep -qx "after_trap=" "$greeter/events" ||
  fail "greeter_screen restores the caller's INT trap when leaving" "$(cat "$greeter/events")"
pass "Ctrl+C on the greeter stops the animation, restores the terminal, offers a reboot, and continues when declined"

source "$ROOT/install/provisioning/console-font.sh"
status=0
omarchy_console_font /dev/pts/3 || status=$?
(( status == 1 )) || fail "a pseudoterminal cannot have its console font changed"
pass "console font rejects non-VT paths"

# First-boot setup is drawn in kmscon (install/provisioning/kmscon.sh), which
# takes its keyboard layout and font once, at its start. The password is typed
# at boot in the layout of the console keymap, so kmscon must type that layout,
# and setup must have kmscon started again when the keyboard step changes it.
# A layout with no Latin letters is typed at boot in US, where the console's
# keymap starts, so kmscon starts there too.

kms=$tmp/kmscon
mkdir -p "$kms/bin"
source "$ROOT/install/provisioning/setup-form.sh"
source "$ROOT/install/provisioning/kmscon.sh"

[[ $(omarchy_keymap_xkb us) == "us pc105+inet - terminate:ctrl_alt_bksp" ]] || fail "a US keymap types US in kmscon" "$(omarchy_keymap_xkb us)"
[[ $(omarchy_keymap_xkb de-latin1-nodeadkeys) == "de pc105 nodeadkeys terminate:ctrl_alt_bksp" ]] ||
  fail "kmscon types the layout systemd pairs with a keymap" "$(omarchy_keymap_xkb de-latin1-nodeadkeys)"
[[ $(omarchy_keymap_xkb cz) == "cz,us - qwerty, grp:shifts_toggle,grp_led:scroll" ]] ||
  fail "kmscon types the form's own layout for a keymap systemd lacks" "$(omarchy_keymap_xkb cz)"
[[ $(omarchy_keymap_xkb ua) == "us,ua - - grp:shifts_toggle,grp_led:scroll" &&
  $(omarchy_keymap_xkb bg-cp1251) == "us,bg - ,phonetic grp:shifts_toggle,grp_led:scroll" ]] ||
  fail "kmscon starts a non-Latin layout of the form's in US, its variant kept" "$(omarchy_keymap_xkb ua) / $(omarchy_keymap_xkb bg-cp1251)"
[[ $(omarchy_keymap_xkb ru) == "us,ru pc105 - terminate:ctrl_alt_bksp,grp:shifts_toggle,grp_led:scroll" ]] ||
  fail "kmscon starts systemd's non-Latin layout in US" "$(omarchy_keymap_xkb ru)"
[[ $(omarchy_keymap_xkb ge) == "us,ge pc105 - terminate:ctrl_alt_bksp,grp:shifts_toggle" &&
  $(omarchy_keymap_xkb il) == "us,il pc105 - terminate:ctrl_alt_bksp,grp:shifts_toggle" ]] ||
  fail "a non-Latin layout without US or a toggle gains both" "$(omarchy_keymap_xkb ge) / $(omarchy_keymap_xkb il)"
[[ $(omarchy_keymap_xkb sr-latin) == "rs pc105 latin terminate:ctrl_alt_bksp" &&
  $(omarchy_keymap_xkb sr-cy) == "us,rs pc105 - terminate:ctrl_alt_bksp,grp:shifts_toggle" ]] ||
  fail "Serbian Latin stays native while Serbian Cyrillic starts in US" "$(omarchy_keymap_xkb sr-latin) / $(omarchy_keymap_xkb sr-cy)"
[[ $(bash -c 'source "$1" && omarchy_keymap_xkb de_CH-latin1' bash "$ROOT/install/provisioning/kmscon.sh") == "ch - - -" ]] ||
  fail "kmscon.sh resolves extra keymaps when sourced on its own"
[[ $(omarchy_keymap_xkb no-such-keymap) == "us - - -" ]] || fail "an unknown keymap types US" "$(omarchy_keymap_xkb no-such-keymap)"
[[ $(omarchy_kmscon_face ja) == "Noto Sans Mono CJK JP" && $(omarchy_kmscon_face ko) == "Noto Sans Mono CJK KR" &&
  $(omarchy_kmscon_face zh-TW) == "Noto Sans Mono CJK TC" && $(omarchy_kmscon_face da) == "Noto Sans Mono CJK SC" ]] ||
  fail "Han characters are drawn in the language's forms"
pass "kmscon types the XKB layout of the console keymap and draws the language's Han forms"

# Every layout the form offers has a layout to type in kmscon, the one the
# installed system's own table or the form gives it.
while IFS='|' read -r _ keymap _; do
  [[ -n $keymap ]] || continue
  omarchy_keymap_xkb_extra "$keymap" >/dev/null || awk -v k="$keymap" '$1 == k { found = 1 } END { exit !found }' /usr/share/systemd/kbd-model-map ||
    fail "the form's keymap $keymap has an XKB layout"
done <<<"$OMARCHY_KEYBOARD_LAYOUTS"
pass "every keyboard layout of the form has an XKB layout for kmscon"

cat >"$kms/bin/kmscon" <<SH
#!/bin/bash
printf '%s\n' "\$@" >"$kms/args"
env >"$kms/env"
echo "kmscon said this"
SH
chmod +x "$kms/bin/kmscon"
mkdir -p "$kms/empty-drm" "$kms/empty-conf"
PATH="$kms/bin:$PATH" OMARCHY_KMSCON_FB_NAME=i915drmfb OMARCHY_KMSCON_DRM_DIR="$kms/empty-drm" \
  OMARCHY_KMSCON_CONF_DIR="$kms/empty-conf" omarchy_kmscon "$kms/log" de-latin1-nodeadkeys ja "#00ff80" /usr/bin/setup --attempt
grep -qx -- '--xkb-layout=de' "$kms/args" && grep -qx -- '--xkb-variant=nodeadkeys' "$kms/args" && grep -qx -- '--xkb-model=pc105' "$kms/args" ||
  fail "kmscon is started with the keymap's layout" "$(cat "$kms/args")"
grep -qx -- '--font-name=JetBrainsMono Nerd Font,Noto Sans Mono CJK JP,monospace' "$kms/args" || fail "kmscon is started with the language's font" "$(cat "$kms/args")"
grep -qx -- '--palette-light-red=0, 255, 128' "$kms/args" || fail "an OEM's colour is the palette's bright red" "$(cat "$kms/args")"
[[ $(tail -n2 "$kms/args") == $'/usr/bin/setup\n--attempt' ]] || fail "kmscon runs the command it was given" "$(cat "$kms/args")"
grep -qx 'OMARCHY_KMSCON=1' "$kms/env" && grep -qx 'OMARCHY_KMSCON_XKB=de pc105 nodeadkeys terminate:ctrl_alt_bksp' "$kms/env" &&
  grep -qx 'OMARCHY_KMSCON_FACE=Noto Sans Mono CJK JP' "$kms/env" ||
  fail "the command learns it is in kmscon, under which layout and in which font" "$(grep KMSCON "$kms/env")"
[[ $(<"$kms/log") == "kmscon said this" ]] || fail "what kmscon says goes to its log"
[[ -z ${OMARCHY_KMSCON:-} ]] || fail "starting kmscon leaves the caller's environment alone"

PATH="$kms/bin:$PATH" OMARCHY_KMSCON_FB_NAME=i915drmfb OMARCHY_KMSCON_DRM_DIR="$kms/empty-drm" \
  OMARCHY_KMSCON_CONF_DIR="$kms/empty-conf" omarchy_kmscon "$kms/log" us en "" /usr/bin/setup
grep -qx -- '--palette-light-red=247, 118, 142' "$kms/args" || fail "without an OEM colour bright red is Tokyo Night's" "$(cat "$kms/args")"
pass "kmscon is started under the keymap's layout, in the language's font and an OEM's colour"

PATH="$kms/bin:$PATH" OMARCHY_KMSCON_FB_NAME=msmdrmfb OMARCHY_KMSCON_DRM_DIR="$kms/empty-drm" \
  OMARCHY_KMSCON_CONF_DIR="$kms/empty-conf" omarchy_kmscon "$kms/log" us en "" /usr/bin/setup
grep -qx -- '--no-drm' "$kms/args" || fail "msmdrmfb passes --no-drm to kmscon" "$(cat "$kms/args")"
for fb_name in i915drmfb simpledrmdrmfb; do
  PATH="$kms/bin:$PATH" OMARCHY_KMSCON_FB_NAME=$fb_name OMARCHY_KMSCON_DRM_DIR="$kms/empty-drm" \
    OMARCHY_KMSCON_CONF_DIR="$kms/empty-conf" omarchy_kmscon "$kms/log" us en "" /usr/bin/setup
  ! grep -qx -- '--no-drm' "$kms/args" || fail "$fb_name keeps DRM enabled" "$(cat "$kms/args")"
done
pass "kmscon falls back to --no-drm on msmdrmfb and keeps DRM on i915drmfb and other framebuffers"

# Touch Bar DRM cards (Apple Silicon `adp`, Intel T2 `appletbdrm`) disable
# their connectors on the CLI while leaving normal DRM cards untouched, and
# skip locking `--screen` when kmscon's seat config already disables them.
tb_drm=$kms/drm
tb_conf=$kms/kmscon-conf
mkdir -p "$tb_drm/drivers/adp" "$tb_drm/drivers/appletbdrm" "$tb_drm/drivers/apple" \
  "$tb_drm/card0/device" "$tb_drm/card0-eDP-1" \
  "$tb_drm/card1/device" "$tb_drm/card1-DSI-1" \
  "$tb_drm/card2/device" "$tb_drm/card2-USB-1" \
  "$tb_conf"
ln -s "$tb_drm/drivers/apple" "$tb_drm/card0/device/driver"
ln -s "$tb_drm/drivers/adp" "$tb_drm/card1/device/driver"
ln -s "$tb_drm/drivers/appletbdrm" "$tb_drm/card2/device/driver"
PATH="$kms/bin:$PATH" OMARCHY_KMSCON_FB_NAME=appledrmfb OMARCHY_KMSCON_DRM_DIR="$tb_drm" \
  OMARCHY_KMSCON_CONF_DIR="$tb_conf" omarchy_kmscon "$kms/log" us en "" /usr/bin/setup
grep -qx -- '--screen=\[DSI-1\]disabled' "$kms/args" || fail "adp Touch Bar disables DSI-1" "$(cat "$kms/args")"
grep -qx -- '--screen=\[USB-1\]disabled' "$kms/args" || fail "appletbdrm Touch Bar disables USB-1" "$(cat "$kms/args")"
! grep -q -- 'eDP-1' "$kms/args" || fail "main eDP-1 connector is left enabled" "$(cat "$kms/args")"

# Partial coverage (only DSI-1 disabled in seat config) emits CLI flags for all
# detected Touch Bar connectors because --screen locks out seat0.seat.conf.
printf 'screen=[DSI-1]disabled\n' >"$tb_conf/seat0.seat.conf"
PATH="$kms/bin:$PATH" OMARCHY_KMSCON_FB_NAME=appledrmfb OMARCHY_KMSCON_DRM_DIR="$tb_drm" \
  OMARCHY_KMSCON_CONF_DIR="$tb_conf" omarchy_kmscon "$kms/log" us en "" /usr/bin/setup
grep -qx -- '--screen=\[DSI-1\]disabled' "$kms/args" || fail "partial config coverage still passes DSI-1 on CLI" "$(cat "$kms/args")"
grep -qx -- '--screen=\[USB-1\]disabled' "$kms/args" || fail "partial config coverage still passes USB-1 on CLI" "$(cat "$kms/args")"

# Full coverage in seat0.seat.conf (including whitespace after ']' and another
# screen= rule) skips --screen so kmscon keeps the config unlocked.
printf 'screen=left\nscreen = [DSI-1] disabled # Touch Bar\nscreen=[USB-1]disabled\n' >"$tb_conf/seat0.seat.conf"
PATH="$kms/bin:$PATH" OMARCHY_KMSCON_FB_NAME=appledrmfb OMARCHY_KMSCON_DRM_DIR="$tb_drm" \
  OMARCHY_KMSCON_CONF_DIR="$tb_conf" omarchy_kmscon "$kms/log" us en "" /usr/bin/setup
! grep -q -- '^--screen=' "$kms/args" || fail "covered Touch Bar connectors skip CLI --screen" "$(cat "$kms/args")"

# Commented-out rules are not coverage.
printf '# screen=[DSI-1]disabled\nscreen=[USB-1]disabled\n' >"$tb_conf/seat0.seat.conf"
PATH="$kms/bin:$PATH" OMARCHY_KMSCON_FB_NAME=appledrmfb OMARCHY_KMSCON_DRM_DIR="$tb_drm" \
  OMARCHY_KMSCON_CONF_DIR="$tb_conf" omarchy_kmscon "$kms/log" us en "" /usr/bin/setup
grep -qx -- '--screen=\[DSI-1\]disabled' "$kms/args" || fail "commented-out seat rule still emits CLI --screen" "$(cat "$kms/args")"

# An earlier non-disabled rule in kmscon.conf wins Pass 2 over seat0.seat.conf,
# so the CLI flag must be emitted to override it.
printf 'screen=[DSI-1]normal\n' >"$tb_conf/kmscon.conf"
printf 'screen=[DSI-1]disabled\nscreen=[USB-1]disabled\n' >"$tb_conf/seat0.seat.conf"
PATH="$kms/bin:$PATH" OMARCHY_KMSCON_FB_NAME=appledrmfb OMARCHY_KMSCON_DRM_DIR="$tb_drm" \
  OMARCHY_KMSCON_CONF_DIR="$tb_conf" omarchy_kmscon "$kms/log" us en "" /usr/bin/setup
grep -qx -- '--screen=\[DSI-1\]disabled' "$kms/args" || fail "earlier kmscon.conf override triggers CLI --screen" "$(cat "$kms/args")"

# Fail closed on no-screen=, malformed screen=, configdir= redirection,
# non-regular seat config paths, and Pass-1 GPU-qualified rules.
rm -f "$tb_conf/kmscon.conf"
printf 'no-screen=[DSI-1]normal\nscreen=[DSI-1]disabled\nscreen=[USB-1]disabled\n' >"$tb_conf/seat0.seat.conf"
PATH="$kms/bin:$PATH" OMARCHY_KMSCON_FB_NAME=appledrmfb OMARCHY_KMSCON_DRM_DIR="$tb_drm" \
  OMARCHY_KMSCON_CONF_DIR="$tb_conf" omarchy_kmscon "$kms/log" us en "" /usr/bin/setup
grep -qx -- '--screen=\[DSI-1\]disabled' "$kms/args" || fail "no-screen= rule fails closed and emits CLI --screen" "$(cat "$kms/args")"

printf 'screen=typo\nscreen=[DSI-1]disabled\nscreen=[USB-1]disabled\n' >"$tb_conf/seat0.seat.conf"
PATH="$kms/bin:$PATH" OMARCHY_KMSCON_FB_NAME=appledrmfb OMARCHY_KMSCON_DRM_DIR="$tb_drm" \
  OMARCHY_KMSCON_CONF_DIR="$tb_conf" omarchy_kmscon "$kms/log" us en "" /usr/bin/setup
grep -qx -- '--screen=\[DSI-1\]disabled' "$kms/args" || fail "malformed screen= line fails closed and emits CLI --screen" "$(cat "$kms/args")"

printf 'configdir=/other\n' >"$tb_conf/kmscon.conf"
printf 'screen=[DSI-1]disabled\nscreen=[USB-1]disabled\n' >"$tb_conf/seat0.seat.conf"
PATH="$kms/bin:$PATH" OMARCHY_KMSCON_FB_NAME=appledrmfb OMARCHY_KMSCON_DRM_DIR="$tb_drm" \
  OMARCHY_KMSCON_CONF_DIR="$tb_conf" omarchy_kmscon "$kms/log" us en "" /usr/bin/setup
grep -qx -- '--screen=\[DSI-1\]disabled' "$kms/args" || fail "configdir= in kmscon.conf fails closed and emits CLI --screen" "$(cat "$kms/args")"

printf 'screen=[DSI-1]disabled\nscreen=[USB-1]disabled\n' >"$tb_conf/kmscon.conf"
rm -f "$tb_conf/seat0.seat.conf"
mkdir -p "$tb_conf/seat0.seat.conf"
PATH="$kms/bin:$PATH" OMARCHY_KMSCON_FB_NAME=appledrmfb OMARCHY_KMSCON_DRM_DIR="$tb_drm" \
  OMARCHY_KMSCON_CONF_DIR="$tb_conf" omarchy_kmscon "$kms/log" us en "" /usr/bin/setup
grep -qx -- '--screen=\[DSI-1\]disabled' "$kms/args" || fail "directory at seat0.seat.conf fails closed and emits CLI --screen" "$(cat "$kms/args")"
rmdir "$tb_conf/seat0.seat.conf"

rm -f "$tb_conf/kmscon.conf"
printf 'screen=[%064d]normal\nscreen=[DSI-1]disabled\nscreen=[USB-1]disabled\n' 0 >"$tb_conf/seat0.seat.conf"
PATH="$kms/bin:$PATH" OMARCHY_KMSCON_FB_NAME=appledrmfb OMARCHY_KMSCON_DRM_DIR="$tb_drm" \
  OMARCHY_KMSCON_CONF_DIR="$tb_conf" omarchy_kmscon "$kms/log" us en "" /usr/bin/setup
grep -qx -- '--screen=\[DSI-1\]disabled' "$kms/args" || fail "overlong >63-char connector rule fails closed and emits CLI --screen" "$(cat "$kms/args")"

printf 'screen=/dev/dri/card1[DSI-1]normal\nscreen=[DSI-1]disabled\nscreen=[USB-1]disabled\n' >"$tb_conf/seat0.seat.conf"
PATH="$kms/bin:$PATH" OMARCHY_KMSCON_FB_NAME=appledrmfb OMARCHY_KMSCON_DRM_DIR="$tb_drm" \
  OMARCHY_KMSCON_CONF_DIR="$tb_conf" omarchy_kmscon "$kms/log" us en "" /usr/bin/setup
grep -qx -- '--screen=\[DSI-1\]disabled' "$kms/args" || fail "GPU-qualified Pass-1 rule triggers CLI --screen" "$(cat "$kms/args")"
pass "kmscon disables adp and appletbdrm Touch Bar connectors while respecting full seat config coverage"

sed -n '/^keyboard_form() {/,/^}/p' "$ROOT/bin/omarchy-provision-owner" >"$kms/keyboard.sh"
cat >"$kms/form.sh" <<SH
set -euo pipefail
source "$ROOT/install/provisioning/setup-form.sh"
source "$ROOT/install/provisioning/kmscon.sh"
source "$kms/keyboard.sh"
KMSCON_RESUME=$kms/resume
KMSCON_RELAUNCH=75
language=\$1 chosen=\$2 keyboard_label=German keyboard_input_method=none keyboard_xkb_layout=""
clear_logo() { :; }
step() { :; }
omarchy_form_text() { :; }
omarchy_form_language_drawn() { :; }
omarchy_persist_input_selection() { :; }
omarchy_prompt_keyboard() { keyboard=\$chosen; }
apply_keyboard() { :; }
keyboard_form
echo "password form"
SH

kmscon_form() {
  local status=0
  rm -f "$kms/resume"
  out=$(OMARCHY_KMSCON=1 OMARCHY_KMSCON_XKB="$(omarchy_keymap_xkb us)" OMARCHY_KMSCON_FACE="Noto Sans Mono CJK SC" bash "$kms/form.sh" "$1" "$2") || status=$?
  return "$status"
}

kmscon_form en us || fail "the layout kmscon started with needs no relaunch"
[[ $out == *"password form" && ! -e $kms/resume ]] || fail "an unchanged layout goes straight to the password form" "$out"

status=0
kmscon_form en de-latin1 || status=$?
[[ $status == 75 && $out != *"password form"* ]] || fail "another layout stops the attempt before the password form" "status $status: $out"
(source "$kms/resume" && [[ $language == en && $keyboard == de-latin1 && $keyboard_label == German ]]) ||
  fail "the answers so far are saved for the relaunch" "$(cat "$kms/resume" 2>&1)"
[[ $(stat -c %a "$kms/resume") == 600 ]] || fail "the saved answers are root's alone"

status=0
kmscon_form ja us || status=$?
[[ $status == 75 ]] || fail "a language with other Han forms has kmscon started again" "status $status"
pass "the keyboard step has kmscon started again for a new layout or other Han forms, with the answers saved"

# Opening a readable VT supplies only the redirect; every console command is fake.
font_tty=""
for candidate in /dev/tty[0-9]*; do
  if [[ -r $candidate ]] && ( : <"$candidate" ) 2>/dev/null; then
    font_tty=$candidate
    break
  fi
done
if [[ -z $font_tty ]]; then
  skip "no readable VT without root; skipping console font sizing and build failure"
  exit 0
fi

mkdir -p "$lang/bin"
cat >"$lang/bin/stty" <<'EOF'
#!/bin/bash
printf '%s\n' "$FONT_ROWS $FONT_COLS"
EOF
cat >"$lang/bin/showconsolefont" <<'EOF'
#!/bin/bash
printf '%sx%s\n' "$FONT_WIDTH" "$FONT_HEIGHT"
EOF
cat >"$lang/bin/python3" <<'EOF'
#!/bin/bash
printf 'build %s\n' "$2" >>"$FONT_CALLS"
[[ ${FONT_BUILD_FAIL:-0} == 0 ]] || exit 1
printf 'built font\n' >"$3"
EOF
cat >"$lang/bin/setfont" <<'EOF'
#!/bin/bash
printf 'set %s\n' "$*" >>"$FONT_CALLS"
EOF
chmod +x "$lang/bin/"*
export PATH="$lang/bin:$PATH" FONT_CALLS=$lang/font-calls OMARCHY_CONSOLE_FONT_DIR=$lang/fonts
# The last two are one 2560x1104 display in either font: the answer must not depend on which.
for geometry in '50 160 8 16 ter-v16b' '100 320 8 16 ter-v32b' '50 160 16 32 ter-v32b' '69 320 8 16 ter-v16b' '34 160 16 32 ter-v16b'; do
  read -r FONT_ROWS FONT_COLS FONT_WIDTH FONT_HEIGHT expected <<<"$geometry"
  export FONT_ROWS FONT_COLS FONT_WIDTH FONT_HEIGHT
  rm -rf "$OMARCHY_CONSOLE_FONT_DIR"
  : >"$FONT_CALLS"
  omarchy_console_font "$font_tty" || fail "console font can be built for $geometry"
  [[ $(<"$FONT_CALLS") == "build /usr/share/kbd/consolefonts/$expected.psf.gz"$'\n'"set -C $font_tty $OMARCHY_CONSOLE_FONT_DIR/$expected.psf" ]] ||
    fail "console font sizes from pixels for $geometry" "$(cat "$FONT_CALLS")"
done
pass "console font uses 16px for 160x50 and 32px for large displays, and one display gets one size from either font"

rm -rf "$OMARCHY_CONSOLE_FONT_DIR"
: >"$FONT_CALLS"
status=0
FONT_BUILD_FAIL=1 omarchy_console_font "$font_tty" || status=$?
(( status == 1 )) && ! grep -q '^set ' "$FONT_CALLS" || fail "a font that cannot be built fails without applying it"
pass "console font reports a failed build without calling setfont"

# The cell kmscon logs at each start, its last start's when setup restarted it.
kmscon_log=$tmp/kmscon.log
printf '%s\n' "log: kmscon Revision v10.1.0" "font_pango: Using [JetBrainsMono Nerd Font 14] size 14 -> cell size 8x19" \
  "font_pango: Using [JetBrainsMono Nerd Font 27] size 27 -> cell size 16x36" "terminal: Resized terminal to 160x42" >"$kmscon_log"
[[ $(omarchy_kmscon_cell_size "$kmscon_log") == "16 36" ]] || fail "kmscon's cell is read from its log" "$(omarchy_kmscon_cell_size "$kmscon_log")"
[[ -z $(omarchy_kmscon_cell_size "$tmp/no-such-log") ]] || fail "no log, no cell"
pass "kmscon's cell is read from the last start it logged"

# The owner's first login adopts the picture setup painted, in the boot that
# ran setup, until its first shell takes it.
env_home=$tmp/env-home
mkdir -p "$env_home/.local/state/omarchy"
adopts() {
  HOME=$env_home sh -c '. "$1"; echo "${AQ_SPLASH_ADOPT:-}"' sh <(sed 's|/run/omarchy-provision-owner|'"$tmp/provision-run"'|; s|/run/omarchy-splash-hold/adopt|'"$tmp/no-hold"'|' "$ROOT/default/uwsm/env.d/10-omarchy")
}
[[ -z $(adopts) ]] || fail "an ordinary login adopts nothing"
touch "$env_home/.local/state/omarchy/setup-cover.png"
[[ -z $(adopts) ]] || fail "a picture left from an earlier boot is not adopted"
mkdir -p "$tmp/provision-run"
[[ $(adopts) == 1 ]] || fail "the first login after setup adopts the picture setup painted"
rm "$env_home/.local/state/omarchy/setup-cover.png"
[[ -z $(adopts) ]] || fail "a later login adopts nothing"
pass "only the first login after setup adopts the picture setup painted"

# Setup tells the painter where it drew the icon: the console's visible size,
# the icon's place in kmscon's cells, and whose first login gets the picture.
# It runs in a subshell so its stubs and the icon's layout stay out of the
# tests after it.
(
  # shellcheck disable=SC1091
  source "$ROOT/install/provisioning/progress-icon.sh"
  fb=$tmp/fb0
  mkdir -p "$fb"
  source <(sed -n '/^record_finished_icon() {/,/^}/p' "$ROOT/bin/omarchy-provision-owner" | sed "s|/sys/class/graphics/fb0|$fb|g")
  KMSCON_STATE=$tmp/kmscon-state FINISHED_ICON=$tmp/kmscon-state/finished-icon username=owner
  mkdir -p "$KMSCON_STATE"
  progress_icon_term_size() { echo "42 160"; }
  progress_icon_cell_size() { echo "8 16"; }
  progress_icon_layout /dev/null 78
  echo "font_pango: Using [JetBrainsMono Nerd Font 14] size 14 -> cell size 8x19" >"$KMSCON_STATE/kmscon.log"
  # The visible mode, not the framebuffer, which can be allocated taller.
  echo "U:1280x800p-0" >"$fb/modes"
  echo "1280,1600" >"$fb/virtual_size"
  record_finished_icon
  [[ $(<"$FINISHED_ICON") == "1280 800 520 210 16 19 owner" ]] ||
    fail "the painter is told where setup drew the icon, and for whom" "$(cat "$FINISHED_ICON" 2>&1)"
  [[ ! -e $FINISHED_ICON.new ]] || fail "the painter's file is moved into place whole"
  pass "setup tells the painter where it drew the icon, and for whom"

  # No framebuffer to measure, nothing recorded, and setup carries on.
  rm -f "$FINISHED_ICON" "$fb/modes" "$fb/virtual_size"
  ( set -euo pipefail; record_finished_icon ) || fail "a machine without a framebuffer still finishes setup"
  [[ ! -e $FINISHED_ICON ]] || fail "a machine without a framebuffer records no icon"
  pass "a machine without a framebuffer records no icon and finishes setup"
)
