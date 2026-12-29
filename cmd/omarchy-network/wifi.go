package main

import (
	"bufio"
	"context"
	"crypto/rand"
	"errors"
	"fmt"
	"io"
	"os"
	"os/signal"
	"path/filepath"
	"regexp"
	"sort"
	"strconv"
	"strings"
	"syscall"
	"time"
	"unicode/utf8"
	"unsafe"
)

const wifiUsage = `Usage: omarchy network wifi [--json] <command> [args...]

  status [--json]                       Show Wi-Fi radio, link, signal, band, and IP
  on | off | toggle [--json]            Turn the Wi-Fi radio on, off, or toggle it
  list [--rescan] [--known] [--json]    List nearby networks (or saved profiles with --known)
  scan [--json]                         Rescan and list nearby Wi-Fi networks
  connect <ssid> [options]              Connect to a Wi-Fi network
    --password <secret>                   Passphrase (visible in /proc; prefer --password-stdin)
    --password-stdin                      Read passphrase from stdin (recommended for scripts/agents)
    --identity <user>                     Username for WPA-Enterprise (PEAP/MSCHAPv2)
    --hidden                              Connect to a hidden SSID
    --interface <dev>                     Use a specific Wi-Fi interface
  disconnect [interface] [--json]       Disconnect the active Wi-Fi interface
  forget [--ssid] <ssid|uuid> [--json]  Delete saved Wi-Fi profile(s) matching SSID or UUID
  password [interface]                  Print the active Wi-Fi connection's password
  band [auto|2.4|5|6] [--json]          Show or pin the Wi-Fi frequency band
`

var (
	reLeadingDigits = regexp.MustCompile(`^\s*(\d+)`)
	reIwFreq        = regexp.MustCompile(`^freq:\s*(\d+)`)
	reIwSignal      = regexp.MustCompile(`^signal:\s*(-?\d+)`)
	reIwBitrate     = regexp.MustCompile(`^tx bitrate:\s*([0-9.]+\s+\S+)`)
)

type wifiDevice struct {
	Device     string
	State      string
	Connection string
}

type wifiProfile struct {
	Name        string `json:"name"`
	SSID        string `json:"ssid"`
	UUID        string `json:"uuid"`
	Device      string `json:"device"`
	Interface   string `json:"interface"`
	Active      bool   `json:"active"`
	Autoconnect bool   `json:"autoconnect"`
}

type iwLinkInfo struct {
	SSID      string
	FreqMHz   *int
	SignalDBm *int
	Bitrate   string
}

type bandInfo struct {
	Current   string   `json:"current"`
	Selected  string   `json:"selected"`
	Available []string `json:"available"`
}

type wifiStatus struct {
	Radio         string   `json:"radio"`
	Available     bool     `json:"available"`
	Connected     bool     `json:"connected"`
	State         string   `json:"state"`
	Device        string   `json:"device"`
	SSID          string   `json:"ssid"`
	Connection    string   `json:"connection"`
	UUID          string   `json:"uuid"`
	Signal        *int     `json:"signal"`
	SignalDBm     *int     `json:"signal_dbm"`
	FreqMHz       *int     `json:"freq_mhz"`
	Band          string   `json:"band"`
	BandSelected  string   `json:"band_selected"`
	BandAvailable []string `json:"band_available"`
	Bitrate       string   `json:"bitrate"`
	IP            string   `json:"ip"`
	Prefix        *int     `json:"prefix"`
	Gateway       string   `json:"gateway"`
	DNS           []string `json:"dns"`
	MAC           string   `json:"mac"`
}

type wifiNetwork struct {
	SSID      string   `json:"ssid"`
	Signal    int      `json:"signal"`
	Security  string   `json:"security"`
	Bands     []string `json:"bands"`
	Connected bool     `json:"connected"`
	Known     bool     `json:"known"`
}

type forgottenProfile struct {
	Name string `json:"name"`
	SSID string `json:"ssid"`
	UUID string `json:"uuid"`
}

type forgetResult struct {
	Forgotten []forgottenProfile `json:"forgotten"`
}

type passwordResult struct {
	Interface string `json:"interface"`
	SSID      string `json:"ssid"`
	Password  string `json:"password"`
}

type connectOpts struct {
	ssid          string
	password      string
	hasPassword   bool
	passwordStdin bool
	identity      string
	hasIdentity   bool
	hidden        bool
	iface         string
}

func splitLines(s string) []string {
	if s == "" {
		return nil
	}
	s = strings.TrimSuffix(s, "\n")
	s = strings.TrimSuffix(s, "\r")
	lines := strings.Split(s, "\n")
	for i, l := range lines {
		lines[i] = strings.TrimSuffix(l, "\r")
	}
	return lines
}

func isASCIIHex(c byte) bool {
	return (c >= '0' && c <= '9') || (c >= 'a' && c <= 'f') || (c >= 'A' && c <= 'F')
}

func isASCIIDigits(s string) bool {
	if s == "" {
		return false
	}
	for i := 0; i < len(s); i++ {
		if s[i] < '0' || s[i] > '9' {
			return false
		}
	}
	return true
}

func isIdleDeviceState(state string) bool {
	return state == "disconnected" || state == "unavailable" || state == "unmanaged"
}

func newUUIDv4() (string, error) {
	var b [16]byte
	if _, err := rand.Read(b[:]); err != nil {
		return "", err
	}
	b[6] = (b[6] & 0x0f) | 0x40
	b[8] = (b[8] & 0x3f) | 0x80
	return fmt.Sprintf("%08x-%04x-%04x-%04x-%012x",
		b[0:4], b[4:6], b[6:8], b[8:10], b[10:16]), nil
}

func isTTY(f *os.File) bool {
	var termios syscall.Termios
	_, _, errno := syscall.Syscall(syscall.SYS_IOCTL, f.Fd(), syscall.TCGETS, uintptr(unsafe.Pointer(&termios)))
	return errno == 0
}

func readPasswordTTY(prompt string) (string, error) {
	fd := os.Stdin.Fd()
	var oldState syscall.Termios
	_, _, errno := syscall.Syscall(syscall.SYS_IOCTL, fd, syscall.TCGETS, uintptr(unsafe.Pointer(&oldState)))
	if errno != 0 {
		return "", errno
	}
	newState := oldState
	newState.Lflag &^= syscall.ECHO
	_, _, errno = syscall.Syscall(syscall.SYS_IOCTL, fd, syscall.TCSETS, uintptr(unsafe.Pointer(&newState)))
	if errno != 0 {
		return "", errno
	}
	defer func() {
		syscall.Syscall(syscall.SYS_IOCTL, fd, syscall.TCSETS, uintptr(unsafe.Pointer(&oldState)))
	}()

	fmt.Fprint(os.Stderr, prompt)
	reader := bufio.NewReader(os.Stdin)
	line, err := reader.ReadString('\n')
	fmt.Fprintln(os.Stderr)
	if err != nil && !errors.Is(err, io.EOF) {
		return "", err
	}
	return strings.TrimRight(line, "\r\n"), nil
}

