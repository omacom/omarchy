package main

import (
	"bufio"
	"context"
	"crypto/rand"
	"encoding/hex"
	"encoding/json"
	"errors"
	"flag"
	"fmt"
	"io"
	"net"
	"os"
	"os/exec"
	"os/signal"
	"path/filepath"
	"strings"
	"syscall"
	"text/tabwriter"
	"time"

	"golang.org/x/sys/unix"

	"omarchy-passkeys/internal/admin"
	"omarchy-passkeys/internal/ctap2"
	"omarchy-passkeys/internal/presenceclient"
	"omarchy-passkeys/internal/tpm"
)

const usage = `omarchy-passkeys-core — TPM-backed passkeys for Omarchy

Usage:
  omarchy-passkeys-core serve                              run the CTAP2 system daemon
  omarchy-passkeys-core status [--json]                    show the service state
  omarchy-passkeys-core watch                              follow prompts and sign-ins as they happen
  omarchy-passkeys-core doctor                             check every link of the chain
  sudo omarchy-passkeys-core pin set [--pin-fd N]          set the PIN (first time)
  sudo omarchy-passkeys-core pin change [--pin-fd N --new-pin-fd M]  change the PIN
  sudo omarchy-passkeys-core list [--json] [--pin-fd N]    list stored passkeys
  sudo omarchy-passkeys-core delete [--pin-fd N] ID        delete one passkey (ID prefix from list)
  sudo omarchy-passkeys-core reset [--yes]                 delete the PIN and ALL passkeys
  sudo omarchy-passkeys-core tpm protect [--json] [--confirm-fd N] [--yes]
                                                           lock the TPM's guess counter with a recovery code
  omarchy-passkeys-core keys                               show the key combination that confirms
  sudo omarchy-passkeys-core keys set COMBO                change it, e.g. leftctrl+rightctrl (2-4 keys)
  omarchy-passkeys-core version
`

type cliEnv struct {
	euid           func() int
	stdin          io.Reader
	stdout         io.Writer
	stderr         io.Writer
	adminSocket    string
	statusSocket   string
	presenceSocket string
	configPath     string
	openFD         func(int) (*os.File, error)
	restartDaemon  func() error
	isActiveUnit   func(string) bool
}

func defaultCLIEnv() *cliEnv {
	runDir := envOr("OMARCHY_PASSKEYS_RUN_DIR", defaultRunDir)
	return &cliEnv{
		euid:           os.Geteuid,
		stdin:          os.Stdin,
		stdout:         os.Stdout,
		stderr:         os.Stderr,
		adminSocket:    filepath.Join(runDir, "admin.sock"),
		statusSocket:   filepath.Join(runDir, "status.sock"),
		presenceSocket: envOr("OMARCHY_PASSKEYS_PRESENCE_SOCKET", presenceclient.DefaultSocketPath),
		configPath:     envOr("OMARCHY_PASSKEYS_CONFIG", defaultConfigPath),
		openFD: func(fd int) (*os.File, error) {
			if fd < 0 {
				return nil, fmt.Errorf("invalid file descriptor %d", fd)
			}
			f := os.NewFile(uintptr(fd), fmt.Sprintf("fd-%d", fd))
			if f == nil {
				return nil, fmt.Errorf("invalid file descriptor %d", fd)
			}
			return f, nil
		},
		restartDaemon: func() error {
			out, err := exec.Command("systemctl", "restart", "omarchy-passkeysd").CombinedOutput()
			if err != nil {
				return fmt.Errorf("%v %s", err, strings.TrimSpace(string(out)))
			}
			return nil
		},
		isActiveUnit: func(unit string) bool {
			return exec.Command("systemctl", "is-active", "--quiet", unit).Run() == nil
		},
	}
}

func runCLI(args []string, env *cliEnv) int {
	if len(args) == 0 {
		fmt.Fprint(env.stdout, usage)
		return 2
	}
	var err error
	switch args[0] {
	case "serve":
		err = runDaemon(args[1:])
	case "status":
		err = env.cmdStatus(args[1:])
	case "watch":
		err = env.cmdWatch()
	case "doctor":
		err = env.cmdDoctor()
	case "pin":
		err = env.cmdPIN(args[1:])
	case "list":
		err = env.cmdList(args[1:])
	case "delete":
		err = env.cmdDelete(args[1:])
	case "reset":
		err = env.cmdReset(args[1:])
	case "tpm":
		err = env.cmdTPM(args[1:])
	case "keys":
		err = env.cmdKeys(args[1:])
	case "version", "--version", "-v":
		fmt.Fprintln(env.stdout, version)
	case "help", "--help", "-h":
		fmt.Fprint(env.stdout, usage)
	default:
		fmt.Fprint(env.stderr, usage)
		return 2
	}
	if err != nil {
		fmt.Fprintln(env.stderr, "omarchy-passkeys-core:", err)
		return 1
	}
	return 0
}

