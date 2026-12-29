package main

import (
	"encoding/json"
	"errors"
	"reflect"
	"strings"
	"testing"
)

func TestDecodeIwSSID(t *testing.T) {
	tests := []struct {
		raw  string
		want string
	}{
		{"PlainWiFi", "PlainWiFi"},
		{`Caf\xc3\xa9`, "Café"},
		{`WiFi \xf0\x9f\x93\xb6`, "WiFi 📶"},
		{`\xff\xfe`, `\xff\xfe`},
		{`foo\xZZbar`, `foo\xZZbar`},
		{`trail\x1`, `trail\x1`},
		{`mix\x20space\xc3\xbc`, "mix spaceü"},
	}
	for _, tc := range tests {
		if got := decodeIwSSID(tc.raw); got != tc.want {
			t.Errorf("decodeIwSSID(%q) = %q, want %q", tc.raw, got, tc.want)
		}
	}
}

func TestBandForFreqAndFromNM(t *testing.T) {
	freqTests := []struct {
		raw  string
		want string
	}{
		{"2412 MHz", "2.4"},
		{"2484", "2.4"},
		{"2500", ""},
		{"4900", "5"},
		{"5180 MHz", "5"},
		{"5924", "5"},
		{"5925", "6"},
		{"  6115 MHz", "6"},
		{"7124", "6"},
		{"7125", ""},
		{"", ""},
		{"unknown", ""},
	}
	for _, tc := range freqTests {
		if got := bandForFreq(tc.raw); got != tc.want {
			t.Errorf("bandForFreq(%q) = %q, want %q", tc.raw, got, tc.want)
		}
	}

	nmTests := []struct {
		raw  string
		want string
	}{
		{"bg", "2.4"},
		{"a\n", "5"},
		{"6GHz", "6"},
		{"", "auto"},
		{"--", "auto"},
	}
	for _, tc := range nmTests {
		if got := bandFromNM(tc.raw); got != tc.want {
			t.Errorf("bandFromNM(%q) = %q, want %q", tc.raw, got, tc.want)
		}
	}
}

func TestSecurityClassification(t *testing.T) {
	if got := normalizeSecurity(""); got != "open" {
		t.Errorf("normalizeSecurity('') = %q, want open", got)
	}
	if got := normalizeSecurity(" -- "); got != "open" {
		t.Errorf("normalizeSecurity('--') = %q, want open", got)
	}
	if got := normalizeSecurity("WPA2 WPA3"); got != "WPA2 WPA3" {
		t.Errorf("normalizeSecurity('WPA2 WPA3') = %q", got)
	}

	secTests := []struct {
		sec      string
		wantOWE  bool
		wantNeed bool
	}{
		{"open", false, false},
		{"OPEN", false, false},
		{"", false, false},
		{"OWE", true, false},
		{"OWE-TM", true, false},
		{"owe-tm", true, false},
		{"WPA2", false, true},
		{"WPA3", false, true},
		{"WPA2 WPA3", false, true},
		{"WPA2 802.1X", false, true},
	}
	for _, tc := range secTests {
		isOWE, needsPw := classifySecurity(tc.sec)
		if isOWE != tc.wantOWE || needsPw != tc.wantNeed {
			t.Errorf("classifySecurity(%q) = (%v, %v), want (%v, %v)",
				tc.sec, isOWE, needsPw, tc.wantOWE, tc.wantNeed)
		}
	}
}

func TestDetectPskKeyMgmtFromOutput(t *testing.T) {
	scan := strings.Join([]string{
		"HomeNet:WPA2:2437 MHz",
		"HomeNet:WPA3:6115 MHz",
		"SaeOnly:WPA3:5180 MHz",
		"TransitionNet:WPA2 WPA3:5200 MHz",
		`Colon\:SSID:SAE:5180 MHz`,
	}, "\n")

	tests := []struct {
		ssid       string
		pinnedBand string
		want       string
	}{
		{"HomeNet", "auto", "wpa-psk"},
		{"HomeNet", "6", "sae"},
		{"HomeNet", "2.4", "wpa-psk"},
		{"HomeNet", "5", ""},
		{"SaeOnly", "auto", "sae"},
		{"TransitionNet", "auto", "wpa-psk"},
		{"Colon:SSID", "auto", "sae"},
		{"Missing", "auto", ""},
	}
	for _, tc := range tests {
		if got := detectPskKeyMgmtFromOutput(scan, tc.ssid, tc.pinnedBand); got != tc.want {
			t.Errorf("detectPskKeyMgmtFromOutput(%q, %q) = %q, want %q", tc.ssid, tc.pinnedBand, got, tc.want)
		}
	}
}