func cleanupCancelledConnection(conUUID string, deleteProfile bool, restoreKeyMgmt string) {
	signal.Ignore(syscall.SIGTERM)
	bg := context.Background()
	_, _ = runCmdCtx(bg, []string{"nmcli", "connection", "down", "uuid", conUUID}, "", false, 3*time.Second)
	if deleteProfile {
		_, _ = runCmdCtx(bg, []string{"nmcli", "connection", "delete", "uuid", conUUID}, "", false, 3*time.Second)
	} else if restoreKeyMgmt != "" {
		_, _ = runCmdCtx(bg, []string{"nmcli", "connection", "modify", "uuid", conUUID, "wifi-sec.key-mgmt", restoreKeyMgmt}, "", false, 3*time.Second)
	}
}

func bandForFreq(freqRaw string) string {
	m := reLeadingDigits.FindStringSubmatch(freqRaw)
	if m == nil {
		return ""
	}
	mhz, err := strconv.Atoi(m[1])
	if err != nil {
		return ""
	}
	if mhz >= 2400 && mhz < 2500 {
		return "2.4"
	}
	if mhz >= 4900 && mhz < 5925 {
		return "5"
	}
	if mhz >= 5925 && mhz < 7125 {
		return "6"
	}
	return ""
}

func normalizeSecurity(raw string) string {
	sec := strings.TrimSpace(raw)
	if sec == "" || sec == "--" {
		return "open"
	}
	return sec
}

func classifySecurity(security string) (isOWE bool, needsPassword bool) {
	sec := strings.ToUpper(strings.TrimSpace(security))
	isOWE = sec == "OWE" || sec == "OWE-TM"
	needsPassword = sec != "OPEN" && sec != "" && !isOWE
	return isOWE, needsPassword
}

func bandFromNM(raw string) string {
	switch strings.TrimSpace(raw) {
	case "bg":
		return "2.4"
	case "a":
		return "5"
	case "6GHz":
		return "6"
	default:
		return "auto"
	}
}

func decodeIwSSID(raw string) string {
	if !strings.Contains(raw, `\x`) {
		return raw
	}
	out := make([]byte, 0, len(raw))
	n := len(raw)
	for i := 0; i < n; {
		if i+4 <= n && raw[i] == '\\' && raw[i+1] == 'x' && isASCIIHex(raw[i+2]) && isASCIIHex(raw[i+3]) {
			v, err := strconv.ParseUint(raw[i+2:i+4], 16, 8)
			if err == nil {
				out = append(out, byte(v))
				i += 4
				continue
			}
		}
		out = append(out, raw[i])
		i++
	}
	if !utf8.Valid(out) {
		return raw
	}
	return string(out)
}

func sortBands(bands []string) {
	sort.Slice(bands, func(i, j int) bool {
		fi, _ := strconv.ParseFloat(bands[i], 64)
		fj, _ := strconv.ParseFloat(bands[j], 64)
		return fi < fj
	})
}

func truncateRunes(s string, max int) string {
	if utf8.RuneCountInString(s) <= max {
		return s
	}
	var b strings.Builder
	count := 0
	for _, r := range s {
		if count >= max {
			break
		}
		b.WriteRune(r)
		count++
	}
	return b.String()
}

func omarchyBin(name string) string {
	if p := os.Getenv("OMARCHY_PATH"); p != "" {
		return filepath.Join(p, "bin", name)
	}
	return name
}

func radioEnabled(ctx context.Context) (bool, error) {
	res, err := runCmdCtx(ctx, []string{"nmcli", "radio", "wifi"}, "", true, 0)
	if err != nil {
		return false, err
	}
	return strings.ToLower(strings.TrimSpace(res.stdout)) == "enabled", nil
}

func wifiDevices(ctx context.Context) ([]wifiDevice, error) {
	res, err := runCmdCtx(ctx, []string{"nmcli", "-t", "-f", "DEVICE,TYPE,STATE,CONNECTION", "device", "status"}, "", true, 0)
	if err != nil {
		return nil, err
	}
	var devices []wifiDevice
	for _, line := range splitLines(res.stdout) {
		parts := nmSplitEscaped(line)
		if len(parts) < 4 {
			continue
		}
		dev, devType, state, conn := parts[0], parts[1], parts[2], parts[3]
		if devType != "wifi" {
			continue
		}
		if conn == "--" {
			conn = ""
		}
		devices = append(devices, wifiDevice{
			Device:     dev,
			State:      state,
			Connection: conn,
		})
	}
	return devices, nil
}

func pickWifiDevice(ctx context.Context, preferred string) (*wifiDevice, error) {
	devs, err := wifiDevices(ctx)
	if err != nil {
		return nil, err
	}
	if preferred != "" {
		for i := range devs {
			if devs[i].Device == preferred {
				return &devs[i], nil
			}
		}
		return nil, fmt.Errorf("Wi-Fi interface '%s' not found", preferred)
	}
	for i := range devs {
		if devs[i].State == "connected" {
			return &devs[i], nil
		}
	}
	if len(devs) > 0 {
		return &devs[0], nil
	}
	return nil, nil
}

func savedWifiProfiles(ctx context.Context) ([]wifiProfile, error) {
	res, err := runCmdCtx(ctx, []string{"nmcli", "-t", "-f", "NAME,UUID,TYPE,DEVICE,AUTOCONNECT", "connection", "show"}, "", true, 0)
	if err != nil {
		return nil, err
	}
	profiles := []wifiProfile{}
	for _, line := range splitLines(res.stdout) {
		parts := nmSplitEscaped(line)
		if len(parts) < 5 {
			continue
		}
		name, uid, ctype, dev, auto := parts[0], parts[1], parts[2], parts[3], parts[4]
		if ctype != "802-11-wireless" {
			continue
		}
		metaRes, metaErr := runCmdCtx(ctx, []string{
			"nmcli", "-e", "no", "-g", "802-11-wireless.ssid,connection.interface-name",
			"connection", "show", "uuid", uid,
		}, "", false, 0)
		if metaErr != nil {
			var ce cancelledError
			if errors.As(metaErr, &ce) {
				return nil, metaErr
			}
		}
		metaLines := splitLines(metaRes.stdout)
		ssid := ""
		if len(metaLines) >= 1 {
			ssid = strings.TrimSpace(metaLines[0])
		}
		if ssid == "" {
			ssid = name
		}
		boundIface := ""
		if len(metaLines) >= 2 {
			boundIface = strings.TrimSpace(metaLines[1])
		}
		if boundIface == "--" {
			boundIface = ""
		}
		active := dev != "" && dev != "--"
		device := dev
		if !active {
			device = ""
		}
		profiles = append(profiles, wifiProfile{
			Name:        name,
			SSID:        ssid,
			UUID:        uid,
			Device:      device,
			Interface:   boundIface,
			Active:      active,
			Autoconnect: strings.ToLower(auto) == "yes",
		})
	}
	return profiles, nil
}

