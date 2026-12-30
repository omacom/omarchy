package main

import (
	_ "embed"
	"fmt"
	"maps"
	"math/bits"
	"os"
	"os/signal"
	"regexp"
	"slices"
	"strconv"
	"strings"
	"sync"
	"time"
	"unicode"
	"unicode/utf8"
)

// Typing and key combos in the desktop's apps go through a virtual keyboard carrying the person's own layout, so the keymap
// it leaves on the seat (and in fcitx5's keyboard, which copies it) still has every key. The browser's keys are in keys.go.

// The XKB name of each modifier, and its bit. Hyprland's bits for binds are the same.
var modifierNames = map[string]string{
	"ctrl": "Control", "control": "Control", "shift": "Shift", "alt": "Mod1", "option": "Mod1",
	"super": "Mod4", "meta": "Mod4", "win": "Mod4", "cmd": "Mod4", "logo": "Mod4",
}

var modifierBits = map[string]int{"Shift": 1, "Lock": 2, "Control": 4, "Mod1": 8, "Mod2": 16, "Mod3": 32, "Mod4": 64, "Mod5": 128}

// Caps and Num Lock don't count towards a shortcut.
const bindModifiers = 1 | 4 | 8 | 64

// silentKeys type nothing.
var silentKeys = []string{"Return", "Escape", "Tab", "BackSpace", "Delete", "Insert", "Home", "End", "Prior", "Next", "Up", "Down",
	"Left", "Right", "Menu", "Print"}

var keyNames = func() map[string]string {
	names := map[string]string{
		"enter": "Return", "esc": "Escape", "del": "Delete", " ": "space", "u0020": "space",
		"pageup": "Prior", "pgup": "Prior", "pagedown": "Next", "pgdn": "Next",
	}
	for _, name := range append([]string{"space", "KP_Enter", "KP_Space"}, silentKeys...) {
		names[strings.ToLower(name)] = name
	}
	delete(names, "prior")
	delete(names, "next")
	return names
}()

// Return and Tab, for the characters no layout types.
var controlCharacters = map[rune]uint32{'\n': 0xff0d, '\r': 0xff0d, '\t': 0xff09}

func functionKey(name string) bool {
	number, is := strings.CutPrefix(name, "F")
	return is && number != "" && strings.Trim(number, "0123456789") == ""
}

// parseCombo is the modifiers and the key of a combo such as ctrl+shift+t, Return or F5, by their XKB names.
func parseCombo(combo string) (mods []string, key string, err error) {
	parts := strings.Split(combo, "+")
	if slices.Contains(parts, "") {
		return nil, "", usage(`"%s" is not a key combo: write it like ctrl+l, shift+Tab or Return`, combo)
	}
	last := len(parts) - 1
	for _, mod := range parts[:last] {
		name, known := modifierNames[strings.ToLower(mod)]
		if !known {
			return nil, "", usage(`Unknown modifier "%s" in %s: use ctrl, shift, alt or super`, mod, combo)
		}
		mods = append(mods, name)
	}
	key = parts[last]
	if name, known := keyNames[strings.ToLower(key)]; known {
		return mods, name, nil
	}
	// A single letter is the key itself: ctrl+T means ctrl+t, not ctrl+shift+t.
	if utf8.RuneCountInString(key) == 1 {
		return mods, strings.ToLower(key), nil
	}
	if upper := strings.ToUpper(key); functionKey(upper) {
		key = upper
	}
	return mods, key, nil
}

// checkedText is the text as it is typed, or why it cannot be.
func checkedText(text string) (string, error) {
	if text == "" {
		return "", usage("Nothing to type")
	}
	text = strings.ReplaceAll(text, "\r\n", "\n")
	bad := map[rune]bool{}
	for _, c := range text {
		if _, key := controlCharacters[c]; unicode.IsControl(c) && !key {
			bad[c] = true
		}
	}
	if len(bad) == 0 {
		return text, nil
	}
	var named []string
	for _, c := range slices.Sorted(maps.Keys(bad)) {
		named = append(named, fmt.Sprintf(`'\x%02x'`, c))
	}
	return "", usage("Cannot type control characters %s: use key for keys", strings.Join(named, ", "))
}

