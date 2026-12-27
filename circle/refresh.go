package main

import (
	"bytes"
	"cmp"
	"crypto/sha256"
	"encoding/json"
	"errors"
	"fmt"
	"io"
	"maps"
	"os"
	"path/filepath"
	"slices"
	"strconv"
	"strings"
	"sync"
)

// updateSelf keeps what the other machines know about this one current: its addresses, its
// port, its host key, and an SSH key made after the Circle was set up. A host finds the key
// that's set up for that host in ~/.ssh/config.
func updateSelf(host string) error {
	c, err := store.read()
	if err != nil {
		return err
	}
	var id Identity
	var lanHost string
	var port int
	var asking sync.WaitGroup
	asking.Go(func() { tailnet() })
	asking.Go(func() { lanHost = selfLANHost() })
	asking.Go(func() { port = selfPort() })
	if c.Self.SSHPubkey == "" {
		if id = findIdentity(""); id.Pubkey == "" && host != "" {
			id = findIdentity(host)
		}
	}
	asking.Wait()

	return store.edit(func(c *Circle) {
		self := &c.Self
		old := *self
		if self.SSHPubkey == "" && id.Pubkey != "" {
			self.SSHPubkey, self.IdentityFile, self.IdentityAgent = id.Pubkey, id.File, id.Agent
		}
		// Addresses stay when a network is down, since it's usually back later.
		if net := tailnet(); net != nil {
			self.TailscaleIP = cmp.Or(net.Self.IP(), self.TailscaleIP)
			self.TailscaleDNS = cmp.Or(net.Self.DNS(), self.TailscaleDNS)
		}
		self.LANHost = cmp.Or(lanHost, self.LANHost)
		self.SSHPort = cmp.Or(port, self.SSHPort)
		self.HostKey = cmp.Or(selfHostKey(), self.HostKey)
		// New host keys make this a new machine to the others.
		if old.HostKey != "" && old.HostKey != self.HostKey {
			c.Removed[old.HostKey] = max(now(), old.AddedAt)
		}
		if self.SSHPubkey != old.SSHPubkey || self.TailscaleIP != old.TailscaleIP || self.TailscaleDNS != old.TailscaleDNS ||
			self.LANHost != old.LANHost || self.SSHPort != old.SSHPort || self.HostKey != old.HostKey {
			self.UpdatedAt = max(now(), old.UpdatedAt+1)
		}
	})
}

// merge takes in a roster. One that's an answer comes from a peer, which must still be here.
func merge(raw []byte, answerFrom string) (changed bool, err error) {
	in, err := ParseRoster(raw)
	if err != nil {
		return false, err
	}
	c, err := store.read()
	if err != nil {
		return false, err
	}
	// Have OpenSSH check the keys we haven't seen before.
	good := map[string]bool{"": true, c.Self.HostKey: true, c.Self.SSHPubkey: true}
	for _, p := range c.Peers {
		good[p.HostKey], good[p.SSHPubkey] = true, true
	}
	in.Members = slices.DeleteFunc(in.Members, func(m Member) bool {
		for _, key := range []string{m.HostKey, m.SSHPubkey} {
			if _, seen := good[key]; !seen {
				good[key] = validKey(key)
			}
		}
		return !good[m.HostKey] || !good[m.SSHPubkey]
	})
	changed, err = store.change(func(c *Circle) error {
		if answerFrom != "" && c.Peers[answerFrom] == nil {
			return errors.New("that machine isn't in the Circle anymore")
		}
		before := maps.Clone(c.Peers)
		c.Merge(in)
		for hostKey, p := range c.Peers {
			if before[hostKey] == nil {
				toAnnounce(hostKey, p.AddedBy)
			}
		}
		if len(before) == 0 {
			toAnnounce(c.Self.HostKey, in.From)
		}
		return nil
	})
	announce()
	return changed, err
}

// Any machine in the Circle can let in another, so whoever is at this one hears about it.
// That can be after they've logged in, so each machine that joined has a file until then,
// with the host key of the one that added it.
func joinedDir() string { return filepath.Join(filepath.Dir(store.lock), "joined") }

