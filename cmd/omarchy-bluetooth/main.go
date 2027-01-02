package main

import (
	"bytes"
	"context"
	"encoding/json"
	"errors"
	"fmt"
	"os"
	"os/exec"
	"os/signal"
	"path/filepath"
	"regexp"
	"sort"
	"strconv"
	"strings"
	"syscall"
	"time"
)

const usageText = `Usage: omarchy bluetooth [--json] <command> [args...]

  status [--json]                         Show Bluetooth adapter power and connected devices
  start | stop [--json]                   Start or stop the Bluetooth service
  on | off | toggle [--json]              Turn Bluetooth on, off, or toggle it
  list [--connected] [--paired] [--all] [--json]
                                          List known and discovered Bluetooth devices
  scan [--timeout <sec>] [--all] [--json] Scan for nearby Bluetooth devices (default: 6s)
  info <device> [--json]                  Show details for a device (name or MAC address)
  pair <device> [--json]                  Pair, trust, and connect to a device
  connect <device> [--json]               Connect to a device (name or MAC address)
  disconnect <device> [--json]            Disconnect a device (name or MAC address)
  forget <device> [--json]                Disconnect and remove a paired device
  trust | untrust <device> [--json]       Trust or untrust a device
`

const systemctlPath = "/usr/bin/systemctl"

var (
	ansiRE       = regexp.MustCompile(`\x1b\[[0-9;?]*[ -/]*[@-~]`)
	macRE        = regexp.MustCompile(`^([0-9A-Fa-f]{2}[:-]){5}[0-9A-Fa-f]{2}$`)
	uuidRE       = regexp.MustCompile(`^[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12}$`)
	parenIntRE   = regexp.MustCompile(`\((-?\d+)\)`)
	plainIntRE   = regexp.MustCompile(`^\s*(-?\d+)\s*$`)
	ctrlListRE   = regexp.MustCompile(`^Controller\s+([0-9A-Fa-f:]{17})\s+(.*)$`)
	devListRE    = regexp.MustCompile(`^Device\s+([0-9A-Fa-f:]{17})(?:\s+(.*))?$`)
	uuidSuffixRE = regexp.MustCompile(`\s*\([0-9a-fA-F-]+\)\s*$`)
)

type usageError struct {
	msg string
}

func (e usageError) Error() string { return e.msg }

type Controller struct {
	Address      string `json:"address"`
	Name         string `json:"name"`
	Alias        string `json:"alias"`
	Default      bool   `json:"default"`
	Powered      bool   `json:"powered"`
	Discoverable bool   `json:"discoverable"`
	Pairable     bool   `json:"pairable"`
	Discovering  bool   `json:"discovering"`
}

type Device struct {
	Address   string   `json:"address"`
	Name      string   `json:"name"`
	Alias     string   `json:"alias"`
	Label     string   `json:"label"`
	Icon      string   `json:"icon"`
	Paired    bool     `json:"paired"`
	Bonded    bool     `json:"bonded"`
	Trusted   bool     `json:"trusted"`
	Blocked   bool     `json:"blocked"`
	Connected bool     `json:"connected"`
	RSSI      *int     `json:"rssi"`
	Battery   *int     `json:"battery"`
	Profiles  []string `json:"profiles"`
}

type Status struct {
	Service     string       `json:"service"`
	Available   bool         `json:"available"`
	Powered     bool         `json:"powered"`
	Power       string       `json:"power"`
	Controller  *Controller  `json:"controller"`
	Controllers []Controller `json:"controllers"`
	Connected   []Device     `json:"connected"`
}

type ForgottenResult struct {
	Forgotten ForgottenDevice `json:"forgotten"`
}

type ForgottenDevice struct {
	Address string `json:"address"`
	Label   string `json:"label"`
}

type cmdResult struct {
	stdout   string
	stderr   string
	exitCode int
}

func stripANSI(s string) string {
	return strings.ReplaceAll(ansiRE.ReplaceAllString(s, ""), "\r", "")
}

func cEnv() []string {
	env := os.Environ()
	out := make([]string, 0, len(env)+1)
	replaced := false
	for _, kv := range env {
		if strings.HasPrefix(kv, "LC_ALL=") {
			out = append(out, "LC_ALL=C")
			replaced = true
		} else {
			out = append(out, kv)
		}
	}
	if !replaced {
		out = append(out, "LC_ALL=C")
	}
	return out
}