// Each line is a keysym's name, its number and, unless the number says it, its character, both in hex. "~" marks a character
// that has another keysym of its own, such as a keypad digit. Made from xkbcommon-keysyms.h of libxkbcommon 1.13: the
// XKB_KEY_ lines sorted by name, with the U+ of their comments, which is in brackets where the mark is. Two are corrected as
// libxkbcommon has them: the angle brackets are 27e8 and 27e9.
//
//go:embed keysyms.txt
var keysymLines string

type keysymTable struct {
	named, folded map[string]uint32 // by name, and by name in lower case
	characters    map[uint32]rune
	of            map[rune]uint32
}

var keysyms = sync.OnceValue(func() *keysymTable {
	t := &keysymTable{map[string]uint32{}, map[string]uint32{}, map[uint32]rune{}, map[rune]uint32{}}
	for line := range strings.Lines(keysymLines) {
		fields := strings.Fields(line)
		number, _ := strconv.ParseUint(fields[1], 16, 32)
		sym := uint32(number)
		t.named[fields[0]] = sym
		t.folded[strings.ToLower(fields[0])] = sym // the lower case one is the last of its spellings
		if len(fields) == 3 {
			character, another := strings.CutPrefix(fields[2], "~")
			number, _ := strconv.ParseUint(character, 16, 32)
			t.characters[sym] = rune(number)
			if !another {
				t.of[rune(number)] = sym
			}
		}
	}
	return t
})

// Printable ASCII and Latin-1 are their own keysyms, and what has no other is its number with this added.
const unicodeKeysym = 0x01000000

func ownKeysym(n uint32) bool { return n >= 0x20 && n < 0x7f || n >= 0xa0 && n <= 0xff }

func characterOf(sym uint32) rune {
	if c, known := keysyms().characters[sym]; known {
		return c
	}
	if ownKeysym(sym) {
		return rune(sym)
	}
	if c := rune(sym - unicodeKeysym); sym > unicodeKeysym && utf8.ValidRune(c) {
		return c
	}
	return 0
}

func keysymOf(c rune) uint32 {
	if sym, known := keysyms().of[c]; known {
		return sym
	}
	if ownKeysym(uint32(c)) {
		return uint32(c)
	}
	if c == 0 || !utf8.ValidRune(c) {
		return 0
	}
	return unicodeKeysym + uint32(c)
}

// numberedKeysym is one written by its number, as U20AC or 0x10020ac, or 0.
func numberedKeysym(name string) uint32 {
	if len(name) < 2 {
		return 0
	}
	if hex, is := strings.CutPrefix(strings.ToLower(name), "0x"); is {
		if n, err := strconv.ParseUint(hex, 16, 32); err == nil && n < 1<<29 {
			return uint32(n)
		}
		return 0
	}
	n, err := strconv.ParseUint(name[1:], 16, 32)
	switch {
	case err != nil || name[0]|0x20 != 'u' || n > unicode.MaxRune:
		return 0
	case n < 0x100:
		return keysymOf(rune(n))
	}
	return unicodeKeysym + uint32(n)
}

// keysym is the key a person or a bind names, whatever its case, or 0.
func keysym(name string) uint32 {
	if utf8.RuneCountInString(name) == 1 {
		c, _ := utf8.DecodeRuneInString(name)
		return keysymOf(c)
	}
	if sym, known := keysyms().folded[strings.ReplaceAll(strings.ToLower(name), "xf86_", "xf86")]; known {
		return sym
	}
	return numberedKeysym(name)
}

// plainKey is the same number for every way to write a key.
func plainKey(name string) uint32 {
	sym := keysym(name)
	if c := characterOf(sym); c > ' ' {
		return keysymOf(unicode.ToLower(c))
	}
	return sym
}

func lowerKeysym(sym uint32) uint32 {
	c := characterOf(sym)
	lower := unicode.ToLower(c)
	switch {
	case lower == c:
		return sym
	case sym > unicodeKeysym && lower > 0xff:
		return unicodeKeysym + uint32(lower)
	}
	return keysymOf(lower)
}

func keypadKeysym(sym uint32) bool { return sym >= 0xff80 && sym <= 0xffbd }

// stroke is a key's evdev code, with the modifiers and the layout group that must be on when it is pressed.
type stroke struct{ code, mask, group int }

// keymap is a compiled layout: its text, as handed to the compositor, and the stroke that gives each keysym and character.
type keymap struct {
	text        string
	bySym       map[uint32]stroke
	byCharacter map[rune]stroke
	used        map[int]bool // the evdev codes that have symbols
}

