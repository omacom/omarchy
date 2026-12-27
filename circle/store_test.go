package main

import (
	"encoding/json"
	"fmt"
	"net"
	"os"
	"os/exec"
	"strconv"
	"strings"
	"sync"
	"testing"
	"time"
)

// useCircle has the commands work on a Circle with one other machine in a folder of its own.
func useCircle(t *testing.T) {
	dir := t.TempDir()
	oldStore, oldHome, oldRuntime, oldKeys, oldPath := store, home, runtimeDir, authorizedKeys, omarchyPath
	t.Cleanup(func() {
		store, home, runtimeDir, authorizedKeys, omarchyPath = oldStore, oldHome, oldRuntime, oldKeys, oldPath
	})
	home, runtimeDir, authorizedKeys, omarchyPath = dir, dir+"/run", dir+"/authorized_keys", dir
	store = &Store{dir + "/circle.json", dir + "/c/ssh_config", dir + "/c/known_hosts", dir + "/ssh/circle.conf", dir + "/c/lock", dir + "/farewell"}
	t.Setenv("HOME", dir)
	t.Setenv("OMARCHY_CIRCLE_HOST_KEY_DIR", dir)
	os.WriteFile(dir+"/ssh_host_ed25519_key.pub", []byte(key(0)+"\n"), 0o600)
	t.Setenv("OMARCHY_CIRCLE_NO_TIMER", "1")
	t.Setenv("OMARCHY_CIRCLE_NO_SHELL_NOTIFY", "1")
	t.Setenv("OMARCHY_CIRCLE_NO_NOTIFY", "1")
	c := newCircle(0, "me")
	c.Peers[key(1)] = &Peer{Member: Member{HostKey: key(1), Name: "desk", SSHUser: "dhh"}, Shown: "desk"}
	if err := store.save(c); err != nil {
		t.Fatal(err)
	}
}

func peerCount(t *testing.T) int {
	c, err := store.read()
	if err != nil {
		t.Fatal(err)
	}
	return len(c.Peers)
}

func TestSocketFolderIsBackAfterRestart(t *testing.T) {
	useCircle(t)
	if run("ensure", nil) != nil || !exists(runtimeDir) {
		t.Fatal("ssh has nowhere to put its sockets")
	}
}

func TestLeavingNeedsWhatItTakesToTellTheOthers(t *testing.T) {
	useCircle(t)
	// circle.json can't be written there.
	os.MkdirAll(store.farewell+"/circle.json/x", 0o700)
	if leave(nil) == nil || exists(store.farewell+"/left_at") {
		t.Fatal("a leave that failed goes on later")
	}
	if peerCount(t) != 1 {
		t.Fatal("a leave that failed lets go of the others")
	}
}

func TestBrokenFarewellIsNoLeave(t *testing.T) {
	for _, leftAt := range []string{"", "garbage", "9"} { // the last one has no circle.json with it
		useCircle(t)
		os.MkdirAll(store.farewell, 0o700)
		os.WriteFile(store.farewell+"/left_at", []byte(leftAt), 0o600)
		sayFarewell()
		if peerCount(t) != 1 {
			t.Fatalf("a farewell of %q makes this machine leave", leftAt)
		}
	}
}

// useSSH has ssh do what a script says. $peer is the machine it's for.
func useSSH(t *testing.T, script string) {
	bin := t.TempDir()
	os.WriteFile(bin+"/ssh", []byte("#!/bin/sh\npeer=$(expr \"$*\" : '.*ControlPath=none \\([^ ]*\\)')\n"+script), 0o755)
	t.Setenv("PATH", bin+":/usr/bin")
	// Neither of these may ask this computer's.
	for _, name := range []string{"tailscale", "avahi-browse", "ssh-add"} {
		os.WriteFile(bin+"/"+name, []byte("#!/bin/sh\nexit 1\n"), 0o755)
	}
}

