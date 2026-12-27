package main

import (
	"bytes"
	"encoding/json"
	"errors"
	"fmt"
	"os"
	"os/exec"
	"slices"
	"strings"
	"sync"
	"time"
)

func remove(args []string) error {
	name, hostKey := "", ""
	if len(args) == 2 && args[0] == "--host-key" {
		hostKey = args[1]
	} else if len(args) == 1 {
		name = args[0]
	} else {
		return usageError("")
	}

	// Its access goes first, so keep what it takes to reach it once more.
	if err := os.MkdirAll(runtimeDir, 0o700); err != nil {
		return err
	}
	kept, err := os.MkdirTemp(runtimeDir, "farewell.")
	if err != nil {
		return err
	}
	defer os.RemoveAll(kept)
	then := copyStore(kept)

	var p Peer
	var at Stamp
	if _, err := store.change(func(c *Circle) error {
		found := c.Named(name)
		if hostKey != "" {
			found = c.Peers[hostKey]
		}
		if found == nil && hostKey != "" {
			return errors.New("that machine is not in Circle.")
		} else if found == nil {
			return fmt.Errorf("peer '%s' is not in Circle.", name)
		}
		p, at = *found, max(now(), found.AddedAt)
		if err := then.save(c); err != nil {
			return err
		}
		finishAnyway()
		c.Removed[p.HostKey] = at
		return nil
	}); err != nil {
		return err
	}

	// The others take back its access even if that fails here.
	knows := false
	var telling sync.WaitGroup
	telling.Go(func() {
		before, err := then.load()
		knows = err == nil && then.reconnect(before) == nil && then.sendRemoval(before, &p, p.HostKey, at) == nil
	})
	refresh(true, "")
	telling.Wait()

	// Its name can already belong to another machine, but not with this key. An earlier
	// failure can have left an older key of its behind, too.
	c, err := store.read()
	if err != nil {
		return err
	}
	current := ""
	if other := c.Named(p.Shown); other != nil {
		current = other.SSHPubkey
	}
	left, err := authorizedPeers()
	if err != nil || slices.ContainsFunc(left, func(a authorized) bool { return a.tag == "circle:"+p.Shown && a.key != current }) {
		return fmt.Errorf("%s is out of your Circle, but its SSH key could still be in ~/.ssh/authorized_keys.\nCheck that the file can be read and written, then run 'omarchy circle refresh'.", p.Shown)
	}

	fmt.Printf("Removed %s from Circle.\n", p.Shown)
	if !knows {
		fmt.Fprintln(os.Stderr, "It couldn't be told, so it still lets the others in. Run 'omarchy circle leave' on it to end that.")
	}
	if print := fingerprint(p.SSHPubkey); print != "" {
		if also, _ := exec.Command(helper("omarchy-security-ssh-authorize"), "find-fingerprint", print).Output(); len(also) > 0 {
			fmt.Fprintf(os.Stderr, "\nWarning: the same SSH key (%s) is still authorized in ~/.ssh/authorized_keys:\n", print)
			for line := range strings.Lines(string(also)) {
				fmt.Fprint(os.Stderr, "  ", line)
			}
			fmt.Fprintln(os.Stderr, "Revoke those lines too (or remove the key from GitHub and run 'omarchy security ssh sync') to fully cut off access.")
		}
	}
	return nil
}