// typingLayout is the layout Hyprland gives its keyboards, so typed keys mean what the person's keys mean.
var typingLayout = func() map[string]string {
	layout := map[string]string{}
	for _, part := range []string{"model", "layout", "variant", "options"} {
		var set struct{ Str string }
		if hyprland("getoption input:kb_"+part, &set) == nil && set.Str != "[[EMPTY]]" {
			layout[part] = set.Str
		}
	}
	return layout
}

// compileLayout has xkbcli, which comes with libxkbcommon, write the layout out in full.
func compileLayout(layout map[string]string) (*keymap, error) {
	args := []string{"xkbcli", "compile-keymap", "--enable-environment-names"}
	for _, part := range slices.Sorted(maps.Keys(layout)) {
		if layout[part] != "" {
			args = append(args, "--"+part+"="+layout[part])
		}
	}
	text, err := output(5*time.Second, "", args...)
	if err != nil {
		return nil, fail("libxkbcommon cannot compile the keyboard layout %s: %v", plain(layout), err)
	}
	masks, err := output(5*time.Second, "", append(args, "--modmaps")...)
	if err != nil {
		return nil, fail("libxkbcommon cannot compile the keyboard layout %s: %v", plain(layout), err)
	}
	return parseKeymap(text, masks), nil
}

func typingKeymap() (*keymap, error) { return compileLayout(typingLayout()) }

var (
	modifierMask = regexp.MustCompile(`(?m)^  (\w+): +0x([0-9a-f]+)`)
	keycodeLine  = regexp.MustCompile(`(?m)^\s*<([^>]+)> *= (\d+);`)
	levelLine    = regexp.MustCompile(`map\[([^\]]+)\]= (\d+);`)
	groupType    = regexp.MustCompile(`type(?:\[(\d+)\])?= "([^"]+)"`)
	groupSymbols = regexp.MustCompile(`(?:symbols\[(\d+)\]=|\{)\s*\[([^\]]*)\]`)
	levelSymbols = regexp.MustCompile(`\{[^}]*\}|[^,\s]+`)
)

// parseKeymap reads a keymap as xkbcli writes it, and the list of modifier masks it gives with --modmaps.
func parseKeymap(text, modmaps string) *keymap {
	masks := map[string]int{}
	for _, m := range modifierMask.FindAllStringSubmatch(modmaps, -1) {
		mask, _ := strconv.ParseInt(m[2], 16, 64)
		masks[m[1]] = int(mask)
	}
	section := func(name string) string {
		_, from, _ := strings.Cut(text, "\nxkb_"+name+" ")
		body, _, _ := strings.Cut(from, "\nxkb_")
		return body
	}

	// The modifiers that give each level of a type: the fewest that do, or none for the first level.
	levels := map[string]map[int]int{}
	for _, part := range strings.Split(section("types"), `type "`)[1:] {
		name, body, _ := strings.Cut(part, `"`)
		of := map[int]int{1: 0}
		for _, m := range levelLine.FindAllStringSubmatch(body, -1) {
			level, _ := strconv.Atoi(m[2])
			if m[1] == "none" { // on a Mac's keypad this gives the second, and the first is out of reach
				delete(of, 1)
				of[level] = 0
				continue
			}
			mask := 0
			for mod := range strings.SplitSeq(m[1], "+") {
				if masks[mod] == 0 { // no key of this layout sets it, so the level is out of reach
					mask = 0
					break
				}
				mask |= masks[mod]
			}
			if old, known := of[level]; mask != 0 && (!known || bits.OnesCount(uint(mask)) < bits.OnesCount(uint(old))) {
				of[level] = mask
			}
		}
		levels[name] = of
	}

	codes, bodies := map[string]int{}, map[int]string{}
	for _, m := range keycodeLine.FindAllStringSubmatch(section("keycodes"), -1) {
		codes[m[1]], _ = strconv.Atoi(m[2])
	}
	for _, part := range strings.Split(section("symbols"), "key <")[1:] {
		name, body, _ := strings.Cut(part, ">")
		body, _, _ = strings.Cut(body, "};")
		// Apps drop keys above 255, such as the phone keypad's * (evdev 522).
		if code := codes[name]; code <= 255 {
			bodies[code] = body
		}
	}

	k := &keymap{text: text, bySym: map[uint32]stroke{}, byCharacter: map[rune]stroke{}, used: map[int]bool{}}
	keypad := map[int]bool{}
	// The first layout is preferred, then the main keys over the keypad's, then the fewest modifiers, so a second layout only
	// adds what the first lacks.
	better := func(a, b stroke) bool {
		if a.group != b.group {
			return a.group < b.group
		}
		if keypad[a.code] != keypad[b.code] {
			return !keypad[a.code]
		}
		return bits.OnesCount(uint(a.mask)) < bits.OnesCount(uint(b.mask))
	}
	for _, code := range slices.Sorted(maps.Keys(bodies)) {
		k.used[code-8] = true
		types := map[string]string{}
		for _, m := range groupType.FindAllStringSubmatch(bodies[code], -1) {
			types[m[1]] = m[2]
		}
		for _, m := range groupSymbols.FindAllStringSubmatch(bodies[code], -1) {
			group := 1
			if m[1] != "" {
				group, _ = strconv.Atoi(m[1])
			}
			var syms []uint32
			for _, name := range levelSymbols.FindAllString(m[2], -1) {
				sym, known := keysyms().named[name]
				if !known {
					sym = numberedKeysym(name) // 0 for NoSymbol, and for a level of several keysyms
				}
				syms = append(syms, sym)
			}
			kind := types[strconv.Itoa(group)]
			if kind == "" {
				kind = types[""]
			}
			if kind == "" {
				kind = defaultType(syms)
			}
			for i, sym := range syms {
				mask, reachable := levels[kind][i+1]
				if sym == 0 || !reachable {
					continue
				}
				s := stroke{code - 8, mask, group - 1}
				if keypadKeysym(sym) {
					keypad[s.code] = true
				}
				if old, known := k.bySym[sym]; !known || better(s, old) {
					k.bySym[sym] = s
				}
				c := characterOf(sym)
				if old, known := k.byCharacter[c]; c != 0 && (!known || better(s, old)) {
					k.byCharacter[c] = s
				}
			}
		}
	}
	return k
}