func runCmd(args []string, timeout time.Duration, check bool, allowStdin bool) (cmdResult, error) {
	ctx := context.Background()
	var cancel context.CancelFunc
	if timeout > 0 {
		ctx, cancel = context.WithTimeout(ctx, timeout)
		defer cancel()
	}
	cmd := exec.CommandContext(ctx, args[0], args[1:]...)
	cmd.Env = cEnv()
	if allowStdin {
		cmd.Stdin = os.Stdin
	}
	var stdout, stderr bytes.Buffer
	cmd.Stdout = &stdout
	cmd.Stderr = &stderr

	err := cmd.Run()
	if ctx.Err() == context.DeadlineExceeded {
		return cmdResult{}, fmt.Errorf("command timed out: %s", strings.Join(args, " "))
	}

	res := cmdResult{
		stdout: stdout.String(),
		stderr: stderr.String(),
	}
	if err != nil {
		var exitErr *exec.ExitError
		if errors.As(err, &exitErr) {
			res.exitCode = exitErr.ExitCode()
		} else {
			return res, err
		}
	}

	if check && res.exitCode != 0 {
		raw := res.stderr
		if raw == "" {
			raw = res.stdout
		}
		msg := strings.TrimSpace(stripANSI(raw))
		if msg == "" {
			msg = fmt.Sprintf("%s exited with status %d", args[0], res.exitCode)
		}
		return res, errors.New(msg)
	}
	return res, nil
}

func bluetoothServiceStopped() bool {
	res, err := runCmd([]string{"systemctl", "is-active", "bluetooth.service"}, 5*time.Second, false, false)
	if err != nil || res.exitCode == 0 {
		return false
	}
	switch strings.TrimSpace(res.stdout) {
	case "inactive", "deactivating", "failed":
		return true
	default:
		return false
	}
}

func systemctlBluetooth(action string) error {
	if action == "stop" {
		_, _ = runCmd([]string{"systemctl", "--user", "stop", "bt-agent.service"}, 5*time.Second, false, false)
	}

	var cmd []string
	if os.Geteuid() == 0 {
		cmd = []string{"systemctl", action, "bluetooth.service"}
	} else {
		cmd = []string{"sudo", systemctlPath, action, "bluetooth.service"}
	}
	if _, err := runCmd(cmd, 15*time.Second, true, true); err != nil {
		return err
	}

	if action == "start" {
		_, _ = runCmd([]string{"systemctl", "--user", "start", "bt-agent.service"}, 5*time.Second, false, false)
	}
	return nil
}

func btCmd(args []string, timeout time.Duration, check bool) (cmdResult, error) {
	full := append([]string{"bluetoothctl"}, args...)
	res, err := runCmd(full, timeout, false, false)
	if err != nil {
		return res, err
	}
	combined := strings.TrimSpace(stripANSI(res.stdout + "\n" + res.stderr))
	if check {
		if res.exitCode != 0 {
			if combined == "" {
				combined = fmt.Sprintf("bluetoothctl %s failed", strings.Join(args, " "))
			}
			return res, errors.New(combined)
		}
		for _, line := range strings.Split(combined, "\n") {
			s := strings.TrimSpace(line)
			if strings.HasPrefix(s, "Failed to ") || (strings.HasPrefix(s, "Device ") && strings.Contains(s, "not available")) {
				return res, errors.New(s)
			}
		}
	}
	return res, nil
}

func powerBin() string {
	if p, err := exec.LookPath("omarchy-bluetooth-power"); err == nil {
		return p
	}
	if omarchyPath := os.Getenv("OMARCHY_PATH"); omarchyPath != "" {
		cand := filepath.Join(omarchyPath, "bin", "omarchy-bluetooth-power")
		if _, err := os.Stat(cand); err == nil {
			return cand
		}
	}
	if exe, err := os.Executable(); err == nil {
		if resolved, err := filepath.EvalSymlinks(exe); err == nil {
			exe = resolved
		}
		return filepath.Join(filepath.Dir(exe), "omarchy-bluetooth-power")
	}
	return "omarchy-bluetooth-power"
}

