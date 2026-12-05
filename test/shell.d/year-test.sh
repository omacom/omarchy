#!/bin/bash

set -euo pipefail

source "$(dirname "$0")/base-test.sh"

tmp_dir=$(mktemp -d)
trap 'rm -rf "$tmp_dir"' EXIT

stub_bin="$tmp_dir/bin"
mkdir -p "$stub_bin"

# The card is checked as the SVG it was drawn from, so the stand-in for the
# renderer keeps the drawing: rsvg-convert -z 2 <in.svg> -o <out.png>.
cat >"$stub_bin/rsvg-convert" <<'SH'
#!/bin/bash
cp "$3" "$5"
SH

cat >"$stub_bin/journalctl" <<'SH'
#!/bin/bash
[[ -n ${OMARCHY_TEST_BOOTS:-} ]] && cat "$OMARCHY_TEST_BOOTS"
exit 0
SH
chmod +x "$stub_bin"/*

new_home() {
  local home="$tmp_dir/home-$1"
  mkdir -p "$home/Pictures/Screenshots" "$home/Videos" "$home/.local/state/omarchy/agents/usage"
  printf '%s\n' "$home"
}

draw() {
  local home=$1
  shift
  HOME=$home USER=tester PATH="$stub_bin:$ROOT/bin:$PATH" \
    OMARCHY_YEAR_PACMAN_LOG="$home/pacman.log" OMARCHY_YEAR_INSTALL_LOG="$home/install.log" \
    OMARCHY_YEAR_THEME_DIR="$ROOT/themes/tokyo-night" OMARCHY_YEAR_FONT=monospace \
    "$ROOT/bin/omarchy-year" "$@" --save "$home/card.svg"
}

# The value printed in the tile above a label.
tile_value() {
  awk -v label="$2" '
    /font-size="56"/ { gsub(/<[^>]*>/, ""); value = $0 }
    index($0, ">" label "<") { print value; exit }
  ' "$1"
}

test_counts_only_the_year_asked_for() {
  local home card
  home=$(new_home counts)
  cat >"$home/pacman.log" <<'LOG'
[2025-12-30T09:00:00+0000] [PACMAN] starting full system upgrade
[2025-12-30T09:00:01+0000] [ALPM] upgraded old (1-1 -> 1-2)
[2026-01-05T09:00:00+0000] [PACMAN] starting full system upgrade
[2026-01-05T09:00:01+0000] [ALPM] upgraded linux (1-1 -> 1-2)
[2026-01-05T09:00:02+0000] [ALPM] upgraded mesa (1-1 -> 1-2)
[2026-01-05T11:00:00+0000] [PACMAN] starting full system upgrade
[2026-01-06T09:00:00+0000] [ALPM] installed obs-studio (31-1)
[2026-03-10T09:00:00+0000] [PACMAN] starting full system upgrade
[2026-03-10T09:00:01+0000] [ALPM] upgraded hyprland (1-1 -> 1-2)
LOG
  touch "$home/Pictures/Screenshots/screenshot-2026-01-06_10-00-00-kitty.png" \
    "$home/Pictures/Screenshots/screenshot-2026-01-07_10-00-00.png" \
    "$home/Pictures/Screenshots/screenshot-2025-11-01_10-00-00.png" \
    "$home/Pictures/Screenshots/notes.png" \
    "$home/Videos/screenrecording-2026-01-07_12-00-00.mp4" \
    "$home/Videos/timelapse-2026-01-08_09-00-00.mp4" \
    "$home/Videos/holiday.mp4"
  printf '%s\n' '{"ready":true,"name":"Claude Code","activeDates":["2025-12-31","2026-01-07","2026-01-08","2026-01-09"]}' \
    >"$home/.local/state/omarchy/agents/usage/claude.json"
  printf '%s\n' '{"ready":true,"name":"Codex","activeDates":["2026-01-09"]}' \
    >"$home/.local/state/omarchy/agents/usage/codex.json"
  printf '%s\n' '{"ready":false,"name":"Unused","activeDates":["2026-02-01"]}' \
    >"$home/.local/state/omarchy/agents/usage/unused.json"

  draw "$home" 2026 >/dev/null
  card="$home/card.svg"

  [[ $(tile_value "$card" "system updates") == 2 ]] || fail "counts the days the system was updated, not each run" "$(cat "$card")"
  [[ $(tile_value "$card" "packages upgraded") == 3 ]] || fail "counts the packages upgraded that year" "$(cat "$card")"
  [[ $(tile_value "$card" "new package") == 1 ]] || fail "counts the packages installed that year, named in the singular for one"
  [[ $(tile_value "$card" "screenshots") == 2 ]] || fail "counts the screenshots Omarchy named that year"
  [[ $(tile_value "$card" "recordings") == 2 ]] || fail "counts recordings and timelapses that year"
  [[ $(tile_value "$card" "days with agents") == 3 ]] || fail "counts the days any agent in use was used that year"
  grep -q '>mostly Claude Code<' "$card" || fail "names the agent used on the most days"
  grep -q '>2026<' "$card" || fail "titles the card with the year"
  grep -q ">TESTER'S YEAR IN<" "$card" || fail "names whose year it is"
  # Days with anything on them: Jan 5, 6, 7, 8, 9 and Mar 10, five of them in a row.
  grep -q 'font-size="150"[^>]*>6<' "$card" || fail "counts every day with something on it once"
  grep -q 'font-size="72"[^>]*>5<' "$card" || fail "finds the longest run of days in a row"
  pass "the card counts only the year asked for, each thing once"
}

test_heat_map_covers_every_day() {
  local home card
  home=$(new_home heatmap)
  : >"$home/pacman.log"
  for day in 02 03 04; do
    printf '[2024-03-%sT09:00:00+0000] [PACMAN] starting full system upgrade\n' "$day" >>"$home/pacman.log"
  done
  for n in 1 2 3 4 5 6; do
    printf '[2024-03-04T09:00:0%sZ] [ALPM] upgraded pkg%s (1 -> 2)\n' "$n" "$n" >>"$home/pacman.log"
  done

  draw "$home" 2024 >/dev/null
  card="$home/card.svg"

  [[ $(grep -c '<rect [^>]*rx="2"' "$card") == 366 ]] || fail "draws a square for every day of a leap year"
  # 2024 opens on a Monday, so 4 March is the top of the tenth column and 2 March
  # the sixth row of the ninth.
  # The login screen's bands of the theme's accent: the lightest for the busiest
  # day on a dark theme, a deeper one for a quieter day.
  local -a bands
  mapfile -t bands < <("$ROOT/bin/omarchy-theme-logo-colors" 7aa2f7)
  grep -q "x=\"230.9\" y=\"588.0\"[^>]*fill=\"${bands[0]}\"" "$card" || fail "lights the busiest day in the lightest band" "$(grep 'x="230.9"' "$card")"
  grep -q "x=\"213.3\" y=\"676.3\"[^>]*fill=\"${bands[9]}\"" "$card" || fail "keeps a quieter day in a deeper band" "$(grep 'x="213.3"' "$card")"
  pass "the heat map has a square for every day, shaded in the login screen's bands"
}

test_draws_a_card_from_an_empty_machine() {
  local home card
  home=$(new_home empty)

  draw "$home" 2026 >/dev/null || fail "draws a card when nothing has happened yet"
  card="$home/card.svg"

  [[ $(tile_value "$card" "system updates") == 0 ]] || fail "shows no updates on an empty machine"
  grep -q 'font-size="150"[^>]*>0<' "$card" || fail "shows no days on an empty machine"
  pass "a machine with no history still gets a card"
}

test_rejects_what_it_does_not_take() {
  local home
  home=$(new_home usage)
  if draw "$home" --frobnicate >/dev/null 2>&1; then
    fail "refuses an argument it does not take"
  fi
  pass "an unknown argument is refused"
}

# The days in the terminal's heat map, leaving out the legend under it.
day_squares() { grep -v ' more$' <<<"$1" | grep -o '■' | wc -l; }

# The year as the terminal draws it, without colors so the text can be read.
in_terminal() {
  local home=$1
  shift
  HOME=$home USER=tester PATH="$stub_bin:$ROOT/bin:$PATH" NO_COLOR=1 COLUMNS=${COLUMNS:-140} LINES=60 \
    OMARCHY_YEAR_PACMAN_LOG="$home/pacman.log" OMARCHY_YEAR_INSTALL_LOG="$home/install.log" \
    OMARCHY_YEAR_THEME_DIR="$ROOT/themes/tokyo-night" \
    "$ROOT/bin/omarchy-year" "$@" --terminal
}

test_draws_the_year_in_the_terminal() {
  local home out
  home=$(new_home terminal)
  {
    printf '[%sT12:30:00+0330] [PACMAN] starting full system upgrade\n' 2025-01-06
    printf '[%sT12:30:00+0330] [ALPM] upgraded linux (1-1 -> 1-2)\n' 2025-01-06
    printf '[%sT12:30:00+0330] [ALPM] upgraded mesa (1-1 -> 1-2)\n' 2025-01-07
  } >"$home/pacman.log"
  touch "$home/Pictures/Screenshots/screenshot-2025-01-07_10-00-00.png"
  printf '%s\n' '{"ready":true,"name":"Codex","activeDates":["2025-01-08"]}' \
    >"$home/.local/state/omarchy/agents/usage/codex.json"

  out=$(in_terminal "$home" 2025) || fail "draws the year in the terminal"

  [[ $(day_squares "$out") == 365 ]] || fail "draws a square for every day in the terminal" "$out"
  grep -q 'days at the keyboard' <<<"$out" || fail "names the days at the keyboard" "$out"
  grep -q 'longest streak: 3 days' <<<"$out" || fail "names the longest streak" "$out"
  grep -qE '󰑓  1 +' <<<"$out" || fail "shows the system updates" "$out"
  grep -q '   system update ' <<<"$out" || fail "names one update in the singular" "$out"
  grep -q 'day with agents · Codex' <<<"$out" || fail "names the agent beside one day with agents" "$out"
  grep -q 'omarchy year --image' <<<"$out" || fail "says how to share it as a picture" "$out"
  grep -q "T E S T E R ' S   Y E A R   I N" <<<"$out" || fail "names whose year it is in the terminal" "$out"
  pass "the year is drawn in the terminal, every day and every count"
}

test_fits_a_narrow_terminal() {
  local home out widest
  home=$(new_home narrow)
  : >"$home/pacman.log"

  out=$(COLUMNS=90 in_terminal "$home" 2025)
  widest=$(LC_ALL=C.UTF-8 wc -L <<<"$out")
  (( widest <= 90 )) || fail "fits a terminal 90 columns wide" "widest line: $widest"
  [[ $(day_squares "$out") == 365 ]] || fail "still draws every day when narrow"
  pass "a narrow terminal gets the whole year in fewer columns"
}

test_counts_a_boot_by_the_day_it_began() {
  local home card
  home=$(new_home boots)
  : >"$home/pacman.log"
  # A boot over New Year names a day of each year on its row; the boots after it
  # still count by the day they began, not the day they ended.
  cat >"$home/boots" <<'BOOTS'
IDX BOOT ID                          FIRST ENTRY                 LAST ENTRY
 -2 0a1b2c3d4e5f60718293a4b5c6d7e8f9 Wed 2025-12-31 22:00:00 +0330 Thu 2026-01-01 02:00:00 +0330
 -1 1a1b2c3d4e5f60718293a4b5c6d7e8f9 Sat 2026-02-14 09:00:00 +0330 Sat 2026-02-14 18:00:00 +0330
  0 2a1b2c3d4e5f60718293a4b5c6d7e8f9 Fri 2026-03-20 09:00:00 +0330 Sat 2026-03-21 01:00:00 +0330
BOOTS

  OMARCHY_TEST_BOOTS="$home/boots" draw "$home" 2026 >/dev/null
  card="$home/card.svg"

  grep -q 'font-size="150"[^>]*>2<' "$card" || fail "counts each boot on the day it began" "$(grep 'font-size="150"' "$card")"
  grep -q 'font-size="72"[^>]*>1<' "$card" || fail "keeps boots on days apart out of one streak"
  pass "a boot counts on the day it began, even after one over New Year"
}

test_counts_agent_days_the_record_no_longer_holds() {
  local home card
  home=$(new_home agent-days)
  : >"$home/pacman.log"
  # Cursor's record holds only the last week; the days every refresh saw are
  # kept beside it.
  mkdir -p "$home/.local/state/omarchy/agents/days"
  printf '%s\n' 2026-03-01 2026-03-02 2026-03-03 2026-03-04 >"$home/.local/state/omarchy/agents/days/cursor"
  printf '%s\n' '{"ready":true,"name":"Cursor","activeDates":["2026-03-04","2026-03-05"]}' \
    >"$home/.local/state/omarchy/agents/usage/cursor.json"
  # An account's days include other computers, so they aren't this machine's.
  printf '%s\n' '{"ready":true,"name":"Fireworks","scope":"account","activeDates":["2026-06-01","2026-06-02"]}' \
    >"$home/.local/state/omarchy/agents/usage/fireworks.json"

  draw "$home" 2026 >/dev/null
  card="$home/card.svg"

  [[ $(tile_value "$card" "days with agents") == 5 ]] || fail "counts the days refreshes kept as well as the record's" "$(tile_value "$card" "days with agents")"
  grep -q '>mostly Cursor<' "$card" || fail "names the agent from its record"
  [[ $(grep -o 'font-size="150"[^>]*>[0-9]*<' "$card" | grep -o '>[0-9]*<') == '>5<' ]] ||
    fail "leaves an account's days, which include other computers, out" "$(grep 'font-size="150"' "$card")"
  pass "agent days count the whole year, not only the record's last week"
}

test_writes_counts_in_the_language_digits() {
  local home card
  home=$(new_home digits)
  printf '[2026-01-05T09:00:00+0330] [ALPM] upgraded pkg%s (1 -> 2)\n' 1 2 3 >"$home/pacman.log"
  echo fa >"$home/language"

  OMARCHY_LANGUAGE_FILE="$home/language" draw "$home" 2026 >/dev/null
  card="$home/card.svg"

  grep -q 'font-size="150"[^>]*>۱<' "$card" || fail "writes the days in Persian digits" "$(grep 'font-size="150"' "$card")"
  grep -q 'font-size="56"[^>]*>۳<' "$card" || fail "writes the counts in Persian digits" "$(grep 'font-size="56"' "$card")"
  pass "counts are written in the language's own digits"
}

test_is_listed_with_the_command_groups() {
  OMARCHY_PATH="$ROOT" PATH="$ROOT/bin:$PATH" "$ROOT/bin/omarchy" 2>/dev/null | grep -qE '^ +year +' ||
    fail "lists year with the command groups"
  pass "omarchy lists year with its command groups"
}

test_counts_only_the_year_asked_for
test_heat_map_covers_every_day
test_draws_a_card_from_an_empty_machine
test_rejects_what_it_does_not_take
test_draws_the_year_in_the_terminal
test_fits_a_narrow_terminal
test_counts_a_boot_by_the_day_it_began
test_counts_agent_days_the_record_no_longer_holds
test_writes_counts_in_the_language_digits
test_is_listed_with_the_command_groups
