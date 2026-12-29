package main

import (
	"reflect"
	"testing"
)

func TestStripANSIAndMACHelpers(t *testing.T) {
	if got := stripANSI("\x1b[0;94mController\x1b[0m AA:BB:CC:DD:EE:FF\r\n"); got != "Controller AA:BB:CC:DD:EE:FF\n" {
		t.Fatalf("stripANSI = %q", got)
	}
	if !isMAC("aa-bb-cc-dd-ee-ff") || !isMAC("AA:BB:CC:DD:EE:FF") || isMAC("AirPods Pro") {
		t.Fatalf("unexpected isMAC results")
	}
	if got := normalizeMAC(" aa-bb-cc-dd-ee-ff "); got != "AA:BB:CC:DD:EE:FF" {
		t.Fatalf("normalizeMAC = %q", got)
	}
	if hasHumanName("AA-BB-CC-DD-EE-FF", "") {
		t.Fatalf("MAC should not count as human name")
	}
	if hasHumanName("12345678-1234-1234-1234-123456789abc", "") {
		t.Fatalf("UUID should not count as human name")
	}
	if !hasHumanName("", "AirPods Pro") {
		t.Fatalf("alias should count as human name")
	}
}

func TestParseParenInt(t *testing.T) {
	tests := []struct {
		in   string
		want *int
	}{
		{"0x55 (85)", new(85)},
		{"0xffffffc6 (-58)", new(-58)},
		{"  -42 ", new(-42)},
		{"unknown", nil},
	}
	for _, tc := range tests {
		got := parseParenInt(tc.in)
		if !reflect.DeepEqual(got, tc.want) {
			t.Fatalf("parseParenInt(%q) = %v, want %v", tc.in, got, tc.want)
		}
	}
}

func TestParseDeviceInfoAndSort(t *testing.T) {
	raw := `Device 11:22:33:44:55:66 (public)
	Name: AirPods Pro
	Alias: AirPods Pro
	Icon: audio-headset
	Paired: yes
	Bonded: yes
	Trusted: yes
	Blocked: no
	Connected: yes
	UUID: Audio Sink (0000110b-0000-1000-8000-00805f9b34fb)
	UUID: Audio Sink (0000110b-0000-1000-8000-00805f9b34fb)
	UUID: Handsfree (0000111e-0000-1000-8000-00805f9b34fb)
	RSSI: 0xffffffc6 (-58)
	Battery Percentage: 0x55 (85)
`
	d := parseDeviceInfo("11:22:33:44:55:66", "", raw)
	if d == nil {
		t.Fatalf("expected non-nil device")
	}
	if d.Label != "AirPods Pro" || !d.Connected || !d.Paired || !d.Trusted || d.Battery == nil || *d.Battery != 85 || d.RSSI == nil || *d.RSSI != -58 {
		t.Fatalf("unexpected device: %+v", d)
	}
	if !reflect.DeepEqual(d.Profiles, []string{"Audio Sink", "Handsfree"}) {
		t.Fatalf("profiles = %v", d.Profiles)
	}

	devs := []Device{
		{Address: "03:00:00:00:00:00", Label: "JBL Go 3"},
		{Address: "02:00:00:00:00:00", Label: "MX Master 3S", Paired: true},
		{Address: "01:00:00:00:00:00", Label: "AirPods Pro", Connected: true, Paired: true},
	}
	sortDevices(devs)
	if devs[0].Label != "AirPods Pro" || devs[1].Label != "MX Master 3S" || devs[2].Label != "JBL Go 3" {
		t.Fatalf("unexpected sort order: %+v", devs)
	}
}

func TestParseGlobalFlags(t *testing.T) {
	asJSON, rest := parseGlobalFlags([]string{"--json", "scan", "--timeout", "10"})
	if !asJSON || !reflect.DeepEqual(rest, []string{"scan", "--timeout", "10"}) {
		t.Fatalf("got (%v, %v)", asJSON, rest)
	}
	asJSON, rest = parseGlobalFlags([]string{"info", "--", "--json"})
	if asJSON || !reflect.DeepEqual(rest, []string{"info", "--", "--json"}) {
		t.Fatalf("flag after -- should not be parsed as --json: (%v, %v)", asJSON, rest)
	}
}
