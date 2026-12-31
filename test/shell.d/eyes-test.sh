#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

trap 'rm -rf "${eyes_home:-}" "${eyes_bin:-}"' EXIT
export OMARCHY_PATH="$ROOT"

eyes_home=$(mktemp -d)

eyes_bin=$(mktemp -d)

cat >"$eyes_bin/curl" << 'SH'
#!/bin/bash
echo "curl $*" >>"$HOME/curl.log"
for arg in "$@"; do
  if [[ $arg == *"/api/tags" ]]; then
    if [[ ${EYES_SWITCH_ON_PROBE:-0} == "1" ]]; then touch "$HOME/private-window"; fi
    printf '{"models":[{"name":"moondream:latest"}]}\n'
    exit 0
  fi
done
# The payload arrives as -d @file; answer from what it asks.
payload=""
prev=""
for arg in "$@"; do
  [[ $prev == "-d" ]] && payload=${arg#@}
  prev=$arg
done
printf '%s\n' "$payload" >"$HOME/request-payload"
if [[ ${EYES_TEST_BLOCK:-0} == "1" ]]; then echo "$$" >"$HOME/child-pid"; exec sleep 60; fi
if [[ -n ${EYES_TEST_COORDS:-} ]]; then
  jq -n --arg response "$EYES_TEST_COORDS" '{response:$response}'
  exit 0
fi
prompt=$(jq -r .prompt "$payload")
if [[ $prompt == *"Reply with only a JSON object"* ]]; then
  printf '{"response":"{\\"x\\": 620, \\"y\\": 310}"}\n'
elif [[ $prompt == *"does this error mean"* ]]; then
  printf '{"response":"It means the build cannot find that file."}\n'
else
  printf '{"response":"A code editor with an error dialog."}\n'
fi
exit 0
SH
cat >"$eyes_bin/hyprctl" << 'SH'
#!/bin/bash
if [[ ${EYES_LOOKUP_FAIL:-0} == "1" ]]; then exit 1; fi
if [[ ${EYES_NO_WINDOW:-0} == "1" ]]; then printf '{}\n'; exit 0; fi
class=${EYES_TEST_CLASS:-code}
if [[ -e $HOME/private-window ]]; then class=org.1password; fi
printf '{"class":"%s"}\n' "$class"
exit 0
SH
cat >"$eyes_bin/grim" <<'SH'
#!/bin/bash
printf 'capture\n' >>"$HOME/captures"
if [[ $1 == "-g" ]]; then
  kill -0 "$(cat "$HOME/freeze-pid")" || exit 91
fi
printf PNG >"${@: -1}"
if [[ ${EYES_SWITCH_ON_CAPTURE:-0} == "1" ]]; then touch "$HOME/private-window"; fi
SH
cat >"$eyes_bin/slurp" <<'SH'
#!/bin/bash
if [[ ${EYES_TEST_BLOCK_SELECTION:-0} == "1" ]]; then
  echo "$$" >"$HOME/child-pid"
  touch "$HOME/selection-started"
  exec sleep 60
fi
if [[ ${EYES_SWITCH_ON_SELECTION:-0} == "1" ]]; then touch "$HOME/private-window"; fi
printf '0,0 100x100\n'
SH
cat >"$eyes_bin/hyprpicker" <<'SH'
#!/bin/bash
printf '%s\n' "$$" >"$HOME/freeze-pid"
exec sleep 60
SH
printf '#!/bin/bash\ncat >"$HOME/clipboard.txt"\nexit 0\n' >"$eyes_bin/wl-copy"
printf '#!/bin/bash\nprintf "%%s\\n" "$*" >>"$HOME/notices"\n' >"$eyes_bin/omarchy-notification-send"
chmod +x "$eyes_bin"/*
eyes_run() {
  env HOME="$eyes_home" PATH="$eyes_bin:$ROOT/bin:$PATH" "$ROOT/bin/omarchy-capture-eyes" "$@"
}

eyes_out=$(eyes_run describe)
[[ $eyes_out == "A code editor with an error dialog." ]] || fail "eyes describes the screen through the local model" "$eyes_out"
grep -q "/api/generate" "$eyes_home/curl.log" || fail "eyes asks the local model endpoint"
eyes_out=$(eyes_run ask "what does this error mean")
[[ $eyes_out == *"cannot find that file"* ]] || fail "eyes answers a question about the screen" "$eyes_out"
eyes_out=$(eyes_run locate "the export button")
[[ $eyes_out == *"$("$ROOT/bin/omarchy-i18n" capture.eyesScreenPosition 62 31)"* ]] || fail "eyes locates an element as a screen position" "$eyes_out"
# The catalog string carries both placeholders only if both coordinates show up.
[[ $eyes_out == *62* && $eyes_out == *31* ]] || fail "eyes reports both coordinates" "$eyes_out"
eyes_out=$(eyes_run describe --copy)
grep -q "error dialog" "$eyes_home/clipboard.txt" || fail "eyes copies its answer on request"

eyes_out=$(EYES_NO_WINDOW=1 eyes_run describe) || fail "eyes describes an empty workspace"
[[ $eyes_out == "A code editor with an error dialog." ]] || fail "eyes describes an empty workspace" "$eyes_out"

# Near a password manager, eyes stays shut and never calls the model.
: >"$eyes_home/curl.log"
if EYES_TEST_CLASS="org.1password" eyes_run describe >/dev/null 2>&1; then
  fail "eyes refuses to look near a password manager"
fi
[[ -s $eyes_home/curl.log ]] && fail "eyes does not call the model near a password manager"

# With nothing answering locally, eyes says how to set it up instead of failing vaguely.
mkdir -p "$eyes_bin/down"
printf '#!/bin/bash\nexit 7\n' >"$eyes_bin/down/curl"
chmod +x "$eyes_bin/down/curl"
eyes_err=$(env HOME="$eyes_home" PATH="$eyes_bin/down:$eyes_bin:$ROOT/bin:$PATH" "$ROOT/bin/omarchy-capture-eyes" describe 2>&1 >/dev/null || true)
[[ $eyes_err == *"omarchy capture eyes setup"* ]] || fail "eyes explains setup when no model answers" "$eyes_err"
rm -f "$eyes_home/captures"
if EYES_NO_WINDOW=0 OMARCHY_EYES_MODEL=llava eyes_run describe >/dev/null 2>&1; then
  fail "eyes needs its model installed"
fi
[[ ! -e $eyes_home/captures ]] || fail "eyes captures nothing without its model"
pass "eyes describes, answers, locates, and stays shut near secrets"

eyes_out=$(eyes_run --region --copy)
[[ $eyes_out == "A code editor with an error dialog." ]] || fail "flags alone use the default describe action" "$eyes_out"
[[ $(cat "$eyes_home/clipboard.txt") == "$eyes_out" ]] || fail "flag-only copy retains the description"
eyes_out=$(eyes_run locate button --region)
[[ $eyes_out == *"$("$ROOT/bin/omarchy-i18n" capture.eyesRegionPosition 62 31)"* ]] || fail "cropped positions name the selected region" "$eyes_out"
for malformed in 'no coordinates' '{"x":"left","y":1}' '{"x":2001,"y":10}' '{"x":-1,"y":-1}'; do
  eyes_out=$(EYES_TEST_COORDS="$malformed" eyes_run locate button --notify 2>&1)
  [[ $eyes_out == *"$("$ROOT/bin/omarchy-i18n" capture.eyesNotVisible button)"* && $eyes_out != *"%"* ]] || fail "malformed or absent positions must not become coordinates" "$eyes_out"
done
grep -qF "$("$ROOT/bin/omarchy-i18n" capture.eyesNotVisible button)" "$eyes_home/notices" || fail "detached locate failures notify the user"

for scenario in EYES_LOOKUP_FAIL EYES_SWITCH_ON_PROBE EYES_SWITCH_ON_SELECTION EYES_SWITCH_ON_CAPTURE; do
  rm -f "$eyes_home/private-window" "$eyes_home/captures" "$eyes_home/request-payload" "$eyes_home/notices"
  if env "$scenario=1" HOME="$eyes_home" OMARCHY_PATH="$ROOT" PATH="$eyes_bin:$ROOT/bin:$PATH" "$ROOT/bin/omarchy-capture-eyes" --region --notify >"$eyes_home/error" 2>&1; then
    fail "privacy checks must reject $scenario"
  fi
  [[ ! -e $eyes_home/request-payload ]] || fail "$scenario sent a private image"
  if [[ $scenario != "EYES_SWITCH_ON_CAPTURE" ]]; then
    [[ ! -e $eyes_home/captures ]] || fail "$scenario captured a private image"
  fi
  [[ -s $eyes_home/notices ]] || fail "$scenario must notify detached callers"
done
rm -f "$eyes_home/private-window"
pass "eyes rechecks privacy before capture and send, failing closed"

for stage in model selection; do
  rm -f "$eyes_home/request-payload" "$eyes_home/selection-started" "$eyes_home/child-pid"
  if [[ $stage == "model" ]]; then setting=EYES_TEST_BLOCK; marker="$eyes_home/request-payload";
  else setting=EYES_TEST_BLOCK_SELECTION; marker="$eyes_home/selection-started"; fi
  env "$setting=1" HOME="$eyes_home" TMPDIR="$eyes_home" OMARCHY_PATH="$ROOT" PATH="$eyes_bin:$ROOT/bin:$PATH" "$ROOT/bin/omarchy-capture-eyes" --region >"$eyes_home/blocked" 2>&1 &
  eyes_pid=$!
  for (( attempt=0; attempt<300; attempt++ )); do
    [[ -e $marker ]] && break
    sleep 0.01
  done
  [[ -e $marker ]] || fail "the $stage operation did not start"
  for (( attempt=0; attempt<300; attempt++ )); do
    [[ -s $eyes_home/child-pid ]] && break
    sleep 0.01
  done
  kill -TERM "$eyes_pid"
  wait "$eyes_pid" 2>/dev/null || true
  [[ -z $(find "$eyes_home" -mindepth 1 -maxdepth 1 -type d -name 'tmp.*' -print) ]] || fail "termination during $stage must delete screenshots and payloads"
  if kill -0 "$(cat "$eyes_home/freeze-pid")" 2>/dev/null; then fail "termination during $stage must stop the screen freeze"; fi
  if kill -0 "$(cat "$eyes_home/child-pid")" 2>/dev/null; then fail "termination during $stage must stop the blocked child"; fi
done
pass "signal cleanup removes private files and stops child processes"