func (e *cliEnv) needRoot() error {
	if e.euid() != 0 {
		return errors.New("this needs root: run it with sudo")
	}
	return nil
}

func (e *cliEnv) call(req admin.Request) (*admin.Response, error) {
	resp, err := admin.Call(e.adminSocket, req, adminDeadline)
	var opErr *net.OpError
	if errors.As(err, &opErr) {
		return nil, errors.New("the service is not running (systemctl status omarchy-passkeysd)")
	}
	return resp, err
}

func (e *cliEnv) readSecretFD(fd int) (string, error) {
	var r io.Reader
	if fd == 0 {
		r = e.stdin
	} else {
		f, err := e.openFD(fd)
		if err != nil {
			return "", err
		}
		if fd > 2 {
			defer f.Close()
		}
		r = f
	}
	line, err := bufio.NewReader(io.LimitReader(r, 4096)).ReadString('\n')
	if err != nil && !errors.Is(err, io.EOF) {
		return "", fmt.Errorf("reading fd %d: %w", fd, err)
	}
	if errors.Is(err, io.EOF) && line == "" {
		return "", fmt.Errorf("fd %d is empty", fd)
	}
	return strings.TrimRight(line, "\r\n"), nil
}

func (e *cliEnv) readSecretTTY(prompt string) (string, error) {
	tty, err := os.OpenFile("/dev/tty", os.O_RDWR, 0)
	if err != nil {
		return "", errors.New("a terminal is needed (or pass --pin-fd / --new-pin-fd)")
	}
	defer tty.Close()
	fd := int(tty.Fd())
	old, err := unix.IoctlGetTermios(fd, unix.TCGETS)
	if err != nil {
		return "", err
	}
	quiet := *old
	quiet.Lflag &^= unix.ECHO
	quiet.Lflag |= unix.ICANON | unix.ISIG
	if err := unix.IoctlSetTermios(fd, unix.TCSETS, &quiet); err != nil {
		return "", err
	}
	sigs := make(chan os.Signal, 1)
	signal.Notify(sigs, os.Interrupt, syscall.SIGTERM, syscall.SIGHUP)
	stop := make(chan struct{})
	go func() {
		select {
		case <-sigs:
			_ = unix.IoctlSetTermios(fd, unix.TCSETS, old)
			fmt.Fprintln(tty)
			os.Exit(130)
		case <-stop:
		}
	}()
	defer func() {
		close(stop)
		signal.Stop(sigs)
		_ = unix.IoctlSetTermios(fd, unix.TCSETS, old)
	}()
	fmt.Fprint(tty, prompt)
	line, err := bufio.NewReader(tty).ReadString('\n')
	fmt.Fprintln(tty)
	if err != nil {
		return "", err
	}
	return strings.TrimRight(line, "\r\n"), nil
}

func (e *cliEnv) readNewPINTTY() (string, error) {
	for {
		pin, err := e.readSecretTTY("New PIN (at least 6 characters, letters welcome): ")
		if err != nil {
			return "", err
		}
		again, err := e.readSecretTTY("Repeat the new PIN: ")
		if err != nil {
			return "", err
		}
		if pin != again {
			fmt.Fprintln(e.stderr, "The two PINs differ, once more.")
			continue
		}
		return pin, nil
	}
}

