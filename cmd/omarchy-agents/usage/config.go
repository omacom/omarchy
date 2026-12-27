package usage

import (
	"fmt"
	"math"
	"os"
	"strconv"
	"strings"
	"unicode/utf8"
)

// ParseTOML is a strict stdlib-only TOML parser for Codex, Kimi, and Vibe
// config.toml files (tables, dotted keys, array-of-tables, basic/literal/
// multi-line strings, numbers, booleans, dates/times, arrays, inline tables).
// It returns a parse error on malformed TOML.
func ParseTOML(text string) (map[string]any, error) {
	p := &tomlParser{src: text, line: 1}
	return p.parse()
}

func ReadTOMLFile(path string) (map[string]any, error) {
	data, err := os.ReadFile(path)
	if err != nil {
		return nil, err
	}
	return ParseTOML(string(data))
}

type tomlParser struct {
	src  string
	pos  int
	line int
}

func (p *tomlParser) errf(format string, args ...any) error {
	return fmt.Errorf("toml line %d: "+format, append([]any{p.line}, args...)...)
}

func (p *tomlParser) eof() bool {
	return p.pos >= len(p.src)
}

func (p *tomlParser) peek() byte {
	if p.pos >= len(p.src) {
		return 0
	}
	return p.src[p.pos]
}

func (p *tomlParser) startsWith(s string) bool {
	return strings.HasPrefix(p.src[p.pos:], s)
}

func (p *tomlParser) advance() byte {
	c := p.src[p.pos]
	p.pos++
	if c == '\n' {
		p.line++
	}
	return c
}

func (p *tomlParser) skipHorizWS() {
	for !p.eof() {
		c := p.peek()
		if c == ' ' || c == '\t' {
			p.pos++
		} else {
			break
		}
	}
}

func (p *tomlParser) skipComment() {
	if !p.eof() && p.peek() == '#' {
		for !p.eof() && p.peek() != '\n' {
			p.pos++
		}
	}
}

func (p *tomlParser) skipWSAndComments() {
	for !p.eof() {
		switch p.peek() {
		case ' ', '\t', '\r':
			p.pos++
		case '\n':
			p.advance()
		case '#':
			p.skipComment()
		default:
			return
		}
	}
}

func (p *tomlParser) expectLineEnd() error {
	p.skipHorizWS()
	p.skipComment()
	if p.eof() {
		return nil
	}
	if p.peek() == '\r' {
		p.pos++
		if p.eof() || p.peek() != '\n' {
			return p.errf("bare carriage return")
		}
		p.advance()
		return nil
	}
	if p.peek() == '\n' {
		p.advance()
		return nil
	}
	return p.errf("unexpected trailing character %q", p.peek())
}

type tomlTableMeta struct {
	explicit bool
	dotted   bool
	inline   bool
	children map[string]*tomlTableMeta
	array    []*tomlTableMeta
}

func (m *tomlTableMeta) setChild(key string, child *tomlTableMeta) {
	if m.children == nil {
		m.children = map[string]*tomlTableMeta{}
	}
	m.children[key] = child
}

