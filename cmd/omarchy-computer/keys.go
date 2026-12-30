package main

import (
	"errors"
	"slices"
	"strconv"
	"strings"
	"unicode"

	"omarchy-computer/commitment"
)

type namedKey struct {
	name, code string
	number     int
	text       string
}

var namedKeys = func() map[string]namedKey {
	enter := namedKey{"Enter", "Enter", 13, "\r"}
	escape, up, down := namedKey{"Escape", "Escape", 27, ""}, namedKey{"PageUp", "PageUp", 33, ""}, namedKey{"PageDown", "PageDown", 34, ""}
	all := map[string]namedKey{
		"return": enter, "enter": enter, "escape": escape, "esc": escape, "pageup": up, "page_up": up, "pagedown": down, "page_down": down,
		"tab": {"Tab", "Tab", 9, ""}, "backspace": {"Backspace", "Backspace", 8, ""}, "delete": {"Delete", "Delete", 46, ""},
		"space": {" ", "Space", 32, " "}, "up": {"ArrowUp", "ArrowUp", 38, ""}, "down": {"ArrowDown", "ArrowDown", 40, ""},
		"left": {"ArrowLeft", "ArrowLeft", 37, ""}, "right": {"ArrowRight", "ArrowRight", 39, ""},
		"home": {"Home", "Home", 36, ""}, "end": {"End", "End", 35, ""}, "insert": {"Insert", "Insert", 45, ""},
	}
	for i := 1; i <= 12; i++ {
		name := "F" + strconv.Itoa(i)
		all[strings.ToLower(name)] = namedKey{name, name, 111 + i, ""}
	}
	return all
}()

const alt, ctrl, super, shift = 1, 2, 4, 8

var modifiers = map[string]int{"ctrl": ctrl, "control": ctrl, "alt": alt, "shift": shift, "super": super, "meta": super}

// key is a combo such as ctrl+l, shift+Tab or Return, as a DevTools key event.
func key(combo string) (object, error) {
	parts := strings.Split(combo, "+")
	if combo == "+" || strings.HasSuffix(combo, "++") {
		parts = append(slices.DeleteFunc(strings.Split(strings.TrimSuffix(combo, "+"), "+"), func(m string) bool { return m == "" }), "+")
	}
	last := len(parts) - 1
	mods, name := parts[:last], parts[last]
	if name == "" || slices.Contains(mods, "") {
		return nil, usage("%q is not a key combo, such as ctrl+l, shift+Tab or Return", combo)
	}
	bits := 0
	for _, mod := range mods {
		bit, known := modifiers[strings.ToLower(mod)]
		if !known {
			return nil, usage("%q in %s is not a modifier: use ctrl, alt, shift or super", mod, combo)
		}
		bits |= bit
	}
	lower, letters := strings.ToLower(name), []rune(name)
	k, known := namedKeys[lower]
	if !known {
		if len(letters) != 1 {
			return nil, usage("%q in %s is not a key this knows: use a character or a name such as Return, Tab or Down", name, combo)
		}
		upper, letter := strings.ToUpper(name), letters[0]
		if k.name = name; bits&shift != 0 && unicode.IsLetter(letter) {
			k.name = upper
		}
		k.text = k.name
		if letter < 128 && unicode.IsLetter(letter) {
			k.code, k.number = "Key"+upper, int(upper[0])
		} else if letter < 128 && unicode.IsDigit(letter) {
			k.code, k.number = "Digit"+name, int(letter)
		}
	}
	// The clipboard is the person's, shared with the agent's browser: a paste would hand theirs to the page, and a copy or cut
	// would replace it, or carry a masked secret out of its field.
	if bits&ctrl != 0 && slices.Contains([]string{"c", "x", "v"}, lower) || lower == "insert" && bits&(ctrl|shift) != 0 || lower == "delete" && bits == shift {
		return nil, fail("%s uses the clipboard, which is the person's: type the text instead", combo)
	}
	event := object{"key": k.name, "code": k.code, "windowsVirtualKeyCode": k.number, "modifiers": bits}
	if k.text != "" && bits&(ctrl|alt|super) == 0 {
		event["text"] = k.text
	}
	command := map[string]string{"a": "selectAll", "z": "undo", "y": "redo"}[lower]
	if bits == ctrl|shift && lower == "z" {
		command = "redo"
	} else if bits != ctrl {
		command = ""
	}
	if command != "" {
		event["commands"] = []string{command}
	}
	return event, nil
}