func (e *cliEnv) cmdPIN(args []string) error {
	if len(args) < 1 {
		return errors.New("usage: omarchy-passkeys-core pin set|change [--pin-fd N] [--new-pin-fd M]")
	}
	switch args[0] {
	case "set":
		fs := flag.NewFlagSet("pin set", flag.ContinueOnError)
		fs.SetOutput(e.stderr)
		pinFD := fs.Int("pin-fd", -1, "read new PIN from file descriptor")
		if err := fs.Parse(args[1:]); err != nil {
			return err
		}
		if fs.NArg() != 0 {
			return errors.New("usage: omarchy-passkeys-core pin set [--pin-fd N]")
		}
		if err := e.needRoot(); err != nil {
			return err
		}
		var pin string
		var err error
		if *pinFD >= 0 {
			pin, err = e.readSecretFD(*pinFD)
		} else {
			pin, err = e.readNewPINTTY()
		}
		if err != nil {
			return err
		}
		if _, err := e.call(admin.Request{Cmd: "set-pin", PIN: pin}); err != nil {
			return err
		}
		fmt.Fprintln(e.stdout, "PIN set. Browsers will ask for it on every passkey use.")
		return nil

	case "change":
		fs := flag.NewFlagSet("pin change", flag.ContinueOnError)
		fs.SetOutput(e.stderr)
		pinFD := fs.Int("pin-fd", -1, "read current PIN from file descriptor")
		newPinFD := fs.Int("new-pin-fd", -1, "read new PIN from file descriptor")
		if err := fs.Parse(args[1:]); err != nil {
			return err
		}
		if fs.NArg() != 0 {
			return errors.New("usage: omarchy-passkeys-core pin change [--pin-fd N --new-pin-fd M]")
		}
		if (*pinFD >= 0) != (*newPinFD >= 0) {
			return errors.New("pass both --pin-fd and --new-pin-fd for non-interactive PIN change")
		}
		if *pinFD >= 0 && *pinFD == *newPinFD {
			return errors.New("--pin-fd and --new-pin-fd must be distinct file descriptors")
		}
		if err := e.needRoot(); err != nil {
			return err
		}
		var oldPIN, newPIN string
		var err error
		if *pinFD >= 0 {
			oldPIN, err = e.readSecretFD(*pinFD)
			if err != nil {
				return err
			}
			newPIN, err = e.readSecretFD(*newPinFD)
			if err != nil {
				return err
			}
		} else {
			oldPIN, err = e.readSecretTTY("Current PIN: ")
			if err != nil {
				return err
			}
			newPIN, err = e.readNewPINTTY()
			if err != nil {
				return err
			}
		}
		if _, err := e.call(admin.Request{Cmd: "change-pin", PIN: oldPIN, NewPIN: newPIN}); err != nil {
			return err
		}
		fmt.Fprintln(e.stdout, "PIN changed.")
		return nil
	default:
		return errors.New("usage: omarchy-passkeys-core pin set|change [--pin-fd N] [--new-pin-fd M]")
	}
}

func (e *cliEnv) cmdList(args []string) error {
	fs := flag.NewFlagSet("list", flag.ContinueOnError)
	fs.SetOutput(e.stderr)
	asJSON := fs.Bool("json", false, "output JSON")
	pinFD := fs.Int("pin-fd", -1, "read PIN from file descriptor")
	if err := fs.Parse(args); err != nil {
		return err
	}
	if fs.NArg() != 0 {
		return errors.New("usage: omarchy-passkeys-core list [--json] [--pin-fd N]")
	}
	if err := e.needRoot(); err != nil {
		return err
	}
	var pin string
	var err error
	if *pinFD >= 0 {
		pin, err = e.readSecretFD(*pinFD)
	} else {
		pin, err = e.readSecretTTY("PIN: ")
	}
	if err != nil {
		return err
	}
	resp, err := e.call(admin.Request{Cmd: "list", PIN: pin})
	if err != nil {
		return err
	}
	var accts []ctap2.AccountInfo
	if err := json.Unmarshal(resp.Data, &accts); err != nil {
		return err
	}
	if accts == nil {
		accts = []ctap2.AccountInfo{}
	}
	if *asJSON {
		raw, err := json.Marshal(accts)
		if err != nil {
			return err
		}
		fmt.Fprintln(e.stdout, termSafe(string(raw)))
		return nil
	}
	if len(accts) == 0 {
		fmt.Fprintln(e.stdout, "No passkeys stored yet.")
		return nil
	}
	return printAccounts(e.stdout, accts)
}

func printAccounts(out io.Writer, accts []ctap2.AccountInfo) error {
	w := tabwriter.NewWriter(out, 0, 4, 2, ' ', 0)
	fmt.Fprintln(w, "ID\tSITE\tACCOUNT\tKIND\tCREATED")
	for _, a := range accts {
		kind := "passkey"
		if !a.Discoverable {
			kind = "security key"
		}
		if a.PRF {
			kind += " +PRF"
		}
		account := a.UserName
		if account == "" {
			account = a.DisplayName
		}
		fmt.Fprintf(w, "%s\t%s\t%s\t%s\t%s\n", hex.EncodeToString(a.ID[:min(6, len(a.ID))]), termSafe(a.RPID), termSafe(account), kind,
			time.Unix(a.Created, 0).Format("02-01-2006 15:04"))
	}
	return w.Flush()
}