func addDesk(t *testing.T, n int, name string) {
	if err := store.edit(func(c *Circle) {
		c.Self.AddedAt = max(now(), c.Removed[c.Self.HostKey]+1)
		c.Peers[key(n)] = &Peer{Member: Member{HostKey: key(n), Name: name, SSHUser: "dhh"}, Shown: name, SSHHost: "192.0.2.1"}
	}); err != nil {
		t.Fatal(err)
	}
}

func untold(t *testing.T) string {
	c, err := copyStore(store.farewell).load()
	if err != nil {
		return ""
	}
	var names []string
	for _, p := range c.Sorted() {
		names = append(names, p.Shown)
	}
	return strings.Join(names, " ")
}

func TestLeavingAgainStillTellsTheFirstOnes(t *testing.T) {
	useCircle(t)
	useSSH(t, "exit 255\n")
	leave(nil)
	addDesk(t, 2, "desk") // another machine with the same name
	leave(nil)
	if got := untold(t); got != "desk desk-2" {
		t.Fatalf("it still has to tell %q", got)
	}
	useSSH(t, "exit 0\n")
	sayFarewell()
	if exists(store.farewell) {
		t.Fatal("it goes on telling them once they all know")
	}
}

func TestOldFarewellKeepsOutOfANewerOne(t *testing.T) {
	useCircle(t)
	useSSH(t, "exit 255\n")
	leave(nil)
	// This machine leaves another Circle while the first one is being told.
	useSSH(t, "echo 9999999999 >$HOME/farewell/left_at\n")
	sayFarewell()
	if !exists(store.farewell + "/left_at") {
		t.Fatal("the newer farewell is gone")
	}
}

func TestDeniedWithoutAKeyIsNotHeard(t *testing.T) {
	useCircle(t)
	addDesk(t, 2, "attic")
	useSSH(t, "[ $peer = desk ] || { echo 'Permission denied (publickey).' >&2; exit 255; }\n")
	leave(nil)
	if got := untold(t); got != "attic" {
		t.Fatalf("its agent was locked, and it still has to tell %q", got)
	}
}

func TestSharedMachineIsNotOneOfYours(t *testing.T) {
	mine, theirs := &Node{HostName: "a", DNSName: "box.mine.ts.net."}, &Node{HostName: "b", DNSName: "box.other.ts.net."}
	third := &Node{HostName: "box", DNSName: "box.third.ts.net."}
	net := &Tailnet{Self: Node{DNSName: "me.mine.ts.net."}}
	for range 20 {
		net.Peer = map[string]*Node{"1": theirs, "2": mine, "3": third}
		if net.find("box") != mine {
			t.Fatal("a name on this tailnet can mean a shared machine")
		}
		net.Peer = map[string]*Node{"1": theirs, "3": third}
		if net.find("box") != nil {
			t.Fatal("it guesses between two shared machines")
		}
	}
	net.Peer = map[string]*Node{"1": theirs}
	if net.find("box") != theirs {
		t.Fatal("the only machine with the name isn't found")
	}
}

