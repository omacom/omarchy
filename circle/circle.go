package main

import (
	"cmp"
	"encoding/json"
	"errors"
	"fmt"
	"math"
	"regexp"
	"slices"
	"strings"
)

// How membership works
//
// A machine is its host key. Everything else about it can change:
//
//	updated_at  its addresses and SSH key; the machine itself keeps these current
//	named_at    its name
//	added_at    which removal it was added back after, which only `add` changes
//
// The newest value of each wins, separately. Removals are kept by host key, and a
// machine is out unless its added_at is past its removal. `add` only goes past a
// removal it knows about, so nothing a removed machine does with the machines that
// haven't heard yet brings it back, and neither does a new name or a new SSH key.
//
// The same goes for this machine itself. Once it hears that it's out, whether it left
// or was removed, it lets go of all the others, and stays out until it's added again.
//
// Two machines can end up wanting the same name while they're apart, so names are
// settled the same way everywhere: whoever had it first keeps it, and the other one
// gets a number.

// Member is what the machines tell each other about one of them.
type Member struct {
	HostKey      string                     `json:"host_key"`
	Name         string                     `json:"name"` // the one it wants
	NamedAt      Stamp                      `json:"named_at"`
	AddedAt      Stamp                      `json:"added_at"`
	UpdatedAt    Stamp                      `json:"updated_at"`
	SSHPubkey    string                     `json:"ssh_pubkey"`
	SSHUser      string                     `json:"ssh_user,omitempty"`
	SSHPort      int                        `json:"ssh_port,omitempty"` // 0 when it isn't known
	LANHost      string                     `json:"lan_host"`
	TailscaleIP  string                     `json:"tailscale_ip"`
	TailscaleDNS string                     `json:"tailscale_dns"`
	FoundAt      string                     `json:"found_at,omitempty"` // where the machine that added it found it
	FoundPort    int                        `json:"found_port,omitempty"`
	AddedBy      string                     `json:"added_by,omitempty"` // the host key of the machine that added it
	Shared       map[string]json.RawMessage `json:"shared"`             // from plugins
}

// Peer is another machine, with what only this one knows about it.
type Peer struct {
	Member
	Shown         string `json:"-"` // its name here, which is its key in circle.json
	Via           string `json:"via"`
	Route         string `json:"route,omitempty"` // the way chosen with --via
	SSHHost       string `json:"ssh_host,omitempty"`
	SSHHostPort   int    `json:"ssh_host_port,omitempty"`
	IdentityFile  string `json:"identity_file"`
	IdentityAgent string `json:"identity_agent"`
}

type Self struct {
	Member
	User          string `json:"user"`
	IdentityFile  string `json:"identity_file"`
	IdentityAgent string `json:"identity_agent"`
}

type Circle struct {
	Self    Self
	Peers   map[string]*Peer // by host key
	Removed map[string]Stamp // by host key
}

// Roster is what machines send each other.
type Roster struct {
	Version int              `json:"version"`
	From    string           `json:"from"`
	Members []Member         `json:"members"`
	Removed map[string]Stamp `json:"removed"`
}

// Stamp is a time in seconds. Whatever else comes in counts as 0.
type Stamp int64

func (s *Stamp) UnmarshalJSON(raw []byte) error {
	var n float64
	if json.Unmarshal(raw, &n) != nil || n < 0 {
		n = 0
	}
	*s = Stamp(min(math.Floor(n), 99999999999))
	return nil
}

var (
	slugPattern   = regexp.MustCompile(`^[a-z0-9][a-z0-9._-]{0,62}$`)
	userPattern   = regexp.MustCompile(`^[A-Za-z_][A-Za-z0-9._-]{0,31}$`)
	hostPattern   = regexp.MustCompile(`^[A-Za-z0-9][A-Za-z0-9.:_-]{0,252}$`)
	pubkeyPattern = regexp.MustCompile(`^(ssh-ed25519|ecdsa-sha2-nistp(256|384|521)|sk-ssh-ed25519@openssh\.com|sk-ecdsa-sha2-nistp256@openssh\.com|ssh-rsa) [A-Za-z0-9+/=]+$`)
)

func validPort(port int) bool { return port >= 1 && port <= 65535 }

// Address is where this machine finds a peer.
func (p *Peer) Address() string {
	switch p.Via {
	case "tailscale":
		return cmp.Or(p.TailscaleIP, p.TailscaleDNS, p.SSHHost)
	case "lan":
		return cmp.Or(p.LANHost, p.SSHHost)
	}
	return p.SSHHost
}

func (p *Peer) Port() int {
	if p.Via == "ssh" {
		return cmp.Or(p.SSHHostPort, p.SSHPort, 22)
	}
	return cmp.Or(p.SSHPort, 22)
}

