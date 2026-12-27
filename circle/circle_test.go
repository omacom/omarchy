package main

import (
	"encoding/json"
	"fmt"
	"maps"
	"math/rand/v2"
	"strings"
	"testing"
)

func key(n int) string { return fmt.Sprintf("ssh-ed25519 AAAA%d", n) }

func newCircle(n int, name string) *Circle {
	c := &Circle{Peers: map[string]*Peer{}, Removed: map[string]Stamp{}}
	c.Self = Self{User: "dhh", Member: Member{HostKey: key(n), Name: name, SSHPubkey: key(n + 1000), Shared: map[string]json.RawMessage{}}}
	return c
}

// send has one machine take in another's roster, the way it comes over the wire.
func send(t *testing.T, from, to *Circle) {
	raw, _ := json.Marshal(from.Roster())
	in, err := ParseRoster(raw)
	if err != nil {
		t.Fatal(err)
	}
	before := maps.Clone(to.Removed)
	to.Merge(in)
	to.Settle()
	for hostKey, at := range before {
		if to.Removed[hostKey] < at {
			t.Fatalf("a removal of %s got older", hostKey)
		}
	}
}

// names is who a machine thinks is in the Circle.
func (c *Circle) names() map[string]string {
	all := map[string]string{c.Self.HostKey: c.Self.Name}
	for hostKey, p := range c.Peers {
		all[hostKey] = p.Shown
	}
	return all
}

// Whatever happens in whatever order, the machines agree in the end, and a removed one
// only comes back when it's added again.
func TestMachinesAgree(t *testing.T) {
	const parts, each = 8, 1000
	for part := range parts {
		t.Run(fmt.Sprint(part), func(t *testing.T) {
			t.Parallel()
			for seed := part * each; seed < (part+1)*each; seed++ {
				testAgreement(t, seed)
			}
		})
	}
}

