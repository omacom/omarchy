function find_heredoc(line,    scan, len, i, ch, prev, in_sq, in_dq, arith, rest, m) {
  heredoc = ""
  strip_tabs = 0
  if (index(line, "<<") == 0) return
  scan = line
  gsub(/<<</, "   ", scan)
  if (index(scan, "<<") == 0) return
  len = length(scan)
  in_sq = 0; in_dq = 0; arith = 0
  for (i = 1; i <= len; i++) {
    ch = substr(scan, i, 1)
    if (in_sq) {
      if (ch == "'") in_sq = 0
      continue
    }
    if (in_dq) {
      if (ch == "\\") { i++; continue }
      if (ch == "\"") in_dq = 0
      continue
    }
    if (ch == "\\") { i++; continue }
    if (ch == "'") { in_sq = 1; continue }
    if (ch == "\"") { in_dq = 1; continue }
    if (ch == "#") {
      prev = (i > 1) ? substr(scan, i - 1, 1) : ""
      if (i == 1 || prev ~ /[ \t;&|()]/) break
    }
    if (substr(scan, i, 2) == "((") { arith++; i++; continue }
    if (substr(scan, i, 2) == "))" && arith > 0) { arith--; i++; continue }
    if (arith == 0 && substr(scan, i, 2) == "<<") {
      rest = substr(scan, i + 2)
      strip_tabs = sub(/^-/, "", rest)
      sub(/^[ \t]+/, "", rest)
      if (match(rest, /^("[A-Za-z_][A-Za-z0-9_]*"|'[A-Za-z_][A-Za-z0-9_]*'|\\?[A-Za-z_][A-Za-z0-9_]*)([ \t;|&<>()]|$)/, m)) {
        heredoc = m[1]
        gsub(/["'\\]/, "", heredoc)
        return
      }
    }
  }
}
FNR == 1 { heredoc = ""; strip_tabs = 0 }
heredoc != "" {
  line = $0
  if (strip_tabs) sub(/^\t+/, "", line)
  if (line == heredoc) heredoc = ""
  next
}
/^(require_compositor|require_quickshell)([[:space:]]|$)/ {
  print FILENAME
  nextfile
}
{ find_heredoc($0) }
