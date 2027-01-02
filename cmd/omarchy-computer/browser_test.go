package main

import (
	"errors"
	"net/http"
	"net/http/httptest"
	"os"
	"os/exec"
	"path/filepath"
	"slices"
	"strings"
	"syscall"
	"testing"
	"time"
)

func TestKey(t *testing.T) {
	for combo, want := range map[string]object{
		"ctrl+a":    {"key": "a", "code": "KeyA", "windowsVirtualKeyCode": 65, "modifiers": 2, "commands": []string{"selectAll"}},
		"Return":    {"key": "Enter", "code": "Enter", "windowsVirtualKeyCode": 13, "modifiers": 0, "text": "\r"},
		"shift+Tab": {"key": "Tab", "code": "Tab", "windowsVirtualKeyCode": 9, "modifiers": 8},
		"shift+a":   {"key": "A", "code": "KeyA", "windowsVirtualKeyCode": 65, "modifiers": 8, "text": "A"},
		"ctrl++":    {"key": "+", "code": "", "windowsVirtualKeyCode": 0, "modifiers": 2},
		"+":         {"key": "+", "code": "", "windowsVirtualKeyCode": 0, "modifiers": 0, "text": "+"},
	} {
		if got, err := key(combo); err != nil || plain(got) != plain(want) {
			t.Errorf("%s: got %s, %v", combo, plain(got), err)
		}
	}
	for _, bad := range []string{"hyper+a", "ctrl+", "Nonsense"} {
		if _, err := key(bad); err == nil || failed(err).code != 2 {
			t.Errorf("%s: %v", bad, err)
		}
	}
}

func TestWebAddress(t *testing.T) {
	for said, want := range map[string]string{
		"example.com/a":                    "https://example.com/a",
		"HTTPS://Example.COM/Path":         "https://Example.COM/Path",
		"HTTP://example.com/a":             "http://example.com/a",
		"ABOUT:blank":                      "about:blank",
		"FILE:///tmp/test.html":            "file:///tmp/test.html",
		"DATA:text/html,<h1>Hi there</h1>": "data:text/html,<h1>Hi there</h1>",
		"localhost":                        "http://localhost",
		"localhost.":                       "http://localhost.",
		"localhost:3000":                   "http://localhost:3000",
		"localhost:3000/#progress-100%":    "http://localhost:3000/#progress-100%",
		"localhost.:3000":                  "http://localhost.:3000",
		"localhost./app":                   "http://localhost./app",
		"LOCALHOST/app":                    "http://LOCALHOST/app",
		"127.0.0.1:8080/api":               "http://127.0.0.1:8080/api",
		"127.0.0.1.:8080/api":              "http://127.0.0.1.:8080/api",
		"127.0.0.1.:demo@example.com":      "https://127.0.0.1.:demo@example.com",
		"[::1]:8080/api":                   "http://[::1]:8080/api",
		"localhost..":                      "https://localhost..",
		"localhost.example.com":            "https://localhost.example.com",
		"localhost-staging.example.com":    "https://localhost-staging.example.com",
		"127.0.0.1.nip.io/login":           "https://127.0.0.1.nip.io/login",
		"about:blank":                      "about:blank",
		"ftp://example.com":                "",
		"two words":                        "",
		"example.com\tbad":                 "",
		"example.com\nbad":                 "",
		"":                                 "",
	} {
		if got, err := webAddress(said); got != want || (err != nil) != (want == "") {
			t.Errorf("%q: got %q, %v", said, got, err)
		}
	}
}

// programs puts these on PATH alone, each a script.
func programs(t *testing.T, all map[string]string) {
	dir := t.TempDir()
	for name, script := range all {
		if err := os.WriteFile(filepath.Join(dir, name), []byte("#!/bin/bash\n"+script), 0o755); err != nil {
			t.Fatal(err)
		}
	}
	t.Setenv("PATH", dir)
}

func TestBinary(t *testing.T) {
	for _, c := range []struct{ preferred, installed, want string }{
		{"chromium.desktop", "google-chrome-stable chromium", "chromium"},
		{"firefox.desktop", "chromium firefox brave", "chromium"},
		{"firefox.desktop", "chromium google-chrome-stable", "chromium"},
		{"brave-browser.desktop", "google-chrome-stable brave", "brave"},
		{"chromium.desktop", "google-chrome-stable", "google-chrome-stable"},
	} {
		all := map[string]string{"omarchy-cmd-default-browser": "echo " + c.preferred}
		for _, program := range strings.Fields(c.installed) {
			all[program] = ""
		}
		programs(t, all)
		if got, err := binary(); got != c.want {
			t.Errorf("%+v: got %s, %v", c, got, err)
		}
	}
}

