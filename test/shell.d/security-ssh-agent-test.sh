#!/bin/bash

set -euo pipefail

source "$(dirname "$0")/base-test.sh"

test_dir=$(mktemp -d)
trap 'rm -rf "$test_dir"' EXIT

export HOME="$test_dir/home" XDG_RUNTIME_DIR="$test_dir/run" CALL_LOG="$test_dir/calls"
mkdir -p "$test_dir/bin" "$HOME" "$XDG_RUNTIME_DIR"
touch "$test_dir/tpm"

# Reports GCR_STATE and TPM_STATE for is-enabled, and logs everything else.
cat >"$test_dir/bin/systemctl" <<'STUB'
#!/bin/bash
args=" $* "
if [[ $args == *" is-enabled "* ]]; then
  if [[ $args == *" gcr-ssh-agent.socket "* ]]; then state=$GCR_STATE; else state=$TPM_STATE; fi
  [[ $args == *" -q "* ]] || echo "$state"
  [[ $state == "enabled" ]]
  exit
fi
printf 'systemctl %s\n' "$*" >>"$CALL_LOG"
STUB
chmod +x "$test_dir/bin/systemctl"

auto() {
  : >"$CALL_LOG"
  PATH="$test_dir/bin:$PATH" GCR_STATE=$1 TPM_STATE=$2 OMARCHY_TPM_DEVICE=$3 \
    bash "$ROOT/bin/omarchy-security-ssh-agent" --auto >/dev/null
}

set_up() {
  grep -q "enable --now ssh-agent.socket ssh-tpm-agent.socket" "$CALL_LOG"
}

auto disabled disabled "$test_dir/tpm"
set_up || fail "--auto sets up the TPM agent on a TPM computer with nothing chosen" "$(<"$CALL_LOG")"
pass "--auto sets up the TPM agent on a TPM computer with nothing chosen"

auto disabled masked "$test_dir/tpm"
! set_up || fail "--auto leaves a masked TPM agent masked instead of failing on it"
pass "--auto leaves a masked TPM agent alone"

auto enabled disabled "$test_dir/tpm"
! set_up || fail "--auto keeps gcr's agent for someone who set it up"
pass "--auto keeps gcr's agent for someone who set it up"

auto disabled disabled "$test_dir/no-tpm"
! set_up || fail "--auto sets up nothing without a TPM"
pass "--auto sets up nothing without a TPM"