func toAnnounce(hostKey, by string) {
	os.MkdirAll(joinedDir(), 0o700)
	writeFile(filepath.Join(joinedDir(), fmt.Sprintf("%x", sha256.Sum256([]byte(hostKey)))), []byte(hostKey+"\n"+by))
}

func announce() {
	if os.Getenv("OMARCHY_CIRCLE_NO_NOTIFY") != "" {
		return
	}
	// One at a time, so it's said once. Closing the folder lets the next one go.
	folder, err := os.Open(joinedDir())
	if err != nil {
		return
	}
	defer folder.Close()
	if err := flock(folder); err != nil {
		return
	}
	files, _ := filepath.Glob(joinedDir() + "/*")
	// Another refresh can still be writing one.
	files = slices.DeleteFunc(files, func(f string) bool { return strings.HasSuffix(f, ".new") })
	if len(files) == 0 {
		return
	}
	c, err := store.read()
	if err != nil {
		return
	}
	var joined []string
	adder, here := "", false
	for _, file := range files {
		raw, _ := os.ReadFile(file)
		hostKey, by, _ := strings.Cut(string(raw), "\n")
		if p := c.Peers[hostKey]; p != nil {
			joined = append(joined, p.Shown)
		} else if hostKey == c.Self.HostKey {
			here = true
		} else {
			continue
		}
		if p := c.Peers[by]; p != nil && (adder == "" || hostKey == c.Self.HostKey) {
			adder = p.Shown
		}
	}
	if len(joined) > 0 {
		text := func(args ...string) string {
			return strings.TrimSpace(output("5", append([]string{"omarchy-i18n"}, args...)...))
		}
		slices.Sort(joined)
		title, body := text("circle.joined", strings.Join(joined, ", ")), ""
		if here {
			title = text("circle.joinedHere")
		}
		if adder != "" {
			body = text("circle.joinedBy", adder)
		}
		if command("10", "omarchy-notification-send", "--sticky", "-g", "󰌘", "--body-text", body, title,
			"--exec", "omarchy-shell", "omarchy.circle", "open").Run() != nil {
			// Nobody is logged in. The next refresh tries again.
			return
		}
	}
	for _, file := range files {
		os.Remove(file)
	}
}

// answerMerge is the other side of an exchange.
func answerMerge() error {
	if err := updateSelf(""); err != nil {
		fmt.Fprintln(os.Stderr, "omarchy-circle:", err)
	}
	raw, err := io.ReadAll(os.Stdin)
	if err != nil {
		return err
	}
	changed, err := merge(raw, "")
	if err != nil {
		return err
	}
	c, err := store.read()
	if err != nil {
		return err
	}
	updateTimer(c)
	if in, _ := ParseRoster(raw); changed && c.knowsMoreThan(in) {
		passOn()
	}
	return json.NewEncoder(os.Stdout).Encode(c.Roster())
}

// knowsMoreThan says whether there's a machine here that the sender of a roster doesn't
// have, so it can't tell that one itself.
func (c *Circle) knowsMoreThan(in Roster) bool {
	theirs := map[string]bool{in.From: true}
	for _, m := range in.Members {
		theirs[m.HostKey] = true
	}
	for hostKey := range c.Peers {
		if !theirs[hostKey] {
			return true
		}
	}
	return false
}

// passOn has a refresh start by itself, without holding up whoever brought the news.
func passOn() {
	if os.Getenv("OMARCHY_CIRCLE_NO_TIMER") == "" {
		command("10", "systemctl", "--user", "start", "--no-block", "omarchy-circle-refresh.service").Run()
	}
}

// refresh exchanges with every peer. It says whether the one with the expected host key
// took part.
func refresh(quiet bool, expect string) (reached bool, err error) {
	if err := updateSelf(""); err != nil {
		return false, err
	}
	if _, err := store.change(func(*Circle) error { return nil }); err != nil {
		return false, err
	}
	sayFarewell()
	announce()
	c, err := store.read()
	if err != nil {
		return false, err
	}
	updateTimer(c)

	// Go around once more after learning something, so the first peers hear it too. If it all
	// came from one of them, that one knows it already.
	skip := map[string]bool{}
	taught := exchangeAll(c, skip, func(p *Peer, result string) {
		if !quiet {
			fmt.Printf("  %s: %s\n", p.Shown, result)
		}
		reached = reached || p.HostKey == expect && result == "synced"
	})
	if len(taught) > 0 {
		if len(taught) == 1 {
			skip[taught[0]] = true
		}
		if c, err = store.read(); err != nil {
			return false, err
		}
		exchangeAll(c, skip, func(p *Peer, result string) { reached = reached || p.HostKey == expect && result == "synced" })
	}

	// Also without a change, so a plugin that couldn't keep up gets another chance.
	runHooks()
	return reached || expect == "", nil
}