func matchingWifiProfiles(ctx context.Context, ssid, targetIface string) ([]wifiProfile, error) {
	all, err := savedWifiProfiles(ctx)
	if err != nil {
		return nil, err
	}
	var compatible []wifiProfile
	for _, p := range all {
		if p.SSID == ssid && (p.Interface == "" || p.Interface == targetIface) {
			compatible = append(compatible, p)
		}
	}
	sort.SliceStable(compatible, func(i, j int) bool {
		iExact := compatible[i].Interface == targetIface
		jExact := compatible[j].Interface == targetIface
		if iExact != jExact {
			return iExact
		}
		return compatible[i].Active && !compatible[j].Active
	})
	return compatible, nil
}

func readIwLink(ctx context.Context, device string) (iwLinkInfo, error) {
	var info iwLinkInfo
	res, err := runCmdCtx(ctx, []string{"iw", "dev", device, "link"}, "", false, 0)
	if err != nil {
		var ce cancelledError
		if errors.As(err, &ce) {
			return info, err
		}
		return info, nil
	}
	if res.exitCode != 0 {
		return info, nil
	}
	for _, line := range splitLines(res.stdout) {
		s := strings.TrimSpace(line)
		if strings.HasPrefix(s, "SSID:") {
			info.SSID = decodeIwSSID(strings.TrimSpace(strings.TrimPrefix(s, "SSID:")))
		} else if strings.HasPrefix(s, "freq:") {
			if m := reIwFreq.FindStringSubmatch(s); m != nil {
				if v, convErr := strconv.Atoi(m[1]); convErr == nil {
					info.FreqMHz = &v
				}
			}
		} else if strings.HasPrefix(s, "signal:") {
			if m := reIwSignal.FindStringSubmatch(s); m != nil {
				if v, convErr := strconv.Atoi(m[1]); convErr == nil {
					info.SignalDBm = &v
				}
			}
		} else if strings.HasPrefix(s, "tx bitrate:") {
			if m := reIwBitrate.FindStringSubmatch(s); m != nil {
				info.Bitrate = m[1]
			}
		}
	}
	return info, nil
}

func readBandInfoFor(ctx context.Context, iface, ssid string, freqMHz *int, conUUID string) (bandInfo, error) {
	current := ""
	if freqMHz != nil && *freqMHz != 0 {
		current = bandForFreq(strconv.Itoa(*freqMHz))
	}
	selected := "auto"
	if conUUID != "" {
		selRes, err := runCmdCtx(ctx, []string{"nmcli", "-e", "no", "-g", "802-11-wireless.band", "connection", "show", "uuid", conUUID}, "", false, 0)
		if err != nil {
			var ce cancelledError
			if errors.As(err, &ce) {
				return bandInfo{}, err
			}
		} else if selRes.exitCode == 0 {
			selected = bandFromNM(selRes.stdout)
		}
	}

	bandsMap := make(map[string]struct{})
	if current != "" {
		bandsMap[current] = struct{}{}
	}
	if ssid != "" {
		scanRes, err := runCmdCtx(ctx, []string{"nmcli", "-t", "-f", "FREQ,SSID", "device", "wifi", "list", "ifname", iface, "--rescan", "no"}, "", false, 0)
		if err != nil {
			var ce cancelledError
			if errors.As(err, &ce) {
				return bandInfo{}, err
			}
		} else if scanRes.exitCode == 0 {
			for _, line := range splitLines(scanRes.stdout) {
				parts := nmSplitEscaped(line)
				if len(parts) >= 2 && parts[1] == ssid {
					if b := bandForFreq(parts[0]); b != "" {
						bandsMap[b] = struct{}{}
					}
				}
			}
		}
	}

	available := make([]string, 0, len(bandsMap))
	for b := range bandsMap {
		available = append(available, b)
	}
	sortBands(available)
	return bandInfo{Current: current, Selected: selected, Available: available}, nil
}

func readBandInfo(ctx context.Context) (bandInfo, error) {
	info := bandInfo{Current: "", Selected: "auto", Available: []string{}}
	res, err := runCmdCtx(ctx, []string{omarchyBin("omarchy-network-band")}, "", false, 0)
	if err != nil {
		var ce cancelledError
		if errors.As(err, &ce) {
			return info, err
		}
		return info, nil
	}
	if res.exitCode != 0 {
		return info, nil
	}
	for _, line := range splitLines(res.stdout) {
		k, v, ok := strings.Cut(line, "\t")
		if !ok {
			continue
		}
		v = strings.TrimSpace(v)
		switch k {
		case "band":
			info.Current = v
		case "selected":
			if v != "" {
				info.Selected = v
			} else {
				info.Selected = "auto"
			}
		case "available":
			toks := strings.Fields(v)
			if toks == nil {
				toks = []string{}
			}
			info.Available = toks
		}
	}
	return info, nil
}

func activeAPSignal(ctx context.Context, device string) (*int, error) {
	res, err := runCmdCtx(ctx, []string{"nmcli", "-t", "-f", "IN-USE,SIGNAL", "device", "wifi", "list", "ifname", device, "--rescan", "no"}, "", false, 0)
	if err != nil {
		var ce cancelledError
		if errors.As(err, &ce) {
			return nil, err
		}
		return nil, nil
	}
	for _, line := range splitLines(res.stdout) {
		parts := nmSplitEscaped(line)
		if len(parts) >= 2 && parts[0] == "*" && isASCIIDigits(parts[1]) {
			v, convErr := strconv.Atoi(parts[1])
			if convErr == nil {
				return &v, nil
			}
		}
	}
	return nil, nil
}

func firstVal(kv map[string][]string, key string) string {
	if vals := kv[key]; len(vals) > 0 {
		return vals[0]
	}
	return ""
}

func extractDNS(kv map[string][]string) []string {
	type dnsKey struct {
		key string
		idx int
	}
	var keys []dnsKey
	for k := range kv {
		if !strings.HasPrefix(k, "IP4.DNS[") {
			continue
		}
		idx := 0
		if end := strings.IndexByte(k, ']'); end > len("IP4.DNS[") {
			if n, err := strconv.Atoi(k[len("IP4.DNS["):end]); err == nil {
				idx = n
			}
		}
		keys = append(keys, dnsKey{key: k, idx: idx})
	}
	sort.Slice(keys, func(i, j int) bool {
		if keys[i].idx != keys[j].idx {
			return keys[i].idx < keys[j].idx
		}
		return keys[i].key < keys[j].key
	})
	dns := []string{}
	for _, dk := range keys {
		dns = append(dns, kv[dk.key]...)
	}
	return dns
}

