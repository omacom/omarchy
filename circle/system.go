package main

import (
	"bytes"
	"cmp"
	"encoding/json"
	"errors"
	"os"
	"os/exec"
	"os/user"
	"path/filepath"
	"regexp"
	"slices"
	"strconv"
	"strings"
	"sync"
	"time"
)

var (
	home        = os.Getenv("HOME")
	omarchyPath = os.Getenv("OMARCHY_PATH")
	runtimeRoot = os.Getenv("XDG_RUNTIME_DIR")
	// For sockets and temporary files.
	runtimeDir = filepath.Join(cmp.Or(runtimeRoot,
		filepath.Join(cmp.Or(os.Getenv("XDG_STATE_HOME"), home+"/.local/state"), "omarchy/circle-runtime")), "omarchy-circle")
	authorizedKeys = home + "/.ssh/authorized_keys"
)

func userName() string {
	if name := os.Getenv("USER"); name != "" {
		return name
	}
	if u, err := user.Current(); err == nil {
		return u.Username
	}
	return ""
}

func hostname() string {
	name, _ := os.Hostname()
	return name
}

func readable(path string) bool {
	f, err := os.Open(path)
	if err == nil {
		f.Close()
	}
	return err == nil
}

func exists(path string) bool {
	_, err := os.Stat(path)
	return err == nil
}

func isSocket(path string) bool {
	info, err := os.Stat(path)
	return err == nil && info.Mode()&os.ModeSocket != 0
}

func expandHome(path string) string {
	if strings.HasPrefix(path, "~") {
		return home + path[1:]
	}
	return path
}

// command limits how long a program runs, in seconds. timeout also stops what the program
// started itself.
func command(limit string, args ...string) *exec.Cmd {
	args = append([]string{"-k", "5", limit}, args...)
	return exec.Command("timeout", args...)
}

// output is what a program prints, with whatever came before it failed or ran out of time.
func output(limit string, args ...string) string {
	out, _ := command(limit, args...).Output()
	return string(out)
}

func helper(name string) string { return filepath.Join(omarchyPath, "bin", name) }

// writeFile replaces a file in one step, and only when it's different.
func writeFile(path string, data []byte) error {
	if old, err := os.ReadFile(path); err == nil && bytes.Equal(old, data) {
		return os.Chmod(path, 0o600)
	}
	// Always the same name, so one left by a crash is used again instead of adding up.
	tmp, err := os.OpenFile(path+".new", os.O_CREATE|os.O_WRONLY|os.O_TRUNC, 0o600)
	if err != nil {
		return err
	}
	_, err = tmp.Write(data)
	if err := errors.Join(err, tmp.Sync(), tmp.Close()); err != nil {
		return err
	}
	return os.Rename(tmp.Name(), path)
}

// lines gives the words of each line.
func lines(text string) [][]string {
	var all [][]string
	for line := range strings.Lines(text) {
		if words := strings.Fields(line); len(words) > 0 {
			all = append(all, words)
		}
	}
	return all
}

// --- SSH keys ---

// canonicalKey is a public key as type and key, or nothing when OpenSSH can't read it.
func canonicalKey(raw string) string {
	raw = strings.TrimRight(raw, "\r\n")
	words := strings.Fields(raw)
	if len(words) < 2 || strings.ContainsAny(raw, "\r\n") {
		return ""
	}
	key := words[0] + " " + words[1]
	if !validKey(key) {
		return ""
	}
	return key
}

func validKey(key string) bool {
	return pubkeyPattern.MatchString(key) && fingerprint(key) != ""
}

func fingerprint(key string) string {
	cmd := command("10", "ssh-keygen", "-lf", "/dev/stdin")
	cmd.Stdin = strings.NewReader(key + "\n")
	out, err := cmd.Output()
	if words := strings.Fields(string(out)); err == nil && len(words) > 1 {
		return words[1]
	}
	return ""
}

func scanKeys(limit, types, host string, port int) []string {
	var keys []string
	for _, words := range lines(output("15", "ssh-keyscan", "-T", limit, "-p", strconv.Itoa(port), "-t", types, host)) {
		if len(words) >= 3 && words[0][0] != '#' {
			keys = append(keys, words[1]+" "+words[2])
		}
	}
	return keys
}

// scanHostKey reads a machine's SSH host key without connecting to an account on it.
func scanHostKey(host string, port int) string {
	start := time.Now()
	for _, types := range []string{"ed25519", "ecdsa,rsa"} {
		if keys := scanKeys("5", types, host, port); len(keys) > 0 {
			return keys[0]
		}
		// One that didn't answer at all won't answer about other kinds of keys either.
		if time.Since(start) >= 4*time.Second {
			break
		}
	}
	return ""
}