// Sorted is every peer by the name shown here.
func (c *Circle) Sorted() []*Peer {
	peers := make([]*Peer, 0, len(c.Peers))
	for _, p := range c.Peers {
		peers = append(peers, p)
	}
	slices.SortFunc(peers, func(a, b *Peer) int { return cmp.Compare(a.Shown, b.Shown) })
	return peers
}

func (c *Circle) Named(name string) *Peer {
	for _, p := range c.Peers {
		if p.Shown == name {
			return p
		}
	}
	return nil
}

// NameTaken says whether a name belongs to this machine or to a peer with another host key.
func (c *Circle) NameTaken(name, hostKey string) bool {
	p := c.Named(name)
	return c.Self.Name == name || p != nil && p.HostKey != hostKey
}

// FreeName is the wanted name, or the first free one after it: omarchy, omarchy-2, omarchy-3.
func (c *Circle) FreeName(name, hostKey string) string {
	return numbered(name, func(n string) bool { return c.NameTaken(n, hostKey) })
}

func numbered(name string, taken func(string) bool) string {
	free := name
	for n := 2; taken(free); n++ {
		free = fmt.Sprintf("%.58s-%d", name, n)
	}
	return free
}

func newerName(a, b *Member) bool {
	return cmp.Or(cmp.Compare(a.NamedAt, b.NamedAt), cmp.Compare(a.Name, b.Name)) > 0
}

// take has the newest name, and who added it last and when.
func (m *Member) take(in *Member) {
	if newerName(in, m) {
		m.Name, m.NamedAt = in.Name, in.NamedAt
	}
	if in.AddedAt > m.AddedAt || m.AddedBy == "" {
		m.AddedBy = cmp.Or(in.AddedBy, m.AddedBy)
	}
	m.AddedAt = max(m.AddedAt, in.AddedAt)
}

// update has the newer details. Unknown ones don't replace known ones.
func (m *Member) update(in *Member) {
	if in.UpdatedAt > m.UpdatedAt {
		m.UpdatedAt = in.UpdatedAt
		m.SSHPubkey = cmp.Or(in.SSHPubkey, m.SSHPubkey)
		m.SSHUser = cmp.Or(in.SSHUser, m.SSHUser)
		m.SSHPort = cmp.Or(in.SSHPort, m.SSHPort)
		m.LANHost = cmp.Or(in.LANHost, m.LANHost)
		m.TailscaleIP = cmp.Or(in.TailscaleIP, m.TailscaleIP)
		m.TailscaleDNS = cmp.Or(in.TailscaleDNS, m.TailscaleDNS)
		m.FoundAt = cmp.Or(in.FoundAt, m.FoundAt)
		m.FoundPort = cmp.Or(in.FoundPort, m.FoundPort)
		m.Shared = in.Shared
	}
	m.SSHPort = cmp.Or(m.SSHPort, in.SSHPort)
}

func (c *Circle) isOut(hostKey string, addedAt Stamp) bool {
	removed, ok := c.Removed[hostKey]
	return ok && addedAt <= removed
}

func (c *Circle) remove(hostKey string, at Stamp) {
	c.Removed[hostKey] = max(c.Removed[hostKey], at)
}

// Merge takes in what another machine knows.
func (c *Circle) Merge(in Roster) {
	// A machine that is out, and may not know it, has nobody to add or remove. It can still
	// reach this one with a key it got elsewhere. Being added again comes with a newer added_at.
	var fromAdded Stamp
	if p := c.Peers[in.From]; p != nil {
		fromAdded = p.AddedAt
	}
	for _, m := range in.Members {
		if m.HostKey == in.From {
			fromAdded = max(fromAdded, m.AddedAt)
		}
	}
	if c.isOut(in.From, fromAdded) {
		return
	}

	for hostKey, at := range in.Removed {
		c.remove(hostKey, at)
	}
	for _, m := range in.Members {
		if m.HostKey == c.Self.HostKey {
			c.Self.take(&m)
		} else if p := c.Peers[m.HostKey]; p != nil {
			p.update(&m)
			p.take(&m)
		} else {
			c.Peers[m.HostKey] = &Peer{Member: m}
		}
	}
}

// Settle gives every machine its name here, and drops the removed ones.
func (c *Circle) Settle() {
	alone := c.isOut(c.Self.HostKey, c.Self.AddedAt)
	all := []*Member{&c.Self.Member}
	wanted := map[string]bool{c.Self.Name: true}
	for hostKey, p := range c.Peers {
		if alone || p.HostKey == "" || hostKey == c.Self.HostKey || c.isOut(hostKey, p.AddedAt) {
			delete(c.Peers, hostKey)
			continue
		}
		all = append(all, &p.Member)
		wanted[p.Name] = true
	}
	slices.SortFunc(all, func(a, b *Member) int {
		return cmp.Or(cmp.Compare(a.NamedAt, b.NamedAt), cmp.Compare(a.HostKey, b.HostKey))
	})

	used := map[string]bool{}
	for _, m := range all {
		name := m.Name
		if used[name] {
			name = numbered(name, func(n string) bool { return used[n] || wanted[n] })
		}
		used[name] = true
		if m != &c.Self.Member {
			c.Peers[m.HostKey].Shown = name
		} else if name != m.Name {
			m.Name = name
			m.NamedAt++
		}
	}
}