func readWifiStatus(ctx context.Context, preferredIface string) (wifiStatus, error) {
	enabled, err := radioEnabled(ctx)
	if err != nil {
		return wifiStatus{}, err
	}
	radioStr := "off"
	if enabled {
		radioStr = "on"
	}
	dev, err := pickWifiDevice(ctx, preferredIface)
	if err != nil {
		return wifiStatus{}, err
	}
	if dev == nil {
		return wifiStatus{
			Radio:         radioStr,
			Available:     false,
			Connected:     false,
			State:         "unavailable",
			BandSelected:  "auto",
			BandAvailable: []string{},
			DNS:           []string{},
		}, nil
	}

	iface := dev.Device
	connected := enabled && dev.State == "connected"
	devRes, err := runCmdCtx(ctx, []string{
		"nmcli", "-e", "no", "-t", "-f",
		"GENERAL.HWADDR,GENERAL.CON-UUID,IP4.ADDRESS,IP4.GATEWAY,IP4.DNS",
		"device", "show", iface,
	}, "", true, 0)
	if err != nil {
		return wifiStatus{}, err
	}
	kv := nmParseKV(devRes.stdout)
	mac := firstVal(kv, "GENERAL.HWADDR")
	conUUID := firstVal(kv, "GENERAL.CON-UUID")
	ipCIDR := firstVal(kv, "IP4.ADDRESS[1]")
	ipAddr := ""
	var prefix *int
	if ipPart, prefPart, ok := strings.Cut(ipCIDR, "/"); ok {
		ipAddr = ipPart
		if isASCIIDigits(prefPart) {
			if n, convErr := strconv.Atoi(prefPart); convErr == nil {
				prefix = &n
			}
		}
	} else if ipCIDR != "" {
		ipAddr = ipCIDR
	}
	gateway := firstVal(kv, "IP4.GATEWAY")
	dns := extractDNS(kv)

	var iw iwLinkInfo
	var sig *int
	bInfo := bandInfo{Current: "", Selected: "auto", Available: []string{}}
	if connected {
		iw, err = readIwLink(ctx, iface)
		if err != nil {
			return wifiStatus{}, err
		}
		sig, err = activeAPSignal(ctx, iface)
		if err != nil {
			return wifiStatus{}, err
		}
	}
	ssid := iw.SSID
	if ssid == "" {
		ssid = dev.Connection
	}
	if connected {
		bInfo, err = readBandInfoFor(ctx, iface, ssid, iw.FreqMHz, conUUID)
		if err != nil {
			return wifiStatus{}, err
		}
	}

	state := dev.State
	if !enabled {
		state = "disabled"
	}

	return wifiStatus{
		Radio:         radioStr,
		Available:     true,
		Connected:     connected,
		State:         state,
		Device:        iface,
		SSID:          ssid,
		Connection:    dev.Connection,
		UUID:          conUUID,
		Signal:        sig,
		SignalDBm:     iw.SignalDBm,
		FreqMHz:       iw.FreqMHz,
		Band:          bInfo.Current,
		BandSelected:  bInfo.Selected,
		BandAvailable: bInfo.Available,
		Bitrate:       iw.Bitrate,
		IP:            ipAddr,
		Prefix:        prefix,
		Gateway:       gateway,
		DNS:           dns,
		MAC:           mac,
	}, nil
}

func printWifiStatus(st wifiStatus, asJSON bool) error {
	if asJSON {
		return writeJSON(st)
	}
	if !st.Available {
		fmt.Println("Wi-Fi:       unavailable (no Wi-Fi interface found)")
		return nil
	}
	fmt.Printf("Radio:       %s\n", st.Radio)
	fmt.Printf("Interface:   %s\n", st.Device)
	fmt.Printf("State:       %s\n", st.State)
	if !st.Connected {
		return nil
	}
	fmt.Printf("SSID:        %s\n", st.SSID)
	if st.Signal != nil || st.SignalDBm != nil {
		var parts []string
		if st.Signal != nil {
			parts = append(parts, fmt.Sprintf("%d%%", *st.Signal))
		}
		if st.SignalDBm != nil {
			parts = append(parts, fmt.Sprintf("%d dBm", *st.SignalDBm))
		}
		fmt.Printf("Signal:      %s\n", strings.Join(parts, " / "))
	}
	if st.Band != "" || st.FreqMHz != nil {
		bandS := ""
		if st.Band != "" {
			bandS = st.Band + " GHz"
		}
		if st.FreqMHz != nil {
			bandS = strings.TrimSpace(fmt.Sprintf("%s (%d MHz)", bandS, *st.FreqMHz))
		}
		if st.BandSelected != "" && st.BandSelected != "auto" {
			bandS += fmt.Sprintf(" [pinned %s GHz]", st.BandSelected)
		}
		fmt.Printf("Band:        %s\n", bandS)
	}
	if st.Bitrate != "" {
		fmt.Printf("Bitrate:     %s\n", st.Bitrate)
	}
	if st.IP != "" {
		addr := st.IP
		if st.Prefix != nil {
			addr = fmt.Sprintf("%s/%d", st.IP, *st.Prefix)
		}
		fmt.Printf("IPv4:        %s\n", addr)
	}
	if st.Gateway != "" {
		fmt.Printf("Gateway:     %s\n", st.Gateway)
	}
	if len(st.DNS) > 0 {
		fmt.Printf("DNS:         %s\n", strings.Join(st.DNS, ", "))
	}
	return nil
}