func (p *tomlParser) parse() (map[string]any, error) {
	root := map[string]any{}
	rootMeta := &tomlTableMeta{explicit: true}
	current := root
	currentMeta := rootMeta
	for {
		p.skipWSAndComments()
		if p.eof() {
			return root, nil
		}
		if p.peek() == '[' {
			if p.startsWith("[[") {
				p.pos += 2
				p.skipHorizWS()
				path, err := p.parseKey()
				if err != nil {
					return nil, err
				}
				p.skipHorizWS()
				if !p.startsWith("]]") {
					return nil, p.errf("expected ']]' to close array of tables")
				}
				p.pos += 2
				if err := p.expectLineEnd(); err != nil {
					return nil, err
				}
				parent, parentMeta, err := p.traverseTables(root, rootMeta, path[:len(path)-1], false)
				if err != nil {
					return nil, err
				}
				last := path[len(path)-1]
				item := map[string]any{}
				itemMeta := &tomlTableMeta{explicit: true}
				if existing, ok := parent[last]; ok {
					arr, isArr := existing.([]any)
					child := parentMeta.children[last]
					if !isArr || child == nil || child.array == nil {
						return nil, p.errf("cannot redefine key %q as array of tables", last)
					}
					parent[last] = append(arr, item)
					child.array = append(child.array, itemMeta)
				} else {
					parent[last] = []any{item}
					parentMeta.setChild(last, &tomlTableMeta{array: []*tomlTableMeta{itemMeta}})
				}
				current = item
				currentMeta = itemMeta
				continue
			}
			p.pos++
			p.skipHorizWS()
			path, err := p.parseKey()
			if err != nil {
				return nil, err
			}
			p.skipHorizWS()
			if p.eof() || p.peek() != ']' {
				return nil, p.errf("expected ']' to close table header")
			}
			p.pos++
			if err := p.expectLineEnd(); err != nil {
				return nil, err
			}
			parent, parentMeta, err := p.traverseTables(root, rootMeta, path[:len(path)-1], false)
			if err != nil {
				return nil, err
			}
			last := path[len(path)-1]
			if existing, ok := parent[last]; ok {
				m, isMap := existing.(map[string]any)
				child := parentMeta.children[last]
				if !isMap || child == nil || child.explicit || child.dotted || child.inline {
					return nil, p.errf("cannot redefine table %q", strings.Join(path, "."))
				}
				child.explicit = true
				current = m
				currentMeta = child
			} else {
				tbl := map[string]any{}
				tblMeta := &tomlTableMeta{explicit: true}
				parent[last] = tbl
				parentMeta.setChild(last, tblMeta)
				current = tbl
				currentMeta = tblMeta
			}
			continue
		}
		if err := p.parseKeyVal(current, currentMeta); err != nil {
			return nil, err
		}
		if err := p.expectLineEnd(); err != nil {
			return nil, err
		}
	}
}

func (p *tomlParser) traverseTables(root map[string]any, rootMeta *tomlTableMeta, path []string, forDotted bool) (map[string]any, *tomlTableMeta, error) {
	cur := root
	meta := rootMeta
	for _, seg := range path {
		if existing, ok := cur[seg]; ok {
			child := meta.children[seg]
			if m, ok := existing.(map[string]any); ok {
				if child == nil || child.inline {
					return nil, nil, p.errf("cannot extend inline table %q", seg)
				}
				if forDotted {
					if child.explicit {
						return nil, nil, p.errf("cannot redefine table %q", seg)
					}
					child.dotted = true
				}
				cur = m
				meta = child
				continue
			}
			if arr, ok := existing.([]any); ok && len(arr) > 0 && child != nil && len(child.array) == len(arr) {
				if forDotted {
					return nil, nil, p.errf("cannot extend array of tables %q with dotted key", seg)
				}
				if m, ok := arr[len(arr)-1].(map[string]any); ok {
					cur = m
					meta = child.array[len(child.array)-1]
					continue
				}
			}
			return nil, nil, p.errf("key %q is already defined as a non-table", seg)
		}
		next := map[string]any{}
		nextMeta := &tomlTableMeta{dotted: forDotted}
		cur[seg] = next
		meta.setChild(seg, nextMeta)
		cur = next
		meta = nextMeta
	}
	return cur, meta, nil
}

func (p *tomlParser) parseKeyVal(target map[string]any, targetMeta *tomlTableMeta) error {
	keys, err := p.parseKey()
	if err != nil {
		return err
	}
	p.skipHorizWS()
	if p.eof() || p.peek() != '=' {
		return p.errf("expected '=' after key")
	}
	p.pos++
	p.skipHorizWS()
	val, err := p.parseValue()
	if err != nil {
		return err
	}
	dst, dstMeta, err := p.traverseTables(target, targetMeta, keys[:len(keys)-1], true)
	if err != nil {
		return err
	}
	last := keys[len(keys)-1]
	if _, exists := dst[last]; exists {
		return p.errf("duplicate key %q", last)
	}
	dst[last] = val
	if _, isInline := val.(map[string]any); isInline {
		dstMeta.setChild(last, &tomlTableMeta{inline: true})
	}
	return nil
}

func (p *tomlParser) parseKey() ([]string, error) {
	var parts []string
	for {
		seg, err := p.parseKeySegment()
		if err != nil {
			return nil, err
		}
		parts = append(parts, seg)
		p.skipHorizWS()
		if !p.eof() && p.peek() == '.' {
			p.pos++
			p.skipHorizWS()
			continue
		}
		return parts, nil
	}
}