func (c *Circle) selfMember() Member {
	m := c.Self.Member
	m.SSHUser = c.Self.User
	return m
}

// Roster is what the other machines should know: every member including this one,
// and the removals.
func (c *Circle) Roster() Roster {
	members := []Member{c.selfMember()}
	for _, p := range c.Sorted() {
		members = append(members, p.Member)
	}
	return Roster{2, c.Self.HostKey, members, c.Removed}
}

// Removal tells a machine that one is out, whether that's itself or another. With this
// machine in it, for one that only knows it was out once.
func (c *Circle) Removal(hostKey string, at Stamp) Roster {
	return Roster{2, c.Self.HostKey, []Member{c.selfMember()}, map[string]Stamp{hostKey: at}}
}

// ParseRoster reads what another machine sent, without whatever isn't valid.
func ParseRoster(raw []byte) (Roster, error) {
	var in struct {
		Version int
		From    string
		Members []json.RawMessage
		Removed json.RawMessage
	}
	if json.Unmarshal(raw, &in) != nil || in.Version != 2 || in.Members == nil {
		return Roster{}, errors.New("invalid roster payload")
	}
	out := Roster{Version: 2, Removed: map[string]Stamp{}}
	if pubkeyPattern.MatchString(in.From) {
		out.From = in.From
	}
	for _, raw := range in.Members {
		var m Member
		// A field of the wrong type stays empty.
		var wrong *json.UnmarshalTypeError
		if err := json.Unmarshal(raw, &m); err != nil && !errors.As(err, &wrong) {
			continue
		}
		if !pubkeyPattern.MatchString(m.HostKey) || !slugPattern.MatchString(m.Name) || !userPattern.MatchString(m.SSHUser) ||
			m.SSHPubkey != "" && !pubkeyPattern.MatchString(m.SSHPubkey) {
			continue
		}
		for _, host := range []*string{&m.LANHost, &m.TailscaleIP, &m.TailscaleDNS, &m.FoundAt} {
			if !hostPattern.MatchString(*host) {
				*host = ""
			}
		}
		for _, port := range []*int{&m.SSHPort, &m.FoundPort} {
			if !validPort(*port) {
				*port = 0
			}
		}
		if !pubkeyPattern.MatchString(m.AddedBy) {
			m.AddedBy = ""
		}
		if shared, _ := json.Marshal(m.Shared); m.Shared == nil || len(shared) >= 4096 {
			m.Shared = map[string]json.RawMessage{}
		}
		out.Members = append(out.Members, m)
	}
	var removed map[string]json.RawMessage
	json.Unmarshal(in.Removed, &removed)
	for hostKey, raw := range removed {
		var at Stamp
		if pubkeyPattern.MatchString(hostKey) && json.Unmarshal(raw, new(float64)) == nil && string(raw) != "null" {
			json.Unmarshal(raw, &at)
			out.Removed[hostKey] = at
		}
	}
	return out, nil
}

// In circle.json, peers go by the name shown here.
type circleFile struct {
	Version int              `json:"version"`
	Self    Self             `json:"self"`
	Peers   map[string]*Peer `json:"peers"`
	Removed map[string]Stamp `json:"removed"`
}

func (c *Circle) MarshalJSON() ([]byte, error) {
	file := circleFile{1, c.Self, map[string]*Peer{}, c.Removed}
	for _, p := range c.Peers {
		file.Peers[p.Shown] = p
	}
	return json.Marshal(file)
}

func (c *Circle) UnmarshalJSON(raw []byte) error {
	var file circleFile
	if err := json.Unmarshal(raw, &file); err != nil {
		return err
	}
	c.Self, c.Removed, c.Peers = file.Self, file.Removed, map[string]*Peer{}
	if c.Removed == nil {
		c.Removed = map[string]Stamp{}
	}
	if c.Self.Shared == nil {
		c.Self.Shared = map[string]json.RawMessage{}
	}
	for name, p := range file.Peers {
		if p == nil {
			continue
		}
		p.Shown = name
		p.Name = cmp.Or(p.Name, name)
		if p.Shared == nil {
			p.Shared = map[string]json.RawMessage{}
		}
		// One without a host key goes with the next change. Until then it's still checked.
		c.Peers[cmp.Or(p.HostKey, "no key: "+name)] = p
	}
	return nil
}

func sanitizeSlug(raw string) string {
	raw, _, _ = strings.Cut(strings.ToLower(raw), ".")
	raw = strings.Trim(regexp.MustCompile(`[^a-z0-9._-]+|-+`).ReplaceAllString(raw, "-"), "-")
	return raw[:min(len(raw), 63)]
}