func (e *cliEnv) cmdDelete(args []string) error {
	fs := flag.NewFlagSet("delete", flag.ContinueOnError)
	fs.SetOutput(e.stderr)
	pinFD := fs.Int("pin-fd", -1, "read PIN from file descriptor")
	if err := fs.Parse(args); err != nil {
		return err
	}
	if fs.NArg() != 1 {
		return errors.New("usage: omarchy-passkeys-core delete [--pin-fd N] ID")
	}
	if err := e.needRoot(); err != nil {
		return err
	}
	prefix, err := hex.DecodeString(fs.Arg(0))
	if err != nil || len(prefix) < 3 {
		return errors.New("give at least the first 6 hex digits of the ID from 'omarchy-passkeys-core list'")
	}
	var pin string
	if *pinFD >= 0 {
		pin, err = e.readSecretFD(*pinFD)
	} else {
		pin, err = e.readSecretTTY("PIN: ")
	}
	if err != nil {
		return err
	}
	if _, err := e.call(admin.Request{Cmd: "delete", PIN: pin, ID: prefix}); err != nil {
		return err
	}
	fmt.Fprintln(e.stdout, "Deleted. The site still lists it until you remove it there too.")
	return nil
}

func (e *cliEnv) cmdReset(args []string) error {
	fs := flag.NewFlagSet("reset", flag.ContinueOnError)
	fs.SetOutput(e.stderr)
	yes := fs.Bool("yes", false, "confirm reset without interactive prompt")
	if err := fs.Parse(args); err != nil {
		return err
	}
	if fs.NArg() != 0 {
		return errors.New("usage: omarchy-passkeys-core reset [--yes]")
	}
	if err := e.needRoot(); err != nil {
		return err
	}
	if !*yes {
		fmt.Fprintln(e.stdout, "This deletes the PIN and EVERY passkey stored by Omarchy Passkeys.")
		fmt.Fprintln(e.stdout, "Sites will no longer accept them; you need another way to sign in there.")
		fmt.Fprint(e.stdout, "Type 'delete all passkeys' to continue: ")
		line, _ := bufio.NewReader(e.stdin).ReadString('\n')
		if strings.TrimSpace(line) != "delete all passkeys" {
			return errors.New("nothing was deleted")
		}
	}
	if _, err := e.call(admin.Request{Cmd: "reset"}); err != nil {
		return err
	}
	fmt.Fprintln(e.stdout, "Reset. Set a new PIN with: sudo omarchy-passkeys-core pin set")
	return nil
}

