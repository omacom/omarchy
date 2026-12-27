package main

import (
	"cmp"
	_ "embed"
	"encoding/json"
	"errors"
	"fmt"
	"net"
	"os"
	"os/exec"
	"os/signal"
	"regexp"
	"slices"
	"strconv"
	"strings"
	"syscall"
)

//go:embed probe.sh
var probeScript string

type addOptions struct {
	target, name, user, via, pubkey string
	port                            int
}

func parseAdd(args []string) (o addOptions, err error) {
	port := ""
	values := map[string]*string{"--name": &o.name, "--user": &o.user, "--port": &port, "--via": &o.via, "--pubkey": &o.pubkey}
	var targets []string
	for ; len(args) > 0; args = args[1:] {
		if args[0] == "--" {
			targets = append(targets, args[1:]...)
			break
		} else if value := values[args[0]]; value != nil {
			if len(args) < 2 {
				return o, usageError(args[0] + " needs a value. Try --help.")
			}
			args = args[1:]
			*value = args[0]
		} else if strings.HasPrefix(args[0], "-") {
			return o, usageError("unknown option '" + args[0] + "'. Try --help.")
		} else {
			targets = append(targets, args[0])
		}
	}
	if len(targets) == 0 || targets[0] == "" {
		return o, usageError("")
	} else if len(targets) > 1 {
		return o, usageError("unexpected extra argument '" + targets[1] + "'.")
	}

	o.target = targets[0]
	if user, host, found := strings.Cut(o.target, "@"); found {
		o.user, o.target = cmp.Or(o.user, user), host
	}
	// beelink:2222, but not an IPv6 address.
	if host, after, found := strings.Cut(o.target, ":"); found && !strings.Contains(after, ":") {
		if n, _ := strconv.Atoi(after); validPort(n) {
			o.target, port = host, cmp.Or(port, after)
		}
	}
	o.target = strings.TrimSuffix(o.target, ".")
	if port != "" {
		if o.port, _ = strconv.Atoi(port); !validPort(o.port) {
			return o, usageError("invalid SSH port '" + port + "'.")
		}
	}
	if !slices.Contains([]string{"", "tailscale", "lan", "ssh"}, o.via) {
		return o, usageError("--via must be 'tailscale', 'lan', or 'ssh'.")
	}
	if o.pubkey != "" {
		if o.pubkey = canonicalKey(o.pubkey); o.pubkey == "" {
			return o, usageError("invalid --pubkey value.")
		}
	}
	return o, nil
}

// hostSettings is what ~/.ssh/config has for the machine that's added.
type hostSettings struct {
	host, user, alias string
	port              int
	knownHosts        []string
	keys              []string
}

func settingsFor(target string) hostSettings {
	h := hostSettings{knownHosts: []string{home + "/.ssh/known_hosts"}}
	var system []string
	for _, s := range sshSettings("-G", target) {
		switch s.key {
		case "hostname":
			h.host = strings.TrimSuffix(s.value, ".")
		case "user":
			h.user = s.value
		case "port":
			h.port, _ = strconv.Atoi(s.value)
		case "hostkeyalias":
			h.alias = s.value
		case "identityfile":
			h.keys = append(h.keys, expandHome(s.value))
		case "userknownhostsfile":
			// Written without quotes, so a name with a space in it looks like two files.
			if h.knownHosts = strings.Fields(s.value); exists(expandHome(s.value)) {
				h.knownHosts = []string{expandHome(s.value)}
			}
		case "globalknownhostsfile":
			system = strings.Fields(s.value)
		}
	}
	h.knownHosts = append(h.knownHosts, system...)
	return h
}

// probed is what a machine says about itself.
type probed struct {
	pubkey, lanHost, tailscaleIP, hostname, hostKey string
	port                                            int
	hasCircle                                       bool
	removed                                         Stamp // when this machine was removed there
	backAddresses                                   []string
	circle                                          struct {
		Name    string
		NamedAt Stamp `json:"named_at"`
		Joined  bool
		Out     *Stamp
	}
}