func (p *tomlParser) parseKeySegment() (string, error) {
	if p.eof() {
		return "", p.errf("expected key")
	}
	switch p.peek() {
	case '"':
		return p.parseBasicString()
	case '\'':
		return p.parseLiteralString()
	default:
		start := p.pos
		for !p.eof() {
			c := p.peek()
			if (c >= 'A' && c <= 'Z') || (c >= 'a' && c <= 'z') || (c >= '0' && c <= '9') || c == '_' || c == '-' {
				p.pos++
			} else {
				break
			}
		}
		if p.pos == start {
			return "", p.errf("invalid key starting with %q", p.peek())
		}
		return p.src[start:p.pos], nil
	}
}

func (p *tomlParser) parseValue() (any, error) {
	if p.eof() {
		return nil, p.errf("expected value")
	}
	if p.startsWith(`"""`) {
		return p.parseMultilineBasicString()
	}
	if p.startsWith(`'''`) {
		return p.parseMultilineLiteralString()
	}
	switch p.peek() {
	case '"':
		return p.parseBasicString()
	case '\'':
		return p.parseLiteralString()
	case '[':
		return p.parseArray()
	case '{':
		return p.parseInlineTable()
	default:
		return p.parseScalar()
	}
}

func (p *tomlParser) parseEscape() (rune, error) {
	if p.eof() {
		return 0, p.errf("unterminated escape sequence")
	}
	switch c := p.advance(); c {
	case 'b':
		return '\b', nil
	case 't':
		return '\t', nil
	case 'n':
		return '\n', nil
	case 'f':
		return '\f', nil
	case 'r':
		return '\r', nil
	case '"':
		return '"', nil
	case '\\':
		return '\\', nil
	case 'u', 'U':
		width := 4
		if c == 'U' {
			width = 8
		}
		if p.pos+width > len(p.src) {
			return 0, p.errf("incomplete unicode escape")
		}
		hexStr := p.src[p.pos : p.pos+width]
		p.pos += width
		v, err := strconv.ParseUint(hexStr, 16, 32)
		if err != nil || !utf8.ValidRune(rune(v)) {
			return 0, p.errf("invalid unicode escape \\%c%s", c, hexStr)
		}
		return rune(v), nil
	default:
		return 0, p.errf("invalid escape sequence \\%c", c)
	}
}

func (p *tomlParser) parseBasicString() (string, error) {
	p.pos++ // opening '"'
	var b strings.Builder
	for !p.eof() {
		c := p.peek()
		if c == '"' {
			p.pos++
			return b.String(), nil
		}
		if c == '\n' || c == '\r' {
			return "", p.errf("unterminated basic string")
		}
		if c == '\\' {
			p.pos++
			r, err := p.parseEscape()
			if err != nil {
				return "", err
			}
			b.WriteRune(r)
			continue
		}
		b.WriteByte(p.advance())
	}
	return "", p.errf("unterminated basic string")
}

func (p *tomlParser) parseLiteralString() (string, error) {
	p.pos++ // opening '\''
	start := p.pos
	for !p.eof() {
		c := p.peek()
		if c == '\'' {
			s := p.src[start:p.pos]
			p.pos++
			return s, nil
		}
		if c == '\n' || c == '\r' {
			return "", p.errf("unterminated literal string")
		}
		p.pos++
	}
	return "", p.errf("unterminated literal string")
}

func (p *tomlParser) parseMultilineBasicString() (string, error) {
	p.pos += 3 // opening """
	if p.startsWith("\r\n") {
		p.pos++
		p.advance()
	} else if !p.eof() && p.peek() == '\n' {
		p.advance()
	}
	var b strings.Builder
	for !p.eof() {
		if p.startsWith(`"""`) {
			p.pos += 3
			// Allow 1 or 2 trailing quotes right before closing delimiter.
			for i := 0; i < 2 && !p.eof() && p.peek() == '"'; i++ {
				b.WriteByte('"')
				p.pos++
			}
			return b.String(), nil
		}
		if p.peek() == '\\' {
			p.pos++
			// Line-ending backslash trims whitespace and newlines.
			savePos, saveLine := p.pos, p.line
			p.skipHorizWS()
			if !p.eof() && (p.peek() == '\n' || p.startsWith("\r\n")) {
				for !p.eof() {
					c := p.peek()
					if c == ' ' || c == '\t' || c == '\r' {
						p.pos++
					} else if c == '\n' {
						p.advance()
					} else {
						break
					}
				}
				continue
			}
			p.pos, p.line = savePos, saveLine
			r, err := p.parseEscape()
			if err != nil {
				return "", err
			}
			b.WriteRune(r)
			continue
		}
		b.WriteByte(p.advance())
	}
	return "", p.errf("unterminated multi-line basic string")
}