// defaultType is the type of a key written without one. libxkbcommon has more of them for letters, which reach these levels
// by the same modifiers.
func defaultType(syms []uint32) string {
	keypad := slices.ContainsFunc(syms[:min(len(syms), 2)], keypadKeysym)
	switch {
	case len(syms) < 2:
		return "ONE_LEVEL"
	case len(syms) == 2 && keypad:
		return "KEYPAD"
	case len(syms) == 2:
		return "TWO_LEVEL"
	case keypad:
		return "FOUR_LEVEL_KEYPAD"
	}
	return "FOUR_LEVEL"
}

// shortcuts is what each key that Hyprland keeps for itself does, by its code and modifiers.
func (k *keymap) shortcuts() (map[stroke]string, error) {
	var binds []struct {
		Mouse                        bool
		NonConsuming                 bool `json:"non_consuming"`
		Submap                       string
		Keycode, Modmask             int
		Key, Description, Dispatcher string
	}
	// Binds that cannot be read fail the command rather than let a shortcut through.
	if err := hyprland("binds", &binds); err != nil {
		return nil, err
	}
	found := map[stroke]string{}
	for _, b := range binds {
		if b.Mouse || b.NonConsuming || b.Submap != "" {
			continue
		}
		s := stroke{code: b.Keycode - 8}
		if b.Keycode == 0 {
			sym := keysym(b.Key)
			lower, known := k.bySym[lowerKeysym(sym)] // "W" names the w key, while "plus" stays shift+=
			if s = lower; !known {
				if s, known = k.bySym[sym]; !known {
					continue
				}
			}
		}
		what := b.Description
		if what == "" {
			what = b.Dispatcher
		}
		if what == "" {
			what = "a desktop shortcut"
		}
		for _, mask := range []int{b.Modmask, b.Modmask | s.mask} {
			found[stroke{code: s.code, mask: mask & bindModifiers}] = what
		}
	}
	return found, nil
}

func (k *keymap) stroke(combo string) (stroke, error) {
	mods, name, err := parseCombo(combo)
	if err != nil {
		return stroke{}, err
	}
	s, known := k.bySym[keysym(name)]
	if !known {
		return s, usage(`This keyboard layout has no key "%s" (in %s)`, name, combo)
	}
	for _, mod := range mods {
		s.mask |= modifierBits[mod]
	}
	return s, nil
}