func parseProbe(out string, port int) probed {
	p := probed{port: port}
	for line := range strings.Lines(out) {
		key, value, _ := strings.Cut(strings.TrimRight(line, "\r\n"), "=")
		switch key {
		case "pubkey":
			p.pubkey = value
		case "hostname":
			p.hostname = value
		case "refresh":
			p.hasCircle = value != ""
		case "host_key":
			p.hostKey = canonicalKey(value)
		case "removed":
			json.Unmarshal([]byte(value), &p.removed)
		case "circle":
			json.Unmarshal([]byte(value), &p.circle)
		case "back_addr":
			address, _, _ := strings.Cut(value, "%")
			p.backAddresses = append(p.backAddresses, address)
		case "lan_host":
			if hostPattern.MatchString(value) {
				p.lanHost = value
			}
		case "ts_ip":
			if hostPattern.MatchString(value) {
				p.tailscaleIP = value
			}
		case "ssh_port":
			if n, _ := strconv.Atoi(value); validPort(n) {
				p.port = n
			}
		}
	}
	return p
}

// probe asks a machine about itself over SSH, if it proves that it has one of these host keys.
func probe(user, address string, port int, hostKeys []string, lanHost string, id Identity) (string, error) {
	// ssh asks for its favorite kind of key, unless it's told which ones will do.
	var kinds []string
	for _, key := range hostKeys {
		kind, _, _ := strings.Cut(key, " ")
		kinds = append(kinds, strings.Replace(kind, "ssh-rsa", "rsa-sha2-512,rsa-sha2-256", 1))
	}
	args := []string{"ssh", "-F", "/dev/null",
		"-o", "HostKeyAlgorithms=" + strings.Join(kinds, ","),
		"-o", "HostKeyAlias=circle-probe",
		"-o", "UserKnownHostsFile=/dev/null",
		"-o", `KnownHostsCommand=/usr/bin/printf "circle-probe %%s\n" "` + strings.Join(hostKeys, `" "`) + `"`,
		"-o", "StrictHostKeyChecking=yes",
		"-o", "ForwardAgent=no",
		"-o", "BatchMode=yes",
		"-o", "ConnectTimeout=8",
		"-p", strconv.Itoa(port)}
	if id.File != "" {
		args = append(args, "-o", "IdentityFile="+id.File, "-o", "IdentitiesOnly=yes")
	}
	if id.Agent != "" {
		args = append(args, "-o", "IdentityAgent="+id.Agent)
	}
	cmd := command("90", append(args, user+"@"+address, fmt.Sprintf("sh -s -- '%s' '%s'", lanHost, selfHostKey()))...)
	cmd.Stdin = strings.NewReader(probeScript)
	out, err := cmd.Output()
	return string(out), withStderr(err)
}

// peerAt finds a peer with another host key at an address.
func peerAt(c *Circle, hostKey string, port int, addresses ...string) *Peer {
	for _, p := range c.Sorted() {
		var known []string
		// One address can lead to several machines, each at a port of its own.
		own := cmp.Or(p.SSHPort, 22)
		if own == port {
			known = append(known, p.TailscaleIP, p.TailscaleDNS, p.LANHost)
		}
		if cmp.Or(p.SSHHostPort, own) == port {
			known = append(known, p.SSHHost)
		}
		if p.HostKey != hostKey && slices.ContainsFunc(known, func(k string) bool {
			return k != "" && slices.ContainsFunc(addresses, func(a string) bool { return cleanHost(a) == cleanHost(k) })
		}) {
			return p
		}
	}
	return nil
}

// pinned looks for a host key in a known_hosts file. It gives the key that's in the way,
// or that key itself when it's revoked there. With only other kinds of keys for this name
// it gives those: the machine has to prove it has one of them.
func pinned(file, name, key string) (conflict string, others []string) {
	kind := func(key string) string { return key[:strings.Index(key, " ")] }
	known := false
	for _, words := range lines(output("10", "ssh-keygen", "-F", name, "-f", expandHome(file))) {
		if words[0] == "@revoked" && len(words) >= 4 {
			if words[2]+" "+words[3] == key {
				return key, nil
			}
		} else if words[0][0] != '#' && words[0][0] != '@' && len(words) >= 3 {
			pin := words[1] + " " + words[2]
			if pin == key {
				known = true
			} else if kind(pin) == kind(key) {
				conflict = pin
			} else if validKey(pin) {
				others = append(others, pin)
			}
		}
	}
	if known {
		return "", nil
	}
	return conflict, others
}

