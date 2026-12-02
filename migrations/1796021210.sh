echo "Add Ctrl+Shift+C and Ctrl+Shift+V copy/paste bindings to Foot"

# Pre-37d6ae7f4 foot.ini only mapped Control+Insert and Shift+Insert, which
# overrides Foot's default Ctrl+Shift+C/V bindings that Super+C and Super+V now
# send. Scan both [key-bindings] and [text-bindings] first so chords already
# assigned elsewhere (under any modifier order) are never duplicated, then add
# only the missing non-colliding chords where those legacy defaults remain.
foot_config="${XDG_CONFIG_HOME:-$HOME/.config}/foot/foot.ini"

[[ -f $foot_config ]] || exit 0
target=$(readlink -f -- "$foot_config")
[[ -f $target ]] || exit 0

tmp=$(mktemp)
staged=""
trap 'rm -f -- "${tmp:-}" "${staged:-}"' EXIT

had_eof_nl=1
if [[ -s $target ]] && (( $(tail -c 1 -- "$target" | wc -l) == 0 )); then
  had_eof_nl=0
fi

awk -v had_eof_nl="$had_eof_nl" '
  function norm_mod(m,    lm) {
    lm = tolower(m)
    if (lm == "ctrl") return "control"
    if (lm == "alt") return "mod1"
    if (lm == "super") return "mod4"
    return lm
  }

  # Foot ignores modifier order and modifier aliases while keeping keysym case.
  function norm(combo,    parts, n, i, j, key, mods, mcnt, m, seen, swp, out) {
    n = split(combo, parts, "+")
    if (n < 1) return combo
    key = parts[n]
    if (key == "") return combo
    mcnt = 0
    for (i = 1; i < n; i++) {
      m = norm_mod(parts[i])
      if (!(m in seen)) {
        seen[m] = 1
        mods[++mcnt] = m
      }
    }
    for (i = 2; i <= mcnt; i++) {
      for (j = i; j > 1 && mods[j - 1] > mods[j]; j--) {
        swp = mods[j]
        mods[j] = mods[j - 1]
        mods[j - 1] = swp
      }
    }
    out = ""
    for (i = 1; i <= mcnt; i++) out = out mods[i] "+"
    return out key
  }

  function add_chords(cands,    list, n, i, extra) {
    n = split(cands, list, " ")
    extra = ""
    for (i = 1; i <= n; i++) {
      if (!(norm(list[i]) in bound)) {
        extra = extra " " list[i]
        bound[norm(list[i])] = 1
      }
    }
    return extra
  }

  function emit(line) {
    if (emitted) printf "\n"
    printf "%s", line
    emitted = 1
  }

  FNR == 1 {
    in_key = 0
    in_bind = 0
  }

  {
    cr = (sub(/\r$/, "") ? "\r" : "")
  }

  /^[[:space:]]*#/ || /^[[:space:]]*$/ {
    if (FNR != NR) emit($0 cr)
    next
  }

  /^[[:space:]]*\[[^]]+\][[:space:]]*(#.*)?$/ {
    section = $0
    sub(/^[[:space:]]*\[/, "", section)
    sub(/\][[:space:]]*(#.*)?$/, "", section)
    in_key = (section == "key-bindings")
    in_bind = (section == "key-bindings" || section == "text-bindings")
    if (FNR != NR) emit($0 cr)
    next
  }

  !in_bind {
    if (FNR != NR) emit($0 cr)
    next
  }

  {
    eq = index($0, "=")
    if (eq == 0) {
      if (FNR != NR) emit($0 cr)
      next
    }

    lhs_raw = substr($0, 1, eq)
    rhs_raw = substr($0, eq + 1)

    key_name = substr($0, 1, eq - 1)
    gsub(/^[[:space:]]+|[[:space:]]+$/, "", key_name)

    # Split trailing inline comment (# preceded by whitespace per foot.ini(5)).
    if (match(rhs_raw, /[[:space:]]+#.*$/)) {
      comment = substr(rhs_raw, RSTART)
      rhs_body = substr(rhs_raw, 1, RSTART - 1)
    } else {
      comment = ""
      rhs_body = rhs_raw
    }

    lead_ws = ""
    if (match(rhs_body, /^[[:space:]]+/)) {
      lead_ws = substr(rhs_body, 1, RLENGTH)
      rhs_body = substr(rhs_body, RLENGTH + 1)
    }

    trail_ws = ""
    if (match(rhs_body, /[[:space:]]+$/)) {
      trail_ws = substr(rhs_body, RSTART)
      val = substr(rhs_body, 1, RSTART - 1)
    } else {
      val = rhs_body
    }

    if (FNR == NR) {
      if (val != "" && val != "none") {
        n = split(val, tokens, /[[:space:]]+/)
        for (i = 1; i <= n; i++) {
          if (tokens[i] != "") bound[norm(tokens[i])] = 1
        }
      }
      next
    }

    if (in_key && key_name == "clipboard-copy" && val == "Control+Insert") {
      extra = add_chords("Control+Shift+c XF86Copy")
      if (extra != "") {
        emit(lhs_raw lead_ws val extra trail_ws comment cr)
        next
      }
    }

    if (in_key && key_name == "clipboard-paste" && val == "Shift+Insert") {
      extra = add_chords("Control+Shift+v XF86Paste")
      if (extra != "") {
        emit(lhs_raw lead_ws val extra trail_ws comment cr)
        next
      }
    }

    emit($0 cr)
  }

  END {
    if (emitted && had_eof_nl) printf "\n"
  }
' "$target" "$target" >"$tmp"

if cmp -s "$tmp" "$target"; then
  exit 0
fi

target_dir=$(dirname -- "$target")
if [[ ! -w $target_dir || ! -w $target ]]; then
  echo "Skipping $foot_config: $target is not atomically writable." >&2
  exit 0
fi

staged=$(mktemp "$target.XXXXXX")
cat "$tmp" >"$staged"
cp --attributes-only --preserve=mode -- "$target" "$staged"
mv -f -- "$staged" "$target"