func TestValidateSecret(t *testing.T) {
	validPSK := []string{
		"12345678",
		strings.Repeat("a", 63),
		strings.Repeat("aF09", 16), // 64 hex chars
	}
	for _, s := range validPSK {
		if err := validateSecret("wifi-sec.psk", s); err != nil {
			t.Errorf("validateSecret(psk, %q) unexpected error: %v", s, err)
		}
	}

	invalidPSK := []string{
		"",
		"1234567",
		" 12345678",
		"12345678 ",
		"1234\n5678",
		strings.Repeat("z", 64), // 64 non-hex
		strings.Repeat("a", 65),
	}
	for _, s := range invalidPSK {
		err := validateSecret("wifi-sec.psk", s)
		var ue usageError
		if !errors.As(err, &ue) {
			t.Errorf("validateSecret(psk, %q) = %v, want usageError", s, err)
		}
	}

	if err := validateSecret("802-1x.password", "short"); err != nil {
		t.Errorf("validateSecret(802-1x, 'short') unexpected error: %v", err)
	}
}

func TestParseWifiGlobalFlags(t *testing.T) {
	tests := []struct {
		argv     []string
		wantJSON bool
		wantRest []string
	}{
		{[]string{"--json", "status"}, true, []string{"status"}},
		{[]string{"status", "--json"}, true, []string{"status"}},
		{[]string{"connect", "MyWiFi", "--password", "--json"}, false, []string{"connect", "MyWiFi", "--password", "--json"}},
		{[]string{"connect", "--", "--json"}, false, []string{"connect", "--", "--json"}},
		{[]string{"--json", "connect", "--", "--json"}, true, []string{"connect", "--", "--json"}},
		{[]string{"connect", "--interface", "--json", "MyWiFi"}, false, []string{"connect", "--interface", "--json", "MyWiFi"}},
	}
	for _, tc := range tests {
		gotJSON, gotRest := parseWifiGlobalFlags(tc.argv)
		if gotJSON != tc.wantJSON || !reflect.DeepEqual(gotRest, tc.wantRest) {
			t.Errorf("parseWifiGlobalFlags(%v) = (%v, %v), want (%v, %v)",
				tc.argv, gotJSON, gotRest, tc.wantJSON, tc.wantRest)
		}
	}
}

func TestParseConnectArgs(t *testing.T) {
	opts, err := parseConnectArgs([]string{"--hidden", "--interface", "wlan0", "--", "-dash-ssid"})
	if err != nil {
		t.Fatalf("unexpected error: %v", err)
	}
	if opts.ssid != "-dash-ssid" || !opts.hidden || opts.iface != "wlan0" {
		t.Errorf("unexpected opts: %+v", opts)
	}

	opts, err = parseConnectArgs([]string{"--", "--hidden"})
	if err != nil {
		t.Fatalf("unexpected error: %v", err)
	}
	if opts.ssid != "--hidden" || opts.hidden {
		t.Errorf("expected literal SSID '--hidden', got %+v", opts)
	}

	errCases := [][]string{
		{},
		{"MyWiFi", "--password", "secret123", "--password-stdin"},
		{"MyWiFi", "--unknown"},
		{"MyWiFi", "--password"},
		{"MyWiFi", "Extra"},
	}
	for _, args := range errCases {
		_, err := parseConnectArgs(args)
		var ue usageError
		if !errors.As(err, &ue) {
			t.Errorf("parseConnectArgs(%v) err = %v, want usageError", args, err)
		}
	}
}

func TestParseForgetArgs(t *testing.T) {
	ssidOnly, target, err := parseForgetArgs([]string{"--ssid", "--", "-weird-ssid"})
	if err != nil {
		t.Fatalf("unexpected error: %v", err)
	}
	if !ssidOnly || target != "-weird-ssid" {
		t.Errorf("got (%v, %q), want (true, '-weird-ssid')", ssidOnly, target)
	}

	_, _, err = parseForgetArgs([]string{"--bogus", "foo"})
	var ue usageError
	if !errors.As(err, &ue) {
		t.Errorf("expected usageError for unknown option, got %v", err)
	}
}

func TestWifiStatusJSONNullsAndEmptySlices(t *testing.T) {
	st := wifiStatus{
		Radio:         "off",
		Available:     false,
		Connected:     false,
		State:         "unavailable",
		BandSelected:  "auto",
		BandAvailable: []string{},
		DNS:           []string{},
	}
	raw, err := json.Marshal(st)
	if err != nil {
		t.Fatalf("json.Marshal failed: %v", err)
	}
	var m map[string]any
	if err := json.Unmarshal(raw, &m); err != nil {
		t.Fatalf("json.Unmarshal failed: %v", err)
	}
	for _, key := range []string{"signal", "signal_dbm", "freq_mhz", "prefix"} {
		if val, ok := m[key]; !ok || val != nil {
			t.Errorf("key %q = %#v, want null", key, val)
		}
	}
	for _, key := range []string{"band_available", "dns"} {
		arr, ok := m[key].([]any)
		if !ok || len(arr) != 0 {
			t.Errorf("key %q = %#v, want empty JSON array []", key, m[key])
		}
	}
}