func (e *cliEnv) cmdStatus(args []string) error {
	fs := flag.NewFlagSet("status", flag.ContinueOnError)
	fs.SetOutput(e.stderr)
	asJSON := fs.Bool("json", false, "output JSON")
	if err := fs.Parse(args); err != nil {
		return err
	}
	if fs.NArg() != 0 {
		return errors.New("usage: omarchy-passkeys-core status [--json]")
	}
	if e.euid() == 0 {
		resp, err := e.call(admin.Request{Cmd: "status"})
		if err != nil {
			return err
		}
		if *asJSON {
			fmt.Fprintln(e.stdout, termSafe(string(resp.Data)))
			return nil
		}
		var st struct {
			Version       string                    `json:"version"`
			Device        string                    `json:"device"`
			AAGUID        string                    `json:"aaguid"`
			Authenticator ctap2.Status              `json:"authenticator"`
			Keyboards     []presenceclient.Keyboard `json:"keyboards"`
			TPM           *tpm.Info                 `json:"tpm"`
			DA            *tpm.DAStatus             `json:"da"`
		}
		if err := json.Unmarshal(resp.Data, &st); err != nil {
			return err
		}
		a := st.Authenticator
		fmt.Fprintf(e.stdout, "Omarchy Passkeys %s\n", st.Version)
		fmt.Fprintf(e.stdout, "  device      /dev/%s (AAGUID %s)\n", orDash(st.Device), st.AAGUID)
		fmt.Fprintf(e.stdout, "  PIN         %s, %d of 8 tries left, at least %d characters\n", yesNo(a.PINSet, "set", "NOT SET"), a.PINRetries, a.MinPINLength)
		fmt.Fprintf(e.stdout, "  passkeys    %d (plus %d security-key credentials)\n", a.Discoverable, a.Total-a.Discoverable)
		if st.TPM != nil {
			fmt.Fprintf(e.stdout, "  TPM         %s, lockout after %d wrong PINs (now %d)%s\n", strings.TrimSpace(st.TPM.Manufacturer),
				st.TPM.MaxAuthFail, st.TPM.LockoutCounter, yesNo(st.TPM.InLockout, ", LOCKED OUT", ""))
			fmt.Fprintf(e.stdout, "  root-proof  %s\n", yesNo(st.TPM.LockoutAuthSet, "yes, the TPM lockout has a password", "NO — root could reset the PIN guess limit: sudo omarchy-passkeys-core tpm protect"))
		}
		if st.DA != nil && st.DA.MaxAuthFail > 0 {
			switch {
			case st.DA.InLockout:
				fmt.Fprintf(e.stdout, "  tpm-guard   LOCKED OUT — wait for TPM recovery or reboot before entering PINs\n")
			case st.DA.Cooldown:
				fmt.Fprintf(e.stdout, "  tpm-guard   COOLDOWN — passkey PIN checks paused (%d/%d guesses used; %d reserved for disk unlock)\n",
					st.DA.LockoutCounter, st.DA.MaxAuthFail, st.DA.Reserve)
			default:
				fmt.Fprintf(e.stdout, "  tpm-guard   ready (%d/%d guesses used; %d reserved for disk unlock)\n",
					st.DA.LockoutCounter, st.DA.MaxAuthFail, st.DA.Reserve)
			}
		}
		fmt.Fprintf(e.stdout, "  keyboards   %d physical keyboard(s) can confirm\n", len(st.Keyboards))
		for _, k := range st.Keyboards {
			fmt.Fprintf(e.stdout, "              - %s\n", termSafe(k.Name))
		}
		return nil
	}

	conn, err := net.DialTimeout("unix", e.statusSocket, 3*time.Second)
	if err != nil {
		return errors.New("the service is not running (systemctl status omarchy-passkeysd)")
	}
	defer conn.Close()
	_ = conn.SetReadDeadline(time.Now().Add(3 * time.Second))
	line, err := bufio.NewReader(conn).ReadBytes('\n')
	if err != nil {
		return errors.New("the service did not answer; is your user allowed in /etc/omarchy/passkeys.conf?")
	}
	if *asJSON {
		fmt.Fprintln(e.stdout, termSafe(strings.TrimSuffix(string(line), "\n")))
		return nil
	}
	var hello struct {
		State struct {
			Version           string `json:"version"`
			PINSet            bool   `json:"pinSet"`
			PINRetries        int    `json:"pinRetries"`
			Device            string `json:"device"`
			Keyboards         int    `json:"keyboards"`
			DACooldown        bool   `json:"daCooldown"`
			DAReserve         int    `json:"daReserve"`
			TPMLockoutCounter uint32 `json:"tpmLockoutCounter"`
			TPMMaxAuthFail    uint32 `json:"tpmMaxAuthFail"`
			TPMInLockout      bool   `json:"tpmInLockout"`
		} `json:"state"`
	}
	if err := json.Unmarshal(line, &hello); err != nil {
		return err
	}
	s := hello.State
	fmt.Fprintf(e.stdout, "Omarchy Passkeys %s on /dev/%s\n", s.Version, orDash(s.Device))
	fmt.Fprintf(e.stdout, "  PIN         %s (%d of 8 tries left)\n", yesNo(s.PINSet, "set", "NOT SET — run: sudo omarchy-passkeys-core pin set"), s.PINRetries)
	if s.TPMInLockout {
		fmt.Fprintln(e.stdout, "  tpm-guard   LOCKED OUT — wait for TPM cooldown or reboot")
	} else if s.DACooldown {
		fmt.Fprintf(e.stdout, "  tpm-guard   COOLDOWN — passkey PIN checks paused (%d/%d guesses used; %d reserved for disk unlock)\n",
			s.TPMLockoutCounter, s.TPMMaxAuthFail, s.DAReserve)
	}
	fmt.Fprintf(e.stdout, "  keyboards   %d physical keyboard(s) can confirm\n", s.Keyboards)
	fmt.Fprintln(e.stdout, "  details     sudo omarchy-passkeys-core status")
	return nil
}

