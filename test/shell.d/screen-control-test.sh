#!/bin/bash

# omarchy-screen-control and the check it runs first: reach the machine or say
# why not without a long wait, then open its desktop or go to the window that
# already shows it.

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

WORKDIR=$(mktemp -d)
trap 'rm -rf "$WORKDIR"' EXIT

LOG="$WORKDIR/log"
export HOME="$WORKDIR/home"
export XDG_RUNTIME_DIR="$WORKDIR/run"
mkdir -p "$WORKDIR/bin" "$LOG" "$HOME" "$XDG_RUNTIME_DIR"

expect() {
  [[ $2 == "$3" ]] || fail "$1" "expected: $3"$'\n'"     got: $2"
  pass "$1"
}

# A message as the English catalog words it, so a rewording breaks no test.
msg() {
  "$ROOT/bin/omarchy-i18n" "$@"
}

expect_in() {
  [[ $2 == *"$3"* ]] || fail "$1" "expected to find: $3"$'\n'"              in: $2"
  pass "$1"
}

# ssh as the scenario file says: what it prints on stderr, how long it waits,
# and the status it ends with. lanbox is a LAN host, the rest are on the
# tailnet.
cat >"$WORKDIR/bin/ssh" <<SH
#!/bin/bash
for arg in "\$@"; do
  if [[ \$arg == -G ]]; then
    case \${!#} in
    lanbox) echo "hostname 192.168.1.50" ;;
    cgnat) echo "hostname 100.64.0.9" ;;
    *) echo "hostname 100.64.0.2" ;;
    esac
    echo "stricthostkeychecking ask"
    exit 0
  fi
done
printf '%s\n' "\$*" >"$LOG/ssh"
says="" waits=0 ends=0
[[ -e "$WORKDIR/scenario" ]] && source "$WORKDIR/scenario"
[[ -n \$says ]] && echo "\$says" >&2
(( waits == 0 )) || sleep "\$waits"
(( ends == 0 )) && echo /usr/bin/gliff
exit "\$ends"
SH
cat >"$WORKDIR/bin/omarchy-runs-tailscale" <<'SH'
#!/bin/bash
exit 0
SH
# Connected to a tailnet with one peer, desk, unless the test stops it.
cat >"$WORKDIR/bin/tailscale" <<SH
#!/bin/bash
if [[ \$1 == "debug" ]]; then
  echo '{"ControlURL":"https://controlplane.tailscale.com"}'
  exit 0