func normalizeMAC(v string) string {
	return strings.ToUpper(strings.ReplaceAll(strings.TrimSpace(v), "-", ":"))
}

func isMAC(v string) bool {
	return macRE.MatchString(strings.TrimSpace(v))
}

func hasHumanName(name, alias string) bool {
	cand := strings.TrimSpace(name)
	if cand == "" {
		cand = strings.TrimSpace(alias)
	}
	if cand == "" {
		return false
	}
	if isMAC(cand) || uuidRE.MatchString(cand) {
		return false
	}
	return true
}

func parseParenInt(raw string) *int {
	if m := parenIntRE.FindStringSubmatch(raw); m != nil {
		if n, err := strconv.Atoi(m[1]); err == nil {
			return &n
		}
	}
	if m := plainIntRE.FindStringSubmatch(raw); m != nil {
		if n, err := strconv.Atoi(m[1]); err == nil {
			return &n
		}
	}
	return nil
}

func parseControllerShow(address, stdout string) Controller {
	info := Controller{Address: address}
	for _, line := range strings.Split(stripANSI(stdout), "\n") {
		s := strings.TrimSpace(line)
		k, v, ok := strings.Cut(s, ":")
		if !ok {
			continue
		}
		k = strings.TrimSpace(k)
		v = strings.TrimSpace(v)
		switch k {
		case "Name":
			info.Name = v
		case "Alias":
			info.Alias = v
		case "Powered":
			info.Powered = strings.EqualFold(v, "yes")
		case "Discoverable":
			info.Discoverable = strings.EqualFold(v, "yes")
		case "Pairable":
			info.Pairable = strings.EqualFold(v, "yes")
		case "Discovering":
			info.Discovering = strings.EqualFold(v, "yes")
		}
	}
	return info
}

func readControllerShow(address string) Controller {
	res, err := btCmd([]string{"show", address}, 5*time.Second, false)
	if err != nil || res.exitCode != 0 {
		return Controller{Address: address}
	}
	return parseControllerShow(address, res.stdout)
}

func readControllers() ([]Controller, error) {
	res, err := btCmd([]string{"list"}, 5*time.Second, true)
	if err != nil {
		return nil, err
	}
	controllers := make([]Controller, 0)
	for _, line := range strings.Split(stripANSI(res.stdout), "\n") {
		m := ctrlListRE.FindStringSubmatch(strings.TrimSpace(line))
		if m == nil {
			continue
		}
		addr := normalizeMAC(m[1])
		tail := strings.TrimSpace(m[2])
		isDefault := strings.HasSuffix(tail, "[default]")
		if isDefault {
			tail = strings.TrimSpace(strings.TrimSuffix(tail, "[default]"))
		}
		info := readControllerShow(addr)
		info.Address = addr
		info.Default = isDefault
		if info.Name == "" {
			info.Name = tail
		}
		if info.Alias == "" {
			info.Alias = info.Name
		}
		controllers = append(controllers, info)
	}
	return controllers, nil
}

func anyPowered(controllers []Controller) bool {
	for _, c := range controllers {
		if c.Powered {
			return true
		}
	}
	return false
}

func ensurePowered() error {
	ctrls, err := readControllers()
	if err != nil {
		return err
	}
	if len(ctrls) == 0 {
		return errors.New("no Bluetooth adapter found")
	}
	if anyPowered(ctrls) {
		return nil
	}
	_, err = runCmd([]string{powerBin(), "on"}, 15*time.Second, true, false)
	return err
}

func waitPoweredOff() {
	waitS := 2.0
	if raw := os.Getenv("OMARCHY_BLUETOOTH_POWER_WAIT_SECONDS"); raw != "" {
		if parsed, err := strconv.ParseFloat(raw, 64); err == nil {
			waitS = parsed
		}
	}
	if waitS < 0 {
		waitS = 0
	}
	deadline := time.Now().Add(time.Duration(waitS * float64(time.Second)))
	for {
		ctrls, err := readControllers()
		if err == nil && !anyPowered(ctrls) {
			return
		}
		if !time.Now().Before(deadline) {
			return
		}
		time.Sleep(150 * time.Millisecond)
	}
}

