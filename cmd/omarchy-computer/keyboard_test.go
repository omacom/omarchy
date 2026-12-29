package main

import (
	wire "encoding/binary"
	"fmt"
	"io"
	"math"
	"net"
	"os"
	"os/exec"
	"path/filepath"
	"reflect"
	"slices"
	"strings"
	"sync"
	"testing"
	"time"
)

// typingOn is this layout in full, as the person's own.
func typingOn(t *testing.T, layout string) *keymap {
	if _, err := exec.LookPath("xkbcli"); err != nil {
		t.Skip("xkbcli is not installed")
	}
	before := typingLayout
	typingLayout = func() map[string]string { return map[string]string{"layout": layout} }
	t.Cleanup(func() { typingLayout = before })
	k, err := typingKeymap()
	if err != nil {
		t.Fatal(err)
	}
	return k
}

// hyprlandSays answers hyprctl's questions in Hyprland's place.
func hyprlandSays(t *testing.T, says func(what string) string) {
	runtime, err := os.MkdirTemp("", "keys") // short, since a socket's path may not be long
	if err != nil {
		t.Fatal(err)
	}
	t.Cleanup(func() { os.RemoveAll(runtime) })
	t.Setenv("XDG_RUNTIME_DIR", runtime)
	t.Setenv("HYPRLAND_INSTANCE_SIGNATURE", "test")
	os.MkdirAll(filepath.Join(runtime, "hypr/test"), 0o700)
	listening, err := net.Listen("unix", filepath.Join(runtime, "hypr/test/.socket.sock"))
	if err != nil {
		t.Fatal(err)
	}
	t.Cleanup(func() { listening.Close() })
	go func() {
		for {
			conn, err := listening.Accept()
			if err != nil {
				return
			}
			asked := make([]byte, 200)
			n, _ := conn.Read(asked)
			io.WriteString(conn, says(strings.TrimPrefix(string(asked[:n]), "j/")))
			conn.Close()
		}
	}()
}

func refused(t *testing.T, err error, code int, saying string) {
	t.Helper()
	if err == nil || failed(err).code != code || !strings.Contains(err.Error(), saying) {
		t.Errorf("got %v, not a refusal with %q", err, saying)
	}
}

func TestCombos(t *testing.T) {
	for combo, want := range map[string]string{"ctrl+shift+T": "[Control Shift] t", "super+space": "[Mod4] space", "enter": "[] Return",
		"f5": "[] F5", "PgUp": "[] Prior", "XF86AudioPlay": "[] XF86AudioPlay"} {
		mods, key, err := parseCombo(combo)
		if got := fmt.Sprint(mods, " ", key); err != nil || got != want {
			t.Errorf("%s is %s, %v", combo, got, err)
		}
	}
	for _, combo := range []string{"", "ctrl+", "hyper+a"} {
		_, _, err := parseCombo(combo)
		refused(t, err, 2, "")
	}
}

// A key is what it is however it is written, so no spelling gets past a check.
func TestKeysByAnyName(t *testing.T) {
	for said, enters := range map[string]bool{"Return": true, "enter": true, "kp_enter": true, "0xff0d": true, "0xFF8D": true, "Tab": false, "m": false} {
		if all, err := combosOf([]string{said}); err != nil || all[0].enters() != enters || all[0].activates() != enters {
			t.Error(said, all, err)
		}
	}
	for _, said := range []string{"ctrl+v", "ctrl+shift+V", "ctrl+0x76", "ctrl+U0056", "ctrl+0x1000076", "shift+Insert", "shift+0xff63", "XF86Paste"} {
		_, err := combosOf([]string{said})
		refused(t, err, 1, "clipboard")
	}
	if all, _ := combosOf([]string{"space", "0x20", "a", "Left"}); !all[0].activates() || !all[1].activates() || !all[2].types() || all[3].types() {
		t.Error(all)
	}
}