func testAgreement(t *testing.T, seed int) {
	r := rand.New(rand.NewPCG(uint64(seed), 1))
	clock := Stamp(1000)
	wanted := []string{"omarchy", "laptop", "desk", "omarchy-2"}
	var all []*Circle
	for n := range 3 + r.IntN(4) {
		all = append(all, newCircle(n, wanted[r.IntN(len(wanted))]))
	}
	var story []string
	// What add does: the one that adds goes past the removals that either of them knows of.
	add := func(a, b *Circle) {
		for _, side := range []struct{ c, other *Circle }{{a, b}, {b, a}} {
			hostKey := side.c.Self.HostKey
			if out := max(side.c.Removed[hostKey], side.other.Removed[hostKey]); out > 0 {
				side.c.Self.AddedAt = max(side.c.Self.AddedAt, out+1)
			}
		}
		delete(a.Removed, a.Self.HostKey)
		a.put(Peer{Member: Member{HostKey: b.Self.HostKey, Name: b.Self.Name, NamedAt: b.Self.NamedAt, AddedAt: b.Self.AddedAt, SSHUser: "dhh"}})
		a.Settle()
		send(t, a, b)
		send(t, b, a)
	}
	add(all[0], all[1])
	for range 5 + r.IntN(25) {
		clock += Stamp(r.IntN(3))
		at := clock + Stamp(r.IntN(5)) // the machines' clocks aren't quite the same
		a, b := all[r.IntN(len(all))], all[r.IntN(len(all))]
		if a == b {
			continue
		}
		p := a.Peers[b.Self.HostKey]
		switch what := r.IntN(6); {
		case what == 0:
			story = append(story, fmt.Sprintf("%s adds %s", a.Self.HostKey, b.Self.HostKey))
			add(a, b)
		case what == 1 && p != nil:
			story = append(story, fmt.Sprintf("%s removes %s", a.Self.HostKey, b.Self.HostKey))
			a.Removed[p.HostKey] = max(at, p.AddedAt)
			a.Settle()
			if a.Peers[p.HostKey] != nil {
				t.Fatalf("seed %d: a machine is still in right after its removal\n%s", seed, strings.Join(story, "\n"))
			}
			if r.IntN(3) > 0 { // or it's off
				b.Merge(a.Removal(p.HostKey, a.Removed[p.HostKey]))
				b.Settle()
			}
		case what == 2:
			if name := wanted[r.IntN(len(wanted))]; !a.NameTaken(name, "") {
				story = append(story, fmt.Sprintf("%s calls itself %s", a.Self.HostKey, name))
				a.Self.Name, a.Self.NamedAt = name, max(at, a.Self.NamedAt+1)
			}
		case what == 3 && p != nil:
			if name := wanted[r.IntN(len(wanted))]; !a.NameTaken(name, "") {
				story = append(story, fmt.Sprintf("%s calls %s %s", a.Self.HostKey, b.Self.HostKey, name))
				p.Name, p.NamedAt = name, max(at, p.NamedAt+1)
			}
		case what == 4 && r.IntN(4) == 0:
			story = append(story, a.Self.HostKey+" leaves")
			a.Removed[a.Self.HostKey] = max(at, a.Self.AddedAt)
			for _, c := range all {
				if c.Peers[a.Self.HostKey] != nil && a.Peers[c.Self.HostKey] != nil && r.IntN(2) == 0 {
					c.Merge(a.Removal(a.Self.HostKey, a.Removed[a.Self.HostKey]))
					c.Settle()
				}
			}
		case p != nil && b.Peers[a.Self.HostKey] != nil:
			story = append(story, fmt.Sprintf("%s and %s talk", a.Self.HostKey, b.Self.HostKey))
			send(t, a, b)
			send(t, b, a)
		}
		a.Settle()
	}

	// Now everything gets around.
	for range 2*len(all) + 2 {
		for _, a := range all {
			for _, b := range all {
				// Each only lets in who it has in its Circle.
				if a.Peers[b.Self.HostKey] != nil && b.Peers[a.Self.HostKey] != nil {
					send(t, a, b)
					send(t, b, a)
				}
			}
		}
	}
	for _, a := range all {
		seen := map[string]bool{}
		for hostKey, name := range a.names() {
			if seen[name] {
				t.Fatalf("seed %d: two machines are called %s: %v\n%s", seed, name, a.names(), strings.Join(story, "\n"))
			}
			seen[name] = true
			if p := a.Peers[hostKey]; p != nil && a.isOut(hostKey, p.AddedAt) {
				t.Fatalf("seed %d: a removed machine is still in\n%s", seed, strings.Join(story, "\n"))
			}
		}
		for _, b := range all {
			if a.Peers[b.Self.HostKey] != nil && b.Peers[a.Self.HostKey] != nil && !(maps.Equal(a.names(), b.names()) && maps.Equal(a.Removed, b.Removed)) {
				t.Fatalf("seed %d: they don't agree\n%v\n%v\n%v %v\n%s", seed, a.names(), b.names(), a.Removed, b.Removed, strings.Join(story, "\n"))
			}
		}
	}
}

func FuzzParseRoster(f *testing.F) {
	f.Add([]byte(`{"version": 2, "from": "ssh-ed25519 AAAA", "members": [{"host_key": "ssh-ed25519 AAAA", "name": "a", "ssh_user": "x", "ssh_port": "22"}], "removed": {"ssh-ed25519 AAAA": 1.5}}`))
	f.Add([]byte(`{"version": 2, "members": ["text", null, {"shared": 1}], "removed": []}`))
	f.Fuzz(func(t *testing.T, raw []byte) {
		in, err := ParseRoster(raw)
		if err != nil {
			return
		}
		c := newCircle(0, "me")
		c.Merge(in)
		c.Settle()
		for _, p := range c.Peers {
			if !slugPattern.MatchString(p.Shown) || !pubkeyPattern.MatchString(p.HostKey) || !userPattern.MatchString(p.SSHUser) ||
				p.LANHost != "" && !hostPattern.MatchString(p.LANHost) || strings.ContainsAny(p.SSHPubkey+p.TailscaleIP+p.TailscaleDNS+p.FoundAt, "\n\r\"") {
				t.Fatalf("this got in: %+v", p)
			}
		}
	})
}
