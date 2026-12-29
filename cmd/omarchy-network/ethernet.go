package main

import (
	"fmt"
	"net/netip"
	"os"
	"path/filepath"
	"sort"
	"strconv"
	"strings"
)

const ethernetUsage = `Usage: omarchy network ethernet [--json] <command> [args...]

  status [interface] [--json]           Show Ethernet interfaces, carrier, speed, and IP
  list [--json]                         List saved Ethernet connection profiles
  connect [interface|profile] [--json]  Connect an Ethernet interface or profile
  disconnect [interface] [--json]       Disconnect an Ethernet interface
  dhcp [interface|profile] [--json]     Switch an Ethernet connection to DHCP (IPv4)
  static <ip/prefix> --gateway <gw> [--dns <ip,...>] [interface|profile] [--json]
                                        Configure a static IPv4 address and apply
  forget <profile|uuid> [--json]        Delete saved Ethernet profile(s)
`

var ethIdleDeviceStates = map[string]bool{
	"disconnected": true,
	"unavailable":  true,
	"unmanaged":    true,
}

type ethernetDevice struct {
	Device       string   `json:"device"`
	State        string   `json:"state"`
	Connected    bool     `json:"connected"`
	Carrier      bool     `json:"carrier"`
	Connection   string   `json:"connection"`
	UUID         string   `json:"uuid"`
	SpeedMbps    *int     `json:"speed_mbps"`
	Duplex       string   `json:"duplex"`
	IP           string   `json:"ip"`
	Prefix       *int     `json:"prefix"`
	Gateway      string   `json:"gateway"`
	DNS          []string `json:"dns"`
	MAC          string   `json:"mac"`
	DefaultRoute bool     `json:"default_route"`
}

type ethernetProfile struct {
	Name        string `json:"name"`
	UUID        string `json:"uuid"`
	Device      string `json:"device"`
	Interface   string `json:"interface"`
	Active      bool   `json:"active"`
	Autoconnect bool   `json:"autoconnect"`
	Method      string `json:"method"`
}

type ethernetForgotten struct {
	Name string `json:"name"`
	UUID string `json:"uuid"`
}

type ethStaticOpts struct {
	cidr         string
	gateway      string
	dnsList      []string
	dnsSpecified bool
	target       string
}

func ethSysfsRead(iface, attr string) string {
	netRoot := "/sys/class/net"
	if envRoot, ok := os.LookupEnv("OMARCHY_NET_CLASS_PATH"); ok {
		netRoot = envRoot
	}
	data, err := os.ReadFile(filepath.Join(netRoot, iface, attr))
	if err != nil {
		return ""
	}
	return strings.TrimSpace(string(data))
}