// strokes is the combos as keys, refusing any the desktop keeps for itself, since those never reach the window.
func (k *keymap) strokes(combos []string) ([]stroke, error) {
	if len(combos) == 0 {
		return nil, nil
	}
	shortcuts, err := k.shortcuts()
	if err != nil {
		return nil, err
	}
	var keys []stroke
	for _, combo := range combos {
		s, err := k.stroke(combo)
		if err != nil {
			return nil, err
		}
		if taken := shortcuts[stroke{code: s.code, mask: s.mask & bindModifiers}]; taken != "" {
			return nil, usage("%s is the desktop's shortcut for %s, so the window would never get it; use an omarchy command for that instead",
				combo, taken)
		}
		keys = append(keys, s)
	}
	return keys, nil
}

func parseCombos(combos []string) error {
	for _, combo := range combos {
		if _, _, err := parseCombo(combo); err != nil {
			return err
		}
	}
	return nil
}

// resolveKeys says whether the combos could be sent to the focused window, before anything is focused or sent.
func resolveKeys(combos []string) error {
	if err := parseCombos(combos); err != nil {
		return err
	}
	k, err := typingKeymap()
	if err != nil {
		return err
	}
	_, err = k.strokes(combos)
	return err
}

// Characters the layout lacks go on the letter and digit keys' codes: apps act on a key's code as well as its symbol
// (Chromium reads Escape's code as Escape whatever it types), and drop codes above 255, but every app takes a printable
// key's character from its symbol.
var spareCodes = slices.Concat(codesFrom(16, 26), codesFrom(30, 39), codesFrom(44, 51), codesFrom(2, 12))

func codesFrom(first, end int) (codes []int) {
	for code := first; code < end; code++ {
		codes = append(codes, code)
	}
	return codes
}

// supplement is a keymap putting each of these characters on one of spareCodes, in order.
func supplement(characters []rune) string {
	var codes, symbols strings.Builder
	for i, c := range characters {
		fmt.Fprintf(&codes, "  <K%d> = %d;\n", spareCodes[i], spareCodes[i]+8)
		fmt.Fprintf(&symbols, "  key <K%d> { [ U%04X ] };\n", spareCodes[i], c)
	}
	return "xkb_keymap {\nxkb_keycodes \"omarchy\" {\n  minimum = 8;\n  maximum = 255;\n" + codes.String() + "};\n" +
		"xkb_types \"omarchy\" { include \"complete\" };\nxkb_compatibility \"omarchy\" { include \"complete\" };\n" +
		"xkb_symbols \"omarchy\" {\n" + symbols.String() + "};\n};\n"
}

// keypress is a stroke on the keyboard that carries this keymap.
type keypress struct {
	keymap string
	stroke
}

// plan is every key that the combos and then the text take.
func (k *keymap) plan(combos []string, text string) ([]keypress, error) {
	keys, err := k.strokes(combos)
	if err != nil {
		return nil, err
	}
	var plan []keypress
	for _, s := range keys {
		plan = append(plan, keypress{k.text, s})
	}
	lacking := map[rune]bool{}
	for _, c := range text {
		if _, known := k.byCharacter[c]; !known && controlCharacters[c] == 0 {
			lacking[c] = true
		}
	}
	extra := map[rune]keypress{}
	for part := range slices.Chunk(slices.Sorted(maps.Keys(lacking)), len(spareCodes)) {
		keymap := supplement(part)
		for i, c := range part {
			extra[c] = keypress{keymap, stroke{code: spareCodes[i]}}
		}
	}
	for _, c := range text {
		press, known := extra[c]
		if !known {
			press.keymap = k.text
			if press.stroke, known = k.typed(c); !known {
				return nil, fail("This keyboard layout has no key for %q", c)
			}
		}
		plan = append(plan, press)
	}
	return plan, nil
}

func (k *keymap) typed(c rune) (s stroke, known bool) {
	if sym := controlCharacters[c]; sym != 0 {
		s, known = k.bySym[sym]
	} else {
		s, known = k.byCharacter[c]
	}
	return s, known
}

// virtualKeyboard is the person's layout on one keyboard and each extra keymap on another: Hyprland hands an app a new keymap
// when the typing keyboard changes, not when one keyboard uploads another.
type virtualKeyboard struct {
	*wayland
	seat, manager uint32
	real          *keymap
	boards        map[string]*board
	current       string
}