func (e *cliEnv) cmdWatch() error {
	conn, err := net.Dial("unix", e.statusSocket)
	if err != nil {
		return errors.New("the service is not running (systemctl status omarchy-passkeysd)")
	}
	defer conn.Close()
	sc := bufio.NewScanner(conn)
	for sc.Scan() {
		fmt.Fprintf(e.stdout, "%s  %s\n", time.Now().Format("15:04:05"), termSafe(sc.Text()))
	}
	return sc.Err()
}

func (e *cliEnv) cmdDoctor() error {
	ok := true
	check := func(good bool, what, fix string) {
		if good {
			fmt.Fprintf(e.stdout, "  ✓ %s\n", what)
			return
		}
		ok = false
		fmt.Fprintf(e.stdout, "  ✗ %s\n      → %s\n", what, fix)
	}
	fmt.Fprintln(e.stdout, "Omarchy Passkeys doctor")
	_, err := os.Stat("/dev/tpmrm0")
	check(err == nil, "TPM 2.0 resource manager (/dev/tpmrm0)", "enable the TPM (fTPM/PTT) in firmware setup")
	_, err = os.Stat("/dev/uhid")
	check(err == nil, "uhid device (/dev/uhid)", "sudo modprobe uhid")
	check(e.isActiveUnit("omarchy-passkeys-presence"), "service omarchy-passkeys-presence running", "sudo systemctl enable --now omarchy-passkeys-presence; journalctl -u omarchy-passkeys-presence")
	check(e.isActiveUnit("omarchy-passkeysd"), "service omarchy-passkeysd running", "sudo systemctl enable --now omarchy-passkeysd; journalctl -u omarchy-passkeysd")

	conn, err := net.DialTimeout("unix", e.statusSocket, 2*time.Second)
	if err == nil {
		_ = conn.SetReadDeadline(time.Now().Add(2 * time.Second))
		line, rerr := bufio.NewReader(conn).ReadBytes('\n')
		conn.Close()
		check(rerr == nil, "desktop status stream reachable for this user", "add your UID to users= in /etc/omarchy/passkeys.conf")
		var hello struct {
			State struct {
				PINSet            bool   `json:"pinSet"`
				Device            string `json:"device"`
				LockoutProtected  bool   `json:"lockoutProtected"`
				DACooldown        bool   `json:"daCooldown"`
				DAReserve         int    `json:"daReserve"`
				TPMLockoutCounter uint32 `json:"tpmLockoutCounter"`
				TPMMaxAuthFail    uint32 `json:"tpmMaxAuthFail"`
				TPMInLockout      bool   `json:"tpmInLockout"`
			} `json:"state"`
		}
		if rerr == nil && json.Unmarshal(line, &hello) == nil {
			s := hello.State
			check(s.PINSet, "PIN set", "sudo omarchy-passkeys-core pin set")
			check(s.LockoutProtected, "PIN guess limit holds against root (TPM lockout password set)", "sudo omarchy-passkeys-core tpm protect")
			switch {
			case s.TPMInLockout:
				check(false, "TPM dictionary-attack lockout clear", "TPM is locked out; wait for recovery or reboot before passkey PIN checks")
			case s.DACooldown:
				check(false, fmt.Sprintf("TPM dictionary-attack headroom (%d/%d guesses used; %d reserved for disk unlock)",
					s.TPMLockoutCounter, s.TPMMaxAuthFail, s.DAReserve),
					"passkey PIN checks paused to protect LUKS unlock; reboot or wait for TPM cooldown")
			default:
				check(true, "TPM dictionary-attack headroom OK", "")
			}
			if s.Device != "" {
				node := "/dev/" + s.Device
				f, oerr := os.OpenFile(node, os.O_RDWR, 0)
				if f != nil {
					f.Close()
				}
				check(oerr == nil, "browser access to "+node, "udev did not tag the device as a security token; reboot or check 60-fido-id.rules")
			} else {
				check(false, "virtual security key present", "journalctl -u omarchy-passkeysd")
			}
		}
	} else {
		check(false, "desktop status stream ("+e.statusSocket+")", "start omarchy-passkeysd")
	}

	kbs := presenceclient.ProbePhysicalKeyboardsSysfs("", nil)
	if cl := presenceclient.New(e.presenceSocket, 2*time.Second); e.euid() == 0 {
		if helperKBs, kerr := cl.Keyboards(context.Background()); kerr == nil {
			kbs = helperKBs
		}
	}
	check(len(kbs) > 0, fmt.Sprintf("%d physical keyboard(s) to confirm with", len(kbs)), "plug in a wired or USB-dongle keyboard; virtual/BLE keyboards cannot confirm by design")
	if ok {
		fmt.Fprintln(e.stdout, "All good. Try it: https://webauthn.io (create a passkey, then sign in).")
		return nil
	}
	return errors.New("some checks failed")
}