func ethIsAllDigits(s string) bool {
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

func ethSplitLines(s string) []string {
	s = strings.TrimSuffix(s, "\n")
	if s == "" {
		return nil
	}
	lines := strings.Split(s, "\n")
	for i, l := range lines {
		lines[i] = strings.TrimSuffix(l, "\r")
	}
	return lines
}

func ethFirstKV(kv map[string][]string, key string) string {
	if vals := kv[key]; len(vals) > 0 {
		return vals[0]
	}
	return ""
}

func ethExtractDNS(kv map[string][]string) []string {
	type dnsKey struct {
		key string
		idx int
	}
	var keys []dnsKey
	for k := range kv {
		if !strings.HasPrefix(k, "IP4.DNS[") {
			continue
		}
		idx := -1
		if inner, ok := strings.CutPrefix(k, "IP4.DNS["); ok {
			if numStr, ok := strings.CutSuffix(inner, "]"); ok && ethIsAllDigits(numStr) {
				if n, err := strconv.Atoi(numStr); err == nil {
					idx = n
				}
			}
		}
		keys = append(keys, dnsKey{key: k, idx: idx})
	}
	sort.Slice(keys, func(i, j int) bool {
		if keys[i].idx >= 0 && keys[j].idx >= 0 && keys[i].idx != keys[j].idx {
			return keys[i].idx < keys[j].idx
		}
		return keys[i].key < keys[j].key
	})
	dns := make([]string, 0)
	for _, dk := range keys {
		dns = append(dns, kv[dk.key]...)
	}
	return dns
}

func ethParseSysfsLink(carrierRaw, nmCarrier, speedRaw, duplexRaw string) (bool, *int, string) {
	var carrier bool
	if carrierRaw == "0" || carrierRaw == "1" {
		carrier = carrierRaw == "1"
	} else {
		carrier = strings.ToLower(nmCarrier) == "on"
	}

	var speedMbps *int
	if ethIsAllDigits(speedRaw) {
		if v, err := strconv.Atoi(speedRaw); err == nil && v > 0 {
			speedMbps = &v
		}
	}

	duplex := duplexRaw
	if duplex != "full" && duplex != "half" {
		duplex = ""
	}
	return carrier, speedMbps, duplex
}

func ethernetDevices() ([]ethernetDevice, error) {
	res, err := runCmd([]string{"nmcli", "-t", "-f", "DEVICE,TYPE,STATE,CONNECTION", "device", "status"}, true)
	if err != nil {
		return nil, err
	}
	defaultDev := defaultRouteInterface()
	devices := make([]ethernetDevice, 0)
	for _, line := range ethSplitLines(res.stdout) {
		parts := nmSplitEscaped(line)
		if len(parts) < 4 {
			continue
		}
		dev, devType, state, conn := parts[0], parts[1], parts[2], parts[3]
		if devType != "ethernet" || state == "unmanaged" {
			continue
		}
		showRes, err := runCmd(
			[]string{
				"nmcli",
				"-e",
				"no",
				"-t",
				"-f",
				"GENERAL.HWADDR,GENERAL.CON-UUID,IP4.ADDRESS,IP4.GATEWAY,IP4.DNS,WIRED-PROPERTIES.CARRIER",
				"device",
				"show",
				dev,
			},
			true,
		)
		if err != nil {
			return nil, err
		}
		kv := nmParseKV(showRes.stdout)
		conUUID := ethFirstKV(kv, "GENERAL.CON-UUID")
		mac := ethFirstKV(kv, "GENERAL.HWADDR")
		ipCIDR := ethFirstKV(kv, "IP4.ADDRESS[1]")
		ipAddr := ""
		var prefix *int
		if addrPart, prefS, ok := strings.Cut(ipCIDR, "/"); ok {
			ipAddr = addrPart
			if ethIsAllDigits(prefS) {
				if p, err := strconv.Atoi(prefS); err == nil {
					prefix = &p
				}
			}
		} else if ipCIDR != "" {
			ipAddr = ipCIDR
		}
		gateway := ethFirstKV(kv, "IP4.GATEWAY")
		dns := ethExtractDNS(kv)

		carrier, speedMbps, duplex := ethParseSysfsLink(
			ethSysfsRead(dev, "carrier"),
			ethFirstKV(kv, "WIRED-PROPERTIES.CARRIER"),
			ethSysfsRead(dev, "speed"),
			ethSysfsRead(dev, "duplex"),
		)

		if conn == "--" {
			conn = ""
		}

		devices = append(devices, ethernetDevice{
			Device:       dev,
			State:        state,
			Connected:    state == "connected",
			Carrier:      carrier,
			Connection:   conn,
			UUID:         conUUID,
			SpeedMbps:    speedMbps,
			Duplex:       duplex,
			IP:           ipAddr,
			Prefix:       prefix,
			Gateway:      gateway,
			DNS:          dns,
			MAC:          mac,
			DefaultRoute: dev == defaultDev,
		})
	}
	return devices, nil
}

func savedEthernetProfiles() ([]ethernetProfile, error) {
	res, err := runCmd(
		[]string{"nmcli", "-t", "-f", "NAME,UUID,TYPE,DEVICE,AUTOCONNECT", "connection", "show"},
		true,
	)
	if err != nil {
		return nil, err
	}
	profiles := make([]ethernetProfile, 0)
	for _, line := range ethSplitLines(res.stdout) {
		parts := nmSplitEscaped(line)
		if len(parts) < 5 {
			continue
		}
		name, uid, ctype, dev, auto := parts[0], parts[1], parts[2], parts[3], parts[4]
		if ctype != "802-3-ethernet" {
			continue
		}
		metaRes, err := runCmd(
			[]string{
				"nmcli",
				"-e",
				"no",
				"-g",
				"ipv4.method,connection.interface-name",
				"connection",
				"show",
				"uuid",
				uid,
			},
			true,
		)
		if err != nil {
			return nil, err
		}
		metaLines := ethSplitLines(metaRes.stdout)
		method := ""
		if len(metaLines) >= 1 {
			method = strings.TrimSpace(metaLines[0])
		}
		if method == "" {
			method = "auto"
		}
		boundIface := ""
		if len(metaLines) >= 2 {
			boundIface = strings.TrimSpace(metaLines[1])
		}
		if boundIface == "--" {
			boundIface = ""
		}
		active := dev != "" && dev != "--"
		if !active {
			dev = ""
		}
		profiles = append(profiles, ethernetProfile{
			Name:        name,
			UUID:        uid,
			Device:      dev,
			Interface:   boundIface,
			Active:      active,
			Autoconnect: strings.ToLower(auto) == "yes",
			Method:      method,
		})
	}
	return profiles, nil
}

func pickEthernetDeviceFrom(devs []ethernetDevice, preferred string) (ethernetDevice, error) {
	if preferred != "" {
		for _, d := range devs {
			if d.Device == preferred {
				return d, nil
			}
		}
		return ethernetDevice{}, fmt.Errorf("Ethernet interface '%s' not found", preferred)
	}
	if len(devs) == 0 {
		return ethernetDevice{}, fmt.Errorf("no Ethernet interface found")
	}
	for _, d := range devs {
		if d.Connected {
			return d, nil
		}
	}
	for _, d := range devs {
		if d.Carrier {
			return d, nil
		}
	}
	return devs[0], nil
}

func pickEthernetDevice(preferred string) (ethernetDevice, error) {
	devs, err := ethernetDevices()
	if err != nil {
		return ethernetDevice{}, err
	}
	return pickEthernetDeviceFrom(devs, preferred)
}

func profileForEthernetDevice(dev ethernetDevice, profiles []ethernetProfile) *ethernetProfile {
	if dev.UUID != "" {
		for i := range profiles {
			if profiles[i].UUID == dev.UUID {
				return &profiles[i]
			}
		}
	}
	for i := range profiles {
		if profiles[i].Device == dev.Device || profiles[i].Interface == dev.Device {
			return &profiles[i]
		}
	}
	return nil
}

func resolveEthernetProfileForTarget(target string) (ethernetProfile, string, error) {
	profiles, err := savedEthernetProfiles()
	if err != nil {
		return ethernetProfile{}, "", err
	}
	devs, err := ethernetDevices()
	if err != nil {
		return ethernetProfile{}, "", err
	}

	if target != "" {
		for _, p := range profiles {
			if p.UUID == target || p.Name == target {
				iface := p.Device
				if iface == "" {
					iface = p.Interface
				}
				return p, iface, nil
			}
		}
		for _, d := range devs {
			if d.Device == target {
				matched := profileForEthernetDevice(d, profiles)
				if matched != nil {
					return *matched, d.Device, nil
				}
				return ethernetProfile{}, "", fmt.Errorf(
					"no saved Ethernet profile for '%s'; connect it first or pass a profile name",
					target,
				)
			}
		}
		return ethernetProfile{}, "", fmt.Errorf("no Ethernet interface or profile matching '%s'", target)
	}

	dev, err := pickEthernetDeviceFrom(devs, "")
	if err != nil {
		return ethernetProfile{}, "", err
	}
	matched := profileForEthernetDevice(dev, profiles)
	if matched != nil {
		return *matched, dev.Device, nil
	}
	return ethernetProfile{}, "", fmt.Errorf(
		"no saved Ethernet profile for '%s'; connect it first or pass a profile name",
		dev.Device,
	)
}

func formatEthernetSpeed(speedMbps *int, duplex string) string {
	if speedMbps == nil || *speedMbps == 0 {
		return ""
	}
	s := *speedMbps
	var base string
	if s >= 1000 && s%1000 == 0 {
		base = fmt.Sprintf("%d Gbps", s/1000)
	} else if s >= 1000 {
		base = fmt.Sprintf("%.1f Gbps", float64(s)/1000.0)
	} else {
		base = fmt.Sprintf("%d Mbps", s)
	}
	if duplex != "" {
		return fmt.Sprintf("%s (%s)", base, duplex)
	}
	return base
}

func ethTruncateRunes(s string, max int) string {
	runes := []rune(s)
	if len(runes) <= max {
		return s
	}
	return string(runes[:max])
}

func printEthernetStatus(devs []ethernetDevice, asJSON bool) error {
	if asJSON {
		if devs == nil {
			devs = make([]ethernetDevice, 0)
		}
		return writeJSON(struct {
			Interfaces []ethernetDevice `json:"interfaces"`
		}{Interfaces: devs})
	}
	if len(devs) == 0 {
		fmt.Println("Ethernet:    no wired interfaces found")
		return nil
	}
	for idx, d := range devs {
		if idx > 0 {
			fmt.Println()
		}
		fmt.Printf("Interface:   %s\n", d.Device)
		fmt.Printf("State:       %s\n", d.State)
		carrierStr := "no"
		if d.Carrier {
			carrierStr = "yes"
		}
		fmt.Printf("Carrier:     %s\n", carrierStr)
		if d.Connection != "" {
			fmt.Printf("Profile:     %s\n", d.Connection)
		}
		if speed := formatEthernetSpeed(d.SpeedMbps, d.Duplex); speed != "" {
			fmt.Printf("Link:        %s\n", speed)
		}
		if d.IP != "" {
			addr := d.IP
			if d.Prefix != nil {
				addr = fmt.Sprintf("%s/%d", d.IP, *d.Prefix)
			}
			fmt.Printf("IPv4:        %s\n", addr)
		}
		if d.Gateway != "" {
			fmt.Printf("Gateway:     %s\n", d.Gateway)
		}
		if len(d.DNS) > 0 {
			fmt.Printf("DNS:         %s\n", strings.Join(d.DNS, ", "))
		}
	}
	return nil
}

func printEthernetProfiles(profiles []ethernetProfile, asJSON bool) error {
	if asJSON {
		if profiles == nil {
			profiles = make([]ethernetProfile, 0)
		}
		return writeJSON(profiles)
	}
	if len(profiles) == 0 {
		fmt.Println("No saved Ethernet profiles.")
		return nil
	}
	fmt.Printf("%-2s %-28s %-8s %-5s  UUID\n", "", "NAME", "METHOD", "AUTO")
	for _, p := range profiles {
		mark := " "
		if p.Active {
			mark = "*"
		}
		auto := "no"
		if p.Autoconnect {
			auto = "yes"
		}
		fmt.Printf("%-2s %-28s %-8s %-5s  %s\n", mark, ethTruncateRunes(p.Name, 28), p.Method, auto, p.UUID)
	}
	return nil
}

func ethFilterDevicesOrAll(devs []ethernetDevice, iface string) []ethernetDevice {
	if iface == "" {
		return devs
	}
	filtered := make([]ethernetDevice, 0, 1)
	for _, d := range devs {
		if d.Device == iface {
			filtered = append(filtered, d)
		}
	}
	if len(filtered) > 0 {
		return filtered
	}
	return devs
}

func ethCmdConnect(args []string, asJSON bool) error {
	pos := stripDoubleDash(args)
	if len(pos) > 1 {
		return usageError{msg: "Usage: omarchy network ethernet connect [interface|profile]"}
	}
	target := ""
	if len(pos) == 1 {
		target = pos[0]
	}
	devs, err := ethernetDevices()
	if err != nil {
		return err
	}
	profiles, err := savedEthernetProfiles()
	if err != nil {
		return err
	}

	var chosenIface string
	if target != "" {
		var matchedDev *ethernetDevice
		for i := range devs {
			if devs[i].Device == target {
				matchedDev = &devs[i]
				break
			}
		}
		if matchedDev != nil {
			if _, err := runCmd([]string{"nmcli", "device", "connect", matchedDev.Device}, true); err != nil {
				return err
			}
			chosenIface = matchedDev.Device
		} else {
			var matchedProf *ethernetProfile
			for i := range profiles {
				if profiles[i].UUID == target || profiles[i].Name == target {
					matchedProf = &profiles[i]
					break
				}
			}
			if matchedProf == nil {
				return fmt.Errorf("no Ethernet interface or profile matching '%s'", target)
			}
			if _, err := runCmd([]string{"nmcli", "connection", "up", "uuid", matchedProf.UUID}, true); err != nil {
				return err
			}
			chosenIface = matchedProf.Device
		}
	} else {
		dev, err := pickEthernetDeviceFrom(devs, "")
		if err != nil {
			return err
		}
		if _, err := runCmd([]string{"nmcli", "device", "connect", dev.Device}, true); err != nil {
			return err
		}
		chosenIface = dev.Device
	}

	if asJSON {
		updated, err := ethernetDevices()
		if err != nil {
			return err
		}
		updated = ethFilterDevicesOrAll(updated, chosenIface)
		return writeJSON(struct {
			Interfaces []ethernetDevice `json:"interfaces"`
		}{Interfaces: updated})
	}
	return nil
}

func ethCmdDisconnect(args []string, asJSON bool) error {
	pos := stripDoubleDash(args)
	if len(pos) > 1 {
		return usageError{msg: "Usage: omarchy network ethernet disconnect [interface]"}
	}
	preferred := ""
	if len(pos) == 1 {
		preferred = pos[0]
	}
	dev, err := pickEthernetDevice(preferred)
	if err != nil {
		return err
	}
	if !ethIdleDeviceStates[dev.State] {
		if _, err := runCmd([]string{"nmcli", "device", "disconnect", dev.Device}, true); err != nil {
			return err
		}
	}
	if asJSON {
		allDevs, err := ethernetDevices()
		if err != nil {
			return err
		}
		updated := make([]ethernetDevice, 0, 1)
		for _, d := range allDevs {
			if d.Device == dev.Device {
				updated = append(updated, d)
			}
		}
		return writeJSON(struct {
			Interfaces []ethernetDevice `json:"interfaces"`
		}{Interfaces: updated})
	}
	return nil
}

func ethCmdDHCP(args []string, asJSON bool) error {
	pos := stripDoubleDash(args)
	if len(pos) > 1 {
		return usageError{msg: "Usage: omarchy network ethernet dhcp [interface|profile]"}
	}
	target := ""
	if len(pos) == 1 {
		target = pos[0]
	}
	prof, iface, err := resolveEthernetProfileForTarget(target)
	if err != nil {
		return err
	}
	if _, err := runCmd(
		[]string{
			"nmcli",
			"connection",
			"modify",
			"uuid",
			prof.UUID,
			"ipv4.method",
			"auto",
			"ipv4.addresses",
			"",
			"ipv4.gateway",
			"",
		},
		true,
	); err != nil {
		return err
	}
	upCmd := []string{"nmcli", "connection", "up", "uuid", prof.UUID}
	if iface != "" {
		upCmd = append(upCmd, "ifname", iface)
	}
	if _, err := runCmd(upCmd, true); err != nil {
		return err
	}
	if asJSON {
		updated, err := ethernetDevices()
		if err != nil {
			return err
		}
		updated = ethFilterDevicesOrAll(updated, iface)
		return writeJSON(struct {
			Profile    string           `json:"profile"`
			Method     string           `json:"method"`
			Interfaces []ethernetDevice `json:"interfaces"`
		}{
			Profile:    prof.Name,
			Method:     "auto",
			Interfaces: updated,
		})
	}
	return nil
}

func ethParseStaticArgs(args []string) (ethStaticOpts, error) {
	var opts ethStaticOpts
	hasCIDR := false
	hasTarget := false
	afterDash := false

	for i := 0; i < len(args); {
		tok := args[i]
		if !afterDash && tok == "--" {
			afterDash = true
			i++
		} else if !afterDash && tok == "--gateway" {
			if i+1 >= len(args) {
				return opts, usageError{msg: "--gateway requires an IPv4 address"}
			}
			opts.gateway = args[i+1]
			i += 2
		} else if !afterDash && tok == "--dns" {
			if i+1 >= len(args) {
				return opts, usageError{msg: "--dns requires comma-separated IPv4 address(es)"}
			}
			opts.dnsSpecified = true
			for _, part := range strings.Split(args[i+1], ",") {
				if trimmed := strings.TrimSpace(part); trimmed != "" {
					opts.dnsList = append(opts.dnsList, trimmed)
				}
			}
			i += 2
		} else if !afterDash && strings.HasPrefix(tok, "-") {
			return opts, usageError{msg: fmt.Sprintf("unknown option '%s'", tok)}
		} else if !hasCIDR {
			opts.cidr = tok
			hasCIDR = true
			i++
		} else if !hasTarget {
			opts.target = tok
			hasTarget = true
			i++
		} else {
			return opts, usageError{msg: fmt.Sprintf("unexpected argument '%s'", tok)}
		}
	}

	if opts.cidr == "" || opts.gateway == "" {
		return opts, usageError{
			msg: "Usage: omarchy network ethernet static <ip/prefix> --gateway <gw> [--dns <ip,...>] [interface|profile]",
		}
	}
	return opts, nil
}

func ethValidateIPv4CIDR(cidr string) (string, error) {
	if !strings.Contains(cidr, "/") {
		return "", usageError{
			msg: fmt.Sprintf("invalid IPv4 address '%s' (expected CIDR like 192.168.1.50/24)", cidr),
		}
	}
	p, err := netip.ParsePrefix(cidr)
	if err != nil {
		return "", usageError{msg: fmt.Sprintf("invalid IPv4 CIDR '%s': %v", cidr, err)}
	}
	if !p.Addr().Is4() {
		return "", usageError{msg: fmt.Sprintf("invalid IPv4 CIDR '%s': not an IPv4 address", cidr)}
	}
	bits := p.Bits()
	if bits == 0 {
		return "", usageError{msg: fmt.Sprintf("invalid prefix length in '%s'", cidr)}
	}
	if bits < 31 {
		netAddr := p.Masked().Addr()
		b := netAddr.As4()
		netU32 := uint32(b[0])<<24 | uint32(b[1])<<16 | uint32(b[2])<<8 | uint32(b[3])
		bcastU32 := netU32 | (^uint32(0) >> uint(bits))
		bcastAddr := netip.AddrFrom4([4]byte{
			byte(bcastU32 >> 24),
			byte(bcastU32 >> 16),
			byte(bcastU32 >> 8),
			byte(bcastU32),
		})
		if p.Addr() == netAddr || p.Addr() == bcastAddr {
			return "", usageError{msg: fmt.Sprintf("'%s' cannot be the network or broadcast address", cidr)}
		}
	}
	return p.String(), nil
}

func ethValidateIPv4Addr(s, kind string) (string, error) {
	addr, err := netip.ParseAddr(s)
	if err != nil {
		return "", usageError{msg: fmt.Sprintf("invalid IPv4 %s '%s': %v", kind, s, err)}
	}
	if !addr.Is4() {
		return "", usageError{msg: fmt.Sprintf("invalid IPv4 %s '%s': not an IPv4 address", kind, s)}
	}
	return addr.String(), nil
}

func ethCmdStatic(args []string, asJSON bool) error {
	opts, err := ethParseStaticArgs(args)
	if err != nil {
		return err
	}

	ifaceNetStr, err := ethValidateIPv4CIDR(opts.cidr)
	if err != nil {
		return err
	}
	gwStr, err := ethValidateIPv4Addr(opts.gateway, "gateway")
	if err != nil {
		return err
	}
	validatedDNS := make([]string, 0, len(opts.dnsList))
	for _, entry := range opts.dnsList {
		ip, err := ethValidateIPv4Addr(entry, "DNS address")
		if err != nil {
			return err
		}
		validatedDNS = append(validatedDNS, ip)
	}

	prof, iface, err := resolveEthernetProfileForTarget(opts.target)
	if err != nil {
		return err
	}
	modCmd := []string{
		"nmcli",
		"connection",
		"modify",
		"uuid",
		prof.UUID,
		"ipv4.method",
		"manual",
		"ipv4.addresses",
		ifaceNetStr,
		"ipv4.gateway",
		gwStr,
	}
	if opts.dnsSpecified {
		if len(validatedDNS) > 0 {
			modCmd = append(modCmd, "ipv4.dns", strings.Join(validatedDNS, " "), "ipv4.ignore-auto-dns", "yes")
		} else {
			modCmd = append(modCmd, "ipv4.dns", "", "ipv4.ignore-auto-dns", "no")
		}
	}
	if _, err := runCmd(modCmd, true); err != nil {
		return err
	}

	upCmd := []string{"nmcli", "connection", "up", "uuid", prof.UUID}
	if iface != "" {
		upCmd = append(upCmd, "ifname", iface)
	}
	if _, err := runCmd(upCmd, true); err != nil {
		return err
	}

	if asJSON {
		updated, err := ethernetDevices()
		if err != nil {
			return err
		}
		updated = ethFilterDevicesOrAll(updated, iface)
		return writeJSON(struct {
			Profile    string           `json:"profile"`
			Method     string           `json:"method"`
			Address    string           `json:"address"`
			Gateway    string           `json:"gateway"`
			DNS        []string         `json:"dns"`
			Interfaces []ethernetDevice `json:"interfaces"`
		}{
			Profile:    prof.Name,
			Method:     "manual",
			Address:    ifaceNetStr,
			Gateway:    gwStr,
			DNS:        validatedDNS,
			Interfaces: updated,
		})
	}
	return nil
}

func ethCmdForget(args []string, asJSON bool) error {
	pos := stripDoubleDash(args)
	if len(pos) != 1 {
		return usageError{msg: "Usage: omarchy network ethernet forget <profile|uuid>"}
	}
	target := pos[0]
	profiles, err := savedEthernetProfiles()
	if err != nil {
		return err
	}
	var matches []ethernetProfile
	for _, p := range profiles {
		if p.UUID == target || p.Name == target {
			matches = append(matches, p)
		}
	}
	if len(matches) == 0 {
		return fmt.Errorf("no saved Ethernet profile matching '%s'", target)
	}
	deleted := make([]ethernetForgotten, 0, len(matches))
	for _, p := range matches {
		if _, err := runCmd([]string{"nmcli", "connection", "delete", "uuid", p.UUID}, true); err != nil {
			return err
		}
		deleted = append(deleted, ethernetForgotten{Name: p.Name, UUID: p.UUID})
	}
	if asJSON {
		return writeJSON(struct {
			Forgotten []ethernetForgotten `json:"forgotten"`
		}{Forgotten: deleted})
	}
	return nil
}

func ethParseGlobalFlags(argv []string) (bool, []string) {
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
		if !afterDash && (arg == "--gateway" || arg == "--dns") {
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

func runEthernet(argv []string) error {
	if wantsHelp(argv) {
		fmt.Print(ethernetUsage)
		return nil
	}

	asJSON, args := ethParseGlobalFlags(argv)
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
			return usageError{msg: "Usage: omarchy network ethernet status [interface]"}
		}
		devs, err := ethernetDevices()
		if err != nil {
			return err
		}
		if len(pos) == 1 {
			filtered := make([]ethernetDevice, 0, 1)
			for _, d := range devs {
				if d.Device == pos[0] {
					filtered = append(filtered, d)
				}
			}
			if len(filtered) == 0 {
				return fmt.Errorf("Ethernet interface '%s' not found", pos[0])
			}
			devs = filtered
		}
		return printEthernetStatus(devs, asJSON)

	case "list":
		if len(stripDoubleDash(rest)) > 0 {
			return usageError{msg: "Usage: omarchy network ethernet list"}
		}
		profiles, err := savedEthernetProfiles()
		if err != nil {
			return err
		}
		return printEthernetProfiles(profiles, asJSON)

	case "connect":
		return ethCmdConnect(rest, asJSON)

	case "disconnect":
		return ethCmdDisconnect(rest, asJSON)

	case "dhcp":
		return ethCmdDHCP(rest, asJSON)

	case "static":
		return ethCmdStatic(rest, asJSON)

	case "forget":
		return ethCmdForget(rest, asJSON)

	default:
		return usageError{msg: fmt.Sprintf("unknown command '%s'\n\n%s", cmd, ethernetUsage)}
	}
}