func changedKey(name, address, pinned, scanned, advice string) error {
	return fmt.Errorf("HOST KEY CHANGED for '%s' (%s)!\n  Pinned:  %s\n  Scanned: %s\n%s", name, address, fingerprint(pinned), fingerprint(scanned), advice)
}

// finishAnyway goes on when the panel closes or someone presses Ctrl-C.
func finishAnyway() { signal.Ignore(syscall.SIGHUP, syscall.SIGINT, syscall.SIGTERM) }

func add(args []string) error {
	o, err := parseAdd(args)
	if err != nil {
		return err
	}
	settings := settingsFor(o.target)

	// Over Tailscale, the local network, or plain SSH?
	peer := Peer{Via: "ssh", Route: o.via}
	peer.SSHUser = cmp.Or(o.user, settings.user, userName())
	port := cmp.Or(o.port, settings.port, 22)
	address := cmp.Or(settings.host, o.target)
	tailscaleSSH := false
	name := o.name
	if o.via == "" || o.via == "tailscale" {
		// An alias in ~/.ssh/config means the host it points to, whatever the tailnet has by that name.
		if node := tailnet().find(address); node != nil {
			peer.Via, peer.TailscaleIP, peer.TailscaleDNS = "tailscale", node.IP(), node.DNS()
			tailscaleSSH = len(node.SSHHostKeys) > 0
			address = cmp.Or(peer.TailscaleIP, peer.TailscaleDNS, address)
			name = cmp.Or(name, sanitizeSlug(peer.TailscaleDNS))
		} else if o.via == "tailscale" {
			return fmt.Errorf("'%s' was not found in 'tailscale status --json'.", o.target)
		}
	}
	if o.via == "lan" || peer.Via == "ssh" && o.via == "" && (isLocalHost(o.target) || isLocalHost(address)) {
		peer.Via, peer.LANHost = "lan", address
	}
	// An address says nothing, and Avahi numbers hostname twins in its own way.
	nameFromHost := name == ""
	name = cmp.Or(name, sanitizeSlug(o.target))
	if !slugPattern.MatchString(name) {
		return usageError("invalid peer name '" + name + "'. Use lowercase letters, digits, '.', '_' or '-'.")
	} else if !userPattern.MatchString(peer.SSHUser) {
		return usageError("invalid SSH user '" + peer.SSHUser + "'.")
	} else if !validPort(port) {
		return usageError(fmt.Sprintf("invalid SSH port '%d'.", port))
	} else if !hostPattern.MatchString(address) {
		return usageError("invalid host address '" + address + "'.")
	}

	if err := updateSelf(o.target); err != nil {
		return err
	}
	c, err := store.read()
	if err != nil {
		return err
	}
	id := findIdentity(o.target)
	if c.Self.SSHPubkey == "" {
		return errors.New("this machine has no SSH key the others could accept.\nRun 'omarchy security ssh key' to make one, then add it again.")
	}

	// Pin its host key without asking the first time, by choice: adding a machine takes
	// one click. A key that changed after that is refused loudly.
	hostKey := scanHostKey(address, port)
	if hostKey == "" || !validKey(hostKey) {
		return fmt.Errorf("could not read SSH host key from %s:%d.", address, port)
	} else if hostKey == selfHostKey() {
		return fmt.Errorf("%s is this machine.", address)
	}
	// The host key says which machine this is. Another key at an address we know is
	// either a changed machine or a different one that took over the address.
	for known := peerAt(c, hostKey, port, address, o.target); known != nil; {
		// Hostname twins trade .local names, so it may just have moved to another one.
		moved := findLANPeer(known)
		if c, err = store.read(); err != nil {
			return err
		}
		next := peerAt(c, hostKey, port, address, o.target)
		if !moved || next != nil && next.HostKey == known.HostKey {
			return changedKey(known.Shown, address, known.HostKey, hostKey, fmt.Sprintf(
				"If '%s' was reinstalled, run 'omarchy circle remove %s' first. If this is another machine, add it by its IP address.", known.Shown, known.Shown))
		}
		known = next
	}
	// Under an alias, ssh knows a machine by just that.
	pinNames, bareNames := []string{settings.alias}, []string{}
	if settings.alias == "" {
		pinNames = []string{o.target, address}
		if port != 22 {
			bareNames = pinNames
			pinNames = []string{fmt.Sprintf("[%s]:%d", o.target, port), fmt.Sprintf("[%s]:%d", address, port)}
		}
	}
	// The keys it can prove itself with.
	accepted, pinnedAs := []string{hostKey}, ""
	for _, file := range settings.knownHosts {
		refuse := func(name, pin string) error {
			return changedKey(name, address, pin, hostKey, fmt.Sprintf(
				"%s has another key for it, or has this one revoked. If you know why it changed, run 'ssh-keygen -R \"%s\" -f \"%s\"' first.", file, name, file))
		}
		for _, name := range pinNames {
			pin, others := pinned(file, name, hostKey)
			if pin != "" {
				return refuse(name, pin)
			} else if len(others) == 0 {
				continue
			}
			if accepted[0] != hostKey {
				others = slices.DeleteFunc(others, func(pin string) bool { return !slices.Contains(accepted, pin) })
				if len(others) == 0 {
					return refuse(name, accepted[0])
				}
			}
			accepted, pinnedAs = others, name
		}
		// Whatever is at port 22 can be another machine, but a revoked key is no good anywhere.
		for _, name := range bareNames {
			if pin, _ := pinned(file, name, hostKey); pin == hostKey {
				return refuse(name, pin)
			}
		}
	}
	taken := func(c *Circle) error {
		if o.name != "" && c.NameTaken(o.name, hostKey) {
			return fmt.Errorf("another machine in your Circle is already called '%s'.", o.name)
		}
		return nil
	}
	if err := taken(c); err != nil {
		return err
	}

	// Over Tailscale it has a way back already, so there's nothing to look up.
	lanHost := ""
	if peer.Via != "tailscale" {
		lanHost = selfLANHost()
	}
	out, err := probe(peer.SSHUser, address, port, accepted, lanHost, id)
	if err != nil && strings.Contains(err.Error(), "Permission denied") {
		// It may not know the preferred key yet, but one from ~/.ssh/config.
		for _, file := range settings.keys {
			if file == id.File || file+".pub" == id.File || !readable(file) {
				continue
			}
			if another, retry := probe(peer.SSHUser, address, port, accepted, lanHost, Identity{File: file}); retry == nil {
				out, err, id = another, nil, Identity{File: file}
				break
			}
		}
	}
	if err != nil && accepted[0] != hostKey && strings.Contains(err.Error(), "Host key verification failed") {
		return changedKey(pinnedAs, address, accepted[0], hostKey, "Your known_hosts has another key for it, which it doesn't have.")
	}
	if err != nil {
		return fmt.Errorf("SSH probe to %s@%s failed:\n%w", peer.SSHUser, address, err)
	}
	theirs := parseProbe(out, port)
	// It proved to be the machine with the other key. That one says whether this key is its too.
	if accepted[0] != hostKey && theirs.hostKey != hostKey {
		return changedKey(pinnedAs, address, accepted[0], hostKey, "Your known_hosts has another key for it.")
	}
	if existing := c.Peers[hostKey]; existing != nil && o.name == "" {
		name = existing.Shown
	}
	if !theirs.hasCircle {
		return fmt.Errorf("'%s' doesn't have Omarchy Circle. Update Omarchy there, then add it again.", name)
	}
	// The host key is what the others know it by, so it has to be its own one.
	if theirs.hostKey != "" && theirs.hostKey != hostKey {
		text := fmt.Sprintf("%s:%d answers with another host key than the one '%s' has itself.", address, port, name)
		if tailscaleSSH {
			text += fmt.Sprintf("\nTailscale SSH does that. Run 'sudo tailscale set --ssh=false' on '%s' or add it by its .local name.", name)
		}
		return errors.New(text)
	}
	peer.LANHost = cmp.Or(peer.LANHost, theirs.lanHost)
	// Note its Tailscale address too, if it's on our tailnet.
	if node := tailnet().find(theirs.tailscaleIP); node != nil {
		peer.TailscaleIP, peer.TailscaleDNS = theirs.tailscaleIP, node.DNS()
		tailscaleSSH = len(node.SSHHostKeys) > 0
	}
	// Every Circle machine must reach every other, so the new machine needs a way back
	// here: a shared tailnet, or this machine's .local name on the same network.
	//
	// A machine on some other tailnet can have the same address as one on ours. Tailscale
	// SSH answers with a host key of its own, so there the address has to do.
	if peer.Via != "tailscale" && !slices.ContainsFunc(theirs.backAddresses, isOwnAddress) &&
		(peer.TailscaleIP == "" || !tailscaleSSH && scanHostKey(peer.TailscaleIP, theirs.port) != hostKey) {
		return fmt.Errorf("'%s' can't reach this machine back. Put both on the same tailnet or local network, then add it again.", name)
	}
	if tailscaleSSH {
		fmt.Fprintf(os.Stderr, "Warning: '%s' has Tailscale SSH enabled.\n", name)
		fmt.Fprintln(os.Stderr, "Tailscale SSH bypasses ~/.ssh/authorized_keys, so Circle revocation will not block Tailscale SSH logins to it.")
	}
	peer.HostKey, peer.AddedBy = hostKey, c.Self.HostKey
	if peer.SSHPubkey = cmp.Or(o.pubkey, canonicalKey(theirs.pubkey)); peer.SSHPubkey == "" {
		return fmt.Errorf("could not read an SSH public key from '%s'.\nRun 'omarchy security ssh key' on '%s' or pass --pubkey <key>.", name, name)
	}
	if peer.Via == "ssh" {
		peer.SSHHost, peer.SSHHostPort = address, port
		// Where the others can try when it has no address of its own to share.
		peer.FoundAt, peer.FoundPort = address, port
	} else {
		peer.SSHPort = port
	}
	if nameFromHost && (strings.Contains(o.target, ":") || regexp.MustCompile(`^[0-9.]+$`).MatchString(o.target) ||
		strings.HasSuffix(o.target, ".local") && regexp.MustCompile(`-[0-9]+$`).ReplaceAllString(name, "") == sanitizeSlug(theirs.hostname)) {
		if host := sanitizeSlug(theirs.hostname); slugPattern.MatchString(host) {
			name = host
		}
	}

	itsRemoval, ourRemoval := c.Removed[hostKey], c.Removed[c.Self.HostKey]
	// Before it's added and let in, and without the lock, since it can ask for a password.
	if err := startSSHServer(name); err != nil {
		return err
	}
	// From here on it's added.
	finishAnyway()

	var selfName string
	_, err = store.change(func(c *Circle) error {
		selfName = c.Self.Name
		// Another command can have finished in the meantime.
		if err := taken(c); err != nil {
			return err
		} else if c.Removed[hostKey] > itsRemoval || c.Removed[c.Self.HostKey] > ourRemoval {
			return fmt.Errorf("'%s' or this machine was removed in the meantime. Add it again if you still want it.", name)
		}
		known := c.Peers[hostKey]
		if known != nil && known.SSHPubkey != "" && known.SSHPubkey != peer.SSHPubkey {
			return fmt.Errorf("SSH public key for '%s' changed.\nRefusing to authorize the new key automatically. Verify the machine and run 'omarchy circle remove %s' first.", known.Shown, known.Shown)
		}
		peer.Name, peer.NamedAt = name, max(now(), theirs.circle.NamedAt+1)
		if known == nil {
			// A machine that's in a Circle already keeps the name it has there, unless it's taken here.
			if o.name == "" && theirs.circle.Joined && slugPattern.MatchString(theirs.circle.Name) {
				if peer.Name = theirs.circle.Name; !c.NameTaken(peer.Name, hostKey) {
					peer.NamedAt = theirs.circle.NamedAt
				}
			}
			peer.Name = c.FreeName(peer.Name, hostKey)
		} else if o.name == "" || o.name == known.Name {
			peer.Name, peer.NamedAt = known.Name, known.NamedAt
		} else {
			peer.NamedAt = max(peer.NamedAt, known.NamedAt+1)
		}

		// Record its own identity only when it isn't the one for all of them.
		if id.File != c.Self.IdentityFile {
			peer.IdentityFile = id.File
		}
		if agent := cmp.Or(id.Agent, "SSH_AUTH_SOCK"); agent != cmp.Or(c.Self.IdentityAgent, "SSH_AUTH_SOCK") {
			peer.IdentityAgent = agent
		}
		// Whoever left or was removed can be in a Circle again from here on. The other machine
		// can know that this one was removed, or that it's out itself, before we do.
		if out := max(theirs.removed, c.Removed[c.Self.HostKey]); out > 0 {
			c.Self.AddedAt = max(c.Self.AddedAt, out+1)
		}
		delete(c.Removed, c.Self.HostKey)
		if at, out := c.Removed[hostKey]; out {
			peer.AddedAt = at + 1
		}
		if theirs.circle.Out != nil {
			peer.AddedAt = max(peer.AddedAt, *theirs.circle.Out+1)
		}
		c.put(peer)
		return nil
	})
	if err != nil {
		return err
	}

	reached, _ := refresh(true, hostKey)
	if c, err = store.read(); err != nil {
		return err
	}
	added := c.Peers[hostKey]
	if added == nil {
		return errors.New("the machine was removed again while it was being added.")
	}
	if !isAuthorized(added.Shown, added.SSHPubkey) {
		return fmt.Errorf("%s is in your Circle, but it can't connect back here because its key couldn't be saved.\nCheck that ~/.ssh/authorized_keys can be written, then run 'omarchy circle refresh'.", added.Shown)
	}
	note := ""
	if added.Via == "lan" {
		note = " · LAN only"
	}
	fmt.Printf("Added %s to Circle (%s · %s%s)\n  Host key:    %s\n", added.Shown, added.Via, added.Address(), note, fingerprint(hostKey))
	if c.Self.Name != selfName {
		fmt.Printf("  '%s' was taken in that Circle, so this machine is now called %s.\n", selfName, c.Self.Name)
	}
	if !reached {
		fmt.Fprintf(os.Stderr, "Warning: couldn't share your Circle with %s yet, so it can't connect back. This is tried again every few minutes.\n", added.Shown)
	}
	return nil
}