func TestEveryoneHearsWhoJoined(t *testing.T) {
	useCircle(t)
	useSSH(t, "exit 1")
	bin, _, _ := strings.Cut(os.Getenv("PATH"), ":")
	said := bin + "/said"
	os.WriteFile(bin+"/omarchy-i18n", []byte("#!/bin/sh\necho \"$*\"\n"), 0o755)
	// These keys are made up.
	os.WriteFile(bin+"/ssh-keygen", []byte("#!/bin/sh\necho 256 SHA256:x\n"), 0o755)
	send := "#!/bin/sh\necho \"$*\" >>" + said + "\n"
	os.WriteFile(bin+"/omarchy-notification-send", []byte(send), 0o755)
	t.Setenv("OMARCHY_CIRCLE_NO_NOTIFY", "")
	hear := func(from int, members ...Member) string {
		os.Remove(said)
		raw, _ := json.Marshal(Roster{2, key(from), members, map[string]Stamp{}})
		if _, err := merge(raw, ""); err != nil {
			t.Fatal(err)
		}
		text, _ := os.ReadFile(said)
		return string(text)
	}
	desk := Member{HostKey: key(1), Name: "desk", SSHUser: "dhh"}
	attic := Member{HostKey: key(2), Name: "attic", SSHUser: "dhh"}
	cellar := Member{HostKey: key(3), Name: "cellar", SSHUser: "dhh", AddedBy: key(1)}

	// It was the desk that added it, whoever brings the news.
	if text := hear(2, desk, cellar); !strings.Contains(text, "circle.joinedBy desk") || !strings.Contains(text, "circle.joined cellar") {
		t.Fatalf("nobody hears about the new machine: %q", text)
	}
	if text := hear(1, desk, cellar); text != "" {
		t.Fatalf("machines that were here join again: %q", text)
	}

	// Nobody is logged in when the attic joins.
	os.WriteFile(bin+"/omarchy-notification-send", []byte("#!/bin/sh\nexit 1\n"), 0o755)
	hear(1, desk, cellar, attic)
	os.WriteFile(bin+"/omarchy-notification-send", []byte(send), 0o755)
	if text := hear(1, desk, cellar, attic); !strings.Contains(text, "circle.joined attic") {
		t.Fatalf("whoever logs in later never hears about it: %q", text)
	}

	// Each is told with the one that added it, and only once when the session ends halfway.
	shed := Member{HostKey: key(4), Name: "shed", SSHUser: "dhh", AddedBy: key(1)}
	barn := Member{HostKey: key(5), Name: "barn", SSHUser: "dhh", AddedBy: key(3)}
	os.WriteFile(bin+"/omarchy-notification-send", []byte("#!/bin/sh\n[ ! -e "+said+" ] || exit 1\n"+send), 0o755)
	text := hear(1, desk, cellar, attic, shed, barn)
	os.WriteFile(bin+"/omarchy-notification-send", []byte(send), 0o755)
	text += hear(1, desk, cellar, attic, shed, barn)
	if strings.Count(text, "\n") != 2 || !strings.Contains(text, "circle.joinedBy desk circle.joined shed --exec") ||
		!strings.Contains(text, "circle.joinedBy cellar circle.joined barn --exec") {
		t.Fatalf("each machine isn't told once with the one that added it: %q", text)
	}

	// The desk added this machine, which hears it from the cellar. Then the barn joins too.
	me := Member{HostKey: key(0), Name: "me", SSHUser: "dhh", AddedBy: key(1)}
	store.edit(func(c *Circle) { c.Peers = map[string]*Peer{} })
	os.WriteFile(bin+"/omarchy-notification-send", []byte("#!/bin/sh\nexit 1\n"), 0o755)
	hear(3, desk, cellar, me)
	os.WriteFile(bin+"/omarchy-notification-send", []byte(send), 0o755)
	if text := hear(1, desk, cellar, barn); strings.Count(text, "\n") != 2 || !strings.Contains(text, "circle.joinedBy desk circle.joinedHere") || !strings.Contains(text, "circle.joined barn") {
		t.Fatalf("a machine that joined later is left out: %q", text)
	}

	store.edit(func(c *Circle) { c.Peers = map[string]*Peer{} })
	if text := hear(1, desk, cellar); !strings.Contains(text, "circle.joinedHere") || !strings.Contains(text, "circle.joinedBy desk") {
		t.Fatalf("the machine that joined doesn't say so: %q", text)
	}

	// Two refreshes at once say it once, and leave a file that's still being written alone.
	os.WriteFile(bin+"/omarchy-notification-send", []byte(send+"sleep 0.2\n"), 0o755)
	os.Remove(said)
	toAnnounce(key(3), key(1))
	half := joinedDir() + "/half.new"
	os.WriteFile(half, nil, 0o600)
	var both sync.WaitGroup
	both.Go(announce)
	both.Go(announce)
	both.Wait()
	if text, _ := os.ReadFile(said); strings.Count(string(text), "\n") != 1 {
		t.Fatalf("two refreshes don't say it once: %q", text)
	}
	if !exists(half) {
		t.Fatal("a file that was still being written is gone")
	}
}

