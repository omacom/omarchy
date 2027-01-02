// Command omarchy-passkeys-presence-core watches physical /dev/input keyboards
// under a dedicated UID and serves a constrained presence-check IPC socket.
// It holds no access to TPM, UHID, CTAP state, or networking.
package main

import (
	"context"
	"flag"
	"fmt"
	"log"
	"os"
	"os/signal"
	"os/user"
	"strconv"
	"strings"
	"syscall"

	"golang.org/x/sys/unix"

	"omarchy-passkeys-presence/internal/presence"
)

var Version = "dev"

func main() {
	socketPath := flag.String("socket", presence.DefaultSocketPath, "AF_UNIX socket path when not socket-activated")
	daemonUser := flag.String("daemon-user", "", "peer user name allowed to query presence (alongside root)")
	allowUID := flag.Int("allow-uid", -1, "peer UID allowed to query presence (overrides --daemon-user)")
	socketMode := flag.String("socket-mode", "0660", "octal permissions for bound socket")
	sysDir := flag.String("sys-dir", "/sys/class/input", "sysfs input class path")
	devDir := flag.String("dev-dir", "/dev/input", "evdev device directory")
	showVersion := flag.Bool("version", false, "print version and exit")
	flag.Parse()

	if *showVersion {
		fmt.Println(Version)
		return
	}

	unix.Umask(0o077)
	_ = unix.Prctl(unix.PR_SET_DUMPABLE, 0, 0, 0, 0)

	uid, gid, err := resolvePeerIdentity(*allowUID, *daemonUser)
	if err != nil {
		log.Fatalf("resolve peer identity: %v", err)
	}
	modeVal, err := strconv.ParseUint(*socketMode, 8, 32)
	if err != nil {
		log.Fatalf("invalid --socket-mode %q: %v", *socketMode, err)
	}

	listenFD, activated, err := presence.ListenFD()
	if err != nil {
		log.Fatalf("socket activation: %v", err)
	}
	if !activated {
		listenFD, err = presence.ListenBound(*socketPath, os.FileMode(modeVal), gid)
		if err != nil {
			log.Fatalf("listen: %v", err)
		}
		defer os.Remove(*socketPath)
	}
	defer unix.Close(listenFD)

	sdNotifyReady()

	ctx, stop := signal.NotifyContext(context.Background(), os.Interrupt, syscall.SIGTERM)
	defer stop()

	srv := &presence.Server{
		SysDir:     *sysDir,
		DevDir:     *devDir,
		AllowedUID: uid,
	}
	if err := srv.Serve(ctx, listenFD); err != nil {
		log.Fatalf("serve: %v", err)
	}
}

func resolvePeerIdentity(explicitUID int, userName string) (uid int, gid int, err error) {
	if explicitUID >= 0 {
		return explicitUID, -1, nil
	}
	if strings.TrimSpace(userName) == "" {
		return -1, -1, nil
	}
	u, err := user.Lookup(userName)
	if err != nil {
		return -1, -1, err
	}
	parsedUID, err := strconv.Atoi(u.Uid)
	if err != nil {
		return -1, -1, fmt.Errorf("parse uid %q: %w", u.Uid, err)
	}
	parsedGID, err := strconv.Atoi(u.Gid)
	if err != nil {
		return -1, -1, fmt.Errorf("parse gid %q: %w", u.Gid, err)
	}
	return parsedUID, parsedGID, nil
}

// sdNotifyReady signals systemd readiness without importing net.
func sdNotifyReady() {
	addr := os.Getenv("NOTIFY_SOCKET")
	if addr == "" {
		return
	}
	if strings.HasPrefix(addr, "@") {
		addr = "\x00" + addr[1:]
	}
	fd, err := unix.Socket(unix.AF_UNIX, unix.SOCK_DGRAM|unix.SOCK_CLOEXEC, 0)
	if err != nil {
		return
	}
	defer unix.Close(fd)
	_ = unix.Sendto(fd, []byte("READY=1\n"), 0, &unix.SockaddrUnix{Name: addr})
}
