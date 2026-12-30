# The install progress screen: Omi, Omarchy's mascot, thinking while setup works,
# with the percentage, a status line and a tip beneath it.
#
# The ISO install dashboard and first-boot setup (omarchy-provision-owner) both
# draw it, so an install that finishes on first boot continues on the screen it
# started on. The ISO vendors this very file out of the runtime package it
# bundles, as it does setup-form.sh, so the two can never draw it differently.
# Each caller keeps its own progress model and hands this the per-mille result.
#
# Sourcing this file only defines functions and state; it never draws.
#
#   progress_icon_layout <tty> <text-width>  measure the console, build the icon
#   progress_icon_static                     clear and draw Omi whole
#   progress_icon_frame <pm> [status] [tip]  ease toward pm and draw one frame
#   progress_icon_finish                     ease to the end and draw it solid
#   progress_icon_pixels <w> <h> [<cw> <ch>] where the solid icon is, in pixels
#
# Frames go to stdout; the caller points that at the console.

PROGRESS_ICON_CSI=$'\033['
PROGRESS_ICON_RESET="${PROGRESS_ICON_CSI}0m"
PROGRESS_ICON_ESCAPE=$'\033''\[[0-9;?]*[A-Za-z]'

# The icon uses half-block glyphs, scaled to the terminal's actual cell aspect
# ratio so its square silhouette stays square. No graphics protocol is needed.
# Coordinates follow the 15 x 15 grid of Omarchy's icon.svg.
ICON_WIDTH=30
ICON_COLUMN=2
ICON_SCALE=1
ICON_HEIGHT=15
ICON_TOP=1
ICON_LEFT=1
CELL_WIDTH=8
CELL_HEIGHT=16
ICON_FRAME=""
ICON_TTY=/dev/tty
ICON_SIZE=""
ICON_COLS=80
ICON_FRAMES=0
ICON_TEXT_WIDTH=78
ICON_TEXT_LIMIT=78
ICON_DISPLAY_PM=0
ICON_TARGET_PM=0
# Omarchy's icon on its 15 x 15 grid, a row a line.
ICON_MASK=(
  111111111111111
  100000010000001
  101111110001101
  101000000000101
  101000000000101
  101000000000101
  101000000000101
  111000000000101
  101000000000101
  101000000000101
  101000000000101
  101000000000101
  101111111111101
  100000010000001
  111111110111111
)

# Omi is this icon come to life: it opens as the solid icon, then light chases
# around the inner shape while two eyes look side to side, and it settles back
# into the solid icon as progress_icon_finish sweeps to the end. This is the
# "thinking" mode of the Omi kit 1.0.0 (https://github.com/tahayvr/omi).
ICON_OPENING=600   # ms as the solid icon
ICON_WAKING=620    # ms for the eyes to open and the inner shape to dim
ICON_LAP=2400      # ms for the light to go around
ICON_GLANCE=6000   # ms for the eyes to look one way, the other and back
ICON_TIME=0        # ms since the first frame
ICON_SEEN=0
ICON_SETTLED=0     # percent of the way back to the solid icon
ICON_FULL="" ICON_UPPER="" ICON_LOWER="" ICON_BLANK=""
# The color of each square of the grid, the inner shape's squares in the order
# the light takes them, and each console row as last drawn.
declare -a ICON_SHADE=() ICON_RING=() ICON_SHOWN=()
# How far the eyes are to the side, in thousandths of a square: a sine.
ICON_LOOK=(0 383 707 924 1000 924 707 383 0 -383 -707 -924 -1000 -924 -707 -383 0)