func listNearbyNetworks(ctx context.Context, rescan bool, preferredIface string, markKnown bool) ([]wifiNetwork, error) {
	enabled, err := radioEnabled(ctx)
	if err != nil {
		return nil, err
	}
	if !enabled {
		return []wifiNetwork{}, nil
	}
	dev, err := pickWifiDevice(ctx, preferredIface)
	if err != nil {
		return nil, err
	}
	if dev == nil {
		return []wifiNetwork{}, nil
	}
	iface := dev.Device
	knownSSIDs := make(map[string]struct{})
	if markKnown {
		profiles, err := savedWifiProfiles(ctx)
		if err != nil {
			return nil, err
		}
		for _, p := range profiles {
			knownSSIDs[p.SSID] = struct{}{}
		}
	}

	rescanVal := "no"
	if rescan {
		rescanVal = "yes"
	}
	res, err := runCmdCtx(ctx, []string{
		"nmcli", "-t", "-f", "IN-USE,SSID,SIGNAL,SECURITY,FREQ",
		"device", "wifi", "list", "ifname", iface, "--rescan", rescanVal,
	}, "", true, 0)
	if err != nil {
		return nil, err
	}

	bySSID := make(map[string]*wifiNetwork)
	for _, line := range splitLines(res.stdout) {
		parts := nmSplitEscaped(line)
		if len(parts) < 5 {
			continue
		}
		inUse, ssid, sigS, sec, freq := parts[0], parts[1], parts[2], parts[3], parts[4]
		if ssid == "" {
			continue
		}
		sig := 0
		if isASCIIDigits(sigS) {
			if n, convErr := strconv.Atoi(sigS); convErr == nil {
				sig = n
			}
		}
		band := bandForFreq(freq)
		connected := inUse == "*"
		existing, ok := bySSID[ssid]
		if !ok {
			bands := []string{}
			if band != "" {
				bands = append(bands, band)
			}
			_, known := knownSSIDs[ssid]
			bySSID[ssid] = &wifiNetwork{
				SSID:      ssid,
				Signal:    sig,
				Security:  normalizeSecurity(sec),
				Bands:     bands,
				Connected: connected,
				Known:     known,
			}
		} else {
			if connected {
				existing.Connected = true
			}
			if sig > existing.Signal {
				existing.Signal = sig
				existing.Security = normalizeSecurity(sec)
			}
			if band != "" {
				found := false
				for _, b := range existing.Bands {
					if b == band {
						found = true
						break
					}
				}
				if !found {
					existing.Bands = append(existing.Bands, band)
				}
			}
		}
	}

	rows := make([]wifiNetwork, 0, len(bySSID))
	for _, row := range bySSID {
		sortBands(row.Bands)
		rows = append(rows, *row)
	}
	sort.Slice(rows, func(i, j int) bool {
		if rows[i].Connected != rows[j].Connected {
			return rows[i].Connected
		}
		if rows[i].Known != rows[j].Known {
			return rows[i].Known
		}
		if rows[i].Signal != rows[j].Signal {
			return rows[i].Signal > rows[j].Signal
		}
		return strings.ToLower(rows[i].SSID) < strings.ToLower(rows[j].SSID)
	})
	return rows, nil
}

func printNetworkList(rows []wifiNetwork, asJSON bool) error {
	if asJSON {
		return writeJSON(rows)
	}
	if len(rows) == 0 {
		fmt.Println("No Wi-Fi networks found.")
		return nil
	}
	fmt.Printf("%-2s %-32s %6s  %-11s  %-16s  STATUS\n", "", "SSID", "SIGNAL", "BANDS", "SECURITY")
	for _, r := range rows {
		mark := " "
		if r.Connected {
			mark = "*"
		}
		bands := "-"
		if len(r.Bands) > 0 {
			bands = strings.Join(r.Bands, ",") + "G"
		}
		status := ""
		if r.Connected {
			status = "connected"
		} else if r.Known {
			status = "known"
		}
		fmt.Printf("%-2s %-32s %5d%%  %-11s  %-16s  %s\n",
			mark, truncateRunes(r.SSID, 32), r.Signal, bands, truncateRunes(r.Security, 16), status)
	}
	return nil
}

func printKnownProfiles(profiles []wifiProfile, asJSON bool) error {
	if asJSON {
		return writeJSON(profiles)
	}
	if len(profiles) == 0 {
		fmt.Println("No saved Wi-Fi profiles.")
		return nil
	}
	fmt.Printf("%-2s %-32s %-5s  UUID\n", "", "SSID", "AUTO")
	for _, p := range profiles {
		mark := " "
		if p.Active {
			mark = "*"
		}
		auto := "no"
		if p.Autoconnect {
			auto = "yes"
		}
		fmt.Printf("%-2s %-32s %-5s  %s\n", mark, truncateRunes(p.SSID, 32), auto, p.UUID)
	}
	return nil
}

func validateSecret(prop, secret string) error {
	if secret == "" {
		return usageError{msg: "passphrase cannot be empty"}
	}
	if strings.ContainsAny(secret, "\n\r") {
		return usageError{msg: "passphrase cannot contain newlines"}
	}
	if secret != strings.TrimSpace(secret) {
		return usageError{msg: "passphrase cannot start or end with whitespace"}
	}
	if prop == "wifi-sec.psk" {
		isHexPSK := len(secret) == 64
		if isHexPSK {
			for i := 0; i < len(secret); i++ {
				if !isASCIIHex(secret[i]) {
					isHexPSK = false
					break
				}
			}
		}
		n := utf8.RuneCountInString(secret)
		if !((n >= 8 && n <= 63) || isHexPSK) {
			return usageError{msg: "Wi-Fi passphrase must be 8-63 characters (or 64 hex characters)"}
		}
	}
	return nil
}

func nmSetSecretViaEdit(ctx context.Context, profileUUID, prop, secret string) error {
	if err := validateSecret(prop, secret); err != nil {
		return err
	}
	script := fmt.Sprintf("set %s %s\nsave\nquit\n", prop, secret)
	res, err := runCmdCtx(ctx, []string{"nmcli", "connection", "edit", "uuid", profileUUID}, script, true, 0)
	if err != nil {
		return err
	}
	for _, stream := range []string{res.stderr, res.stdout} {
		for _, line := range splitLines(stream) {
			trimmed := strings.TrimSpace(line)
			if strings.HasPrefix(trimmed, "Error:") {
				return errors.New(trimmed)
			}
		}
	}
	return nil
}

func detectPskKeyMgmtFromOutput(output, ssid, pinnedBand string) string {
	sawMatch := false
	sawWpaPsk := false
	sawSAE := false
	for _, line := range splitLines(output) {
		parts := nmSplitEscaped(line)
		if len(parts) < 3 || parts[0] != ssid {
			continue
		}
		apBand := bandForFreq(parts[2])
		if pinnedBand != "auto" && apBand != pinnedBand {
			continue
		}
		sawMatch = true
		hasWPA := false
		hasSAE := false
		for _, tok := range strings.Fields(strings.ToUpper(parts[1])) {
			if tok == "WPA2" || tok == "WPA1" {
				hasWPA = true
			} else if tok == "WPA3" || tok == "SAE" {
				hasSAE = true
			}
		}
		if hasWPA {
			sawWpaPsk = true
		} else if hasSAE {
			sawSAE = true
		}
	}
	if !sawMatch {
		return ""
	}
	if sawSAE && !sawWpaPsk {
		return "sae"
	}
	return "wpa-psk"
}

func detectPskKeyMgmt(ctx context.Context, ssid, iface, pinnedBand string) (string, error) {
	res, err := runCmdCtx(ctx, []string{
		"nmcli", "-t", "-f", "SSID,SECURITY,FREQ",
		"device", "wifi", "list", "ifname", iface, "--rescan", "no",
	}, "", false, 0)
	if err != nil {
		var ce cancelledError
		if errors.As(err, &ce) {
			return "", err
		}
		return "", nil
	}
	if res.exitCode != 0 {
		return "", nil
	}
	return detectPskKeyMgmtFromOutput(res.stdout, ssid, pinnedBand), nil
}

