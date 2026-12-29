package main

import (
	"encoding/json"
	"errors"
	"os"
	"path/filepath"
	"reflect"
	"testing"
)

func TestEthValidateIPv4CIDR(t *testing.T) {
	valid := []struct {
		in   string
		want string
	}{
		{"192.168.50.10/24", "192.168.50.10/24"},
		{"10.0.0.1/8", "10.0.0.1/8"},
		{"192.168.1.0/31", "192.168.1.0/31"},
		{"192.168.1.1/31", "192.168.1.1/31"},
		{"192.168.1.50/32", "192.168.1.50/32"},
	}
	for _, tc := range valid {
		got, err := ethValidateIPv4CIDR(tc.in)
		if err != nil {
			t.Errorf("ethValidateIPv4CIDR(%q) unexpected error: %v", tc.in, err)
			continue
		}
		if got != tc.want {
			t.Errorf("ethValidateIPv4CIDR(%q) = %q, want %q", tc.in, got, tc.want)
		}
	}

	invalid := []string{
		"192.168.50.10",
		"192.168.50.0/24",
		"192.168.50.255/24",
		"10.0.0.0/8",
		"10.255.255.255/8",
		"192.168.50.10/0",
		"999.1.1.1/24",
		"192.168.50.10/33",
		"2001:db8::1/64",
		"::ffff:192.168.1.1/120",
	}
	for _, in := range invalid {
		_, err := ethValidateIPv4CIDR(in)
		if err == nil {
			t.Errorf("ethValidateIPv4CIDR(%q) expected error, got nil", in)
			continue
		}
		var ue usageError
		if !errors.As(err, &ue) {
			t.Errorf("ethValidateIPv4CIDR(%q) expected usageError, got %T: %v", in, err, err)
		}
	}
}

func TestEthValidateIPv4Addr(t *testing.T) {
	got, err := ethValidateIPv4Addr("192.168.50.1", "gateway")
	if err != nil || got != "192.168.50.1" {
		t.Fatalf("ethValidateIPv4Addr valid = (%q, %v), want (192.168.50.1, nil)", got, err)
	}

	for _, bad := range []string{"not-an-ip", "999.1.1.1", "192.168.1.1/24", "2001:db8::1", "::ffff:1.1.1.1"} {
		_, err := ethValidateIPv4Addr(bad, "DNS address")
		var ue usageError
		if !errors.As(err, &ue) {
			t.Errorf("ethValidateIPv4Addr(%q) expected usageError, got %v", bad, err)
		}
	}
}

