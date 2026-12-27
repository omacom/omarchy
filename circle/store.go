package main

import (
	"bytes"
	"cmp"
	"encoding/json"
	"errors"
	"fmt"
	"os"
	"path/filepath"
	"syscall"
	"time"
)

// Store is a circle.json and the files that follow from it.
type Store struct {
	config     string
	sshConfig  string
	knownHosts string
	sshNames   string
	lock       string
	farewell   string
}

// Always here, whatever XDG_CONFIG_HOME says. The other machines come in over SSH, which
// doesn't know a desktop session's variables, and it's one machine either way.
var store = func() *Store {
	root := filepath.Join(cmp.Or(os.Getenv("OMARCHY_CIRCLE_CONFIG_HOME"), home+"/.config"), "omarchy")
	dir := root + "/circle"
	return &Store{root + "/circle.json", dir + "/ssh_config", dir + "/known_hosts", root + "/ssh/circle.conf", dir + "/.circle.lock", dir + "/farewell"}
}()

// copyStore is a circle.json that was kept in a folder before a removal, to reach the
// others as they are in it.
func copyStore(dir string) *Store {
	return &Store{config: dir + "/circle.json", sshConfig: dir + "/ssh_config", knownHosts: dir + "/known_hosts", sshNames: dir + "/circle.conf"}
}

func now() Stamp { return Stamp(time.Now().Unix()) }

// load reads the Circle, or starts one with just this machine in it.
func (s *Store) load() (*Circle, error) {
	raw, err := os.ReadFile(s.config)
	if err != nil && !errors.Is(err, os.ErrNotExist) {
		return nil, err
	}
	c := &Circle{}
	if len(raw) > 0 {
		if err := json.Unmarshal(raw, c); err != nil {
			return nil, fmt.Errorf("can't read %s: %w", s.config, err)
		}
		return c, nil
	}

	if s != store {
		return nil, fmt.Errorf("%s is empty", s.config)
	}

	id := findIdentity("")
	json.Unmarshal([]byte(`{}`), c)
	c.Self.Name = cmp.Or(sanitizeSlug(hostname()), "omarchy")
	c.Self.User = userName()
	c.Self.HostKey = selfHostKey()
	c.Self.SSHPort = selfPort()
	c.Self.SSHPubkey, c.Self.IdentityFile, c.Self.IdentityAgent = id.Pubkey, id.File, id.Agent
	c.Self.UpdatedAt = now()
	return c, s.save(c)
}

func (s *Store) save(c *Circle) error {
	raw, err := json.Marshal(c)
	if err != nil {
		return err
	}
	var pretty bytes.Buffer
	json.Indent(&pretty, raw, "", "  ")
	pretty.WriteByte('\n')
	return writeFile(s.config, pretty.Bytes())
}

// makeFolders also has the one for ssh's sockets, which is gone after a restart.
func (s *Store) makeFolders() error {
	for _, dir := range []string{filepath.Dir(s.config), filepath.Dir(s.lock), runtimeDir} {
		if err := errors.Join(os.MkdirAll(dir, 0o700), os.Chmod(dir, 0o700)); err != nil {
			return err
		}
	}
	return nil
}

// flock waits until nobody else has the file or folder locked.
func flock(file *os.File) error {
	for {
		if err := syscall.Flock(int(file.Fd()), syscall.LOCK_EX); err != syscall.EINTR {
			return err
		}
	}
}

// locked runs with the Circle to itself.
func (s *Store) locked(run func(*Circle) error) error {
	if err := s.makeFolders(); err != nil {
		return err
	}
	lock, err := os.OpenFile(s.lock, os.O_CREATE|os.O_WRONLY, 0o600)
	if err != nil {
		return err
	}
	defer lock.Close()
	if err := flock(lock); err != nil {
		return err
	}
	c, err := s.load()
	if err != nil {
		return err
	}
	return run(c)
}

func (s *Store) read() (c *Circle, err error) {
	// Without the lock, since circle.json is always whole.
	if raw, _ := os.ReadFile(s.config); len(raw) > 0 {
		if err := s.makeFolders(); err != nil {
			return nil, err
		}
		return s.load()
	}
	err = s.locked(func(made *Circle) error { c = made; return nil })
	return c, err
}

// edit changes circle.json and nothing else.
func (s *Store) edit(edit func(*Circle)) error {
	return s.locked(func(c *Circle) error {
		edit(c)
		return s.save(c)
	})
}

// change changes the Circle in one step: it edits it, settles the names, and makes SSH
// match. It says whether anything is different afterwards.
func (s *Store) change(edit func(*Circle) error) (changed bool, err error) {
	err = s.locked(func(c *Circle) error {
		before, _ := json.Marshal(c)
		names := c.shownNames()
		if err := edit(c); err != nil {
			return err
		}
		c.Settle()
		if err := s.save(c); err != nil {
			return err
		}
		if err := s.apply(c, names); err != nil {
			fmt.Fprintf(os.Stderr, "omarchy-circle: SSH access isn't fully up to date yet; the next refresh tries again. %v\n", err)
		}
		after, _ := json.Marshal(c)
		changed = !bytes.Equal(before, after)
		return nil
	})
	if changed {
		// Without the lock, since they change the Circle too.
		runHooks()
		notifyShell()
	}
	return changed, err
}

// apply makes everything that follows from circle.json match it: the route to each peer,
// pinned host keys, authorized keys and the SSH config. Safe to repeat, so whatever failed
// or was interrupted last time is put right. The caller holds the lock.
func (s *Store) apply(c *Circle, namesBefore map[string]string) error {
	chooseRoutes(c)
	return errors.Join(s.save(c), s.writeKnownHosts(c), syncAuthorizedKeys(c, namesBefore), s.writeSSHConfig(c))
}

// runHooks has the plugins match circle.json. A stuck one must not hold up the machine
// list, here or for whoever sent it.
func runHooks() {
	command("60", helper("omarchy-circle-plugins"), "--reconcile").Run()
}

func notifyShell() {
	if os.Getenv("OMARCHY_CIRCLE_NO_SHELL_NOTIFY") == "" {
		command("10", "omarchy-shell", "-q", "omarchy.circle", "refresh").Run()
	}
}
