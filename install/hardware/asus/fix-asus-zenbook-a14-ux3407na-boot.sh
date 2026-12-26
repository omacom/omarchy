# Display power management on the ASUS Zenbook A14 X2 (UX3407NA, Snapdragon X2 Elite / Glymur).

# Panel Self Refresh (msm.psr_enabled=1) on the Samsung ATNA40CT06-0 OLED
# panel triggers intermittent dpu_encoder_virt_atomic_disable enc42 timeouts,
# a self-refresh vblank WARNING on every boot, and visible screen flicker
# (omacom/omarchy#24693). Leave msm's default (PSR off) in effect on fresh
# installs, and strip standalone msm.psr_enabled=1 tokens independently from
# both systemd-boot and Limine drop-ins while preserving tabs, quoted options,
# sibling parameters, and non-PSR entries across trial boots.

if omarchy-hw-aarch64-qualcomm && omarchy-hw-match-device-tree asus,zenbook-a14-ux3407na; then
  (
    set -euo pipefail

    limine_config_dir=${OMARCHY_ZENBOOK_A14_UX3407NA_LIMINE_CONFIG_DIR:-${OMARCHY_BOOT_LIMINE_DROPINS:-/etc/limine-entry-tool.d}}
    cmdline_config_dir=${OMARCHY_BOOT_CMDLINE_DIR:-/etc/cmdline.d}
    owed_marker=${OMARCHY_ZENBOOK_A14_UX3407NA_OWED_MARKER:-}
    tmp=""
    trap 'rm -f "$tmp"' EXIT

    strip_psr_file() {
      local mode=$1 file=$2 dir rc=0
      [[ -f $file ]] || return 0
      dir=$(dirname "$file")
      tmp=$(mktemp "$dir/.zenbook-a14-ux3407na.XXXXXX")

      awk -v mode="$mode" '
        function strip_psr(s,    n, i, ch, prev, in_sq, in_dq, tok, out, removed) {
          n = length(s)
          in_sq = 0; in_dq = 0; prev = ""; tok = ""; out = ""; removed = 0
          for (i = 1; i <= n; i++) {
            ch = substr(s, i, 1)
            if (!in_sq && !in_dq && ch ~ /[ \t\r]/) {
              if (tok != "") {
                if (tok == "msm.psr_enabled=1") {
                  removed = 1
                } else {
                  out = (out == "" ? tok : out " " tok)
                }
                tok = ""
              }
            } else {
              if (ch == "\047" && !in_dq && prev != "\\") {
                in_sq = !in_sq
              } else if (ch == "\"" && !in_sq && prev != "\\") {
                in_dq = !in_dq
              }
              tok = tok ch
            }
            prev = (ch == "\\" && prev == "\\") ? "" : ch
          }
          if (tok != "") {
            if (tok == "msm.psr_enabled=1") {
              removed = 1
            } else {
              out = (out == "" ? tok : out " " tok)
            }
          }
          cleaned = out
          return removed
        }
        {
          if ($0 ~ /^[ \t]*($|#)/) {
            lines[++nlines] = $0
          } else if (mode == "limine" && $0 ~ /^[ \t]*KERNEL_CMDLINE\[[^]]+\]\+?=/) {
            eq = index($0, "=")
            prefix = substr($0, 1, eq)
            rest = substr($0, eq + 1)
            sub(/[ \t\r]+$/, "", rest)
            q = substr(rest, 1, 1)
            if ((q == "\"" || q == "\047") && length(rest) >= 2 && substr(rest, length(rest), 1) == q) {
              inner = substr(rest, 2, length(rest) - 2)
              lead = (inner ~ /^[ \t]/) ? " " : ""
              if (strip_psr(inner)) {
                changed = 1
                if (cleaned != "") {
                  lines[++nlines] = prefix q lead cleaned q
                  has_active = 1
                }
              } else {
                lines[++nlines] = $0
                has_active = 1
              }
            } else if (strip_psr(rest)) {
              changed = 1
              if (cleaned != "") {
                lines[++nlines] = prefix cleaned
                has_active = 1
              }
            } else {
              lines[++nlines] = $0
              has_active = 1
            }
          } else if (mode == "cmdline") {
            if (strip_psr($0)) {
              changed = 1
              if (cleaned != "") {
                lines[++nlines] = cleaned
                has_active = 1
              }
            } else {
              lines[++nlines] = $0
              has_active = 1
            }
          } else {
            lines[++nlines] = $0
            has_active = 1
          }
        }
        END {
          if (!changed) exit 0
          if (!has_active) exit 11
          for (i = 1; i <= nlines; i++) print lines[i]
          exit 10
        }
      ' "$file" >"$tmp" || rc=$?

      if (( rc == 0 )); then
        rm -f "$tmp"
        tmp=""
        return 0
      elif (( rc != 10 && rc != 11 )); then
        rm -f "$tmp"
        tmp=""
        return "$rc"
      fi

      if [[ -n $owed_marker ]]; then
        install -Dm644 /dev/null "$owed_marker"
      fi

      if (( rc == 10 )); then
        chmod 0644 "$tmp"
        mv -f "$tmp" "$file"
        tmp=""
      else
        rm -f "$tmp" "$file"
        tmp=""
      fi
    }

    strip_psr_file cmdline "$cmdline_config_dir/zenbook-a14-ux3407na.conf"
    strip_psr_file limine "$limine_config_dir/zenbook-a14-ux3407na.conf"
  )
fi
