echo "Quiet expected open-lid results in sudo and polkit fingerprint checks"

# A standalone migration can run without the updater's sudo session.
# Queue a one-time retry before the per-user migration marker is written.
queue_cleanup() (
  hooks="$HOME/.config/omarchy/hooks/post-update.d"
  mkdir -p "$hooks"
  tmp=$(mktemp "$hooks/.fingerprint-logging.XXXXXXXX")
  trap 'rm -f -- "$tmp"' EXIT
  cat >"$tmp" <<'HOOK'
#!/bin/bash
set -euo pipefail
bash -euo pipefail "$OMARCHY_PATH/migrations/1797111625.sh" --post-update
rm -f -- "$0"
HOOK

  # Publish the complete hook once without overwriting a user's file.
  retry="$hooks/omarchy-fingerprint-logging-1797111625"
  for hook in "$retry" "$retry".????????; do
    if [[ -f $hook && ! -L $hook ]] && cmp -s "$tmp" "$hook"; then
      return 0
    fi
  done
  if [[ -e $retry || -L $retry ]]; then
    retry="$retry.${tmp##*.}"
  fi
  ln -T -- "$tmp" "$retry"
)

# Only update the gate shipped by Omarchy. Keep the same helper, control
# flag and fingerprint module. The separate lock PAM stack has no lid gate.
gate='auth      [success=1 default=ignore] pam_exec.so quiet /usr/bin/omarchy-hw-laptop-closed'
for pam in /etc/pam.d/sudo /etc/pam.d/polkit-1; do
  [[ -f $pam && ! -L $pam ]] || continue
  # Leave legacy polkit stacks recognizable to the system-auth repair.
  if [[ $pam == "/etc/pam.d/polkit-1" ]] && ! grep -Eq '^auth[[:space:]]+include[[:space:]]+system-auth$' "$pam"; then
    continue
  fi
  if grep -Fxq "$gate" "$pam"; then
    if sudo -n true 2>/dev/null; then
      sudo -n sed -i 's|^auth      \[success=1 default=ignore\] pam_exec\.so quiet /usr/bin/omarchy-hw-laptop-closed$|auth      [success=1 default=ignore] pam_exec.so quiet quiet_log /usr/bin/omarchy-hw-laptop-closed|' "$pam"
    elif [[ ${1:-} == "--post-update" ]]; then
      # Keep the hook until the repair succeeds or the old gate is gone.
      exit 1
    else
      queue_cleanup
      echo "Queued fingerprint log cleanup for the next authorized update."
      exit 0
    fi
  fi
done