// put has a machine as it was just found. Its own details win over what we saw from here,
// so updated_at stays as it was.
func (c *Circle) put(found Peer) {
	p := c.Peers[found.HostKey]
	if p == nil {
		found.Shared = map[string]json.RawMessage{}
		c.Peers[found.HostKey] = &found
		return
	}
	found.UpdatedAt, found.Shared = p.UpdatedAt, p.Shared
	found.AddedAt = max(found.AddedAt, p.AddedAt)
	found.LANHost = cmp.Or(found.LANHost, p.LANHost)
	found.TailscaleIP = cmp.Or(found.TailscaleIP, p.TailscaleIP)
	found.TailscaleDNS = cmp.Or(found.TailscaleDNS, p.TailscaleDNS)
	found.SSHPort = cmp.Or(found.SSHPort, p.SSHPort)
	if found.FoundAt == "" {
		found.FoundAt, found.FoundPort = p.FoundAt, p.FoundPort
	}
	// On the LAN by choice, so an address it was added with before must not win.
	if found.SSHHost == "" && found.Via != "lan" {
		found.SSHHost, found.SSHHostPort = p.SSHHost, p.SSHHostPort
	}
	*p = found
}

func isOwnAddress(address string) bool {
	return slices.Contains(ownAddresses(), address)
}

func ownAddresses() []string {
	var links []struct {
		AddrInfo []struct {
			Local string
			Scope string
		} `json:"addr_info"`
	}
	json.Unmarshal([]byte(output("5", "ip", "-json", "addr", "show")), &links)
	var all []string
	for _, link := range links {
		for _, a := range link.AddrInfo {
			if ip := net.ParseIP(a.Local); ip != nil && !ip.IsLoopback() && a.Scope != "host" {
				all = append(all, a.Local)
			}
		}
	}
	return all
}

// startSSHServer turns on the SSH server here if it's off, so the new machine can connect
// back.
func startSSHServer(name string) error {
	if os.Getenv("OMARCHY_CIRCLE_NO_SSHD_CHECK") != "" || command("10", "systemctl", "is-active", "--quiet", "sshd.service").Run() == nil {
		return nil
	}
	// It can ask for a password, so it gets the terminal.
	setup := exec.Command(helper("omarchy-security-sshd"), "--no-key")
	setup.Stdin, setup.Stdout, setup.Stderr = os.Stdin, os.Stdout, os.Stderr
	if setup.Run() != nil {
		return fmt.Errorf("failed to enable local SSH server; run 'omarchy security sshd' so %s can connect back.", name)
	}
	return nil
}