func leave(args []string) error {
	if len(args) > 0 {
		return usageError("")
	}
	name := ""
	// Its own side goes first, so stopping this halfway doesn't leave the others let in.
	// What it takes to tell them is kept until they know.
	if _, err := store.change(func(c *Circle) error {
		if len(c.Peers) == 0 {
			return nil
		}
		name = c.Self.Name
		at := max(now(), c.Self.AddedAt)
		if err := os.MkdirAll(store.farewell, 0o700); err != nil {
			return err
		}
		if err := copyStore(store.farewell).save(c.withUntold()); err != nil {
			return err
		}
		// Last, since a refresh goes on with leaving once this is there.
		if err := writeFile(store.farewell+"/left_at", fmt.Appendln(nil, at)); err != nil {
			return err
		}
		finishAnyway()
		c.Removed[c.Self.HostKey] = at
		return nil
	}); err != nil {
		return err
	}
	if name == "" {
		fmt.Println("This machine isn't in a Circle with other machines.")
		return nil
	}

	missed, heard := sayFarewell()
	c, err := store.read()
	if err != nil {
		return err
	}
	updateTimer(c)
	if left, err := authorizedPeers(); err != nil || len(left) > 0 {
		return errors.New("this machine is out of the Circle, but the others' SSH keys could still be in ~/.ssh/authorized_keys.\nCheck that the file can be read and written, then run 'omarchy circle refresh'.")
	}

	fmt.Println("This machine has left its Circle.")
	if !heard {
		fmt.Fprintf(os.Stderr, "The others couldn't be reached. This machine tells them once they can be, or run 'omarchy circle remove %s' on one of them.\n", name)
	} else if len(missed) > 0 {
		fmt.Fprintf(os.Stderr, "Couldn't reach %s yet. The others pass it on, and this machine keeps trying too.\n", strings.Join(missed, " "))
	}
	return nil
}

func rename(args []string) error {
	if len(args) != 2 {
		return usageError("")
	}
	from, to := args[0], args[1]
	if !slugPattern.MatchString(to) {
		return usageError("invalid name '" + to + "'. Use lowercase letters, digits, '.', '_' or '-'.")
	}
	if _, err := store.change(func(c *Circle) error {
		m := &c.Self.Member
		if from != m.Name {
			p := c.Named(from)
			if p == nil {
				return fmt.Errorf("'%s' is not in your Circle.", from)
			}
			m = &p.Member
		}
		if from == to {
			return nil
		}
		if c.NameTaken(to, "") {
			return fmt.Errorf("another machine in your Circle is already called '%s'.", to)
		}
		m.Name, m.NamedAt = to, max(now(), m.NamedAt+1)
		return nil
	}); err != nil {
		return err
	}
	if from == to {
		fmt.Printf("'%s' already has that name.\n", from)
		return nil
	}
	refresh(true, "")
	fmt.Printf("Renamed %s to %s across your Circle.\n", from, to)
	return nil
}

func rekey(args []string) error {
	if len(args) == 1 && args[0] == "--ensure-tpm" {
		make := exec.Command(helper("omarchy-security-ssh-key"))
		make.Stdin, make.Stderr = os.Stdin, os.Stderr
		if err := make.Run(); err != nil {
			return err
		}
	} else if len(args) > 0 {
		return usageError("unknown option '" + args[0] + "'. Try --help.")
	}
	id := findIdentity("")
	if id.Pubkey == "" {
		return errors.New("no usable SSH public key found for this machine.")
	}
	// Once the others have the new key, the old one doesn't get this machine in anymore.
	if c, err := store.read(); err != nil {
		return err
	} else if c.Self.SSHPubkey != id.Pubkey && !id.canSign() {
		return fmt.Errorf("this machine can't use %s right now, so it keeps the key it had.\nCheck that your SSH agent has the key, then try again.", id.File)
	}

	// The others only let the new key in once they have it, so tell them while this
	// machine still connects with the old one.
	finishAnyway()
	if err := store.edit(func(c *Circle) {
		if c.Self.SSHPubkey != id.Pubkey {
			c.Self.SSHPubkey = id.Pubkey
			c.Self.UpdatedAt = max(now(), c.Self.UpdatedAt+1)
		}
	}); err != nil {
		return err
	}
	refresh(true, "")
	name := ""
	if _, err := store.change(func(c *Circle) error {
		name = c.Self.Name
		c.Self.IdentityFile, c.Self.IdentityAgent = id.File, id.Agent
		for _, p := range c.Peers {
			p.IdentityFile, p.IdentityAgent = "", ""
		}
		return nil
	}); err != nil {
		return err
	}
	fmt.Printf("Updated Circle identity for %s:\n  Key:         %s\n  Identity:    %s\n", name, fingerprint(id.Pubkey), id.File)
	if id.Agent != "" {
		fmt.Printf("  Agent:       %s\n", id.Agent)
	}
	fmt.Printf("  Closed cached ControlMaster sockets and regenerated %s.\n", store.sshConfig)
	return nil
}

