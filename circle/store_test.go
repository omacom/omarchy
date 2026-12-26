package main

import (
	"os"
	"testing"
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
