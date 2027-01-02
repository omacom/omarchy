package presence

import (
	"context"
	"encoding/binary"
	"errors"
	"os"
	"path/filepath"
	"testing"
	"time"
)

func TestHasKeys(t *testing.T) {
	// Key 29 (leftctrl) and key 97 (rightctrl): word index from right:
	// bit 29 -> word0 (rightmost): 1<<29 = 0x20000000
	// bit 97 (97-64 = 33) -> word1 (left): 1<<33 = 0x200000000
	bmp := "200000000 20000000"
	if !hasKeys(bmp, 29, 97) {
		t.Fatalf("expected hasKeys(%q, 29, 97) == true", bmp)
	}
	if hasKeys(bmp, 29, 97, 57) {
		t.Fatalf("expected hasKeys(%q, 29, 97, 57) == false", bmp)
	}
	if hasKeys("not-hex", 29) {
		t.Fatal("expected malformed bitmap to return false")
	}
	if hasKeys("ffffffff", 97) {
		t.Fatal("expected short bitmap to return false")
	}
}

func TestIsVirtual(t *testing.T) {
	cases := []struct {
		path string
		want bool
	}{
		{"/sys/devices/pci0000:00/0000:00:14.0/usb1/1-1/input/input5", false},
		{"/sys/devices/platform/i8042/serio0/input/input0", false},
		{"/sys/devices/virtual/input/input9", true},
		{"/sys/devices/virtual/misc/uhid/0005:0000:0000.0001/input/input12", true},
		{"/tmp/fake-sys/devices/pci0000:00/input0", true},
		{"", true},
	}
	for _, tc := range cases {
		if got := IsVirtual(tc.path); got != tc.want {
			t.Errorf("IsVirtual(%q) = %v, want %v", tc.path, got, tc.want)
		}
	}
}

func TestParseCombo(t *testing.T) {
	c, err := ParseCombo("LeftCtrl + RightCtrl")
	if err != nil {
		t.Fatalf("ParseCombo failed: %v", err)
	}
	if c.Spec != "leftctrl+rightctrl" {
		t.Fatalf("got Spec %q, want leftctrl+rightctrl", c.Spec)
	}
	if len(c.Codes) != 2 || c.Codes[0] != 29 || c.Codes[1] != 97 {
		t.Fatalf("unexpected Codes: %v", c.Codes)
	}

	for _, bad := range []string{"", "leftctrl", "a+b+c+d+e", "leftctrl+leftctrl", "esc+leftctrl", "unknown+space"} {
		if _, err := ParseCombo(bad); err == nil {
			t.Errorf("expected ParseCombo(%q) to fail", bad)
		}
	}
}

func TestWatcherRejectsVirtualKeyboard(t *testing.T) {
	sysDir := t.TempDir()
	devDir := t.TempDir()

	// Create a synthetic sysfs entry under tmp (outside /sys/devices/) whose real
	// path also resembles /devices/virtual/input, proving both checks reject it.
	virtualTarget := filepath.Join(sysDir, "devices", "virtual", "input", "input7")
	if err := os.MkdirAll(filepath.Join(virtualTarget, "capabilities"), 0o755); err != nil {
		t.Fatal(err)
	}
	if err := os.WriteFile(filepath.Join(virtualTarget, "capabilities", "key"), []byte("200000000 20000000\n"), 0o644); err != nil {
		t.Fatal(err)
	}
	if err := os.WriteFile(filepath.Join(virtualTarget, "name"), []byte("Virtual Ydotool Keyboard\n"), 0o644); err != nil {
		t.Fatal(err)
	}
	evDir := filepath.Join(sysDir, "class", "input", "event7")
	if err := os.MkdirAll(evDir, 0o755); err != nil {
		t.Fatal(err)
	}
	if err := os.Symlink(virtualTarget, filepath.Join(evDir, "device")); err != nil {
		t.Fatal(err)
	}

	w := &Watcher{
		SysDir:  filepath.Join(sysDir, "class", "input"),
		DevDir:  devDir,
		Timeout: 100 * time.Millisecond,
	}
	if kbs := w.Keyboards(); len(kbs) != 0 {
		t.Fatalf("expected virtual keyboard to be rejected, got %+v", kbs)
	}
	if err := w.Wait(context.Background()); !errors.Is(err, ErrNoKeyboard) {
		t.Fatalf("Wait returned %v, want ErrNoKeyboard", err)
	}
}

func encodeKeyEvent(code uint16, value int32) []byte {
	buf := make([]byte, eventSize)
	binary.NativeEndian.PutUint16(buf[16:], evKey)
	binary.NativeEndian.PutUint16(buf[18:], code)
	binary.NativeEndian.PutUint32(buf[20:], uint32(value))
	return buf
}

func TestStepEvents(t *testing.T) {
	t.Run("requires arming before combo counts", func(t *testing.T) {
		d := newDevice(-1, Keyboard{Node: "event0"}, []int{29, 97})
		d.down[29] = true // already held before Wait started
		d.armed = false

		// Pressing second key without releasing first must NOT confirm.
		confirmed, err := d.stepEvents(encodeKeyEvent(97, 1))
		if err != nil || confirmed {
			t.Fatalf("expected no confirmation before release, got confirmed=%v err=%v", confirmed, err)
		}

		// Releasing both arms the device.
		var release []byte
		release = append(release, encodeKeyEvent(29, 0)...)
		release = append(release, encodeKeyEvent(97, 0)...)
		confirmed, err = d.stepEvents(release)
		if err != nil || confirmed || !d.armed {
			t.Fatalf("expected armed=true after release, got confirmed=%v err=%v armed=%v", confirmed, err, d.armed)
		}

		// Holding both after arming confirms.
		var press []byte
		press = append(press, encodeKeyEvent(29, 1)...)
		press = append(press, encodeKeyEvent(97, 1)...)
		confirmed, err = d.stepEvents(press)
		if err != nil || !confirmed {
			t.Fatalf("expected confirmation after arming, got confirmed=%v err=%v", confirmed, err)
		}
	})

	t.Run("escape denies immediately", func(t *testing.T) {
		d := newDevice(-1, Keyboard{Node: "event0"}, []int{29, 97})
		d.armed = true
		confirmed, err := d.stepEvents(encodeKeyEvent(keyEsc, 1))
		if confirmed || !errors.Is(err, ErrDenied) {
			t.Fatalf("got confirmed=%v err=%v, want ErrDenied", confirmed, err)
		}
	})

	t.Run("unrelated keys ignored", func(t *testing.T) {
		d := newDevice(-1, Keyboard{Node: "event0"}, []int{29, 97})
		d.armed = true
		confirmed, err := d.stepEvents(encodeKeyEvent(30, 1))
		if err != nil || confirmed {
			t.Fatalf("unrelated key caused confirmed=%v err=%v", confirmed, err)
		}
	})
}