fi
state=Running
[[ -e "$WORKDIR/tailscale-stopped" ]] && state=Stopped
printf '{"BackendState":"%s","Peer":{"k":{"DNSName":"desk.tail1234.ts.net.","TailscaleIPs":["100.64.0.2"]}}}\n' "\$state"
SH
cat >"$WORKDIR/bin/omarchy-notification-send" <<SH
#!/bin/bash
printf '%s\n' "\$*" >>"$LOG/notifications"
SH
cat >"$WORKDIR/bin/omarchy-launch-browser" <<SH
#!/bin/bash
printf '%s\n' "\$1" >"$LOG/opened"
SH
cat >"$WORKDIR/bin/hyprctl" <<SH
#!/bin/bash
case "\$1" in
clients) cat "$WORKDIR/windows" 2>/dev/null || echo "[]" ;;
dispatch) printf '%s\n' "\$2" >>"$LOG/dispatch" ;;
esac
SH
# A process table: "<pid> <ppid> <command line>" per line.
cat >"$WORKDIR/bin/pgrep" <<SH
#!/bin/bash
while read -r pid ppid args; do
  [[ \$args =~ \${!#} ]] && echo "\$pid"
done <"$WORKDIR/procs" 2>/dev/null
exit 0
SH
cat >"$WORKDIR/bin/ps" <<SH
#!/bin/bash
while read -r pid ppid args; do
  [[ \$pid == "\$4" ]] || continue
  [[ \$2 == "ppid=" ]] && echo "  \$ppid" || echo "\$args"
done <"$WORKDIR/procs" 2>/dev/null
SH
cat >"$WORKDIR/bin/systemctl" <<SH
#!/bin/bash
[[ \$* == *"omarchy-screen-extend-desk.service"* && -e "$WORKDIR/sharing" ]]
SH
# Opening Gliff makes its window appear in the client list.
cat >"$WORKDIR/bin/omarchy-launch-app" <<SH
#!/bin/bash
printf '%s\n' "\$*" >"$LOG/launched"
cp "$WORKDIR/opens" "$WORKDIR/windows" 2>/dev/null
cp "$WORKDIR/opens-procs" "$WORKDIR/procs" 2>/dev/null
[[ -e "$WORKDIR/stays" ]] && exec sleep 10
exit 0
SH
chmod +x "$WORKDIR/bin/"*

scenario() {
  printf 'says=%q waits=%q ends=%q\n' "$1" "$2" "$3" >"$WORKDIR/scenario"
}

run() {
  rm -f "${LOG:?}"/*
  local status=0
  PATH="$WORKDIR/bin:$ROOT/bin:$PATH" OMARCHY_SCREEN_ANSWER_SECONDS=1 OMARCHY_SCREEN_CONFIRM_SECONDS="${CONFIRM:-3}" \
    "$ROOT/bin/$1" "${@:2}" 2>"$LOG/stderr" || status=$?
  echo "$status"
}

log() {
  cat "$LOG/$1" 2>/dev/null || true
}

# Gliff is started in the background, so its record can come a moment later.
launched() {
  for _ in {1..20}; do
    [[ -e $LOG/launched ]] && break
    sleep 0.05
  done
  log launched
}

window() {
  printf '[{"class":"foot","title":"desk — Gliff","address":"0x111","pid":5},{"class":"gliff","title":"%s","address":"0xabc","pid":777}]\n' "$1"
}

# The check.

scenario "" 0 0
expect "a tailnet machine with Gliff passes" "$(run omarchy-screen-check desk)/$(log notifications)" "0/"
expect_in "a new tailnet host key is trusted, since WireGuard already proved the peer" "$(log ssh)" "StrictHostKeyChecking=accept-new -- desk command -v gliff"
expect "and the machine is remembered as the last one reached" "$(<"$HOME/.local/state/omarchy/screen/last")" "desk"
expect "and no temporary file is left" "$(ls -A "$XDG_RUNTIME_DIR")" ""

run omarchy-screen-check lanbox >/dev/null
[[ $(log ssh) != *accept-new* ]] || fail "a LAN host keeps ssh's own host key policy"
pass "a LAN host keeps ssh's own host key policy"

run omarchy-screen-check cgnat >/dev/null
[[ $(log ssh) != *accept-new* ]] || fail "an address in Tailscale's range that is no peer keeps ssh's policy"
pass "an address in Tailscale's range that is no peer keeps ssh's policy"

touch "$WORKDIR/tailscale-stopped"
run omarchy-screen-check desk >/dev/null
[[ $(log ssh) != *accept-new* ]] || fail "with Tailscale stopped a peer's address keeps ssh's policy"
pass "with Tailscale stopped a peer's address keeps ssh's policy"
rm "$WORKDIR/tailscale-stopped"

expect "--ssh-options prints the host key option for a tailnet peer" "$(run omarchy-screen-check --ssh-options desk)" "-o
StrictHostKeyChecking=accept-new
0"
expect "and connects nowhere" "$(log ssh)" ""
expect "--ssh-options prints nothing for another host" "$(PATH="$WORKDIR/bin:$ROOT/bin:$PATH" "$ROOT/bin/omarchy-screen-check" --ssh-options lanbox)" ""

scenario "Host key verification failed." 0 255
expect "an untrusted host key fails" "$(run omarchy-screen-check lanbox)" "1"
expect_in "and says how to verify it" "$(log notifications)" "$(msg screen.hostKeyUntrustedHint lanbox)"

scenario "desk: Permission denied (publickey)." 0 255
run omarchy-screen-check desk >/dev/null
expect_in "a refused key names the setup that authorizes it" "$(log notifications)" "$(msg screen.keyRefused desk)"

scenario "ssh: connect to host desk port 22: No route to host" 0 255
run omarchy-screen-check desk >/dev/null
expect_in "an unreachable machine is named with ssh's reason" "$(log notifications)" "$(msg screen.unreachable desk) ssh: connect to host desk port 22: No route to host"

scenario "--urgency=low" 0 255
run omarchy-screen-check desk >/dev/null
expect_in "a reason that looks like an option stays text" "$(log notifications)" "$(msg screen.unreachable desk) ssh: --urgency=low"

scenario "" 0 1
run omarchy-screen-check desk >/dev/null
expect_in "a machine without Gliff is named" "$(log notifications)" "$(msg screen.gliffMissing desk)"

scenario "" 30 1
started_us=${EPOCHREALTIME//[!0-9]/}
expect "a machine that does not answer fails" "$(run omarchy-screen-check desk)" "1"
elapsed_us=$(( ${EPOCHREALTIME//[!0-9]/} - started_us ))
(( elapsed_us >= 1000000 && elapsed_us <= 5000000 )) || fail "wait for the full answer timeout without a long wait"
expect_in "and is named" "$(log notifications)" "$(msg screen.noAnswer desk)"

banner="# Tailscale SSH requires an additional check.
# To authenticate, visit: https://login.tailscale.com/a/abc123"
scenario "$banner" 2 0
expect "a login confirmed in the browser passes" "$(run omarchy-screen-check desk)" "0"
expect "the page Tailscale names is opened" "$(log opened)" "https://login.tailscale.com/a/abc123"
expect_in "and the wait is explained" "$(log notifications)" "$(msg screen.confirmLogin desk)"

scenario "# To authenticate, visit: https://evil.example/phish" 30 1
CONFIRM=1 run omarchy-screen-check desk >/dev/null
expect "a page outside Tailscale is never opened" "$(log opened)" ""

scenario "$banner" 30 1
CONFIRM=1 run omarchy-screen-check lanbox >/dev/null
expect "a host off the tailnet cannot open a page" "$(log opened)" ""

scenario "$banner" 30 1
CONFIRM=1 run omarchy-screen-check desk >/dev/null
expect_in "a login never confirmed fails and says so" "$(log notifications)" "$(msg screen.notConfirmed desk)"

for name in "" "-oProxyCommand=x" "a b" "a;b"; do
  expect "the name [$name] never reaches ssh" "$(run omarchy-screen-check "$name")/$(log ssh)" "2/"
done

# Control.

scenario "" 0 0
expect "a machine not shown yet opens in Gliff" "$(run omarchy-screen-control desk)/$(launched)" "0/-- gliff -- desk"
expect "and nothing else is touched" "$(log dispatch)" ""

# omarchy-launch-app stays with the app until it closes.
touch "$WORKDIR/stays"
started=$SECONDS
run omarchy-screen-control desk >/dev/null
(( SECONDS - started < 5 )) || fail "control returns while Gliff stays open"
pass "control returns while Gliff stays open"
launched >/dev/null
rm "$WORKDIR/stays"

run omarchy-screen-control desk --private >/dev/null
expect "--private asks for a screen of its own" "$(launched)" "-- gliff --headless -- desk"

# A Gliff window, pid 777, holding a session with desk in the mode given.
session() {
  window "desk — Gliff" >"$WORKDIR/windows"
  printf '777 1 /usr/bin/gliff %s-- desk\n4242 777 ssh -T -o Compression=no -- desk gliff-server --stdio --output auto\n' "$1" >"$WORKDIR/procs"
}

session ""
run omarchy-screen-control desk >/dev/null
expect "a machine already shown is focused, with no second session" "$(log dispatch)/$(launched)" 'hl.dsp.focus({ window = "address:0xabc" })/'

run omarchy-screen-control desk --fullscreen >/dev/null
expect_in "--fullscreen fills the display" "$(log dispatch)" 'hl.dsp.window.fullscreen({ mode = "fullscreen", action = "set", window = "address:0xabc" })'
expect_in "and keeps this machine awake" "$(log dispatch)" 'hl.dsp.window.tag({ tag = "+noidle", window = "address:0xabc" })'

run omarchy-screen-control desk --private >/dev/null
expect "--private does not reuse a mirrored session" "$(log dispatch)/$(launched)" "/-- gliff --headless -- desk"

session "--headless "
run omarchy-screen-control desk --private >/dev/null
expect "--private reuses a private session" "$(log dispatch)/$(launched)" 'hl.dsp.focus({ window = "address:0xabc" })/'

run omarchy-screen-control desk >/dev/null
expect "and a mirrored request does not" "$(log dispatch)/$(launched)" "/-- gliff -- desk"

session ""
window "lap — Gliff" >"$WORKDIR/windows"
run omarchy-screen-control desk >/dev/null
expect "a machine on a background tab is found by its session" "$(log dispatch)" 'hl.dsp.focus({ window = "address:0xabc" })'

sed -i 's/-- desk gliff-server/-- lap gliff-server/' "$WORKDIR/procs"
run omarchy-screen-control desk >/dev/null
expect "another machine's session does not count" "$(launched)" "-- gliff -- desk"
rm "$WORKDIR/windows" "$WORKDIR/procs"

window "desk — Gliff" >"$WORKDIR/opens"
printf '777 1 /usr/bin/gliff --headless -- desk\n4242 777 ssh -T -- desk gliff-server --stdio\n' >"$WORKDIR/opens-procs"
run omarchy-screen-control desk --private --fullscreen >/dev/null
expect_in "a new window is made fullscreen once it appears" "$(log dispatch)" 'hl.dsp.window.fullscreen({ mode = "fullscreen", action = "set", window = "address:0xabc" })'
rm "$WORKDIR/windows" "$WORKDIR/opens" "$WORKDIR/procs" "$WORKDIR/opens-procs"

touch "$WORKDIR/sharing"
expect "a machine this screen is shown on is refused" "$(run omarchy-screen-control desk)/$(log launched)" "1/"
expect_in "with the reason" "$(log notifications)" "$(msg screen.alreadySharing desk)"
rm "$WORKDIR/sharing"

scenario "ssh: connect to host desk port 22: Connection timed out" 0 255
expect "a machine that cannot be reached opens no window" "$(run omarchy-screen-control desk)/$(launched)" "1/"

expect "a second machine is refused" "$(run omarchy-screen-control desk lap)/$(launched)" "2/"