// The one profile there was before goes to the browser that had it, and stays for a Chromium that comes back.
func TestAdopt(t *testing.T) {
	t.Setenv("XDG_STATE_HOME", t.TempDir())
	os.MkdirAll(profile("chromium"), 0o700)
	os.WriteFile(filepath.Join(profile("chromium"), "Local State"), []byte("{}"), 0o600)
	cp, _ := exec.LookPath("cp")
	programs(t, map[string]string{"google-chrome-stable": "", "brave": "", "cp": "exec " + cp + ` "$@"`})
	if err := adopt("brave"); err != nil || exists(profile("brave")) {
		t.Errorf("another browser's sign-ins were taken: %v", err)
	}
	if err := adopt("google-chrome-stable"); err != nil || !exists(filepath.Join(profile("google-chrome-stable"), "Local State")) || !exists(profile("chromium")) {
		t.Errorf("its own were not: %v", err)
	}
}

// Chromium keeps only the last --disable-features, so ours carries the ones in the browser's flags file.
func TestDisabledFeatures(t *testing.T) {
	config := t.TempDir()
	t.Setenv("XDG_CONFIG_HOME", config)
	os.WriteFile(filepath.Join(config, "chrome-flags.conf"), []byte("# --disable-features=No\n--disable-features=One,Two\n--no-first-run\n"), 0o600)
	for program, want := range map[string]string{"google-chrome-stable": "One,Two,FileSystemAccessLocal", "chromium": "FileSystemAccessLocal"} {
		if got := disabledFeatures(program); got != want {
			t.Errorf("%s: got %s", program, got)
		}
	}
}

// A browser of the agent's profile left without a helper is ended before a new one starts. A renderer of it is not.
func TestOrphans(t *testing.T) {
	t.Setenv("XDG_STATE_HOME", t.TempDir())
	start := func(more ...string) *exec.Cmd {
		cmd := exec.Command("bash", append([]string{"-c", "echo; read -t 60", "--user-data-dir=" + profile("chromium"), "--remote-debugging-pipe"}, more...)...)
		// Waiting on a pipe takes no fork, which would look like one more browser.
		_, errIn := cmd.StdinPipe()
		out, errOut := cmd.StdoutPipe()
		if err := errors.Join(errIn, errOut, cmd.Start()); err != nil {
			t.Fatal(err)
		}
		// Its command line can still be empty when Start returns.
		if _, err := out.Read(make([]byte, 1)); err != nil {
			t.Fatal(err)
		}
		return cmd
	}
	stray, renderer := start(), start("--type=renderer")
	defer renderer.Process.Kill()
	ended := make(chan error)
	go func() { ended <- stray.Wait() }()
	if found := orphans(); !slices.Equal(found, []int{stray.Process.Pid}) {
		t.Errorf("found %v, not %d", found, stray.Process.Pid)
	}
	endOrphans(5 * time.Second)
	<-ended
	if !alive(renderer.Process.Pid) {
		t.Error("a renderer was ended")
	}
}

// Mounted download folders still get a name that appears whole, over no other file.
func TestNameDownload(t *testing.T) {
	from, to := t.TempDir(), t.TempDir()
	os.WriteFile(filepath.Join(from, "guid"), []byte("new file"), 0o600)
	os.WriteFile(filepath.Join(to, "notes.txt"), []byte("existing"), 0o600)
	defer func() { linked = os.Link }()
	linked = func(old, name string) error {
		if filepath.Dir(old) != filepath.Dir(name) {
			return &os.LinkError{Op: "link", Old: old, New: name, Err: syscall.EXDEV}
		}
		return os.Link(old, name)
	}
	saved, size, err := nameDownload(from, to, "guid", "notes.txt")
	if err != nil || filepath.Base(saved) != "notes (1).txt" || size != 8 {
		t.Fatal(saved, size, err)
	}
	was, _ := os.ReadFile(filepath.Join(to, "notes.txt"))
	is, _ := os.ReadFile(saved)
	left, _ := os.ReadDir(from)
	all, _ := os.ReadDir(to)
	if string(was) != "existing" || string(is) != "new file" || len(left) != 0 || len(all) != 2 {
		t.Errorf("%q, %q, %v, %v", was, is, left, all)
	}
}

// An approval is headed by what is paid and where, since the shell cuts its text to two lines. An unclear total is not guessed.
func TestDescribed(t *testing.T) {
	for _, c := range []struct{ total, heading, first string }{
		{"Order total: $8.00", "Approve $8.00 at shop.example?", agent().name + " is buying: 2 &lt;b&gt;packs"},
		{"Total: $43.98 \u00b7 Order total: $48.38", "Approve this purchase at shop.example?", "Total: $43.98"},
		{"", "Approve this purchase at shop.example?", "The page shows no single total"},
	} {
		heading, body, _ := described("Buy", "", &order{Site: "shop.example", Total: c.total, about: "2 <b>packs</b>"}, nil)
		if heading != c.heading || !strings.HasPrefix(body, c.first) {
			t.Errorf("%q: %q, %q", c.total, heading, body)
		}
	}
}

// A number set out by its field is what was typed, and another number is not.
func TestBareLines(t *testing.T) {
	for _, c := range []struct {
		typed, reads string
		same         bool
	}{{"1500", "1,500.00", true}, {"DK5000400440116243", "DK50 0040 0440 1162 43", true}, {"1500", "150", false}, {"-5", "5", false}, {"1.5", "15", false}, {"1.000", "1", false}} {
		if same(bareLines(c.typed), bareLines(c.reads)) != c.same {
			t.Errorf("%+v", c)
		}
	}
}