func parseDeviceInfo(addr, fallbackName, stdout string) *Device {
	text := stripANSI(stdout)
	if strings.Contains(text, fmt.Sprintf("Device %s not available", addr)) {
		return nil
	}
	info := &Device{
		Address:  addr,
		Profiles: make([]string, 0),
	}
	seenProf := make(map[string]struct{})
	for _, line := range strings.Split(text, "\n") {
		s := strings.TrimSpace(line)
		k, v, ok := strings.Cut(s, ":")
		if !ok {
			continue
		}
		k = strings.TrimSpace(k)
		v = strings.TrimSpace(v)
		switch k {
		case "Name":
			info.Name = v
		case "Alias":
			info.Alias = v
		case "Icon":
			info.Icon = v
		case "Paired":
			info.Paired = strings.EqualFold(v, "yes")
		case "Bonded":
			info.Bonded = strings.EqualFold(v, "yes")
		case "Trusted":
			info.Trusted = strings.EqualFold(v, "yes")
		case "Blocked":
			info.Blocked = strings.EqualFold(v, "yes")
		case "Connected":
			info.Connected = strings.EqualFold(v, "yes")
		case "RSSI":
			info.RSSI = parseParenInt(v)
		case "Battery Percentage":
			info.Battery = parseParenInt(v)
		case "UUID":
			prof := strings.TrimSpace(uuidSuffixRE.ReplaceAllString(v, ""))
			if prof != "" {
				if _, dup := seenProf[prof]; !dup {
					seenProf[prof] = struct{}{}
					info.Profiles = append(info.Profiles, prof)
				}
			}
		}
	}
	if info.Name == "" && fallbackName != "" && !isMAC(fallbackName) {
		info.Name = fallbackName
	}
	if info.Alias == "" {
		switch {
		case info.Name != "":
			info.Alias = info.Name
		case fallbackName != "":
			info.Alias = fallbackName
		default:
			info.Alias = addr
		}
	}
	switch {
	case info.Name != "":
		info.Label = info.Name
	case info.Alias != "":
		info.Label = info.Alias
	default:
		info.Label = addr
	}
	return info
}

func readDeviceInfo(address, fallbackName string) (*Device, error) {
	addr := normalizeMAC(address)
	res, err := btCmd([]string{"info", addr}, 5*time.Second, false)
	if err != nil {
		return nil, err
	}
	if res.exitCode != 0 {
		return nil, nil
	}
	return parseDeviceInfo(addr, fallbackName, res.stdout), nil
}

func sortDevices(devices []Device) {
	sort.Slice(devices, func(i, j int) bool {
		di, dj := devices[i], devices[j]
		if di.Connected != dj.Connected {
			return di.Connected
		}
		ki := di.Paired || di.Trusted
		kj := dj.Paired || dj.Trusted
		if ki != kj {
			return ki
		}
		li := strings.ToLower(di.Label)
		lj := strings.ToLower(dj.Label)
		if li != lj {
			return li < lj
		}
		return di.Address < dj.Address
	})
}

func listDevices(includeUnnamed bool, filters []string, strict bool) ([]Device, error) {
	var queries [][]string
	if len(filters) > 0 {
		for _, f := range filters {
			queries = append(queries, []string{"devices", f})
		}
	} else {
		queries = [][]string{{"devices"}}
	}

	seen := make(map[string]struct{})
	devices := make([]Device, 0)
	for _, q := range queries {
		res, err := btCmd(q, 5*time.Second, true)
		if err != nil {
			return nil, err
		}
		for _, line := range strings.Split(stripANSI(res.stdout), "\n") {
			m := devListRE.FindStringSubmatch(strings.TrimSpace(line))
			if m == nil {
				continue
			}
			addr := normalizeMAC(m[1])
			if _, ok := seen[addr]; ok {
				continue
			}
			seen[addr] = struct{}{}
			fallback := strings.TrimSpace(m[2])
			info, err := readDeviceInfo(addr, fallback)
			if err != nil {
				if strict {
					return nil, err
				}
				continue
			}
			if info == nil {
				continue
			}
			known := info.Connected || info.Paired || info.Trusted
			if !includeUnnamed && !known && !hasHumanName(info.Name, info.Alias) {
				continue
			}
			devices = append(devices, *info)
		}
	}

	sortDevices(devices)
	return devices, nil
}