// selfHostKey is this machine's own, which is who it is to the others.
func selfHostKey() string {
	dir := cmp.Or(os.Getenv("OMARCHY_CIRCLE_HOST_KEY_DIR"), "/etc/ssh")
	for _, kind := range []string{"ed25519", "ecdsa", "rsa"} {
		raw, _ := os.ReadFile(dir + "/ssh_host_" + kind + "_key.pub")
		if words := strings.Fields(string(raw)); len(words) >= 2 && pubkeyPattern.MatchString(words[0]+" "+words[1]) {
			return words[0] + " " + words[1]
		}
	}
	return ""
}

// selfPort is where sshd listens here, or 0 when its settings can't be read.
func selfPort() int {
	for _, words := range lines(output("10", "sshd", "-G")) {
		if strings.EqualFold(words[0], "port") && len(words) > 1 {
			if port, _ := strconv.Atoi(words[1]); validPort(port) {
				return port
			}
			break
		}
	}
	return 0
}

// setting is a line of `ssh -G`: what ~/.ssh/config makes of a host.
type setting struct{ key, value string }

func sshSettings(args ...string) []setting {
	out, err := command("10", append([]string{"ssh"}, args...)...).Output()
	if err != nil {
		return nil
	}
	var all []setting
	for line := range strings.Lines(string(out)) {
		key, value, _ := strings.Cut(strings.TrimRight(line, "\n"), " ")
		all = append(all, setting{key, value})
	}
	return all
}

// Identity is an SSH key of this machine and how to use it.
type Identity struct{ Pubkey, File, Agent string }

// identityKey is the public key for an identity file. A private key works without its
// .pub file, so it's read from the private key when that's all there is.
func identityKey(file string) string {
	if !strings.HasSuffix(file, ".pub") {
		if !readable(file + ".pub") {
			if !readable(file) {
				return ""
			}
			return canonicalKey(output("10", "ssh-keygen", "-y", "-P", "", "-f", file))
		}
		file += ".pub"
	}
	raw, _ := os.ReadFile(file)
	return canonicalKey(string(raw))
}

// privateFile is the private key next to a public one, unless only an agent has that.
func privateFile(file string) string {
	if private := strings.TrimSuffix(file, ".pub"); readable(private) {
		return private
	}
	return file
}

// canSign says whether this machine can use a key right now, by itself or with its agent.
func (id Identity) canSign() bool {
	if id.Pubkey == "" {
		return false
	}
	if !strings.HasSuffix(id.File, ".pub") && canonicalKey(output("10", "ssh-keygen", "-y", "-P", "", "-f", id.File)) == id.Pubkey {
		return true
	}
	list := command("10", "ssh-add", "-L")
	if id.Agent != "" && id.Agent != "SSH_AUTH_SOCK" {
		list.Env = append(os.Environ(), "SSH_AUTH_SOCK="+id.Agent)
	}
	keys, _ := list.Output()
	return slices.ContainsFunc(strings.Split(string(keys), "\n"), func(key string) bool { return canonicalKey(key) == id.Pubkey })
}

// findIdentity picks the SSH key for Circle connections. A host finds the key that's set
// up for just that host in ~/.ssh/config.
func findIdentity(host string) Identity {
	// A key in the TPM can't be copied, so it goes first.
	tpm := home + "/.ssh/id_tpm.pub"
	if readable(tpm) {
		if key := identityKey(tpm); key != "" {
			id := Identity{Pubkey: key, File: tpm}
			if socket := runtimeRoot + "/ssh-tpm-agent.sock"; runtimeRoot != "" && isSocket(socket) {
				id.Agent = socket
			}
			return id
		}
	}

	if host != "" {
		identity := func(settings []setting) []setting {
			return slices.DeleteFunc(slices.Clone(settings), func(s setting) bool { return s.key != "identityfile" && s.key != "identityagent" })
		}
		settings := identity(sshSettings("-G", host))
		// ssh names its default keys too. Those say nothing about this host, unless an agent has them.
		defaults := len(settings) > 0 && slices.Equal(settings, identity(sshSettings("-F", "none", "-G", host)))
		var id Identity
		for _, s := range settings {
			if s.key == "identityagent" {
				if id.Agent == "" && s.value != "none" && s.value != "SSH_AUTH_SOCK" {
					id.Agent = expandHome(s.value)
				}
			} else if id.File == "" && !defaults {
				if file := expandHome(s.value); readable(file+".pub") || identityKey(file) != "" {
					id.File = file
				}
			}
		}
		if id.File != "" {
			if id.Pubkey = identityKey(id.File); id.Pubkey != "" {
				if !readable(id.File) {
					id.File += ".pub"
				}
				return id
			}
		}
	}

	others, _ := filepath.Glob(home + "/.ssh/id_*")
	for _, file := range append([]string{home + "/.ssh/id_ed25519"}, others...) {
		if key := identityKey(file); key != "" {
			return Identity{Pubkey: key, File: privateFile(file)}
		}
	}
	return Identity{}
}