func (p *tomlParser) parseMultilineLiteralString() (string, error) {
	p.pos += 3 // opening '''
	if p.startsWith("\r\n") {
		p.pos++
		p.advance()
	} else if !p.eof() && p.peek() == '\n' {
		p.advance()
	}
	var b strings.Builder
	for !p.eof() {
		if p.startsWith(`'''`) {
			p.pos += 3
			for i := 0; i < 2 && !p.eof() && p.peek() == '\''; i++ {
				b.WriteByte('\'')
				p.pos++
			}
			return b.String(), nil
		}
		b.WriteByte(p.advance())
	}
	return "", p.errf("unterminated multi-line literal string")
}

func (p *tomlParser) parseArray() ([]any, error) {
	p.pos++ // opening '['
	arr := []any{}
	for {
		p.skipWSAndComments()
		if p.eof() {
			return nil, p.errf("unterminated array")
		}
		if p.peek() == ']' {
			p.pos++
			return arr, nil
		}
		v, err := p.parseValue()
		if err != nil {
			return nil, err
		}
		arr = append(arr, v)
		p.skipWSAndComments()
		if p.eof() {
			return nil, p.errf("unterminated array")
		}
		if p.peek() == ',' {
			p.pos++
			continue
		}
		if p.peek() == ']' {
			p.pos++
			return arr, nil
		}
		return nil, p.errf("expected ',' or ']' in array, got %q", p.peek())
	}
}

func (p *tomlParser) parseInlineTable() (map[string]any, error) {
	p.pos++ // opening '{'
	m := map[string]any{}
	mMeta := &tomlTableMeta{}
	p.skipHorizWS()
	if !p.eof() && p.peek() == '}' {
		p.pos++
		return m, nil
	}
	for {
		p.skipHorizWS()
		if err := p.parseKeyVal(m, mMeta); err != nil {
			return nil, err
		}
		p.skipHorizWS()
		if p.eof() {
			return nil, p.errf("unterminated inline table")
		}
		if p.peek() == ',' {
			p.pos++
			continue
		}
		if p.peek() == '}' {
			p.pos++
			return m, nil
		}
		return nil, p.errf("expected ',' or '}' in inline table, got %q", p.peek())
	}
}

func (p *tomlParser) parseScalar() (any, error) {
	start := p.pos
	for !p.eof() {
		c := p.peek()
		if c == ' ' || c == '\t' || c == '\r' || c == '\n' || c == '#' || c == ',' || c == ']' || c == '}' {
			break
		}
		p.pos++
	}
	raw := p.src[start:p.pos]
	if raw == "" {
		return nil, p.errf("expected value")
	}
	// Support RFC 3339 datetime with a single space between date and time.
	if isTOMLDate(raw) && !p.eof() && p.peek() == ' ' {
		save := p.pos
		p.pos++
		tStart := p.pos
		for !p.eof() {
			c := p.peek()
			if c == ' ' || c == '\t' || c == '\r' || c == '\n' || c == '#' || c == ',' || c == ']' || c == '}' {
				break
			}
			p.pos++
		}
		if isTOMLTime(p.src[tStart:p.pos]) {
			return raw + " " + p.src[tStart:p.pos], nil
		}
		p.pos = save
	}
	switch raw {
	case "true":
		return true, nil
	case "false":
		return false, nil
	case "inf", "+inf":
		return math.Inf(1), nil
	case "-inf":
		return math.Inf(-1), nil
	case "nan", "+nan", "-nan":
		return math.NaN(), nil
	}
	if isTOMLDateTime(raw) {
		return raw, nil
	}
	if v, ok := parseTOMLNumber(raw); ok {
		return v, nil
	}
	return nil, p.errf("invalid TOML value %q", raw)
}