func TestNMSplitEscaped(t *testing.T) {
	tests := []struct {
		in   string
		want []string
	}{
		{
			in:   `eth0:ethernet:connected:Wired Office`,
			want: []string{"eth0", "ethernet", "connected", "Wired Office"},
		},
		{
			in:   `Cafe\:2\\4:3333:802-3-ethernet:--:yes`,
			want: []string{`Cafe:2\4`, "3333", "802-3-ethernet", "--", "yes"},
		},
		{
			in:   `a:b:`,
			want: []string{"a", "b", ""},
		},
		{
			in:   `trailing\`,
			want: []string{`trailing\`},
		},
	}
	for _, tc := range tests {
		got := nmSplitEscaped(tc.in)
		if !reflect.DeepEqual(got, tc.want) {
			t.Errorf("nmSplitEscaped(%q) = %#v, want %#v", tc.in, got, tc.want)
		}
	}
}

func TestNMParseKVAndDNSOrder(t *testing.T) {
	raw := "GENERAL.HWADDR:10:20:30:40:50:60\n" +
		"GENERAL.CON-UUID:--\n" +
		"IP4.ADDRESS[1]:10.0.0.10/24\n" +
		"IP4.GATEWAY:10.0.0.1\n" +
		"IP4.DNS[2]:9.9.9.9\n" +
		"IP4.DNS[1]:1.1.1.1\n" +
		"IP4.DNS[10]:8.8.8.8\n" +
		"WIRED-PROPERTIES.CARRIER:on\n"

	kv := nmParseKV(raw)
	if got := ethFirstKV(kv, "GENERAL.HWADDR"); got != "10:20:30:40:50:60" {
		t.Errorf("HWADDR = %q, want 10:20:30:40:50:60", got)
	}
	if got := ethFirstKV(kv, "GENERAL.CON-UUID"); got != "" {
		t.Errorf("CON-UUID = %q, want empty for '--'", got)
	}
	wantDNS := []string{"1.1.1.1", "9.9.9.9", "8.8.8.8"}
	if got := ethExtractDNS(kv); !reflect.DeepEqual(got, wantDNS) {
		t.Errorf("ethExtractDNS = %#v, want %#v", got, wantDNS)
	}
}

func TestEthSysfsLinkAndSpeedFormatting(t *testing.T) {
	tmp := t.TempDir()
	eth0Dir := filepath.Join(tmp, "eth0")
	eth1Dir := filepath.Join(tmp, "eth1")
	if err := os.MkdirAll(eth0Dir, 0o755); err != nil {
		t.Fatal(err)
	}
	if err := os.MkdirAll(eth1Dir, 0o755); err != nil {
		t.Fatal(err)
	}
	_ = os.WriteFile(filepath.Join(eth0Dir, "carrier"), []byte("1\n"), 0o644)
	_ = os.WriteFile(filepath.Join(eth0Dir, "speed"), []byte("2500\n"), 0o644)
	_ = os.WriteFile(filepath.Join(eth0Dir, "duplex"), []byte("full\n"), 0o644)
	_ = os.WriteFile(filepath.Join(eth1Dir, "carrier"), []byte("0\n"), 0o644)
	_ = os.WriteFile(filepath.Join(eth1Dir, "speed"), []byte("-1\n"), 0o644)
	_ = os.WriteFile(filepath.Join(eth1Dir, "duplex"), []byte("unknown\n"), 0o644)

	t.Setenv("OMARCHY_NET_CLASS_PATH", tmp)

	carrier, speed, duplex := ethParseSysfsLink(
		ethSysfsRead("eth0", "carrier"),
		"off",
		ethSysfsRead("eth0", "speed"),
		ethSysfsRead("eth0", "duplex"),
	)
	if !carrier || speed == nil || *speed != 2500 || duplex != "full" {
		t.Errorf("eth0 parsed = (%v, %v, %q), want (true, 2500, full)", carrier, speed, duplex)
	}
	if got := formatEthernetSpeed(speed, duplex); got != "2.5 Gbps (full)" {
		t.Errorf("formatEthernetSpeed(2500, full) = %q, want %q", got, "2.5 Gbps (full)")
	}

	carrier1, speed1, duplex1 := ethParseSysfsLink(
		ethSysfsRead("eth1", "carrier"),
		"on",
		ethSysfsRead("eth1", "speed"),
		ethSysfsRead("eth1", "duplex"),
	)
	if carrier1 || speed1 != nil || duplex1 != "" {
		t.Errorf("eth1 parsed = (%v, %v, %q), want (false, nil, \"\")", carrier1, speed1, duplex1)
	}

	// Fallback to NetworkManager carrier when sysfs carrier is unreadable.
	carrier2, _, _ := ethParseSysfsLink(ethSysfsRead("missing", "carrier"), "on", "", "")
	if !carrier2 {
		t.Errorf("missing sysfs carrier with nmCarrier=on should be true")
	}

	g1 := 1000
	if got := formatEthernetSpeed(&g1, "full"); got != "1 Gbps (full)" {
		t.Errorf("formatEthernetSpeed(1000, full) = %q, want %q", got, "1 Gbps (full)")
	}
	m100 := 100
	if got := formatEthernetSpeed(&m100, ""); got != "100 Mbps" {
		t.Errorf("formatEthernetSpeed(100, '') = %q, want %q", got, "100 Mbps")
	}
}

func TestEthFlagParsing(t *testing.T) {
	asJSON, rest := ethParseGlobalFlags([]string{"static", "192.168.1.10/24", "--gateway", "192.168.1.1", "--json", "--", "--json"})
	if !asJSON {
		t.Fatalf("expected asJSON=true")
	}
	wantRest := []string{"static", "192.168.1.10/24", "--gateway", "192.168.1.1", "--", "--json"}
	if !reflect.DeepEqual(rest, wantRest) {
		t.Errorf("rest = %#v, want %#v", rest, wantRest)
	}

	// --json as the value of --gateway must not be consumed as global flag.
	asJSON2, rest2 := ethParseGlobalFlags([]string{"static", "192.168.1.10/24", "--gateway", "--json"})
	if asJSON2 {
		t.Errorf("expected --json after --gateway to stay as flag value")
	}
	wantRest2 := []string{"static", "192.168.1.10/24", "--gateway", "--json"}
	if !reflect.DeepEqual(rest2, wantRest2) {
		t.Errorf("rest2 = %#v, want %#v", rest2, wantRest2)
	}

	opts, err := ethParseStaticArgs([]string{"192.168.50.10/24", "--gateway", "192.168.50.1", "--dns", "1.1.1.1, 9.9.9.9", "eth0"})
	if err != nil {
		t.Fatalf("ethParseStaticArgs unexpected error: %v", err)
	}
	if opts.cidr != "192.168.50.10/24" || opts.gateway != "192.168.50.1" || opts.target != "eth0" || !opts.dnsSpecified {
		t.Errorf("unexpected opts: %+v", opts)
	}
	if !reflect.DeepEqual(opts.dnsList, []string{"1.1.1.1", "9.9.9.9"}) {
		t.Errorf("dnsList = %#v, want [1.1.1.1 9.9.9.9]", opts.dnsList)
	}

	if _, err := ethParseStaticArgs([]string{"192.168.50.10/24"}); err == nil {
		t.Errorf("expected error when --gateway is missing")
	}
	if _, err := ethParseStaticArgs([]string{"--bogus", "192.168.50.10/24", "--gateway", "192.168.50.1"}); err == nil {
		t.Errorf("expected error for unknown option")
	}
}

func TestEthernetDeviceJSONNullAndEmptySlice(t *testing.T) {
	dev := ethernetDevice{
		Device: "eth1",
		State:  "disconnected",
		DNS:    make([]string, 0),
	}
	data, err := json.Marshal(dev)
	if err != nil {
		t.Fatal(err)
	}
	var m map[string]any
	if err := json.Unmarshal(data, &m); err != nil {
		t.Fatal(err)
	}
	if m["speed_mbps"] != nil {
		t.Errorf("speed_mbps = %#v, want nil", m["speed_mbps"])
	}
	if m["prefix"] != nil {
		t.Errorf("prefix = %#v, want nil", m["prefix"])
	}
	dns, ok := m["dns"].([]any)
	if !ok || len(dns) != 0 {
		t.Errorf("dns = %#v, want empty JSON array []", m["dns"])
	}
}