const secretFocus = "The page's focus is on a password or other secret field, or inside a frame or closed component that may hold one, which " +
	"is never typed into: ask the person to enter it"

const personal = "That is the site's check that a person is there, which only the person can answer: ask them to"

func personOnly() error { return fail(personal).with(object{"person": true}) }

// keyTarget is what a key now would act on.
type keyTarget struct {
	commits
	Buttons [][2]any
	Beside  []string
}

// sendKeys sends combos one after another, all of them checked before the first is sent. One the agent gives is guarded:
// with a confirmation, what the person has to confirm is put to them.
func (t *tab) sendKeys(combos []string, c *confirmation) error {
	events := make([]object, len(combos))
	for i, combo := range combos {
		var err error
		if events[i], err = key(combo); err != nil {
			return err
		}
	}
	for i, event := range events {
		// Looked at before each key that writes, since a key before it (Tab) can move focus to a secret field.
		_, writes := event["text"]
		if writes {
			if check, err := ask[bool](t, on("checksPerson")); check || err != nil {
				return first(err, personOnly())
			}
		}
		if c != nil {
			if err := t.guardKey(combos, i, event, writes, c); err != nil {
				return err
			}
		}
		down, up := object{"type": "rawKeyDown"}, object{"type": "keyUp"}
		if writes {
			down["type"] = "keyDown"
		}
		for name, value := range event {
			if down[name] = value; name != "text" && name != "commands" {
				up[name] = value
			}
		}
		for _, stroke := range []object{down, up} {
			if err := t.input("Input.dispatchKeyEvent", stroke); isDialog(err) {
				return nil // the report says so
			} else if err != nil {
				return err
			}
		}
	}
	return nil
}

func first(errs ...error) error {
	for _, err := range errs {
		if err != nil {
			return err
		}
	}
	return nil
}

func (t *tab) guardKey(combos []string, i int, event object, writes bool, c *confirmation) error {
	name := event["key"]
	if writes && c.guarded {
		if secret, err := t.secretFocused(); secret || err != nil {
			return first(err, fail(secretFocus))
		}
	}
	erases := false
	if name == "Delete" || name == "Backspace" { // what is chosen on the page goes, not letters
		typing, err := ask[bool](t, on("typing"))
		if err != nil {
			return err
		}
		erases = !typing
	}
	activates := name == "Enter" || name == " "
	// The pilot retries from the key that needed approval. A person giving --confirm asks about every key.
	if !activates && !erases && !(c.requested && (t.whole == 0 || i == 0)) {
		return nil
	}
	look := on("keyTarget", name == "Enter")
	at, err := ask[keyTarget](t, look)
	if err != nil {
		return err
	}
	if name == " " && isHumanCheck(at.Name) {
		return personOnly()
	}
	what := request{label: "Press " + combos[i]}
	if erases {
		if at.Name != "" {
			what.action = what.label + ` on "` + at.Name + `"`
		}
		what.label = "Delete"
	}
	if activates {
		what.order = &order{}
		near := ""
		for _, button := range at.Buttons {
			if said := text(button[1]); near == "" && commitment.Consequence(said, func() string { return at.asked(said) }) != "" {
				near = said
			}
		}
		for _, said := range at.Beside {
			if near == "" && commitment.Consequence(said, nil) == commitment.Sends {
				near = said
			}
		}
		if near != "" {
			what.action, what.label = what.label+` near "`+near+`"`, near
		} else if at.Name != "" {
			what.label = at.Name
		}
	}
	what.question = func() string { return at.asked(what.label) }
	paused, err := c.check(what)
	var f *failure
	if errors.As(err, &f) && i > 0 && f.details["confirmation_required"] == true { // those before it would act again
		f.message += ". " + strings.Join(combos[:i], " ") + " went through: send only " + strings.Join(combos[i:], " ")
		return f.with(object{"left": combos[i:]})
	}
	if err != nil || !paused {
		return err
	}
	now, err := ask[keyTarget](t, look)
	if err == nil && !same(now, at) {
		err = fail("The focused control changed during confirmation")
	}
	return err
}