// exchangeAll exchanges with every peer at once, so ones that are off don't hold up the
// rest. It gives the ones that told us something new, and adds the ones that are off to skip.
func exchangeAll(c *Circle, skip map[string]bool, report func(*Peer, string)) (taught []string) {
	roster := c.Roster()
	peers := slices.DeleteFunc(c.Sorted(), func(p *Peer) bool { return skip[p.HostKey] })
	answers := make([][]byte, len(peers))
	var asking sync.WaitGroup
	for i, p := range peers {
		asking.Go(func() { answers[i] = ask(p, roster) })
	}
	asking.Wait()

	for i, p := range peers {
		if answers[i] == nil {
			skip[p.HostKey] = true
			report(p, "offline (skipped)")
		} else if changed, err := merge(answers[i], p.HostKey); err != nil {
			report(p, "answered, but its Circle couldn't be read")
		} else {
			if changed {
				taught = append(taught, p.HostKey)
			}
			report(p, "synced")
		}
	}
	return taught
}

// ask exchanges with one peer, wherever it is now. Its name can change meanwhile.
func ask(p *Peer, roster Roster) []byte {
	try := func() []byte {
		c, err := store.read()
		if err != nil || c.Peers[p.HostKey] == nil {
			return nil
		}
		if answer, err := store.exchange(c.Peers[p.HostKey].Shown, roster); err == nil {
			return append([]byte{}, answer...)
		}
		return nil
	}
	if answer := try(); answer != nil {
		return answer
	}
	if findLANPeer(p) {
		if answer := try(); answer != nil {
			return answer
		}
	}
	// One that has no other address that works from here can be where the machine that added
	// it found it. Once it answers there, with the right host key, that's its address.
	port := cmp.Or(p.FoundPort, p.SSHPort, 22)
	if p.Route != "" || p.FoundAt == "" || p.SSHHost == p.FoundAt && p.SSHHostPort == port || scanHostKey(p.FoundAt, port) != p.HostKey {
		return nil
	}
	store.change(func(c *Circle) error {
		if peer := c.Peers[p.HostKey]; peer != nil {
			peer.SSHHost, peer.SSHHostPort, peer.Via = p.FoundAt, port, "ssh"
		}
		return nil
	})
	return try()
}

// sayFarewell tells the others that this machine left, and gives the ones that don't know
// it yet. Every refresh tries those again, for a month: whoever did hear it passes it on,
// but can't always reach a machine that's only on this one's network.
func sayFarewell() (missed []string, heard bool) {
	raw, err := os.ReadFile(store.farewell + "/left_at")
	if err != nil {
		return nil, true
	}
	n, _ := strconv.ParseInt(strings.TrimSpace(string(raw)), 10, 64)
	if n <= 0 {
		return nil, true
	}
	leftAt := Stamp(n)
	then := copyStore(store.farewell)
	c, err := then.load()
	if err != nil {
		return nil, false
	}
	// Leaving can have been cut off before this machine let go of the others.
	if _, err := store.change(func(current *Circle) error {
		current.remove(c.Self.HostKey, leftAt)
		return nil
	}); err != nil {
		return nil, false
	}
	// One that's in a Circle with this machine again has nothing to hear.
	current, err := store.read()
	if err != nil {
		return nil, false
	}
	for hostKey := range current.Peers {
		delete(c.Peers, hostKey)
	}
	if then.reconnect(c) != nil {
		return nil, false
	}
	peers := c.Sorted()
	answers := make([]error, len(peers))
	var telling sync.WaitGroup
	for i, p := range peers {
		telling.Go(func() { answers[i] = then.sendRemoval(c, p, c.Self.HostKey, leftAt) })
	}
	telling.Wait()
	heard = c.Removed[c.Self.HostKey] >= leftAt || slices.Contains(answers, nil)
	for i, p := range peers {
		// One that doesn't let this machine in anymore heard it from another, unless it's this
		// machine that can't use its key right now.
		if answers[i] == nil || heard && strings.Contains(answers[i].Error(), "Permission denied") && c.identityFor(p).canSign() {
			delete(c.Peers, p.HostKey)
		} else {
			missed = append(missed, p.Shown)
		}
	}
	store.locked(func(*Circle) error {
		// It can have left another Circle meanwhile, which is still to be told.
		if latest, _ := os.ReadFile(store.farewell + "/left_at"); !bytes.Equal(latest, raw) {
			return nil
		}
		if len(missed) == 0 || now()-leftAt > 30*86400 {
			return os.RemoveAll(store.farewell)
		} else if heard {
			c.remove(c.Self.HostKey, leftAt)
			return then.save(c)
		}
		return nil
	})
	return missed, heard
}