// Mail is left to the person where the goal ends before it.
func TestStopsShort(t *testing.T) {
	for goal, want := range map[string]bool{
		"Verify my email and stop once the address is verified":                                false,
		"Sign up and stop after signup, but only once the email is verified":                   false,
		"Sign up and stop after the email is sent but before it is verified":                   true,
		"Sign up and stop. Once the email is verified I will sign in":                          true,
		"Sign up and stop before confirming my email, even when the account is activated":      true,
		"Sign up and leave confirmation to me":                                                 true,
		"Create the account, leaving email verification for me. Never verify my phone number.": true,
		"Verify my email and leave verifying my phone to me":                                   false,
		"Sign me up and verify my email, but never verify my phone number.":                    false,
		"Sign up and never verify my phone or email":                                           true,
	} {
		if stopsShort.Found(goal) != want {
			t.Errorf("%s: want %v", goal, want)
		}
	}
}

func TestWallet(t *testing.T) {
	t.Setenv("XDG_STATE_HOME", t.TempDir())
	t.Setenv("XDG_RUNTIME_DIR", t.TempDir())
	programs(t, map[string]string{"secret-tool": `echo "$1" >>"${0%/*}/asked"`})
	wallet := func(args ...string) (string, error) {
		r, err := (&caller{}).browser("wallet", args)
		if err != nil {
			return "", err
		}
		return r.render("wallet"), nil
	}
	if _, err := wallet("--use", "saved"); err != nil || chosenWallet() != "" && chosenWallet() != "saved" {
		t.Error(chosenWallet(), err)
	}
	if _, err := wallet("--forget", "--use", "saved"); err == nil || failed(err).code != 2 {
		t.Errorf("choosing a wallet must not silently ignore --forget: %v", err)
	}
	if said, err := wallet("--forget"); err != nil || said != "no card is saved" {
		t.Error(said, err)
	}
}

func TestRender(t *testing.T) {
	empty, shop := "", Page{Title: "Shop", URL: "https://shop.test/"}
	for _, c := range []struct {
		verb, want string
		r          *result
	}{
		{"controls", "page \"Shop\" https://shop.test/\n1 textbox \"Search\" = \"\" [editable]\n3 more below: scroll, or controls --find or --all",
			&result{view: view{Page: &shop, Listing: &Listing{Controls: []control{{N: 1, Role: "textbox", Name: "Search", Value: &empty, States: []string{"editable"}}}, Below: 3}}}},
		{"press", "pressed 5 button \"Count\"\nnow \"Shop\": 1 new or changed, 7 as before\n5 button \"Clicked 1\"",
			&result{Pressed: &control{N: 5, Role: "button", Name: "Count"}, Changes: &changes{Difference: &Difference{On: shop, New: []control{{N: 5, Role: "button", Name: "Clicked 1"}}, Same: 7}}}},
		{"press", "pressed 6 button \"Delete\"\nthe page opened a confirm dialog: \"Sure?\"\nanswer it with omarchy agent browser dialog accept or dismiss",
			&result{Pressed: &control{N: 6, Role: "button", Name: "Delete"}, Changes: &changes{view: view{Dialog: &dialog{Type: "confirm", Message: "Sure?"}}}}},
	} {
		if got := c.r.render(c.verb); got != c.want {
			t.Errorf("got %s\nwant %s", got, c.want)
		}
	}
}

// Only one command works the browser at a time.
func TestTurn(t *testing.T) {
	t.Setenv("XDG_RUNTIME_DIR", t.TempDir())
	went, release := make(chan string, 2), make(chan bool)
	go (&caller{}).turn(func(string) error { went <- "one"; <-release; return nil })
	<-went
	go (&caller{}).turn(func(string) error { went <- "two"; return nil })
	select {
	case <-went:
		t.Error("two commands at once")
	case <-time.After(100 * time.Millisecond):
	}
	close(release)
	<-went
}

// A model's address that sends on to another is not followed there with what the page shows.
func TestModelStaysPut(t *testing.T) {
	reached := false
	other := httptest.NewServer(http.HandlerFunc(func(http.ResponseWriter, *http.Request) { reached = true }))
	defer other.Close()
	first := httptest.NewServer(http.RedirectHandler(other.URL, http.StatusTemporaryRedirect))
	defer first.Close()
	m, err := newModel(first.URL+"/v1", "", "")
	if err != nil {
		t.Fatal(err)
	}
	for _, err = range m.lines([]said{}) {
	}
	if reached || err == nil {
		t.Errorf("reached the other: %v, %v", reached, err)
	}
}

func TestWantsJSON(t *testing.T) {
	for said, want := range map[string]bool{"type Hi --json": true, "type -- --json": false, "launch tool --json": false, "launch --json tool": true, "windows": false, "click --json --odd": true} {
		if words := strings.Fields(said); wantsJSON(desktopVerbs, words[0], words[1:]) != want {
			t.Errorf("%s: want %v", said, want)
		}
	}
}