func TestCheckedText(t *testing.T) {
	if text, err := checkedText("a\r\nb\tc"); text != "a\nb\tc" || err != nil {
		t.Errorf("%q, %v", text, err)
	}
	_, err := checkedText("a\x0bb\x7f")
	refused(t, err, 2, `control characters '\x0b', '\x7f':`)
	_, err = checkedText("")
	refused(t, err, 2, "Nothing to type")
}

func TestLayouts(t *testing.T) {
	us := typingOn(t, "us")
	// Characters come from the main keys before the keypad.
	for c, want := range map[rune]stroke{'a': {30, 0, 0}, 'A': {30, 1, 0}, '+': {13, 1, 0}, '*': {9, 1, 0}, '/': {53, 0, 0}} {
		if us.byCharacter[c] != want {
			t.Errorf("%c is %v", c, us.byCharacter[c])
		}
	}
	if s := us.bySym[keysym("return")]; s.code != 28 {
		t.Errorf("Return is %v", s)
	}
	// The euro takes AltGr, which is a virtual modifier.
	if dk := typingOn(t, "dk"); dk.byCharacter['€'].mask != modifierBits["Mod5"] || dk.byCharacter['å'] != (stroke{26, 0, 0}) {
		t.Errorf("€ is %v and å %v", dk.byCharacter['€'], dk.byCharacter['å'])
	}
	// A second layout adds only what the first lacks, on its own group.
	if both := typingOn(t, "ru,us"); both.byCharacter['ф'] != (stroke{30, 0, 0}) || both.byCharacter['a'] != (stroke{30, 0, 1}) {
		t.Errorf("ф is %v and a %v", both.byCharacter['ф'], both.byCharacter['a'])
	}
}

func TestTypingPlan(t *testing.T) {
	k := typingOn(t, "us")
	plan, err := k.plan(nil, "é→aé\n")
	if err != nil {
		t.Fatal(err)
	}
	extra := supplement([]rune{'é', '→'})
	want := []keypress{{extra, stroke{code: 16}}, {extra, stroke{code: 17}}, {k.text, stroke{code: 30}}, {extra, stroke{code: 16}}, {k.text, stroke{code: 28}}}
	if !slices.Equal(plan, want) {
		t.Errorf("planned %v", plan)
	}
	if said, err := output(5*time.Second, extra, "xkbcli", "compile-keymap", "--keymap"); err != nil || !strings.Contains(said, "eacute") {
		t.Errorf("libxkbcommon refused the extra keymap: %v", err)
	}
}

func TestDesktopShortcuts(t *testing.T) {
	k := typingOn(t, "us")
	hyprlandSays(t, func(string) string {
		return `[{"modmask":64,"key":"W","description":"Close window"},{"modmask":64,"key":"","keycode":10,"description":"Switch"},
			{"modmask":4,"key":"SPACE","non_consuming":true},{"modmask":64,"key":"plus","dispatcher":"grow"}]`
	})
	for _, combo := range []string{"super+w", "super+W", "super+1", "super+plus"} { // plus is shift+= here
		refused(t, resolveKeys([]string{combo}), 2, "is the desktop's shortcut for")
	}
	keys, err := k.strokes([]string{"ctrl+w", "ctrl+space", "super+shift+w"})
	if want := []stroke{{17, 4, 0}, {57, 4, 0}, {17, 65, 0}}; err != nil || !slices.Equal(keys, want) {
		t.Errorf("%v, %v", keys, err)
	}
	refused(t, resolveKeys([]string{"nosuch"}), 2, `This keyboard layout has no key "nosuch" (in nosuch)`)
}