func validTOMLRadixDigits(s string, base int) bool {
	if s == "" || s[0] == '_' || s[len(s)-1] == '_' {
		return false
	}
	prevUnderscore := false
	for i := 0; i < len(s); i++ {
		c := s[i]
		if c == '_' {
			if prevUnderscore {
				return false
			}
			prevUnderscore = true
			continue
		}
		prevUnderscore = false
		var ok bool
		switch base {
		case 16:
			ok = (c >= '0' && c <= '9') || (c >= 'a' && c <= 'f') || (c >= 'A' && c <= 'F')
		case 10:
			ok = c >= '0' && c <= '9'
		case 8:
			ok = c >= '0' && c <= '7'
		case 2:
			ok = c == '0' || c == '1'
		}
		if !ok {
			return false
		}
	}
	return true
}

func validTOMLDecInt(s string) bool {
	return validTOMLRadixDigits(s, 10) && (s[0] != '0' || len(s) == 1)
}

func parseTOMLNumber(raw string) (any, bool) {
	if raw == "" {
		return nil, false
	}
	if strings.HasPrefix(raw, "0x") || strings.HasPrefix(raw, "0o") || strings.HasPrefix(raw, "0b") {
		base := 16
		if raw[1] == 'o' {
			base = 8
		} else if raw[1] == 'b' {
			base = 2
		}
		if !validTOMLRadixDigits(raw[2:], base) {
			return nil, false
		}
		clean := strings.ReplaceAll(raw[2:], "_", "")
		n, err := strconv.ParseInt(clean, base, 64)
		return n, err == nil
	}
	body := raw
	if body[0] == '+' || body[0] == '-' {
		body = body[1:]
		if body == "" {
			return nil, false
		}
	}
	if strings.ContainsAny(body, ".eE") {
		mantissa := body
		if idx := strings.IndexAny(body, "eE"); idx >= 0 {
			mantissa = body[:idx]
			exp := body[idx+1:]
			if len(exp) > 0 && (exp[0] == '+' || exp[0] == '-') {
				exp = exp[1:]
			}
			if !validTOMLRadixDigits(exp, 10) {
				return nil, false
			}
		}
		if intPart, fracPart, hasDot := strings.Cut(mantissa, "."); hasDot {
			if !validTOMLDecInt(intPart) || !validTOMLRadixDigits(fracPart, 10) {
				return nil, false
			}
		} else if !validTOMLDecInt(mantissa) {
			return nil, false
		}
		clean := strings.ReplaceAll(raw, "_", "")
		f, err := strconv.ParseFloat(clean, 64)
		return f, err == nil
	}
	if !validTOMLDecInt(body) {
		return nil, false
	}
	clean := strings.ReplaceAll(raw, "_", "")
	n, err := strconv.ParseInt(clean, 10, 64)
	return n, err == nil
}

func isTOMLDate(s string) bool {
	if len(s) != 10 || s[4] != '-' || s[7] != '-' {
		return false
	}
	for _, i := range []int{0, 1, 2, 3, 5, 6, 8, 9} {
		if s[i] < '0' || s[i] > '9' {
			return false
		}
	}
	return true
}

func isTOMLTime(s string) bool {
	if len(s) < 8 || s[2] != ':' || s[5] != ':' {
		return false
	}
	for _, i := range []int{0, 1, 3, 4, 6, 7} {
		if s[i] < '0' || s[i] > '9' {
			return false
		}
	}
	return true
}

func isTOMLDateTime(s string) bool {
	if isTOMLDate(s) || isTOMLTime(s) {
		return true
	}
	if len(s) >= 19 && isTOMLDate(s[:10]) && (s[10] == 'T' || s[10] == 't') && isTOMLTime(s[11:]) {
		return true
	}
	return false
}

