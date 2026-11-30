echo "Add Ctrl+Shift+C and Ctrl+Shift+V copy/paste bindings to Foot"

# Pre-37d6ae7f4 foot.ini only mapped Control+Insert and Shift+Insert, which
# overrides Foot's default Ctrl+Shift+C/V bindings that Super+C and Super+V now
# send. Add them only where those legacy defaults are still present so custom
# bindings and explicit =none settings stay untouched.
foot_config="${XDG_CONFIG_HOME:-$HOME/.config}/foot/foot.ini"

[[ -f $foot_config ]] || exit 0

tmp=$(mktemp)
trap 'rm -f "${tmp:-}"' EXIT

awk '
  function has_token(str, tok,    parts, n, i) {
    n = split(str, parts, /[[:space:]]+/)
    for (i = 1; i <= n; i++) {
      if (parts[i] == tok) return 1
    }
    return 0
  }

  function update_binding(line, legacy_tok, extra1, extra2,
                          body, comment, eq, lhs, rhs, lead_ws, val, out) {
    # Split off trailing inline comment (# preceded by whitespace per foot.ini(5)).
    if (match(line, /[[:space:]]+#.*$/)) {
      body = substr(line, 1, RSTART - 1)
      comment = substr(line, RSTART)
    } else {
      body = line
      comment = ""
    }

    eq = index(body, "=")
    if (eq == 0) return line

    lhs = substr(body, 1, eq)
    rhs = substr(body, eq + 1)

    lead_ws = ""
    if (match(rhs, /^[[:space:]]+/)) {
      lead_ws = substr(rhs, 1, RLENGTH)
      rhs = substr(rhs, RLENGTH + 1)
    }

    val = rhs
    sub(/[[:space:]]+$/, "", val)

    if (val == "" || val == "none") return line
    if (!has_token(val, legacy_tok)) return line
    if (has_token(val, extra1)) return line

    out = lhs lead_ws val " " extra1
    if (!has_token(val, extra2)) out = out " " extra2
    return out comment
  }

  /^[[:space:]]*#/ || /^[[:space:]]*$/ {
    print
    next
  }

  /^[[:space:]]*\[/ {
    section = $0
    sub(/^[[:space:]]*\[/, "", section)
    sub(/\][[:space:]]*(#.*)?$/, "", section)
    in_key_bindings = (section == "key-bindings")
    print
    next
  }

  in_key_bindings && /^[[:space:]]*clipboard-copy[[:space:]]*=/ {
    print update_binding($0, "Control+Insert", "Control+Shift+c", "XF86Copy")
    next
  }

  in_key_bindings && /^[[:space:]]*clipboard-paste[[:space:]]*=/ {
    print update_binding($0, "Shift+Insert", "Control+Shift+v", "XF86Paste")
    next
  }

  { print }
' "$foot_config" >"$tmp"

if ! cmp -s "$tmp" "$foot_config"; then
  cat "$tmp" >"$foot_config"
fi