type board struct {
	id          uint32
	told        bool // of the modifiers now on
	mask, group int
}

func (b *board) modifiers(c *wayland, mask, group int) {
	if !b.told || b.mask != mask || b.group != group {
		c.send(b.id, 2, uint32(mask), 0, 0, uint32(group))
		b.told, b.mask, b.group = true, mask, group
	}
}

// release lets go of the modifiers, which the seat would carry to the next keyboard's keys.
func (b *board) release(c *wayland) {
	if b.told {
		b.modifiers(c, 0, 0)
	}
}

func newKeyboard(real *keymap) (*virtualKeyboard, error) {
	c, err := connectWayland()
	if err != nil {
		return nil, err
	}
	kb := &virtualKeyboard{wayland: c, real: real, boards: map[string]*board{}}
	kb.seat = c.bind("wl_seat", 1, "seat")
	kb.manager = c.bind("zwp_virtual_keyboard_manager_v1", 1, "virtual keyboard")
	kb.use(real.text)
	return kb, nil
}

func (kb *virtualKeyboard) use(keymap string) {
	if kb.current != "" && kb.current != keymap {
		kb.boards[kb.current].release(kb.wayland)
	}
	if kb.boards[keymap] == nil {
		b := &board{id: kb.newID()}
		kb.send(kb.manager, 0, kb.seat, b.id)
		file, err := unnamedFile(keymap + "\x00")
		if err != nil {
			kb.broke(err)
		} else {
			kb.sendFile(b.id, 0, file, 1, uint32(len(keymap)+1)) // 1 is the only format there is, XKB's text
			kb.sync()
			file.Close()
		}
		kb.boards[keymap] = b
	}
	kb.current = keymap
}

// unnamedFile is in memory, and gone once the compositor closes it too.
func unnamedFile(holds string) (*os.File, error) {
	file, err := os.CreateTemp(os.Getenv("XDG_RUNTIME_DIR"), "omarchy-computer-keymap")
	if err != nil {
		return nil, err
	}
	os.Remove(file.Name())
	if _, err = file.WriteString(holds); err != nil {
		file.Close()
	}
	return file, err
}

func (kb *virtualKeyboard) tap(s stroke) error {
	b := kb.boards[kb.current]
	b.modifiers(kb.wayland, s.mask, s.group)
	now := waylandTime()
	kb.send(b.id, 1, now, uint32(s.code), 1)
	kb.send(b.id, 1, now, uint32(s.code), 0)
	return kb.sync()
}

// close leaves the person's own layout as the last one typed with.
func (kb *virtualKeyboard) close() error {
	defer kb.wayland.close()
	if kb.current != kb.real.text {
		// Through a key no layout gives a symbol (KEY_UNKNOWN and rarities), which reaches no app as a key.
		for _, code := range []int{240, 222, 214, 211} {
			if !kb.real.used[code] {
				kb.use(kb.real.text)
				kb.tap(stroke{code: code})
				break
			}
		}
	}
	for text, b := range kb.boards {
		if text != kb.real.text {
			kb.send(b.id, 3)
		}
	}
	real := kb.boards[kb.real.text]
	real.release(kb.wayland)
	kb.send(real.id, 3)
	return kb.sync()
}

// sendKeys presses the combos, then types the text, into w (focused first) or the focused window. Everything is worked out
// and the keyboards made before focusing, so nothing slow sits between focus and keys. ready, if given, is the last check
// before the first key, and is asked again after every so many keys as recheck says, if it does.
func sendKeys(combos []string, text string, w *window, ready func() error, recheck int) (object, error) {
	text, err := checkedKeys(combos, text)
	if err != nil {
		return nil, err
	}
	k, err := typingKeymap()
	if err != nil {
		return nil, err
	}
	plan, err := k.plan(combos, text)
	if err != nil {
		return nil, err
	}
	kb, err := newKeyboard(k)
	if err != nil {
		return nil, err
	}
	if err := first(kb.press(plan, w, ready, recheck), kb.close()); err != nil {
		return nil, err
	}
	return sentKeys(combos, text), nil
}