func peers() error {
	if !exists(store.config) {
		return nil
	}
	c, err := store.read()
	if err != nil {
		return err
	}
	for _, p := range c.Sorted() {
		fmt.Println(p.Shown)
	}
	return nil
}

type peerStatus struct {
	*Peer
	Name      string `json:"name"`
	Address   string `json:"address"`
	Reach     string `json:"reach"`
	State     string `json:"state"`
	LatencyMS *int64 `json:"latency_ms"`
}

func status(args []string) error {
	check, asJSON := false, false
	for _, arg := range args {
		switch arg {
		case "--refresh":
			check = true
		case "--json":
			asJSON = true
		default:
			return usageError("unknown option '" + arg + "'. Try --help.")
		}
	}
	c, err := store.read()
	if err != nil {
		return err
	}

	peers := c.Sorted()
	onLAN := map[string]bool{}
	all := make([]peerStatus, len(peers))
	var asking sync.WaitGroup
	if !check {
		asking.Go(func() { tailnet() })
		if slices.ContainsFunc(peers, func(p *Peer) bool { return p.Via == "lan" }) {
			asking.Go(func() {
				for _, a := range browse("1.5") {
					onLAN[a.host], onLAN[strings.ToLower(a.ip)] = true, true
				}
			})
		}
	}
	for i, p := range peers {
		all[i] = peerStatus{Peer: p, Name: p.Shown, Address: p.Address(), Reach: "anywhere", State: "configured"}
		if p.Via == "lan" {
			all[i].Reach = "local"
		}
		asking.Go(func() {
			if check {
				all[i].State, all[i].LatencyMS = tryPeer(p)
			} else if command("5", "ssh", "-F", store.sshConfig, "-O", "check", p.Shown).Run() == nil {
				all[i].State = "online"
			}
		})
	}
	asking.Wait()
	for i, p := range peers {
		if check || all[i].State == "online" {
			continue
		}
		address := strings.ToLower(all[i].Address)
		if p.Via != "ssh" && (onLAN[address] || tailnet().online(address) || p.Via == "tailscale" && tailnet().online(p.TailscaleDNS)) {
			all[i].State = "reachable"
		} else if p.Via == "tailscale" && tailnet() != nil {
			all[i].State = "offline"
		}
	}

	if asJSON {
		return json.NewEncoder(os.Stdout).Encode(map[string]any{"self": c.Self, "peers": all})
	}
	fmt.Printf("Circle: %s\n\n", c.Self.Name)
	if len(all) == 0 {
		fmt.Println("No peers in Circle yet. Add one with: omarchy circle add <host>")
		return nil
	}
	fmt.Printf("%-18s %-17s %-14s %s\n", "PEER", "STATE", "VIA", "ADDRESS")
	for _, p := range all {
		state, via := p.State, p.Via
		if p.LatencyMS != nil {
			state += fmt.Sprintf(" (%dms)", *p.LatencyMS)
		}
		if p.Reach == "local" {
			via = "lan (local)"
		}
		fmt.Printf("%-18.18s %-17.17s %-14.14s %s\n", p.Name, state, via, p.Address)
	}
	return nil
}

// tryPeer connects to a peer and says how that went and how long it took. An open
// connection would hide a changed key or lost access.
func tryPeer(p *Peer) (string, *int64) {
	start := time.Now()
	var said bytes.Buffer
	cmd := command("30", "ssh", "-F", store.sshConfig, "-o", "BatchMode=yes", "-o", "ConnectTimeout=4", "-o", "ControlPath=none", p.Shown, "true")
	cmd.Stderr = &said
	if cmd.Run() == nil {
		ms := time.Since(start).Milliseconds()
		return "online", &ms
	}
	switch text := said.String(); {
	case strings.Contains(text, "REMOTE HOST IDENTIFICATION HAS CHANGED"), strings.Contains(text, "Host key verification failed"):
		return "host_key_changed", nil
	case strings.Contains(text, "Permission denied"):
		return "auth_failed", nil
	}
	return "offline", nil
}