func resolveDevice(query string) (Device, bool, error) {
	raw := strings.TrimSpace(query)
	if raw == "" {
		return Device{}, false, usageError{"device name must not be empty"}
	}
	if isMAC(raw) {
		addr := normalizeMAC(raw)
		info, err := readDeviceInfo(addr, "")
		if err != nil {
			return Device{}, false, err
		}
		if info != nil {
			return *info, true, nil
		}
		return Device{
			Address:  addr,
			Alias:    addr,
			Label:    addr,
			Profiles: make([]string, 0),
		}, false, nil
	}

	q := strings.ToLower(raw)
	devices, err := listDevices(true, nil, true)
	if err != nil {
		return Device{}, false, err
	}

	var exact []Device
	for _, d := range devices {
		if strings.ToLower(d.Name) == q || strings.ToLower(d.Alias) == q || strings.ToLower(d.Label) == q {
			exact = append(exact, d)
		}
	}
	if len(exact) == 1 {
		return exact[0], true, nil
	}
	if len(exact) > 1 {
		choices := make([]string, len(exact))
		for i, d := range exact {
			choices[i] = fmt.Sprintf("%s (%s)", d.Label, d.Address)
		}
		return Device{}, false, fmt.Errorf("multiple Bluetooth devices match '%s': %s", query, strings.Join(choices, ", "))
	}

	var partial []Device
	for _, d := range devices {
		if strings.Contains(strings.ToLower(d.Name), q) ||
			strings.Contains(strings.ToLower(d.Alias), q) ||
			strings.Contains(strings.ToLower(d.Label), q) {
			partial = append(partial, d)
		}
	}
	if len(partial) == 1 {
		return partial[0], true, nil
	}
	if len(partial) > 1 {
		choices := make([]string, len(partial))
		for i, d := range partial {
			choices[i] = fmt.Sprintf("%s (%s)", d.Label, d.Address)
		}
		return Device{}, false, fmt.Errorf("ambiguous Bluetooth device '%s'; matches: %s", query, strings.Join(choices, ", "))
	}

	return Device{}, false, fmt.Errorf("Bluetooth device '%s' not found (run `omarchy bluetooth scan` first)", query)
}

func readStatus() (Status, error) {
	if bluetoothServiceStopped() {
		return Status{
			Service:     "stopped",
			Available:   false,
			Powered:     false,
			Power:       "off",
			Controller:  nil,
			Controllers: make([]Controller, 0),
			Connected:   make([]Device, 0),
		}, nil
	}
	controllers, err := readControllers()
	if err != nil {
		return Status{}, err
	}
	powered := anyPowered(controllers)
	var defaultCtrl *Controller
	for i := range controllers {
		if controllers[i].Default {
			c := controllers[i]
			defaultCtrl = &c
			break
		}
	}
	if defaultCtrl == nil && len(controllers) > 0 {
		c := controllers[0]
		defaultCtrl = &c
	}
	connected := make([]Device, 0)
	if powered {
		connected, err = listDevices(true, []string{"Connected"}, false)
		if err != nil {
			return Status{}, err
		}
	}
	power := "off"
	if powered {
		power = "on"
	}
	return Status{
		Service:     "running",
		Available:   len(controllers) > 0,
		Powered:     powered,
		Power:       power,
		Controller:  defaultCtrl,
		Controllers: controllers,
		Connected:   connected,
	}, nil
}

func writeJSON(v any) error {
	enc := json.NewEncoder(os.Stdout)
	enc.SetEscapeHTML(false)
	return enc.Encode(v)
}

func printStatus(st Status, asJSON bool) error {
	if asJSON {
		return writeJSON(st)
	}
	if st.Service == "stopped" {
		fmt.Println("Bluetooth:   stopped (run `omarchy bluetooth start` to start it)")
		return nil
	}
	if !st.Available {
		fmt.Println("Bluetooth:   unavailable (no Bluetooth adapter found)")
		return nil
	}
	fmt.Printf("Power:       %s\n", st.Power)
	if st.Controller != nil {
		fmt.Printf("Controller:  %s (%s)\n", st.Controller.Alias, st.Controller.Address)
		if st.Controller.Discovering {
			fmt.Println("Scanning:    yes")
		}
	}
	if len(st.Connected) == 0 {
		fmt.Println("Connected:   none")
		return nil
	}
	for idx, d := range st.Connected {
		prefix := "             "
		if idx == 0 {
			prefix = "Connected:   "
		}
		batt := ""
		if d.Battery != nil {
			batt = fmt.Sprintf(", %d%%", *d.Battery)
		}
		fmt.Printf("%s%s (%s%s)\n", prefix, d.Label, d.Address, batt)
	}
	return nil
}