func connectEnterprise(ctx context.Context, ssid, identity, password, targetIface string) error {
	if err := validateSecret("802-1x.password", password); err != nil {
		return err
	}
	conUUID, err := newUUIDv4()
	if err != nil {
		return err
	}
	addCmd := []string{
		"nmcli", "connection", "add",
		"type", "wifi",
		"con-name", ssid,
		"ssid", ssid,
		"connection.uuid", conUUID,
		"connection.autoconnect", "no",
		"wifi-sec.key-mgmt", "wpa-eap",
		"802-1x.eap", "peap",
		"802-1x.phase2-auth", "mschapv2",
		"802-1x.identity", identity,
		"802-1x.auth-timeout", "8",
	}
	if _, err := runCmdCtx(ctx, addCmd, "", true, 0); err != nil {
		cleanupCancelledConnection(conUUID, true, "")
		return err
	}
	if err := nmSetSecretViaEdit(ctx, conUUID, "802-1x.password", password); err != nil {
		cleanupCancelledConnection(conUUID, true, "")
		return err
	}
	if _, err := runCmdCtx(ctx, []string{"nmcli", "--wait", "28", "connection", "up", "uuid", conUUID, "ifname", targetIface}, "", true, 30*time.Second); err != nil {
		cleanupCancelledConnection(conUUID, true, "")
		return err
	}
	if _, err := runCmdCtx(ctx, []string{"nmcli", "connection", "modify", "uuid", conUUID, "connection.autoconnect", "yes"}, "", true, 0); err != nil {
		cleanupCancelledConnection(conUUID, true, "")
		return err
	}
	return nil
}

func connectPskViaProfile(ctx context.Context, ssid, password string, hidden bool, targetIface string) error {
	if err := validateSecret("wifi-sec.psk", password); err != nil {
		return err
	}
	matches, err := matchingWifiProfiles(ctx, ssid, targetIface)
	if err != nil {
		return err
	}

	created := false
	prevKm := ""
	var conUUID string
	var addCmd []string

	foundReused := false
	var reusedUUID, reusedKm, reusedBandRaw string
	for _, p := range matches {
		metaRes, err := runCmdCtx(ctx, []string{
			"nmcli", "-e", "no", "-g", "802-11-wireless-security.key-mgmt,802-11-wireless.band",
			"connection", "show", "uuid", p.UUID,
		}, "", true, 0)
		if err != nil {
			return err
		}
		metaLines := splitLines(metaRes.stdout)
		km := ""
		if len(metaLines) >= 1 {
			km = strings.TrimSpace(metaLines[0])
		}
		if km == "" || km == "wpa-psk" || km == "sae" {
			bandRaw := ""
			if len(metaLines) >= 2 {
				bandRaw = metaLines[1]
			}
			foundReused = true
			reusedUUID = p.UUID
			reusedKm = km
			reusedBandRaw = bandRaw
			break
		}
	}

	if foundReused {
		conUUID = reusedUUID
		pinnedBand := bandFromNM(reusedBandRaw)
		detectedKm, err := detectPskKeyMgmt(ctx, ssid, targetIface, pinnedBand)
		if err != nil {
			return err
		}
		desiredKm := detectedKm
		if desiredKm == "" {
			if reusedKm == "wpa-psk" || reusedKm == "sae" {
				desiredKm = reusedKm
			} else {
				desiredKm = "wpa-psk"
			}
		}
		if reusedKm != desiredKm {
			prevKm = reusedKm
			if _, err := runCmdCtx(ctx, []string{"nmcli", "connection", "modify", "uuid", conUUID, "wifi-sec.key-mgmt", desiredKm}, "", true, 0); err != nil {
				return err
			}
		}
	} else {
		keyMgmt, err := detectPskKeyMgmt(ctx, ssid, targetIface, "auto")
		if err != nil {
			return err
		}
		if keyMgmt == "" {
			keyMgmt = "wpa-psk"
		}
		conUUID, err = newUUIDv4()
		if err != nil {
			return err
		}
		addCmd = []string{
			"nmcli", "connection", "add",
			"type", "wifi",
			"con-name", ssid,
			"ssid", ssid,
			"connection.uuid", conUUID,
			"connection.autoconnect", "no",
			"wifi-sec.key-mgmt", keyMgmt,
		}
		if hidden {
			addCmd = append(addCmd, "802-11-wireless.hidden", "yes")
		}
		created = true
	}

	if created {
		if _, err := runCmdCtx(ctx, addCmd, "", true, 0); err != nil {
			cleanupCancelledConnection(conUUID, created, prevKm)
			return err
		}
	}
	if err := nmSetSecretViaEdit(ctx, conUUID, "wifi-sec.psk", password); err != nil {
		cleanupCancelledConnection(conUUID, created, prevKm)
		return err
	}
	if _, err := runCmdCtx(ctx, []string{"nmcli", "--wait", "28", "connection", "up", "uuid", conUUID, "ifname", targetIface}, "", true, 30*time.Second); err != nil {
		cleanupCancelledConnection(conUUID, created, prevKm)
		return err
	}
	if _, err := runCmdCtx(ctx, []string{"nmcli", "connection", "modify", "uuid", conUUID, "connection.autoconnect", "yes"}, "", true, 0); err != nil {
		cleanupCancelledConnection(conUUID, created, prevKm)
		return err
	}
	return nil
}

func connectOpenViaProfile(ctx context.Context, ssid string, hidden bool, targetIface string, owe bool) error {
	conUUID, err := newUUIDv4()
	if err != nil {
		return err
	}
	addCmd := []string{
		"nmcli", "connection", "add",
		"type", "wifi",
		"con-name", ssid,
		"ssid", ssid,
		"connection.uuid", conUUID,
		"connection.autoconnect", "no",
	}
	if owe {
		addCmd = append(addCmd, "wifi-sec.key-mgmt", "owe")
	}
	if hidden {
		addCmd = append(addCmd, "802-11-wireless.hidden", "yes")
	}
	if _, err := runCmdCtx(ctx, addCmd, "", true, 0); err != nil {
		cleanupCancelledConnection(conUUID, true, "")
		return err
	}
	if _, err := runCmdCtx(ctx, []string{"nmcli", "--wait", "28", "connection", "up", "uuid", conUUID, "ifname", targetIface}, "", true, 30*time.Second); err != nil {
		cleanupCancelledConnection(conUUID, true, "")
		return err
	}
	if _, err := runCmdCtx(ctx, []string{"nmcli", "connection", "modify", "uuid", conUUID, "connection.autoconnect", "yes"}, "", true, 0); err != nil {
		cleanupCancelledConnection(conUUID, true, "")
		return err
	}
	return nil
}