func (e *cliEnv) cmdKeys(args []string) error {
	if len(args) == 0 {
		conn, err := net.DialTimeout("unix", e.statusSocket, 3*time.Second)
		if err != nil {
			return errors.New("the service is not running (systemctl status omarchy-passkeysd)")
		}
		defer conn.Close()
		_ = conn.SetReadDeadline(time.Now().Add(3 * time.Second))
		line, err := bufio.NewReader(conn).ReadBytes('\n')
		if err != nil {
			return err
		}
		var hello struct {
			State struct {
				ConfirmSpec string   `json:"confirmSpec"`
				ConfirmKeys []string `json:"confirmKeys"`
			} `json:"state"`
		}
		if err := json.Unmarshal(line, &hello); err != nil {
			return err
		}
		fmt.Fprintf(e.stdout, "%s  (%s)\n", strings.Join(hello.State.ConfirmKeys, " + "), hello.State.ConfirmSpec)
		return nil
	}
	if len(args) != 2 || args[0] != "set" {
		return errors.New("usage: omarchy-passkeys-core keys [set COMBO]")
	}
	if err := e.needRoot(); err != nil {
		return err
	}
	combo, err := presenceclient.ParseCombo(args[1])
	if err != nil {
		return err
	}
	cl := presenceclient.New(e.presenceSocket, 2*time.Second)
	cl.Combo = combo
	kbs, kerr := cl.Keyboards(context.Background())
	if kerr != nil {
		kbs = presenceclient.ProbePhysicalKeyboardsSysfs("", combo)
	}
	if len(kbs) == 0 {
		return fmt.Errorf("no physical keyboard has all of %s", strings.Join(combo.Labels, " + "))
	}
	data, err := os.ReadFile(e.configPath)
	if err != nil && !errors.Is(err, os.ErrNotExist) {
		return err
	}
	existed := err == nil
	mode := os.FileMode(0o644)
	if fi, err := os.Stat(e.configPath); err == nil {
		mode = fi.Mode().Perm()
	}
	if err := os.MkdirAll(filepath.Dir(e.configPath), 0o755); err != nil {
		return err
	}
	var out []string
	replaced := false
	for _, l := range strings.Split(strings.TrimRight(string(data), "\n"), "\n") {
		if l == "" && len(data) == 0 {
			continue
		}
		body := l
		if i := strings.Index(body, "#"); i >= 0 {
			body = body[:i]
		}
		if k, _, ok := strings.Cut(body, "="); ok && strings.TrimSpace(k) == "confirm_keys" {
			if !replaced {
				out = append(out, "confirm_keys = "+combo.Spec)
				replaced = true
			}
			continue
		}
		out = append(out, l)
	}
	if !replaced {
		out = append(out, "# Keys pressed together to confirm a passkey use (2-4, physical keyboard).", "confirm_keys = "+combo.Spec)
	}
	if err := writeFileAtomic(e.configPath, []byte(strings.Join(out, "\n")+"\n"), mode); err != nil {
		return err
	}
	if err := e.restartDaemon(); err != nil {
		if existed {
			_ = writeFileAtomic(e.configPath, data, mode)
		} else {
			_ = os.Remove(e.configPath)
		}
		return fmt.Errorf("restarting the service failed, old setting kept: %w", err)
	}
	fmt.Fprintf(e.stdout, "Confirm with: %s\n", strings.Join(combo.Labels, " + "))
	return nil
}