func truncateRunes(s string, max int) string {
	r := []rune(s)
	if len(r) <= max {
		return s
	}
	return string(r[:max])
}

func printDeviceList(devices []Device, asJSON bool) error {
	if asJSON {
		return writeJSON(devices)
	}
	if len(devices) == 0 {
		fmt.Println("No Bluetooth devices found.")
		return nil
	}
	fmt.Printf("%-2s %-28s %-17s  %7s  STATUS\n", "", "NAME", "ADDRESS", "BATTERY")
	for _, d := range devices {
		mark := " "
		if d.Connected {
			mark = "*"
		}
		batt := "-"
		if d.Battery != nil {
			batt = fmt.Sprintf("%d%%", *d.Battery)
		}
		var flags []string
		if d.Connected {
			flags = append(flags, "connected")
		} else if d.Paired {
			flags = append(flags, "paired")
		}
		if d.Trusted && !d.Connected {
			flags = append(flags, "trusted")
		}
		if d.Blocked {
			flags = append(flags, "blocked")
		}
		status := "discovered"
		if len(flags) > 0 {
			status = strings.Join(flags, ", ")
		}
		fmt.Printf("%-2s %-28s %-17s  %7s  %s\n", mark, truncateRunes(d.Label, 28), d.Address, batt, status)
	}
	return nil
}

func yesNo(b bool) string {
	if b {
		return "yes"
	}
	return "no"
}

func printDeviceInfo(d Device, asJSON bool) error {
	if asJSON {
		return writeJSON(d)
	}
	fmt.Printf("Name:        %s\n", d.Label)
	fmt.Printf("Address:     %s\n", d.Address)
	if d.Icon != "" {
		fmt.Printf("Type:        %s\n", d.Icon)
	}
	fmt.Printf("Connected:   %s\n", yesNo(d.Connected))
	fmt.Printf("Paired:      %s\n", yesNo(d.Paired))
	fmt.Printf("Trusted:     %s\n", yesNo(d.Trusted))
	if d.Blocked {
		fmt.Println("Blocked:     yes")
	}
	if d.Battery != nil {
		fmt.Printf("Battery:     %d%%\n", *d.Battery)
	}
	if d.RSSI != nil {
		fmt.Printf("RSSI:        %d dBm\n", *d.RSSI)
	}
	if len(d.Profiles) > 0 {
		fmt.Printf("Profiles:    %s\n", strings.Join(d.Profiles, ", "))
	}
	return nil
}

func stripDoubleDash(args []string) []string {
	if len(args) > 0 && args[0] == "--" {
		return args[1:]
	}
	return args
}

func cmdList(args []string, asJSON bool) error {
	var connectedOnly, pairedOnly, includeUnnamed bool
	for _, tok := range args {
		switch tok {
		case "--connected":
			connectedOnly = true
		case "--paired":
			pairedOnly = true
		case "--all":
			includeUnnamed = true
		default:
			return usageError{fmt.Sprintf("unknown option '%s'", tok)}
		}
	}

	var devices []Device
	var err error
	switch {
	case connectedOnly:
		devices, err = listDevices(true, []string{"Connected"}, false)
	case pairedOnly:
		devices, err = listDevices(true, []string{"Paired", "Trusted"}, false)
	default:
		devices, err = listDevices(includeUnnamed, nil, false)
	}
	if err != nil {
		return err
	}
	if connectedOnly {
		filtered := make([]Device, 0, len(devices))
		for _, d := range devices {
			if d.Connected {
				filtered = append(filtered, d)
			}
		}
		devices = filtered
	}
	if pairedOnly {
		filtered := make([]Device, 0, len(devices))
		for _, d := range devices {
			if d.Paired || d.Trusted {
				filtered = append(filtered, d)
			}
		}
		devices = filtered
	}
	return printDeviceList(devices, asJSON)
}