// --- Tailscale ---

type Node struct {
	HostName     string
	DNSName      string
	TailscaleIPs []string
	Online       bool
	OS           string
	ShareeNode   bool
	SSHHostKeys  []string `json:"sshHostKeys"`
}

func (n *Node) DNS() string { return cleanHost(n.DNSName) }

func (n *Node) IP() string {
	for _, ip := range n.TailscaleIPs {
		if !strings.Contains(ip, ":") {
			return ip
		}
	}
	if len(n.TailscaleIPs) > 0 {
		return n.TailscaleIPs[0]
	}
	return ""
}

type Tailnet struct {
	BackendState string
	Self         Node
	Peer         map[string]*Node
}

// tailnet is what Tailscale says, or nil while it's off. Asked once, since a stopped one
// takes many seconds to say so.
var tailnet = sync.OnceValue(func() *Tailnet {
	var net Tailnet
	if json.Unmarshal([]byte(output("2", "tailscale", "status", "--json")), &net) != nil || cmp.Or(net.BackendState, "Running") != "Running" {
		return nil
	}
	return &net
})

func (t *Tailnet) online(address string) bool {
	if t != nil && address != "" {
		for _, node := range t.Peer {
			if node.Online && (slices.Contains(node.TailscaleIPs, address) || node.DNS() == address) {
				return true
			}
		}
	}
	return false
}

// find looks for a machine by address, DNS name, MagicDNS name, or hostname. Several
// machines can have one hostname, or one MagicDNS name when some are shared from another
// tailnet. That only counts when it's the only one, or for MagicDNS, the one on this tailnet.
func (t *Tailnet) find(query string) *Node {
	query = cleanHost(query)
	if t == nil || query == "" {
		return nil
	}
	var own, shared, named []*Node
	_, tailnet, _ := strings.Cut(t.Self.DNS(), ".")
	for _, node := range t.Peer {
		dns := node.DNS()
		first, rest, _ := strings.Cut(dns, ".")
		if dns == query || slices.Contains(node.TailscaleIPs, query) {
			return node
		} else if first == query && rest == tailnet {
			own = append(own, node)
		} else if first == query {
			shared = append(shared, node)
		} else if strings.EqualFold(node.HostName, query) {
			named = append(named, node)
		}
	}
	for _, found := range [][]*Node{own, shared, named} {
		if len(found) == 1 {
			return found[0]
		} else if len(found) > 1 {
			break
		}
	}
	return nil
}

// --- Local network ---

func cleanHost(host string) string {
	return strings.TrimSuffix(strings.ToLower(strings.TrimSpace(host)), ".")
}

var localPattern = regexp.MustCompile(`\.local$|^10\.|^192\.168\.|^172\.(1[6-9]|2[0-9]|3[01])\.|^169\.254\.|^fe80:`)

func isLocalHost(host string) bool { return localPattern.MatchString(cleanHost(host)) }

// selfLANHost is the .local name this machine answers to on its local network, if Avahi
// is running. Avahi picks another name when a second machine there has the same hostname.
func selfLANHost() string {
	if !isSocket(cmp.Or(os.Getenv("OMARCHY_CIRCLE_AVAHI_SOCKET"), "/run/avahi-daemon/socket")) {
		return ""
	}
	out := output("3", "busctl", "--system", "--auto-start=no", "call", "org.freedesktop.Avahi", "/", "org.freedesktop.Avahi.Server", "GetHostNameFqdn")
	name := strings.TrimSuffix(strings.TrimPrefix(strings.TrimSpace(out), `s "`), `"`)
	if name = strings.ToLower(cmp.Or(name, hostname()+".local")); hostPattern.MatchString(name) {
		return name
	}
	return ""
}

type announced struct {
	iface, protocol, host, ip string
	port                      int
}

// browse listens for machines that announce SSH on the local network.
func browse(limit string) []announced {
	var all []announced
	for line := range strings.Lines(output(limit, "avahi-browse", "-rtkp", "_ssh._tcp")) {
		if f := strings.Split(strings.TrimSpace(line), ";"); f[0] == "=" && len(f) >= 9 {
			port, _ := strconv.Atoi(f[8])
			all = append(all, announced{f[1], f[2], cleanHost(f[6]), f[7], port})
		}
	}
	return all
}