// The machine that joined can be the first to tell the others, so it has to know who added it.
func TestNewMachineKnowsWhoAddedIt(t *testing.T) {
	desk, attic := newCircle(1, "desk"), newCircle(2, "attic")
	desk.Self.AddedAt = 1
	desk.Peers[key(2)] = &Peer{Member: Member{HostKey: key(2), Name: "attic", SSHUser: "dhh", AddedAt: 1, AddedBy: key(1)}}
	send(t, desk, attic)
	for _, m := range attic.Roster().Members {
		if m.HostKey == key(2) && m.AddedBy != key(1) {
			t.Fatalf("it says it was added by %q", m.AddedBy)
		}
	}
}

func TestProbeWantsTheRightHostKey(t *testing.T) {
	sshd, err := exec.LookPath("sshd")
	if err != nil && os.Getenv("CI") == "" {
		t.Skip("no sshd")
	} else if err != nil {
		t.Fatal(err)
	}
	useCircle(t)
	dir := t.TempDir()
	keys := map[string]string{}
	for _, kind := range []string{"ed25519", "rsa", "ecdsa"} {
		file := dir + "/" + kind
		if out, err := exec.Command("ssh-keygen", "-q", "-t", kind, "-N", "", "-f", file).CombinedOutput(); err != nil {
			t.Fatal(string(out))
		}
		pub, _ := os.ReadFile(file + ".pub")
		keys[kind] = strings.Join(strings.Fields(string(pub))[:2], " ")
	}
	free, err := net.Listen("tcp", "127.0.0.1:0")
	if err != nil {
		t.Fatal(err)
	}
	port := free.Addr().(*net.TCPAddr).Port
	free.Close()
	// It has two of the keys, and lets nobody in, which it only says once ssh trusts it.
	server := exec.Command(sshd, "-D", "-f", "/dev/null", "-o", "ListenAddress=127.0.0.1", "-p", strconv.Itoa(port),
		"-h", dir+"/ed25519", "-h", dir+"/rsa", "-o", "PidFile=none", "-o", "PerSourcePenalties=no", "-o", "AuthorizedKeysFile=none", "-o", "PasswordAuthentication=no", "-o", "KbdInteractiveAuthentication=no")
	if err := server.Start(); err != nil {
		t.Fatal(err)
	}
	t.Cleanup(func() { server.Process.Kill(); server.Wait() })
	for range 50 {
		if c, err := net.Dial("tcp", fmt.Sprintf("127.0.0.1:%d", port)); err == nil {
			c.Close()
			break
		}
		time.Sleep(100 * time.Millisecond)
	}
	ask := func(hostKeys ...string) string {
		_, err := probe("nobody", "127.0.0.1", port, hostKeys, "", Identity{})
		return fmt.Sprint(err)
	}
	for _, trusted := range [][]string{{keys["ed25519"]}, {keys["rsa"]}, {keys["ecdsa"], keys["rsa"]}} {
		if err := ask(trusted...); !strings.Contains(err, "Permission denied") {
			t.Errorf("a machine with the right host key isn't trusted: %s", err)
		}
	}
	if out, err := exec.Command("ssh-keygen", "-q", "-t", "ed25519", "-N", "", "-f", dir+"/other").CombinedOutput(); err != nil {
		t.Fatal(string(out))
	}
	pub, _ := os.ReadFile(dir + "/other.pub")
	if err := ask(strings.Join(strings.Fields(string(pub))[:2], " ")); !strings.Contains(err, "Host key verification failed") {
		t.Errorf("a machine with another host key is trusted: %s", err)
	}
	if err := ask(keys["ecdsa"]); !strings.Contains(err, "no matching host key type") {
		t.Errorf("a machine without that kind of host key is trusted: %s", err)
	}
}