func parseConnectArgs(args []string) (connectOpts, error) {
	var opts connectOpts
	hasSSID := false
	afterDash := false

	for i := 0; i < len(args); {
		tok := args[i]
		if !afterDash && tok == "--" {
			afterDash = true
			i++
		} else if !afterDash && tok == "--password" {
			if i+1 >= len(args) {
				return opts, usageError{msg: "--password requires a value"}
			}
			opts.password = args[i+1]
			opts.hasPassword = true
			i += 2
		} else if !afterDash && tok == "--password-stdin" {
			opts.passwordStdin = true
			i++
		} else if !afterDash && tok == "--identity" {
			if i+1 >= len(args) {
				return opts, usageError{msg: "--identity requires a username"}
			}
			opts.identity = args[i+1]
			opts.hasIdentity = true
			i += 2
		} else if !afterDash && tok == "--hidden" {
			opts.hidden = true
			i++
		} else if !afterDash && tok == "--interface" {
			if i+1 >= len(args) {
				return opts, usageError{msg: "--interface requires a device name"}
			}
			opts.iface = args[i+1]
			i += 2
		} else if !afterDash && strings.HasPrefix(tok, "-") {
			return opts, usageError{msg: fmt.Sprintf("unknown option '%s'", tok)}
		} else if !hasSSID {
			opts.ssid = tok
			hasSSID = true
			i++
		} else {
			return opts, usageError{msg: fmt.Sprintf("unexpected argument '%s'", tok)}
		}
	}

	if opts.ssid == "" {
		return opts, usageError{msg: "Usage: omarchy network wifi connect <ssid> [options]"}
	}
	if opts.hasPassword && opts.passwordStdin {
		return opts, usageError{msg: "use only one of --password or --password-stdin"}
	}
	return opts, nil
}

func cmdConnect(ctx context.Context, args []string, asJSON bool) error {
	opts, err := parseConnectArgs(args)
	if err != nil {
		return err
	}
	if opts.passwordStdin {
		reader := bufio.NewReader(os.Stdin)
		line, readErr := reader.ReadString('\n')
		if readErr != nil && !errors.Is(readErr, io.EOF) {
			return readErr
		}
		opts.password = strings.TrimRight(line, "\r\n")
		opts.hasPassword = true
	}

	enabled, err := radioEnabled(ctx)
	if err != nil {
		return err
	}
	if !enabled {
		if _, err := runCmdCtx(ctx, []string{"nmcli", "radio", "wifi", "on"}, "", true, 0); err != nil {
			return err
		}
	}

	dev, err := pickWifiDevice(ctx, opts.iface)
	if err != nil {
		return err
	}
	if dev == nil {
		return errors.New("no Wi-Fi interface found")
	}
	targetIface := dev.Device

	if opts.hasIdentity {
		if !opts.hasPassword {
			if isTTY(os.Stdin) {
				pw, err := readPasswordTTY(fmt.Sprintf("Password for %s@%s: ", opts.identity, opts.ssid))
				if err != nil {
					return err
				}
				opts.password = pw
				opts.hasPassword = true
			} else {
				return usageError{msg: "--identity requires --password or --password-stdin"}
			}
		}
		if err := connectEnterprise(ctx, opts.ssid, opts.identity, opts.password, targetIface); err != nil {
			return err
		}
	} else if opts.hasPassword {
		if err := connectPskViaProfile(ctx, opts.ssid, opts.password, opts.hidden, targetIface); err != nil {
			return err
		}
	} else {
		existing, err := matchingWifiProfiles(ctx, opts.ssid, targetIface)
		if err != nil {
			return err
		}
		if len(existing) > 0 {
			conUUID := existing[0].UUID
			if _, err := runCmdCtx(ctx, []string{"nmcli", "--wait", "28", "connection", "up", "uuid", conUUID, "ifname", targetIface}, "", true, 30*time.Second); err != nil {
				cleanupCancelledConnection(conUUID, false, "")
				return err
			}
			if _, err := runCmdCtx(ctx, []string{"nmcli", "connection", "modify", "uuid", conUUID, "connection.autoconnect", "yes"}, "", true, 0); err != nil {
				cleanupCancelledConnection(conUUID, false, "")
				return err
			}
		} else {
			rows, err := listNearbyNetworks(ctx, false, targetIface, false)
			if err != nil {
				return err
			}
			sec := "open"
			for _, r := range rows {
				if r.SSID == opts.ssid {
					sec = r.Security
					break
				}
			}
			isOWE, needsPw := classifySecurity(sec)
			if needsPw && isTTY(os.Stdin) {
				pw, err := readPasswordTTY(fmt.Sprintf("Passphrase for %s: ", opts.ssid))
				if err != nil {
					return err
				}
				if err := connectPskViaProfile(ctx, opts.ssid, pw, opts.hidden, targetIface); err != nil {
					return err
				}
			} else if needsPw {
				return usageError{msg: fmt.Sprintf("network '%s' requires credentials (pass --password-stdin or --identity)", opts.ssid)}
			} else {
				if err := connectOpenViaProfile(ctx, opts.ssid, opts.hidden, targetIface, isOWE); err != nil {
					return err
				}
			}
		}
	}

	if asJSON {
		st, err := readWifiStatus(ctx, targetIface)
		if err != nil {
			return err
		}
		return writeJSON(st)
	}
	return nil
}

func parseForgetArgs(args []string) (ssidOnly bool, target string, err error) {
	var pos []string
	afterDash := false
	for _, tok := range args {
		if !afterDash && tok == "--" {
			afterDash = true
			continue
		}
		if !afterDash && tok == "--ssid" {
			ssidOnly = true
			continue
		}
		if !afterDash && strings.HasPrefix(tok, "-") {
			return false, "", usageError{msg: fmt.Sprintf("unknown option '%s'", tok)}
		}
		pos = append(pos, tok)
	}
	if len(pos) != 1 {
		return false, "", usageError{msg: "Usage: omarchy network wifi forget [--ssid] <ssid|uuid>"}
	}
	return ssidOnly, pos[0], nil
}