# Read the actual character dimensions instead of assuming an 8 x 16 font.
# Desktop terminals expose pixels in their window size. A Linux VT leaves those
# at zero but reports its font through KDFONTOP.
progress_icon_cell_size() {
  python3 - "$1" <<'PY'
import fcntl
import struct
import sys
import termios

with open(sys.argv[1], "r+b", buffering=0) as terminal:
  fd = terminal.fileno()
  rows, cols, width, height = struct.unpack(
    "HHHH", fcntl.ioctl(fd, termios.TIOCGWINSZ, bytes(8)))
  if rows and cols and width and height:
    print(round(width / cols), round(height / rows))
    sys.exit()
  try:
    # KD_FONT_OP_GET with no data pointer fills in only the size, but the
    # kernel refuses with ENOSPC a font larger than the width and height
    # passed in. A plain GET returns fonts up to 32 rows, and none here is
    # wider than 16, so 32 x 32 lets it answer.
    font = bytearray(struct.pack("@5IP", 1, 0, 32, 32, 0, 0))
    fcntl.ioctl(fd, 0x4B72, font)  # KDFONTOP / KD_FONT_OP_GET, no glyph data
    _, _, width, height, _ = struct.unpack_from("@5I", font)
    if width and height:
      print(width, height)
      sys.exit()
  except OSError:
    pass
  print(8, 16)  # Conventional console font when dimensions aren't available.
PY
}

progress_icon_term_size() { stty size 2>/dev/null <"$ICON_TTY" || printf '24 80\n'; }

# The screen columns each of the icon's 15 grid columns takes at <scale>. Every
# grid column gets the same whole number, the nearest to square in this font,
# so a font that isn't 2:1, like sun12x22, neither drops a column nor draws some
# strokes narrower than others.
progress_icon_column() {
  ICON_COLUMN=$(( ($1 * CELL_HEIGHT + CELL_WIDTH) / (2 * CELL_WIDTH) ))
  (( ICON_COLUMN > 0 )) || ICON_COLUMN=1
}

