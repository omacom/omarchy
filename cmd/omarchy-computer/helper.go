package main

// The agent's browser: a Chromium of its own on the agent's workspace, spoken to over its DevTools pipe.
//
// Hyprland starts it, so the agent workspace's launch rules place it there without taking the person's focus, and its pipe
// runs through two FIFOs in a directory only this user can open. The helper holds them, and relays the protocol to
// `omarchy agent browser` commands over a socket in the same directory. It exits with the browser.

import (
	"crypto/rand"
	"errors"
	"io"
	"net"
	"os"
	"path/filepath"
	"strconv"
	"strings"
	"syscall"
	"time"
	"unicode/utf8"
)

// linked links a file by another name in a folder without replacing one that is there. Both folders are open, and are
// reached by their descriptors: nobody can swap one for a link meanwhile.
var linked = os.Link

func opened(folder string) (*os.File, string, error) {
	dir, err := os.OpenFile(folder, os.O_RDONLY|syscall.O_DIRECTORY|syscall.O_NOFOLLOW, 0)
	if err != nil {
		return nil, "", err
	}
	return dir, "/proc/self/fd/" + strconv.Itoa(int(dir.Fd())), nil
}

// nameDownload gives a file that Chromium named by its GUID the name it was suggested, or the next like it that is free.
func nameDownload(from, to, guid, suggested string) (string, int64, error) {
	source, sourceAt, err := opened(from)
	if err != nil {
		return "", 0, err
	}
	defer source.Close()
	folder, folderAt, err := opened(to)
	if err != nil {
		return "", 0, err
	}
	defer folder.Close()
	file := filepath.Join(sourceAt, guid)
	at, err := os.Lstat(file)
	if err != nil {
		return "", 0, err
	}
	if !at.Mode().IsRegular() {
		return "", 0, fail("The browser's completed download is not a file")
	}
	stem, suffix := fileName(suggested)
	entry := file
	for i := range 1000 {
		name := stem + suffix
		if i > 0 {
			name = stem + " (" + strconv.Itoa(i) + ")" + suffix
		}
		err := linked(entry, filepath.Join(folderAt, name))
		if errors.Is(err, syscall.EXDEV) && entry == file {
			// On another disk it is copied under a name of its own first, so that it appears whole.
			entry = filepath.Join(folderAt, ".omarchy-download-"+rand.Text())
			defer os.Remove(entry)
			if err = copyNew(file, entry); err == nil {
				err = linked(entry, filepath.Join(folderAt, name))
			}
		}
		if errors.Is(err, os.ErrExist) {
			continue
		}
		if err != nil {
			return "", 0, err
		}
		return filepath.Join(to, name), at.Size(), os.Remove(file)
	}
	return "", 0, fail("Too many files named %q in %s", stem+suffix, to)
}

// fileName is a safe name for a download in two parts, short enough for a number between them.
func fileName(suggested string) (stem, suffix string) {
	name := filepath.Base(suggested)
	if name == "." || name == ".." || name == "/" || strings.ContainsFunc(name, func(c rune) bool { return c < 32 }) {
		return "download", ""
	}
	if suffix = filepath.Ext(name); strings.Trim(strings.TrimSuffix(name, suffix), ".") == "" || len(suffix) > 50 {
		suffix = ""
	}
	stem = strings.TrimSuffix(name, suffix)
	if limit := 240 - len(suffix); len(stem) > limit {
		for limit > 0 && !utf8.RuneStart(stem[limit]) {
			limit--
		}
		stem = stem[:limit]
	}
	return stem, suffix
}

func copyNew(from, to string) error {
	in, err := os.OpenFile(from, os.O_RDONLY|syscall.O_NOFOLLOW, 0)
	if err != nil {
		return err
	}
	defer in.Close()
	out, err := os.OpenFile(to, os.O_WRONLY|os.O_CREATE|os.O_EXCL|syscall.O_NOFOLLOW, 0o600)
	if err != nil {
		return err
	}
	_, err = io.Copy(out, in)
	return errors.Join(err, out.Close())
}

// openReading opens a FIFO once the browser has opened its end, or gives up.
func openReading(path string, wait time.Duration) (*os.File, error) {
	type result struct {
		file *os.File
		err  error
	}
	open := make(chan result, 1)
	go func() {
		file, err := os.Open(path)
		open <- result{file, err}
	}()
	select {
	case got := <-open:
		return got.file, got.err
	case <-time.After(wait):
		return nil, fail("The browser did not start within %.0fs", wait.Seconds())
	}
}

func serve() error {
	dir, err := home()
	if err != nil {
		return err
	}
	at := func(name string) string { return filepath.Join(dir, name) }
	lock, err := os.OpenFile(at("lock"), os.O_WRONLY|os.O_CREATE, 0o600)
	if err != nil {
		return err
	}
	defer lock.Close()
	if syscall.Flock(int(lock.Fd()), syscall.LOCK_EX|syscall.LOCK_NB) != nil {
		return nil // another one already serves this user's browser
	}
	clean := func() {
		for _, name := range []string{"socket", "in", "out"} {
			os.Remove(at(name))
		}
	}
	clean()
	defer clean()
	os.Remove(at("tabs.json")) // tab numbers start again with the browser
	if err := errors.Join(syscall.Mkfifo(at("in"), 0o600), syscall.Mkfifo(at("out"), 0o600)); err != nil {
		return err
	}
	endOrphans(5 * time.Second)
	program, err := binary()
	if err != nil {
		return err
	}
	if err := adopt(program); err != nil {
		return err
	}
	if err := seedSessionProfile(program); err != nil {
		return err
	}
	// Omarchy's browser policy restores the last session; the agent's browser starts with one empty tab.
	os.RemoveAll(filepath.Join(sessionProfile(program), "Default", "Sessions"))
	words := commandLine(program, dir)
	if os.Getenv("OMARCHY_TEST_BRIDGE") != "" {
		if err := launchHidden(words); err != nil {
			return err
		}
	} else {
		if err := withAgentDesktop(func(own bool) error {
			if own {
				return execute(words, false)
			}
			return launchHidden(words)
		}); err != nil {
			return err
		}
	}
	toBrowser, err := os.OpenFile(at("in"), os.O_RDWR, 0) // held, so the browser never reads an end to its commands
	if err != nil {
		return err
	}
	defer toBrowser.Close()
	fromBrowser, err := openReading(at("out"), 30*time.Second)
	if err != nil {
		return err
	}
	defer fromBrowser.Close()
	umask := syscall.Umask(0o177)
	server, err := net.Listen("unix", at("socket"))
	syscall.Umask(umask)
	if err != nil {
		return err
	}
	defer server.Close()
	r := newRelay(toBrowser)
	if events, err := eventSocket(); err == nil {
		r.looking = showing() // only what Hyprland can later say has ended
		defer events.Close()
		r.run(fromBrowser, server, events)
	} else {
		r.run(fromBrowser, server, nil)
	}
	return nil
}