func cmdForget(ctx context.Context, args []string, asJSON bool) error {
	ssidOnly, target, err := parseForgetArgs(args)
	if err != nil {
		return err
	}
	profiles, err := savedWifiProfiles(ctx)
	if err != nil {
		return err
	}
	var matches []wifiProfile
	if ssidOnly {
		for _, p := range profiles {
			if p.SSID == target {
				matches = append(matches, p)
			}
		}
	} else {
		for _, p := range profiles {
			if p.UUID == target || p.SSID == target {
				matches = append(matches, p)
			}
		}
		if len(matches) == 0 {
			for _, p := range profiles {
				if p.Name == target {
					matches = append(matches, p)
				}
			}
		}
	}
	if len(matches) == 0 {
		return fmt.Errorf("no saved Wi-Fi profile matching '%s'", target)
	}
	deleted := make([]forgottenProfile, 0, len(matches))
	for _, p := range matches {
		if _, err := runCmdCtx(ctx, []string{"nmcli", "connection", "delete", "uuid", p.UUID}, "", true, 0); err != nil {
			return err
		}
		deleted = append(deleted, forgottenProfile{Name: p.Name, SSID: p.SSID, UUID: p.UUID})
	}
	if asJSON {
		return writeJSON(forgetResult{Forgotten: deleted})
	}
	return nil
}

func cmdBand(ctx context.Context, args []string, asJSON bool) error {
	pos := stripDoubleDash(args)
	if len(pos) > 1 {
		return usageError{msg: "Usage: omarchy network wifi band [auto|2.4|5|6]"}
	}
	if len(pos) == 1 {
		switch pos[0] {
		case "auto", "2.4", "5", "6":
		default:
			return usageError{msg: fmt.Sprintf("invalid band '%s' (expected auto, 2.4, 5, or 6)", pos[0])}
		}
		if _, err := runCmdCtx(ctx, []string{omarchyBin("omarchy-network-band"), pos[0]}, "", true, 0); err != nil {
			return err
		}
		if !asJSON {
			return nil
		}
	}
	info, err := readBandInfo(ctx)
	if err != nil {
		return err
	}
	if asJSON {
		return writeJSON(info)
	}
	if info.Current == "" && len(info.Available) == 0 {
		fmt.Println("No active Wi-Fi connection.")
		return nil
	}
	cur := info.Current
	if cur == "" {
		cur = "unknown"
	}
	fmt.Printf("Band:        %s GHz\n", cur)
	fmt.Printf("Selected:    %s\n", info.Selected)
	if len(info.Available) > 0 {
		avail := make([]string, len(info.Available))
		for i, b := range info.Available {
			avail[i] = b + " GHz"
		}
		fmt.Printf("Available:   %s\n", strings.Join(avail, ", "))
	}
	return nil
}

func parseWifiGlobalFlags(argv []string) (bool, []string) {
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
		if !afterDash && (arg == "--password" || arg == "--identity" || arg == "--interface") {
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

func runWifi(argv []string) error {
	ctx, stop := signal.NotifyContext(context.Background(), syscall.SIGTERM)
	defer stop()

	if wantsHelp(argv) {
		fmt.Print(wifiUsage)
		return nil
	}

	asJSON, args := parseWifiGlobalFlags(argv)
	cmd := "status"
	var rest []string
	if len(args) > 0 {
		cmd = args[0]
		rest = args[1:]
	}

	switch cmd {
	case "status":
		pos := stripDoubleDash(rest)
		if len(pos) > 1 {
			return usageError{msg: "Usage: omarchy network wifi status [interface]"}
		}
		iface := ""
		if len(pos) == 1 {
			iface = pos[0]
		}
		st, err := readWifiStatus(ctx, iface)
		if err != nil {
			return err
		}
		return printWifiStatus(st, asJSON)

	case "on", "off", "toggle":
		if len(stripDoubleDash(rest)) > 0 {
			return usageError{msg: fmt.Sprintf("Usage: omarchy network wifi %s", cmd)}
		}
		target := cmd
		if cmd == "toggle" {
			enabled, err := radioEnabled(ctx)
			if err != nil {
				return err
			}
			if enabled {
				target = "off"
			} else {
				target = "on"
			}
		}
		if _, err := runCmdCtx(ctx, []string{"nmcli", "radio", "wifi", target}, "", true, 0); err != nil {
			return err
		}
		if asJSON {
			st, err := readWifiStatus(ctx, "")
			if err != nil {
				return err
			}
			return writeJSON(st)
		}
		return nil

	case "list", "scan":
		rescan := cmd == "scan"
		knownOnly := false
		iface := ""
		for i := 0; i < len(rest); {
			tok := rest[i]
			switch tok {
			case "--rescan":
				rescan = true
				i++
			case "--known":
				knownOnly = true
				i++
			case "--interface":
				if i+1 >= len(rest) {
					return usageError{msg: "--interface requires a device name"}
				}
				iface = rest[i+1]
				i += 2
			default:
				return usageError{msg: fmt.Sprintf("unknown option '%s'", tok)}
			}
		}
		if knownOnly {
			profiles, err := savedWifiProfiles(ctx)
			if err != nil {
				return err
			}
			return printKnownProfiles(profiles, asJSON)
		}
		rows, err := listNearbyNetworks(ctx, rescan, iface, true)
		if err != nil {
			return err
		}
		return printNetworkList(rows, asJSON)

	case "connect":
		return cmdConnect(ctx, rest, asJSON)

	case "disconnect":
		pos := stripDoubleDash(rest)
		if len(pos) > 1 {
			return usageError{msg: "Usage: omarchy network wifi disconnect [interface]"}
		}
		iface := ""
		if len(pos) == 1 {
			iface = pos[0]
		}
		dev, err := pickWifiDevice(ctx, iface)
		if err != nil {
			return err
		}
		if dev == nil {
			return errors.New("no Wi-Fi interface found")
		}
		if !isIdleDeviceState(dev.State) {
			if _, err := runCmdCtx(ctx, []string{"nmcli", "device", "disconnect", dev.Device}, "", true, 0); err != nil {
				return err
			}
		}
		if asJSON {
			st, err := readWifiStatus(ctx, dev.Device)
			if err != nil {
				return err
			}
			return writeJSON(st)
		}
		return nil

	case "forget":
		return cmdForget(ctx, rest, asJSON)

	case "password":
		pos := stripDoubleDash(rest)
		if len(pos) > 1 {
			return usageError{msg: "Usage: omarchy network wifi password [interface]"}
		}
		iface := ""
		if len(pos) == 1 {
			iface = pos[0]
		}
		dev, err := pickWifiDevice(ctx, iface)
		if err != nil {
			return err
		}
		if dev == nil || dev.State != "connected" {
			return errors.New("no active Wi-Fi connection")
		}
		res, err := runCmdCtx(ctx, []string{omarchyBin("omarchy-network-password"), dev.Device}, "", true, 0)
		if err != nil {
			return err
		}
		pw := strings.TrimRight(res.stdout, "\r\n")
		if asJSON {
			return writeJSON(passwordResult{
				Interface: dev.Device,
				SSID:      dev.Connection,
				Password:  pw,
			})
		}
		fmt.Println(pw)
		return nil

	case "band":
		return cmdBand(ctx, rest, asJSON)

	default:
		return usageError{msg: fmt.Sprintf("unknown command '%s'\n\n%s", cmd, wifiUsage)}
	}
}