func cmdScan(args []string, asJSON bool) error {
	duration := 6
	includeUnnamed := false
	for i := 0; i < len(args); {
		tok := args[i]
		switch tok {
		case "--timeout":
			if i+1 >= len(args) {
				return usageError{"--timeout requires seconds (1..60)"}
			}
			n, err := strconv.Atoi(args[i+1])
			if err != nil {
				return usageError{fmt.Sprintf("invalid --timeout '%s' (expected integer seconds)", args[i+1])}
			}
			if n < 1 || n > 60 {
				return usageError{"--timeout must be between 1 and 60 seconds"}
			}
			duration = n
			i += 2
		case "--all":
			includeUnnamed = true
			i++
		default:
			return usageError{fmt.Sprintf("unknown option '%s'", tok)}
		}
	}

	if err := ensurePowered(); err != nil {
		return err
	}
	if _, err := btCmd([]string{"--timeout", strconv.Itoa(duration), "scan", "on"}, time.Duration(duration+10)*time.Second, true); err != nil {
		return err
	}
	devices, err := listDevices(includeUnnamed, nil, false)
	if err != nil {
		return err
	}
	return printDeviceList(devices, asJSON)
}

func cmdDeviceAction(action string, args []string, asJSON bool) error {
	pos := stripDoubleDash(args)
	if len(pos) != 1 {
		return usageError{fmt.Sprintf("Usage: omarchy bluetooth %s <device>", action)}
	}
	dev, knownInBluez, err := resolveDevice(pos[0])
	if err != nil {
		return err
	}
	addr := dev.Address
	label := dev.Label

	switch action {
	case "info":
		if !knownInBluez {
			return fmt.Errorf("Bluetooth device '%s' not available", addr)
		}
		return printDeviceInfo(dev, asJSON)

	case "pair":
		if err := ensurePowered(); err != nil {
			return err
		}
		if !dev.Paired {
			if _, err := btCmd([]string{"--timeout", "20", "pair", addr}, 25*time.Second, true); err != nil {
				return err
			}
			afterPair, err := readDeviceInfo(addr, "")
			if err != nil {
				return err
			}
			if afterPair == nil || !afterPair.Paired {
				return fmt.Errorf("timed out pairing with %s (%s)", label, addr)
			}
		}
		if _, err := btCmd([]string{"trust", addr}, 10*time.Second, true); err != nil {
			return err
		}
		if _, err := btCmd([]string{"--timeout", "20", "connect", addr}, 25*time.Second, true); err != nil {
			return err
		}
		updated, err := readDeviceInfo(addr, "")
		if err != nil {
			return err
		}
		if updated == nil || !updated.Connected {
			return fmt.Errorf("timed out connecting to %s (%s)", label, addr)
		}
		if asJSON {
			return writeJSON(updated)
		}
		return nil

	case "connect":
		if err := ensurePowered(); err != nil {
			return err
		}
		if dev.Paired && !dev.Trusted {
			_, _ = btCmd([]string{"trust", addr}, 10*time.Second, false)
		}
		if _, err := btCmd([]string{"--timeout", "20", "connect", addr}, 25*time.Second, true); err != nil {
			return err
		}
		updated, err := readDeviceInfo(addr, "")
		if err != nil {
			return err
		}
		if updated == nil || !updated.Connected {
			return fmt.Errorf("timed out connecting to %s (%s)", label, addr)
		}
		if asJSON {
			return writeJSON(updated)
		}
		return nil

	case "disconnect":
		if _, err := btCmd([]string{"--timeout", "10", "disconnect", addr}, 15*time.Second, true); err != nil {
			return err
		}
		updated, err := readDeviceInfo(addr, "")
		if err != nil {
			return err
		}
		if updated != nil && updated.Connected {
			return fmt.Errorf("timed out disconnecting %s (%s)", label, addr)
		}
		if asJSON {
			if updated != nil {
				return writeJSON(updated)
			}
			dev.Connected = false
			return writeJSON(dev)
		}
		return nil

	case "forget":
		if err := ensurePowered(); err != nil {
			return err
		}
		if dev.Connected {
			_, _ = btCmd([]string{"--timeout", "10", "disconnect", addr}, 15*time.Second, false)
		}
		if _, err := btCmd([]string{"--timeout", "10", "remove", addr}, 15*time.Second, true); err != nil {
			return err
		}
		if asJSON {
			return writeJSON(ForgottenResult{
				Forgotten: ForgottenDevice{Address: addr, Label: label},
			})
		}
		return nil

	case "trust", "untrust":
		if _, err := btCmd([]string{action, addr}, 10*time.Second, true); err != nil {
			return err
		}
		if asJSON {
			updated, _ := readDeviceInfo(addr, "")
			if updated != nil {
				return writeJSON(updated)
			}
			return writeJSON(dev)
		}
		return nil

	default:
		return usageError{fmt.Sprintf("unknown command '%s'", action)}
	}
}

