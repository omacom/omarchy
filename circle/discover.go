package main

import (
	"cmp"
	"encoding/json"
	"fmt"
	"os"
	"regexp"
	"slices"
	"strings"
	"sync"
)

// candidate is a machine that could be added.
type candidate struct {
	Name     string `json:"name"`
	HostName string `json:"hostName"`
	Target   string `json:"target"`
	IP       string `json:"ip"`
	Subtitle string `json:"subtitle"`
	Via      string `json:"via"`
	Reach    string `json:"reach"`

	port    int
	hostKey string
}

var (
	announcedHost = regexp.MustCompile(`^[a-z0-9][a-z0-9-]{0,62}\.local$`)
	announcedIP   = regexp.MustCompile(`^[0-9a-fA-F.:]+$`)
)

// discover finds the machines around that aren't here yet.
func discover() error {
	c, err := store.read()
	if err != nil {
		return err
	}
	known := map[string]bool{"": true}
	keys := map[string]bool{selfHostKey(): true}
	for _, a := range []string{c.Self.TailscaleIP, c.Self.TailscaleDNS, c.Self.LANHost} {
		known[cleanHost(a)] = true
	}
	for _, p := range c.Peers {
		keys[p.HostKey] = true
		for _, a := range []string{p.TailscaleIP, p.TailscaleDNS, p.SSHHost, p.LANHost} {
			known[cleanHost(a)] = true
		}
	}

	// Listens for a second, so look at the tailnet meanwhile.
	var around []announced
	var listening, asking sync.WaitGroup
	listening.Go(func() { around = browse("2") })

	var found []*candidate
	slots := make(chan bool, 32)
	look := func(c *candidate, node *Node) {
		found = append(found, c)
		asking.Go(func() {
			slots <- true
			defer func() { <-slots }()
			if !strings.HasPrefix(strings.ToLower(c.IP), "fe80:") {
				if keys := scanKeys("2", "ed25519", c.IP, c.port); len(keys) > 0 {
					c.hostKey = keys[0]
				}
			}
			// The name, unless it has none in DNS or leads to some other machine, be that in
			// ~/.ssh/config or because another tailnet's machine has the same one.
			if node != nil && node.DNS() != "" {
				host := c.Name
				settings := sshSettings("-G", c.Name)
				if i := slices.IndexFunc(settings, func(s setting) bool { return s.key == "hostname" }); i >= 0 {
					host = cleanHost(settings[i].value)
				}
				if settings != nil && tailnet().find(host) == node {
					c.Target = c.Name
				}
			}
		})
	}
	if net := tailnet(); net != nil {
		for _, node := range net.Peer {
			dns, ip := node.DNS(), node.IP()
			name, _, _ := strings.Cut(cmp.Or(dns, cleanHost(node.HostName)), ".")
			if !node.Online || node.ShareeNode || !strings.EqualFold(node.OS, "linux") || name == "" || known[strings.ToLower(ip)] || dns != "" && known[dns] {
				continue
			}
			look(&candidate{Name: name, HostName: cmp.Or(cleanHost(node.HostName), name), Target: ip, IP: ip, Subtitle: ip, Via: "tailscale", Reach: "anywhere", port: 22}, node)
		}
	}
	listening.Wait()
	// Prefer the IPv4 address of one that has both.
	slices.SortStableFunc(around, func(a, b announced) int { return cmp.Compare(a.protocol, b.protocol) })
	for _, a := range around {
		// Anyone on the network can announce anything, so take only what a host can be.
		if a.iface == "lo" || !announcedHost.MatchString(a.host) || !announcedIP.MatchString(a.ip) || !validPort(a.port) ||
			known[a.host] || known[strings.ToLower(a.ip)] {
			continue
		}
		known[a.host] = true
		target := a.host
		if a.port != 22 {
			target = fmt.Sprintf("%s:%d", a.host, a.port)
		}
		look(&candidate{Name: strings.TrimSuffix(a.host, ".local"), HostName: a.host, Target: target, IP: a.ip, Subtitle: a.host, Via: "lan", Reach: "local", port: a.port}, nil)
	}
	asking.Wait()

	// Names repeat, but every machine has its own host key. It shows which ones are
	// already here and which turned up on both networks, where the tailnet goes first.
	slices.SortFunc(found, func(a, b *candidate) int {
		return cmp.Or(cmp.Compare(a.Reach, b.Reach), cmp.Compare(a.Name, b.Name), cmp.Compare(a.IP, b.IP))
	})
	candidates := []*candidate{}
	for _, c := range found {
		if keys[c.hostKey] && c.hostKey != "" || c.hostKey == "" && c.Via == "lan" && slices.ContainsFunc(candidates, func(o *candidate) bool {
			return o.Via == "tailscale" && (c.Name == o.Name || c.Name == o.HostName)
		}) {
			continue
		}
		keys[c.hostKey] = true
		candidates = append(candidates, c)
	}
	return json.NewEncoder(os.Stdout).Encode(candidates)
}
