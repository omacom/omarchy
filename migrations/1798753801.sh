echo "Gate sudo fingerprint auth behind a controlling terminal (password for non-TTY sudo)"

# Existing fingerprint setups have pam_fprintd in /etc/pam.d/sudo without a
# non-TTY gate, so non-interactive sudo (such as setsid -w sudo -S from a
# graphical panel) blocks on the fingerprint reader for 30 seconds before
# reading the piped password. Only insert the gate when matching an active,
# contiguous Omarchy-owned fingerprint sequence so customized PAM stacks are
# never skipped or altered. New setups get this from omarchy-apply-fingerprint-pam.

pam="/etc/pam.d/sudo"
[[ -f $pam ]] || exit 0

tmp=$(mktemp)
trap 'rm -f "$tmp"' EXIT

status=0
awk '
  function is_active(line) {
    return line !~ /^[[:space:]]*($|#|-?(account|session|password)[[:space:]])/
  }
  {
    lines[NR] = $0
    if (is_active($0)) {
      if ($0 ~ /^[[:space:]]*auth[[:space:]].*pam_succeed_if\.so quiet tty in :unknown/) has_tty = 1
      active_idx[++n_active] = NR
    }
  }
  END {
    if (has_tty) exit 2
    insert_at = 0
    gate = ""
    for (i = 1; i <= n_active; i++) {
      ln = active_idx[i]
      if (lines[ln] ~ /^[[:space:]]*auth[[:space:]]+\[success=1 default=ignore\][[:space:]]+pam_exec\.so quiet \/usr\/bin\/omarchy-hw-laptop-closed([[:space:]]|$)/) {
        if (i < n_active && lines[active_idx[i + 1]] ~ /^[[:space:]]*auth[[:space:]]+sufficient[[:space:]]+pam_fprintd\.so([[:space:]]|$)/) {
          insert_at = ln
          gate = "auth      [success=2 default=ignore] pam_succeed_if.so quiet tty in :unknown"
          break
        }
      } else if (lines[ln] ~ /^[[:space:]]*auth[[:space:]]+sufficient[[:space:]]+pam_fprintd\.so([[:space:]]|$)/) {
        insert_at = ln
        gate = "auth      [success=1 default=ignore] pam_succeed_if.so quiet tty in :unknown"
        break
      }
    }
    if (!insert_at) exit 2
    for (k = 1; k <= NR; k++) {
      if (k == insert_at) print gate
      print lines[k]
    }
  }
' "$pam" >"$tmp" || status=$?

if (( status == 0 )) && [[ -s $tmp ]]; then
  staged=$(sudo mktemp "$pam.XXXXXX") || exit 1
  if ! sudo install -m 644 "$tmp" "$staged" || ! sudo mv -fT "$staged" "$pam"; then
    sudo rm -f "$staged"
    exit 1
  fi
elif (( status != 2 )); then
  exit "$status"
fi