// identityFor is the key this machine uses for a peer.
func (c *Circle) identityFor(p *Peer) Identity {
	file := cmp.Or(p.IdentityFile, c.Self.IdentityFile)
	return Identity{identityKey(file), file, cmp.Or(p.IdentityAgent, c.Self.IdentityAgent)}
}

// withUntold is the Circle to tell about leaving it, along with the machines that still
// have to hear about an earlier one. The caller holds the lock.
func (c *Circle) withUntold() *Circle {
	all := *c
	all.Peers, all.Removed = maps.Clone(c.Peers), maps.Clone(c.Removed)
	before, err := copyStore(store.farewell).load()
	if err != nil || !exists(store.farewell+"/left_at") {
		return &all
	}
	for hostKey, p := range before.Peers {
		if all.Peers[hostKey] != nil {
			continue
		}
		p.Shown = numbered(p.Shown, func(name string) bool {
			return slices.ContainsFunc(slices.Collect(maps.Values(all.Peers)), func(other *Peer) bool { return other.Shown == name })
		})
		id := before.identityFor(p)
		p.IdentityFile, p.IdentityAgent = id.File, id.Agent
		all.Peers[hostKey] = p
	}
	return &all
}

// reconnect makes a kept copy of the Circle usable for reaching the others.
func (s *Store) reconnect(c *Circle) error {
	os.Remove(s.sshConfig)
	chooseRoutes(c)
	return errors.Join(s.writeKnownHosts(c), s.writeSSHConfig(c))
}

func (s *Store) sendRemoval(c *Circle, to *Peer, hostKey string, at Stamp) error {
	_, err := s.exchange(to.Shown, c.Removal(hostKey, at))
	return err
}

// updateTimer refreshes every few minutes while there are other machines, ones that don't
// know yet that this one left, or keys that couldn't be taken out of authorized_keys yet.
func updateTimer(c *Circle) {
	if os.Getenv("OMARCHY_CIRCLE_NO_TIMER") != "" {
		return
	}
	const name = "omarchy-circle-refresh"
	units := home + "/.config/systemd/user"
	systemctl := func(args ...string) { command("30", append([]string{"systemctl", "--user"}, args...)...).Run() }
	if len(c.Peers) == 0 {
		left, err := authorizedPeers()
		if exists(units+"/"+name+".timer") && !exists(store.farewell+"/left_at") && err == nil && len(left) == 0 {
			systemctl("disable", "--now", name+".timer")
		}
		return
	}

	reload := false
	for _, unit := range []string{name + ".service", name + ".timer"} {
		wanted, err := os.ReadFile(filepath.Join(omarchyPath, "default/systemd/user", unit))
		if err != nil {
			return
		}
		if have, _ := os.ReadFile(units + "/" + unit); string(have) == string(wanted) {
			continue
		}
		if err := errors.Join(os.MkdirAll(units, 0o755), os.WriteFile(units+"/"+unit, wanted, 0o644)); err != nil {
			// Without the timer Circle still works, only not by itself.
			fmt.Fprintln(os.Stderr, "omarchy-circle: couldn't set up the timer that keeps your Circle up to date.")
			return
		}
		reload = true
	}
	if reload {
		systemctl("daemon-reload")
	}
	systemctl("enable", "--now", name+".timer")
}