// ParseYAMLBlocks reads block mappings of a YAML file, scalars as plain strings
// (exact match for collectors.py _yaml_blocks).
func ParseYAMLBlocks(text string) map[string]any {
	type frame struct {
		indent int
		m      map[string]any
	}
	root := map[string]any{}
	stack := []frame{{-1, root}}
	for _, raw := range strings.Split(text, "\n") {
		body := strings.TrimRight(raw, " \t\r")
		stripped := strings.TrimLeft(body, " ")
		if stripped == "" || strings.HasPrefix(stripped, "#") || strings.HasPrefix(stripped, "-") {
			continue
		}
		indent := len(body) - len(stripped)
		key, value, ok := strings.Cut(stripped, ":")
		if !ok || (value != "" && !strings.HasPrefix(value, " ")) {
			continue
		}
		for stack[len(stack)-1].indent >= indent {
			stack = stack[:len(stack)-1]
		}
		key = strings.Trim(strings.TrimSpace(key), "'\"")
		if before, _, hasComment := strings.Cut(value, " #"); hasComment {
			value = before
		}
		value = strings.TrimSpace(value)
		if value != "" {
			stack[len(stack)-1].m[key] = strings.Trim(value, "'\"")
		} else {
			child := map[string]any{}
			stack[len(stack)-1].m[key] = child
			stack = append(stack, frame{indent, child})
		}
	}
	return root
}

// ParseDotenv reads KEY=value lines from a regular .env file.
// Non-regular files (such as 1Password FIFOs) are skipped so background
// collectors never block or trigger secrets-manager prompts.
func ParseDotenv(path string) map[string]string {
	values := map[string]string{}
	info, err := os.Stat(path)
	if err != nil || !info.Mode().IsRegular() {
		return values
	}
	data, err := os.ReadFile(path)
	if err != nil {
		return values
	}
	for _, line := range strings.Split(string(data), "\n") {
		trimmed := strings.TrimSpace(line)
		trimmed = strings.TrimPrefix(trimmed, "export ")
		key, val, ok := strings.Cut(trimmed, "=")
		key = strings.TrimSpace(key)
		val = strings.TrimSpace(val)
		if !ok || key == "" || strings.HasPrefix(key, "#") {
			continue
		}
		if len(val) > 0 && (val[0] == '\'' || val[0] == '"' || val[0] == '`') {
			q := val[0]
			if idx := strings.IndexByte(val[1:], q); idx >= 0 {
				val = val[1 : 1+idx]
			}
		} else {
			if before, _, hasComment := strings.Cut(val, " #"); hasComment {
				val = strings.TrimSpace(before)
			}
		}
		values[key] = val
	}
	return values
}

// INISection is a single parsed INI section in file order.
type INISection struct {
	Name   string
	Values map[string]string
}

// ParseINIOrdered reads an INI file returning [DEFAULT] first followed by each
// section in file order (lowercased keys). Repeated headers merge into the
// first occurrence, matching Python's configparser.
func ParseINIOrdered(path string) []INISection {
	data, err := os.ReadFile(path)
	if err != nil {
		return nil
	}
	sections := []INISection{{Name: "DEFAULT", Values: map[string]string{}}}
	idxByName := map[string]int{"DEFAULT": 0}
	cur := sections[0].Values
	for _, line := range strings.Split(string(data), "\n") {
		s := strings.TrimSpace(line)
		if s == "" || strings.HasPrefix(s, "#") || strings.HasPrefix(s, ";") {
			continue
		}
		if strings.HasPrefix(s, "[") && strings.HasSuffix(s, "]") {
			name := strings.TrimSpace(s[1 : len(s)-1])
			idx, ok := idxByName[name]
			if !ok {
				idx = len(sections)
				idxByName[name] = idx
				sections = append(sections, INISection{Name: name, Values: map[string]string{}})
			}
			cur = sections[idx].Values
			continue
		}
		idx := strings.IndexAny(s, "=:")
		if idx < 0 {
			continue
		}
		k := strings.ToLower(strings.TrimSpace(s[:idx]))
		v := strings.TrimSpace(s[idx+1:])
		cur[k] = v
	}
	return sections
}

// ParseINI reads an INI file into section -> key -> value (lowercased keys).
func ParseINI(path string) map[string]map[string]string {
	ordered := ParseINIOrdered(path)
	if ordered == nil {
		return nil
	}
	sections := make(map[string]map[string]string, len(ordered))
	for _, sec := range ordered {
		sections[sec.Name] = sec.Values
	}
	return sections
}