progress_icon_build() {
  local x y
  progress_icon_column "$1"
  ICON_SCALE=$1
  ICON_WIDTH=$((15 * ICON_COLUMN))
  ICON_HEIGHT=$(((15 * ICON_SCALE + 1) / 2))
  printf -v ICON_BLANK '%*s' "$ICON_COLUMN" ''
  ICON_FULL=${ICON_BLANK// /█} ICON_UPPER=${ICON_BLANK// /▀} ICON_LOWER=${ICON_BLANK// /▄}
  ICON_RING=()
  # From the bottom middle, left, up, across the top, down and back.
  for ((x=8; x>=2; x--)); do ICON_RING+=($((12 * 15 + x))); done
  for ((y=11; y>=2; y--)); do ICON_RING+=($((y * 15 + 2))); done
  for x in 3 4 5 6 7 11 12; do ICON_RING+=($((2 * 15 + x))); done
  for ((y=3; y<=12; y++)); do ICON_RING+=($((y * 15 + 12))); done
  for ((x=11; x>=9; x--)); do ICON_RING+=($((12 * 15 + x))); done
  progress_icon_solid
}

progress_icon_solid() {
  local i
  for ((i=0; i<225; i++)); do
    ICON_SHADE[i]=""
    (( ${ICON_MASK[i / 15]:i % 15:1} )) && ICON_SHADE[i]=32
  done
  return 0
}

# Append the squares from grid column <from> to <to> on console row <row>. Each
# character holds two half rows with a color of their own.
progress_icon_squares() {
  local row="$1" from="$2" to="$3" upper lower x
  local top=$((row * 2 / ICON_SCALE * 15)) bottom=$(((row * 2 + 1) / ICON_SCALE * 15))
  ICON_FRAME+="${PROGRESS_ICON_CSI}$((ICON_TOP + row));$((ICON_LEFT + from * ICON_COLUMN))H"
  for ((x=from; x<=to; x++)); do
    upper=${ICON_SHADE[top + x]} lower=${ICON_SHADE[bottom + x]:-}
    if [[ -z $upper$lower ]]; then
      ICON_FRAME+="$PROGRESS_ICON_RESET$ICON_BLANK"
    elif [[ $upper == "$lower" ]]; then
      ICON_FRAME+="${PROGRESS_ICON_CSI}${upper};49m$ICON_FULL"
    elif [[ -z $lower ]]; then
      ICON_FRAME+="${PROGRESS_ICON_CSI}${upper};49m$ICON_UPPER"
    elif [[ -z $upper ]]; then
      ICON_FRAME+="${PROGRESS_ICON_CSI}${lower};49m$ICON_LOWER"
    elif [[ $upper == "90" ]]; then
      # The VT reads bright backgrounds (100-107) as normal ones (40-47), so
      # grey is always the foreground.
      ICON_FRAME+="${PROGRESS_ICON_CSI}90;$((lower + 10))m$ICON_UPPER"
    else
      # 32 is 42 as a background, and 38;2;... is 48;2;...
      ICON_FRAME+="${PROGRESS_ICON_CSI}${lower};$((${upper%%;*} + 10))"
      [[ $upper == *";"* ]] && ICON_FRAME+=";${upper#*;}"
      ICON_FRAME+="m$ICON_LOWER"
    fi
  done
}

# Set the variable <name> to the green <opacity> thousandths strong. kmscon
# draws 24-bit color as given, so there it is blended into the background: both
# are its palette's, in kmscon.sh. The VT has only 16 colors: green, then grey.
progress_icon_green() {
  local o="$2" color=""
  if (( o >= 980 )); then
    color=32
  elif [[ ${OMARCHY_KMSCON:-} == 1 ]]; then
    color="38;2;$((26 + 132 * o / 1000));$((27 + 179 * o / 1000));$((38 + 68 * o / 1000))"
  elif (( o >= 750 )); then
    color=32
  elif (( o >= 250 )); then
    color=90
  fi
  printf -v "$1" '%s' "$color"
}

# Draw Omi as it is at ICON_TIME: the rows of the inner shape, then the eyes.
progress_icon_omi() {
  local full="$1" ms=$((ICON_TIME - ICON_OPENING)) awake count=${#ICON_RING[@]}
  local i head behind opacity row last frame="" look x x0 x1 x2 x3 y y0 y1 top bottom eyes
  (( ms < 0 )) && ms=0
  awake=$((ms * 1000 / ICON_WAKING))
  (( awake > 1000 )) && awake=1000
  awake=$((awake * awake / 1000 * (3000 - 2 * awake) / 1000 * (100 - ICON_SETTLED) / 100))

  # The light is strongest at its head and fades over the eight squares behind
  # it; the rest of the shape stays faint.
  head=$((ms % ICON_LAP * count * 1000 / ICON_LAP))
  for ((i=0; i<count; i++)); do
    behind=$(((head - i * 1000 + count * 1000) % (count * 1000)))
    opacity=150
    (( behind < 8000 )) && opacity=$((1000 - 850 * behind / 8000))
    progress_icon_green "ICON_SHADE[${ICON_RING[i]}]" "$((1000 - awake * (1000 - opacity) / 1000))"
  done

  last=$(((13 * ICON_SCALE - 1) / 2))
  for ((row=ICON_SCALE; row<=last; row++)); do
    ICON_FRAME=""
    if (( row * 2 < 3 * ICON_SCALE || row * 2 + 1 >= 12 * ICON_SCALE )); then
      progress_icon_squares "$row" 2 12
    else
      progress_icon_squares "$row" 2 2
      progress_icon_squares "$row" 12 12
    fi
    [[ $full == 0 && $ICON_FRAME == "${ICON_SHOWN[row]:-}" ]] || frame+=$ICON_FRAME
    ICON_SHOWN[row]=$ICON_FRAME
  done

  # Two eyes a square wide and two tall, that open from their middles. They move
  # by single columns, not whole squares.
  i=$((ms % ICON_GLANCE * 16)) x=$((i % ICON_GLANCE)) i=$((i / ICON_GLANCE))
  look=$((ICON_LOOK[i] + (ICON_LOOK[i + 1] - ICON_LOOK[i]) * x / ICON_GLANCE))
  x0=$(((5500 + look - awake / 2) * ICON_COLUMN + 500)) x1=$(((5500 + look + awake / 2) * ICON_COLUMN + 500))
  x2=$(((x0 + 4000 * ICON_COLUMN) / 1000)) x3=$(((x1 + 4000 * ICON_COLUMN) / 1000))
  x0=$((x0 / 1000)) x1=$((x1 / 1000))
  y0=$((((5500 - awake) * ICON_SCALE + 500) / 1000)) y1=$((((5500 + awake) * ICON_SCALE + 500) / 1000))
  eyes="${PROGRESS_ICON_CSI}32;49m"
  for ((row=9 * ICON_SCALE / 4; row * 4 < 13 * ICON_SCALE + 1; row++)); do
    y=$((row * 2)) top=0 bottom=0
    (( y >= y0 && y < y1 )) && top=1
    (( y + 1 >= y0 && y + 1 < y1 )) && bottom=1
    eyes+="${PROGRESS_ICON_CSI}$((ICON_TOP + row));$((ICON_LEFT + 4 * ICON_COLUMN))H"
    for ((x=4 * ICON_COLUMN; x<11 * ICON_COLUMN; x++)); do
      if (( top + bottom == 0 || !((x >= x0 && x < x1) || (x >= x2 && x < x3)) )); then
        eyes+=" "
      elif (( top && bottom )); then
        eyes+="█"
      elif (( top )); then
        eyes+="▀"
      else
        eyes+="▄"
      fi
    done
  done
  ICON_FRAME=$frame$eyes
}

# Draw Omi, or at 1000 the solid icon. All of it when <full>, else what moves.
progress_icon_render() {
  local pm="$1" full="${2:-0}" row whole=""
  if (( full || pm == 1000 )); then
    progress_icon_solid
    ICON_FRAME=""
    for ((row=0; row<ICON_HEIGHT; row++)); do
      progress_icon_squares "$row" 0 14
    done
    whole=$ICON_FRAME
  fi
  ICON_FRAME=""
  (( pm == 1000 )) || progress_icon_omi "$full"
  printf '%s%s%s' "$whole" "$ICON_FRAME" "$PROGRESS_ICON_RESET"
}

# Set the variable <name> to the columns <text> takes: CJK and fullwidth
# characters take two, so counting characters would center Chinese half its
# width too far right (the installer draws it in kmscon).
# The ranges are written as escapes because editors may normalize a literal
# U+F900 into U+8C48. Outside a UTF-8 locale bash counts bytes, so nothing is
# doubled there.
progress_icon_width() {
  local probe=é narrow wide=
  if (( ${#probe} == 1 )); then
    printf -v narrow '[^\u1100-\u115F\u2E80-\u3029\u3030-\u303E\u3040-\u3098\u309B-\uA4CF\uAC00-\uD7A3\uF900-\uFAFF\uFE10-\uFE19\uFE30-\uFE4F\uFF00-\uFF60\uFFE0-\uFFE6\U0001F300-\U0001F64F\U0001F900-\U0001F9FF\U00020000-\U0003FFFD]'
    wide=${2//$narrow/}
  fi
  printf -v "$1" '%s' $((${#2} + ${#wide}))
}

# Center one line of text, escapes included, across the console the layout
# measured. The text is measured in bash, so drawing a line starts no process.
progress_icon_line() {
  local text="$1" plain pad width
  printf -v plain '%b' "$text"
  while [[ $plain =~ $PROGRESS_ICON_ESCAPE ]]; do
    plain=${plain/"${BASH_REMATCH[0]}"/}
  done
  progress_icon_width width "$plain"
  pad=$(( (ICON_COLS - width) / 2 ))
  (( pad < 0 )) && pad=0
  printf '\r%s2K%*s%b%s\n' "$PROGRESS_ICON_CSI" "$pad" '' "$text" "$PROGRESS_ICON_RESET"
}

# Set the variable <name> to <text>, cut to the text width.
progress_icon_truncate() {
  local text="$2" width="$ICON_TEXT_WIDTH" columns
  (( width < 1 )) && width=1
  progress_icon_width columns "$text"
  if (( columns > width )); then
    # Each character takes at most two columns, so dropping half the excess
    # never cuts too much and a couple of passes reach the width.
    text=${text:0:$((width - 1))}
    progress_icon_width columns "$text"
    while (( columns > width - 1 )); do
      text=${text:0:$((${#text} - (columns - width + 2) / 2))}
      progress_icon_width columns "$text"
    done
    printf -v "$1" '%s…' "$text"
  else
    printf -v "$1" '%s' "$text"
  fi
}

# Pick the largest icon the console fits and center it, with the five text rows
# beneath it, vertically. The text never runs wider than <text-width>, which is
# kept apart from the width the current console leaves, so a console that
# shrinks and grows back shows the full text again.
progress_icon_layout() {
  local rows cols scale=1 top
  ICON_TTY="${1:-/dev/tty}"
  [[ -n ${2:-} ]] && ICON_TEXT_LIMIT=$2
  ICON_SIZE="$(progress_icon_term_size)"
  read -r rows cols <<<"$ICON_SIZE"
  [[ $rows =~ ^[0-9]+$ ]] || rows=24
  [[ $cols =~ ^[0-9]+$ ]] || cols=80
  ICON_COLS=$cols
  read -r CELL_WIDTH CELL_HEIGHT < <(progress_icon_cell_size "$ICON_TTY" 2>/dev/null || printf '8 16\n')
  (( rows >= 34 && cols >= 49 )) && scale=2
  (( rows >= 50 && cols >= 64 )) && scale=3
  progress_icon_column "$scale"
  while (( scale > 1 && 15 * ICON_COLUMN > cols - 4 )); do
    scale=$((scale - 1))
    progress_icon_column "$scale"
  done
  progress_icon_build "$scale"
  top=$(( (rows - ICON_HEIGHT - 5) / 2 ))
  (( top < 0 )) && top=0
  ICON_TOP=$((top + 1))
  ICON_LEFT=$(( (cols - ICON_WIDTH) / 2 + 1 ))
  (( ICON_LEFT < 1 )) && ICON_LEFT=1
  ICON_TEXT_WIDTH=$((cols - 2))
  (( ICON_TEXT_WIDTH > ICON_TEXT_LIMIT )) && ICON_TEXT_WIDTH=$ICON_TEXT_LIMIT
  return 0
}

# Print "<x> <y> <column> <row>": where the last layout put the icon on a
# <width> x <height> pixel console of <cw> x <ch> pixel cells, and the size of
# one square of its 15 x 15 grid. kmscon fills the screen with whole cells and
# centers them. Without the cell, it is taken from that: right only while the
# space left over is less than the rows, which a tall screen's isn't.
progress_icon_pixels() {
  local width=$1 height=$2 cell_width=${3:-} cell_height=${4:-} rows cols half row
  read -r rows cols <<<"$ICON_SIZE"
  (( rows > 0 && cols > 0 && width >= cols && height >= rows )) || return 1
  [[ $cell_width =~ ^[1-9][0-9]*$ ]] || cell_width=$((width / cols))
  [[ $cell_height =~ ^[1-9][0-9]*$ ]] || cell_height=$((height / rows))
  (( cols * cell_width <= width && rows * cell_height <= height )) || return 1
  half=$((ICON_SCALE * cell_height))
  row=$((half / 2))
  (( half % 2 )) && row+=".5"
  printf '%d %d %d %s\n' \
    "$(( (width - cols * cell_width) / 2 + (ICON_LEFT - 1) * cell_width ))" \
    "$(( (height - rows * cell_height) / 2 + (ICON_TOP - 1) * cell_height ))" \
    "$((ICON_COLUMN * cell_width))" "$row"
}

progress_icon_static() {
  local rebuild="${1:-0}"
  if (( rebuild )) || [[ -z $ICON_SIZE ]]; then
    progress_icon_layout "$ICON_TTY"
  fi
  printf '%s2J%sH' "$PROGRESS_ICON_CSI" "$PROGRESS_ICON_CSI"
  progress_icon_render "$ICON_DISPLAY_PM" 1
}

progress_icon_draw() {
  local status="${1:-}" tip="${2:-}" shown_status="" shown_tip
  progress_icon_render "$ICON_DISPLAY_PM"

  printf '%s%d;1H' "$PROGRESS_ICON_CSI" "$((ICON_TOP + ICON_HEIGHT + 1))"
  progress_icon_line "${PROGRESS_ICON_CSI}32m$((ICON_DISPLAY_PM / 10))%"
  progress_icon_line ""
  if [[ -n $status ]]; then
    progress_icon_truncate shown_status "$status"
    progress_icon_line "${PROGRESS_ICON_CSI}2m$shown_status"
  else
    progress_icon_line ""
  fi
  progress_icon_truncate shown_tip "$tip"
  progress_icon_line "${PROGRESS_ICON_CSI}2m$shown_tip"
  printf '%sJ' "$PROGRESS_ICON_CSI"
}

# Draw one frame toward <pm>, which must never go back. Phase jumps ease over
# several frames.
# The status row is blank when no status is given, so the layout never changes
# height. Callers draw ten frames a second while setup works the disk, so a
# frame starts no process except the console size check on every fifth.
progress_icon_frame() {
  local pm="${1:-0}" status="${2:-}" tip="${3:-}" step
  [[ $pm =~ ^[0-9]+$ ]] || pm=$ICON_TARGET_PM
  (( pm > 1000 )) && pm=1000
  (( pm < ICON_TARGET_PM )) && pm=$ICON_TARGET_PM
  ICON_TARGET_PM=$pm
  # The framebuffer can settle late in VMs. Rebuild at the new size, preserving
  # progress, instead of leaving the drawing at the old screen coordinates.
  if (( ICON_FRAMES++ % 5 == 0 )); then
    [[ "$(progress_icon_term_size)" == "$ICON_SIZE" ]] || progress_icon_static 1
  fi
  step=$(( (ICON_TARGET_PM - ICON_DISPLAY_PM + 3) / 4 ))
  ICON_DISPLAY_PM=$((ICON_DISPLAY_PM + step))
  progress_icon_clock
  progress_icon_draw "$status" "$tip"
}

# Move Omi's clock on. The system's can be set mid-install, so it never goes
# back or skips ahead.
progress_icon_clock() {
  local now=$((${EPOCHREALTIME//[!0-9]/} / 1000)) passed
  passed=$((now - ICON_SEEN))
  (( ICON_SEEN && passed > 0 )) && ICON_TIME=$((ICON_TIME + (passed > 250 ? 250 : passed)))
  ICON_SEEN=$now
}

# Settle Omi back into the icon in at most five frames, then draw it solid. Only
# a successful run calls this. Fixed steps keep completion crisp (~0.15s) instead
# of crawling asymptotically through the last few percent.
progress_icon_finish() {
  local status="${1:-}" tip="${2:-}" remaining step from=$ICON_DISPLAY_PM
  ICON_TARGET_PM=1000
  remaining=$((1000 - ICON_DISPLAY_PM))
  if (( remaining > 0 )); then
    step=$(( (remaining + 4) / 5 ))
    (( step < 50 )) && step=50
    while (( ICON_DISPLAY_PM + step < 1000 )); do
      ICON_DISPLAY_PM=$((ICON_DISPLAY_PM + step))
      ICON_SETTLED=$(((ICON_DISPLAY_PM - from) * 100 / (1000 - from)))
      progress_icon_draw "$status" "$tip"
      sleep 0.03
    done
  fi
  ICON_DISPLAY_PM=1000
  progress_icon_draw "$status" "$tip"
}