func (e *cliEnv) cmdTPM(args []string) error {
	if len(args) < 1 || args[0] != "protect" {
		return errors.New("usage: omarchy-passkeys-core tpm protect [--json] [--confirm-fd N] [--yes]")
	}
	fs := flag.NewFlagSet("tpm protect", flag.ContinueOnError)
	fs.SetOutput(e.stderr)
	asJSON := fs.Bool("json", false, "output structured JSON")
	confirmFD := fs.Int("confirm-fd", -1, "read confirmation suffix/code from file descriptor after recovery code output")
	yes := fs.Bool("yes", false, "proceed without waiting for interactive confirmation")
	if err := fs.Parse(args[1:]); err != nil {
		return err
	}
	if fs.NArg() != 0 {
		return errors.New("usage: omarchy-passkeys-core tpm protect [--json] [--confirm-fd N] [--yes]")
	}
	if err := e.needRoot(); err != nil {
		return err
	}

	material := make([]byte, 24)
	if _, err := rand.Read(material); err != nil {
		return err
	}
	code := string(tpm.AuthValue(material))
	clear(material)
	suffix := code[len(code)-6:]

	if *asJSON {
		enc := json.NewEncoder(e.stdout)
		if err := enc.Encode(map[string]any{
			"stage":            "confirm",
			"recoveryCode":     code,
			"confirmSuffix":    suffix,
			"lockoutProtected": false,
		}); err != nil {
			return err
		}
		if f, ok := e.stdout.(*os.File); ok {
			_ = f.Sync()
		}
		if *confirmFD >= 0 || !*yes {
			var line string
			var err error
			if *confirmFD >= 0 {
				line, err = e.readSecretFD(*confirmFD)
			} else {
				var rerr error
				line, rerr = bufio.NewReader(e.stdin).ReadString('\n')
				if rerr != nil && !errors.Is(rerr, io.EOF) {
					err = rerr
				} else if errors.Is(rerr, io.EOF) && line == "" {
					err = errors.New("empty confirmation")
				}
				line = strings.TrimSpace(line)
			}
			if err != nil {
				return err
			}
			if line != suffix && line != code {
				return errors.New("confirmation did not match recovery code; nothing was changed")
			}
		}
		if _, err := e.call(admin.Request{Cmd: "tpm-protect", Code: code}); err != nil {
			return err
		}
		return enc.Encode(map[string]any{
			"stage":            "done",
			"ok":               true,
			"lockoutProtected": true,
			"recoveryCode":     code,
		})
	}

	if *confirmFD >= 0 {
		fmt.Fprintf(e.stdout, "%s\n", code)
		line, err := e.readSecretFD(*confirmFD)
		if err != nil {
			return err
		}
		if line != suffix && line != code {
			return errors.New("confirmation did not match recovery code; nothing was changed")
		}
	} else if !*yes {
		fmt.Fprintln(e.stdout, `This gives your TPM's lockout hierarchy a random password.

Without it, anyone with root can reset the TPM's wrong-PIN counter and keep
guessing your passkey PIN. With it, only the holder of this code can.

Keep the code offline (password manager, paper). It is not stored anywhere.
You need it only to reset the TPM's lockout from the operating system; the
firmware's "Clear TPM" still works without it (and erases all TPM keys).

Your recovery code — write it down now, it is set only after you confirm:`)
		fmt.Fprintf(e.stdout, "\n    %s\n\n", code)
		fmt.Fprint(e.stdout, "Type the last 6 characters of the code to set it: ")
		line, _ := bufio.NewReader(e.stdin).ReadString('\n')
		if strings.TrimSpace(line) != suffix {
			return errors.New("that did not match; nothing was changed")
		}
	} else {
		fmt.Fprintf(e.stdout, "Recovery code (store offline now; not stored anywhere): %s\n", code)
	}

	if _, err := e.call(admin.Request{Cmd: "tpm-protect", Code: code}); err != nil {
		return err
	}
	fmt.Fprintln(e.stdout, "Done: the TPM's PIN guess limit now holds against root as well.")
	return nil
}

func yesNo(b bool, yes, no string) string {
	if b {
		return yes
	}
	return no
}

func orDash(s string) string {
	if s == "" {
		return "—"
	}
	return s
}

func writeFileAtomic(path string, data []byte, mode os.FileMode) error {
	dir := filepath.Dir(path)
	tmp, err := os.CreateTemp(dir, ".omarchy-passkeys-*.tmp")
	if err != nil {
		return err
	}
	defer os.Remove(tmp.Name())
	if _, err := tmp.Write(data); err != nil {
		_ = tmp.Close()
		return err
	}
	if err := tmp.Chmod(mode); err != nil {
		_ = tmp.Close()
		return err
	}
	if err := tmp.Sync(); err != nil {
		_ = tmp.Close()
		return err
	}
	if err := tmp.Close(); err != nil {
		return err
	}
	if err := os.Rename(tmp.Name(), path); err != nil {
		return err
	}
	if d, err := os.Open(dir); err == nil {
		_ = d.Sync()
		_ = d.Close()
	}
	return nil
}