func TestKeysToWindow(t *testing.T) {
	typingOn(t, "us,ru")
	active := `{"address":"0xperson","class":"steam","xwayland":true}`
	hyprlandSays(t, func(string) string { return active })
	// A hyprctl that notes what it was asked, a line for each batch.
	sent, path := filepath.Join(t.TempDir(), "sent"), os.Getenv("PATH")
	programs(t, map[string]string{"hyprctl": `echo "$2" >>` + sent + `; grep -o 'dispatch ' <<<"$2" | sed 's/.*/ok/'`})
	t.Setenv("PATH", os.Getenv("PATH")+":"+path)
	batches := func() []string {
		said, _ := os.ReadFile(sent)
		os.Remove(sent)
		return strings.Split(strings.TrimSpace(string(said)), "\n")
	}

	w := &window{Address: "0xa", Class: "wine"}
	if _, err := sendKeysTo(w, []string{"ctrl+a"}, "A\n", nil); err != nil {
		t.Fatal(err)
	}
	var want []string
	for _, key := range []string{`"CTRL", key = "code:38"`, `"SHIFT", key = "code:38"`, `"", key = "code:36"`} {
		for _, state := range []string{"down", "up"} {
			want = append(want, `dispatch hl.dsp.send_key_state({ mods = `+key+`, state = "`+state+`", window = "address:0xa" })`)
		}
	}
	if got := batches(); len(got) != 1 || got[0] != strings.Join(want, " ; ") {
		t.Errorf("sent %q", got)
	}
	_, err := sendKeysTo(w, nil, "ф", nil) // only on the second layout, which Hyprland does not send in
	refused(t, err, 1, "press --text")

	// The window is looked at again before each batch.
	asked := 0
	_, err = sendKeysTo(w, nil, strings.Repeat("a", 40), func() error {
		if asked++; asked > 1 {
			return fail("moved")
		}
		return nil
	})
	if refused(t, err, 1, "moved"); strings.Count(batches()[0], "dispatch ") != 64 {
		t.Error("the first batch was not 64 keys")
	}

	w.XWayland = true
	_, err = sendKeysTo(w, []string{"Return"}, "", nil)
	refused(t, err, 1, "wine is an XWayland app, and while the person works in steam")
}

// pointerDesktop is a compositor of two monitors with a gap between them, that notes what a virtual pointer does and can
// have the person move it too.
type pointerDesktop struct {
	sync.Mutex
	at     point
	moved  func(p *point) // by the person, just after each motion
	events []string
}

func (d *pointerDesktop) did() []string {
	d.Lock()
	defer d.Unlock()
	events := d.events
	d.events = nil
	return events
}

func newPointerDesktop(t *testing.T) *pointerDesktop {
	d := &pointerDesktop{}
	hyprlandSays(t, func(what string) string {
		d.Lock()
		defer d.Unlock()
		if what == "monitors" {
			return `[{"x":-100,"y":0,"width":600,"height":1600,"scale":2},{"x":400,"y":0,"width":800,"height":600,"scale":1}]`
		}
		return fmt.Sprintf(`{"x":%g,"y":%g}`, d.at.X, d.at.Y)
	})
	t.Setenv("WAYLAND_DISPLAY", "wayland-test")
	listening, err := net.Listen("unix", filepath.Join(os.Getenv("XDG_RUNTIME_DIR"), "wayland-test"))
	if err != nil {
		t.Fatal(err)
	}
	t.Cleanup(func() { listening.Close() })
	go func() {
		for {
			conn, err := listening.Accept()
			if err != nil {
				return
			}
			d.serve(conn)
		}
	}()
	return d
}

