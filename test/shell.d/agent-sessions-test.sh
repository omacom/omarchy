#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

require_command python3
require_command jq

tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
home="$tmp/home"
project="$tmp/project"
mkdir -p "$home/.claude/projects/p" "$home/.claude/sessions" "$home/.codex" "$home/.local/share/opencode" "$tmp/bin" "$project"

transcript() {
  jq -cn --arg entry "$2" --arg cwd "$3" '{type: "user", entrypoint: $entry, cwd: $cwd, message: {content: "fix the bar"}}' >"$home/.claude/projects/p/$1.jsonl"
}
transcript typed cli "$project"
transcript scripted sdk-cli "$project"
transcript athome cli "$home"
transcript gone cli "$tmp/gone"
transcript busy cli "$project"
transcript reused cli "$project"

# A live record, and one whose pid now belongs to a process started at another time.
start=$(awk '{print $22}' /proc/$$/stat)
jq -n --argjson pid $$ --arg start "$start" '{pid: $pid, sessionId: "busy", procStart: $start}' >"$home/.claude/sessions/1.json"
jq -n --argjson pid $$ '{pid: $pid, sessionId: "reused", procStart: "1"}' >"$home/.claude/sessions/2.json"

python3 - "$home" "$project" <<'PY'
import sqlite3, sys
home, project = sys.argv[1:]
db = sqlite3.connect(home + "/.codex/state_5.sqlite")
db.execute("create table threads (id, title, cwd, preview, source, archived, recency_at_ms, updated_at_ms)")
for row in (("shown", "t", project, "p", "cli", 0), ("exec-run", "t", project, "p", "exec", 0), ("old", "t", project, "p", "cli", 1)):
  db.execute("insert into threads values (?, ?, ?, ?, ?, ?, 1, 1)", row)
db.commit()
open(home + "/.local/share/opencode/opencode.db", "w").write("not a database")
PY

printf '#!/bin/bash\necho "[]"\n' >"$tmp/bin/hyprctl"
cat >"$tmp/bin/omarchy-agent" <<'EOF2'
#!/bin/bash
[[ " $* " == *" --check "* ]] || echo "$PWD $*" >>"$LAUNCHES"
EOF2
chmod +x "$tmp/bin/"*

sessions() {
  env -u XDG_CACHE_HOME -u XDG_DATA_HOME HOME="$home" LAUNCHES="$tmp/launches" PATH="$tmp/bin:$PATH" "$ROOT/bin/omarchy-agent-sessions" "$@"
}

sessions list >"$tmp/list.json" 2>/dev/null
listed=$(jq -r '[.sessions[] | "\(.agent)/\(.id)/\(.state)"] | sort | join(" ")' "$tmp/list.json")
[[ $listed == "claude/athome/idle claude/busy/running claude/gone/idle claude/reused/idle claude/typed/idle codex/shown/idle" ]] ||
  fail "agent sessions leave out headless and archived ones and tell live from stale" "$listed"
pass "agent sessions leave out headless and archived ones and tell live from stale"

[[ $(jq -c .errors "$tmp/list.json") == '["opencode"]' ]] || fail "one unreadable agent leaves the others listed"
pass "one unreadable agent leaves the others listed"

[[ $(sessions open claude busy --force) == "unlocated" ]] || fail "a running session is never resumed again"
[[ $(sessions open claude gone) == "nodir" ]] || fail "a session whose folder is gone is not resumed"
[[ $(sessions open claude scripted) == "missing" ]] || fail "only listed sessions open"
[[ ! -e $tmp/launches ]] || fail "refused sessions launch nothing" "$(<"$tmp/launches")"
pass "running, missing, and orphaned sessions launch nothing"

[[ $(sessions open claude athome) == "launched" ]] || fail "an idle session resumes"
for _ in {1..50}; do
  [[ -s $tmp/launches ]] && break
  sleep 0.1
done
[[ $(cat "$tmp/launches" 2>/dev/null) == "$home --agent claude --session athome" ]] ||
  fail "a session resumes in its own folder" "$(cat "$tmp/launches" 2>/dev/null)"
pass "a session resumes in its own folder"