func (kb *virtualKeyboard) press(plan []keypress, w *window, ready func() error, recheck int) error {
	stopped := listenForStop() // which leaves no modifier held
	defer signal.Stop(stopped)
	for _, press := range plan {
		kb.use(press.keymap) // handed over now, so switching between them later is instant
	}
	kb.use(kb.real.text)
	if kb.err != nil {
		return kb.err
	}
	if w != nil {
		if err := focus(w); err != nil {
			return err
		}
	}
	for i, press := range plan {
		if ready != nil && (i == 0 || recheck > 0 && i%recheck == 0) {
			if err := ready(); err != nil {
				return err
			}
		}
		kb.use(press.keymap)
		if err := stopped.check(); err != nil {
			return err
		}
		if err := kb.tap(press.stroke); err != nil {
			return err
		}
	}
	return nil
}

func checkedKeys(combos []string, text string) (string, error) {
	if text != "" {
		checked, err := checkedText(text)
		if err != nil {
			return "", err
		}
		text = checked
	}
	return text, parseCombos(combos)
}

func sentKeys(combos []string, text string) object {
	told := object{}
	if len(combos) > 0 {
		told["keys"] = combos
	}
	if text != "" {
		told["typed"] = utf8.RuneCountInString(text)
	}
	return told
}

// windowKey is a key as Hyprland sends it to a window: its names for the modifiers, and the keycode.
type windowKey struct {
	mods string
	code int
}

// windowPlan is every key that the combos and then the text take. Hyprland sends these in the first layout, whichever one is
// active, so a character only a second one has is refused rather than mistyped.
func (k *keymap) windowPlan(combos []string, text string) ([]windowKey, error) {
	var strokes []stroke
	for _, combo := range combos {
		s, err := k.stroke(combo)
		if err == nil && s.group != 0 {
			_, name, _ := parseCombo(combo)
			err = usage(`This keyboard layout has no key "%s" (in %s)`, name, combo)
		}
		if err != nil {
			return nil, err
		}
		strokes = append(strokes, s)
	}
	for _, c := range text {
		s, known := k.typed(c)
		if !known || s.group != 0 {
			return nil, fail("This keyboard layout has no key for %q, and a window on the agent's workspace only takes keys the layout has: "+
				"fill the field with press --text instead", c)
		}
		strokes = append(strokes, s)
	}
	var plan []windowKey
	for _, s := range strokes {
		var mods []string
		for i, name := range []string{"SHIFT", "CAPS", "CTRL", "ALT", "MOD2", "MOD3", "SUPER", "MOD5"} { // in the order of their bits
			if s.mask&(1<<i) != 0 {
				mods = append(mods, name)
			}
		}
		plan = append(plan, windowKey{strings.Join(mods, " "), s.code + 8})
	}
	return plan, nil
}

// resolveWindowKeys is what sendKeysTo sends, and says whether it could.
func resolveWindowKeys(combos []string, text string) ([]windowKey, error) {
	k, err := typingKeymap()
	if err != nil {
		return nil, err
	}
	return k.windowPlan(combos, text)
}

// sendKeysTo presses the combos, then types the text, into w without focusing it or touching the pointer, as Hyprland's key
// events addressed to that window. ready can stop each batch before it is sent.
func sendKeysTo(w *window, combos []string, text string, ready func() error) (object, error) {
	text, err := checkedKeys(combos, text)
	if err != nil {
		return nil, err
	}
	plan, err := resolveWindowKeys(combos, text)
	if err != nil {
		return nil, err
	}
	var calls []string
	for _, key := range plan {
		for _, state := range []string{"down", "up"} {
			calls = append(calls, fmt.Sprintf(`hl.dsp.send_key_state({ mods = "%s", key = "code:%d", state = "%s", window = "address:%s" })`,
				key.mods, key.code, state, w.Address))
		}
	}
	chunk := 200
	if ready != nil {
		chunk = 64
	}
	err = dispatchAll(calls, chunk, func() error {
		if w.XWayland {
			// Hyprland sends a key addressed to an XWayland window to the focused one instead, when that is XWayland too.
			var active hyprClient
			if err := hyprland("activewindow", &active); err != nil {
				return err
			}
			if active.XWayland && active.Address != w.Address {
				other := active.Class
				if other == "" {
					other = "another"
				}
				return fail("%s is an XWayland app, and while the person works in %s, also XWayland, its keys would reach theirs: "+
					"press its controls instead", w, other)
			}
		}
		if ready != nil {
			return ready()
		}
		return nil
	})
	if err != nil {
		return nil, err
	}
	return sentKeys(combos, text), nil
}