func (d *pointerDesktop) serve(conn net.Conn) {
	const manager, pointer = 4, 5
	reply := func(object, opcode uint32, words ...uint32) {
		var message []byte
		for _, word := range append([]uint32{object, uint32(8+4*len(words))<<16 | opcode}, words...) {
			message = wire.LittleEndian.AppendUint32(message, word)
		}
		conn.Write(message)
	}
	for {
		var head [2]uint32
		if wire.Read(conn, wire.LittleEndian, &head) != nil {
			return
		}
		words := make([]uint32, head[1]>>18-2)
		wire.Read(conn, wire.LittleEndian, words)
		opcode := head[1] & 0xffff
		switch {
		case head[0] == waylandDisplay && opcode == 1:
			name := "zwlr_virtual_pointer_manager_v1\x00"
			announced := []uint32{7, uint32(len(name))}
			for i := 0; i < len(name); i += 4 {
				announced = append(announced, wire.LittleEndian.Uint32([]byte(name[i:])))
			}
			reply(waylandRegistry, 0, append(announced, 2)...)
		case head[0] == waylandDisplay:
			reply(words[0], 0, 0)
		case head[0] == pointer:
			d.Lock()
			switch opcode {
			case 1: // across 1300x800, from -100,0
				d.at = point{math.Round(float64(words[1])/float64(words[3])*1300) - 100, math.Round(float64(words[2]) / float64(words[4]) * 800)}
				d.events = append(d.events, fmt.Sprintf("move %g,%g", d.at.X, d.at.Y))
				if d.moved != nil {
					d.moved(&d.at)
				}
			case 2:
				d.events = append(d.events, fmt.Sprintf("button %x %d", words[1], words[2]))
			case 7:
				d.events = append(d.events, fmt.Sprintf("wheel %d", int32(words[3])))
			case 8:
				d.events = append(d.events, "gone")
			}
			d.Unlock()
		}
	}
}

func TestPointer(t *testing.T) {
	d := newPointerDesktop(t)
	expect := func(want ...string) {
		t.Helper()
		if got := d.did(); !reflect.DeepEqual(got, want) {
			t.Errorf("did %q, not %q", got, want)
		}
	}
	until := func(times int) func() error { // the person takes the screen back after it was asked so often
		return func() error {
			if times--; times < 0 {
				return takenBack()
			}
			return nil
		}
	}

	if _, err := pointerClick(point{-50, 20}, "left", true, nil); err != nil {
		t.Error(err)
	}
	expect("move -51,20", "move -50,20", "button 110 1", "button 110 0", "button 110 1", "button 110 0", "gone")
	_, err := pointerClick(point{5000, 0}, "left", false, nil)
	refused(t, err, 2, "5000,0 is outside the desktop (-100,0 1300x800)")
	expect("gone")
	_, err = pointerClick(point{0, 0}, "side", false, nil)
	refused(t, err, 2, "Unknown button side")

	_, err = pointerScroll(-5, &point{10, 20}, false, until(3))
	refused(t, err, 1, "took the screen back")
	expect("move 9,20", "move 10,20", "wheel -1", "wheel -1", "gone")

	// A drag that cannot end where it should is refused before the button goes down.
	_, err = pointerDrag(point{0, 0}, point{5000, 0}, "left", 4, nil)
	refused(t, err, 2, "outside the desktop")
	_, err = pointerDrag(point{0, 0}, point{300, 0}, "left", 4, nil)
	refused(t, err, 2, "end on a monitor")
	expect("gone", "gone")

	_, err = pointerDrag(point{0, 0}, point{100, 0}, "left", 4, until(3))
	refused(t, err, 1, "took the screen back")
	expect("move -1,0", "move 0,0", "button 110 1", "move 25,0", "button 110 0", "gone")

	// It crosses the gap between the monitors, where the pointer stops at an edge.
	d.moved = func(p *point) {
		if p.X > 199 && p.X < 400 {
			p.X = 199
		}
	}
	if _, err = pointerDrag(point{100, 0}, point{480, 0}, "left", 2, nil); err != nil {
		t.Error(err)
	}
	expect("move 99,0", "move 100,0", "button 110 1", "move 290,0", "move 480,0", "button 110 0", "gone")

	// The person moving the pointer ends the drag, and lets go of the button.
	d.moved = func(p *point) {
		if p.X > 0 {
			p.Y += 30
		}
	}
	_, err = pointerDrag(point{0, 0}, point{100, 0}, "left", 4, nil)
	refused(t, err, 1, "The pointer left the target")
	expect("move -1,0", "move 0,0", "button 110 1", "move 25,0", "button 110 0", "gone")
}