func parseGlobalFlags(argv []string) (bool, []string) {
	asJSON := false
	rest := make([]string, 0, len(argv))
	afterDash := false
	skipNext := false
	for _, arg := range argv {
		if skipNext {
			rest = append(rest, arg)
			skipNext = false
			continue
		}
		if !afterDash && arg == "--" {
			afterDash = true
			rest = append(rest, arg)
			continue
		}
		if !afterDash && arg == "--timeout" {
			rest = append(rest, arg)
			skipNext = true
			continue
		}
		if !afterDash && arg == "--json" {
			asJSON = true
			continue
		}
		rest = append(rest, arg)
	}
	return asJSON, rest
}

func wantsHelp(argv []string) bool {
	lim := len(argv)
	if lim > 2 {
		lim = 2
	}
	hasHelp := false
	for _, a := range argv[:lim] {
		if a == "--" {
			return false
		}
		if a == "-h" || a == "--help" {
			hasHelp = true
		}
	}
	return hasHelp
}

func run(argv []string) error {
	if wantsHelp(argv) {
		fmt.Print(usageText)
		return nil
	}

	asJSON, args := parseGlobalFlags(argv)
	cmd := "status"
	var rest []string
	if len(args) > 0 {
		cmd = args[0]
		rest = args[1:]
	}

	switch cmd {
	case "status":
		if len(stripDoubleDash(rest)) > 0 {
			return usageError{"Usage: omarchy bluetooth status [--json]"}
		}
		st, err := readStatus()
		if err != nil {
			return err
		}
		return printStatus(st, asJSON)

	case "start", "stop":
		if len(stripDoubleDash(rest)) > 0 {
			return usageError{fmt.Sprintf("Usage: omarchy bluetooth %s [--json]", cmd)}
		}
		if err := systemctlBluetooth(cmd); err != nil {
			return err
		}
		if asJSON {
			st, err := readStatus()
			if err != nil {
				return err
			}
			return writeJSON(st)
		}
		return nil

	case "on", "off", "toggle":
		if len(stripDoubleDash(rest)) > 0 {
			return usageError{fmt.Sprintf("Usage: omarchy bluetooth %s [--json]", cmd)}
		}
		target := cmd
		if cmd == "toggle" {
			ctrls, err := readControllers()
			if err != nil {
				return err
			}
			if anyPowered(ctrls) {
				target = "off"
			} else {
				target = "on"
			}
		}
		if _, err := runCmd([]string{powerBin(), target}, 15*time.Second, true, false); err != nil {
			return err
		}
		if target == "off" {
			waitPoweredOff()
		}
		if asJSON {
			st, err := readStatus()
			if err != nil {
				return err
			}
			return writeJSON(st)
		}
		return nil

	case "list":
		return cmdList(rest, asJSON)

	case "scan":
		return cmdScan(rest, asJSON)

	case "info", "pair", "connect", "disconnect", "forget", "trust", "untrust":
		return cmdDeviceAction(cmd, rest, asJSON)

	default:
		return usageError{fmt.Sprintf("unknown command '%s'\n\n%s", cmd, usageText)}
	}
}

func main() {
	sigCh := make(chan os.Signal, 1)
	signal.Notify(sigCh, os.Interrupt, syscall.SIGINT)
	go func() {
		<-sigCh
		os.Exit(130)
	}()

	if err := run(os.Args[1:]); err != nil {
		fmt.Fprintf(os.Stderr, "omarchy-bluetooth: %s\n", err.Error())
		var ue usageError
		if errors.As(err, &ue) {
			os.Exit(2)
		}
		os.Exit(1)
	}
}
