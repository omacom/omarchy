// Package luks implements Omarchy's LUKS2 TPM2 enrollment (omarchy-luks-tpm2)
// and Secure Boot management (omarchy-security-secure-boot).
package luks

import (
	"bufio"
	"bytes"
	"crypto/rand"
	"encoding/json"
	"errors"
	"fmt"
	"io"
	"slices"
	"strconv"
	"strings"
)

const (
	omarchyTPM2TokenType     = "omarchy-tpm2" //nolint:gosec // G101: LUKS2 token type identifier, not a credential
	omarchyRecoveryTokenType = "omarchy-recovery"
	recoveryKeyAlphabet      = "ABCDEFGHJKLMNPQRSTUVWXYZ23456789"
)

// LUKSMetadata represents the parsed JSON metadata from `cryptsetup luksDump --dump-json-metadata`.
type LUKSMetadata struct {
	Keyslots map[string]json.RawMessage `json:"keyslots"`
	Tokens   map[string]LUKSToken       `json:"tokens"`
}

// LUKSToken represents a single token object in LUKS2 JSON metadata.
type LUKSToken struct {
	Type     string   `json:"type"`
	Keyslots []string `json:"keyslots"`
	TPM2Pin  *bool    `json:"tpm2-pin"`
}

// TPM2PinToken pairs a token ID with its primary keyslot.
type TPM2PinToken struct {
	TokenID string
	Slot    string
}

// ParseLUKSMetadata parses the JSON output of `cryptsetup luksDump --dump-json-metadata`.
func ParseLUKSMetadata(raw string) (*LUKSMetadata, error) {
	var meta LUKSMetadata
	if err := json.Unmarshal([]byte(raw), &meta); err != nil {
		return nil, err
	}
	if meta.Keyslots == nil {
		meta.Keyslots = map[string]json.RawMessage{}
	}
	if meta.Tokens == nil {
		meta.Tokens = map[string]LUKSToken{}
	}
	return &meta, nil
}

func (m *LUKSMetadata) sortedTokenIDs() []string {
	ids := make([]string, 0, len(m.Tokens))
	for id := range m.Tokens {
		ids = append(ids, id)
	}
	slices.Sort(ids)
	return ids
}

func (m *LUKSMetadata) sortedKeyslots() []string {
	slots := make([]string, 0, len(m.Keyslots))
	for slot := range m.Keyslots {
		slots = append(slots, slot)
	}
	slices.Sort(slots)
	return slots
}

// HasKeyslot reports whether the named keyslot exists in the LUKS2 header.
func (m *LUKSMetadata) HasKeyslot(slot string) bool {
	if m == nil || slot == "" {
		return false
	}
	_, ok := m.Keyslots[slot]
	return ok
}

// TokenFirstKeyslot returns the first keyslot attached to tokenID, or "".
func (m *LUKSMetadata) TokenFirstKeyslot(tokenID string) string {
	if m == nil {
		return ""
	}
	tok, ok := m.Tokens[tokenID]
	if !ok || len(tok.Keyslots) == 0 {
		return ""
	}
	return tok.Keyslots[0]
}

// TPM2PinTokens returns every systemd-tpm2 token with tpm2-pin=true in deterministic key order.
func (m *LUKSMetadata) TPM2PinTokens() []TPM2PinToken {
	if m == nil {
		return nil
	}
	var out []TPM2PinToken
	for _, id := range m.sortedTokenIDs() {
		tok := m.Tokens[id]
		if tok.Type == "systemd-tpm2" && tok.TPM2Pin != nil && *tok.TPM2Pin {
			slot := ""
			if len(tok.Keyslots) > 0 {
				slot = tok.Keyslots[0]
			}
			out = append(out, TPM2PinToken{TokenID: id, Slot: slot})
		}
	}
	return out
}

// OmarchyTPM2Slots returns all keyslots marked by omarchy-tpm2 tokens.
func (m *LUKSMetadata) OmarchyTPM2Slots() []string {
	return m.slotsByTokenTypes(omarchyTPM2TokenType)
}

// RecoverySlots returns all keyslots marked by omarchy-recovery or systemd-recovery tokens.
func (m *LUKSMetadata) RecoverySlots() []string {
	return m.slotsByTokenTypes(omarchyRecoveryTokenType, "systemd-recovery")
}

// OmarchyRecoverySlots returns all keyslots marked by omarchy-recovery tokens.
func (m *LUKSMetadata) OmarchyRecoverySlots() []string {
	return m.slotsByTokenTypes(omarchyRecoveryTokenType)
}

// OtherRecoverySlots returns all keyslots marked by systemd-recovery tokens.
func (m *LUKSMetadata) OtherRecoverySlots() []string {
	return m.slotsByTokenTypes("systemd-recovery")
}

// SeveralPeople reports whether people have password slots of their own
// (omarchy-user-helper). The lock keeps one password and would shut the others out.
func (m *LUKSMetadata) SeveralPeople() bool {
	return len(m.slotsByTokenTypes("omarchy-user")) > 0
}

func (m *LUKSMetadata) slotsByTokenTypes(types ...string) []string {
	if m == nil {
		return nil
	}
	var slots []string
	for _, id := range m.sortedTokenIDs() {
		tok := m.Tokens[id]
		if slices.Contains(types, tok.Type) {
			slots = append(slots, tok.Keyslots...)
		}
	}
	return slots
}

// OmarchyTPM2TokenID returns the first systemd-tpm2 PIN token ID whose primary keyslot
// is owned by an omarchy-tpm2 token.
func (m *LUKSMetadata) OmarchyTPM2TokenID() string {
	if m == nil {
		return ""
	}
	owned := m.OmarchyTPM2Slots()
	if len(owned) == 0 {
		return ""
	}
	for _, pt := range m.TPM2PinTokens() {
		if pt.Slot != "" && slices.Contains(owned, pt.Slot) {
			return pt.TokenID
		}
	}
	return ""
}

// PassphraseSlots returns keyslot IDs that are not referenced by any token.
func (m *LUKSMetadata) PassphraseSlots() []string {
	if m == nil {
		return nil
	}
	tokenSlots := map[string]bool{}
	for _, tok := range m.Tokens {
		for _, s := range tok.Keyslots {
			tokenSlots[s] = true
		}
	}
	var bare []string
	for _, s := range m.sortedKeyslots() {
		if !tokenSlots[s] {
			bare = append(bare, s)
		}
	}
	return bare
}

// OrphanOmarchyTokenIDs returns IDs of omarchy-tpm2 or omarchy-recovery tokens with no keyslots.
func (m *LUKSMetadata) OrphanOmarchyTokenIDs() []string {
	if m == nil {
		return nil
	}
	var ids []string
	for _, id := range m.sortedTokenIDs() {
		tok := m.Tokens[id]
		if (tok.Type == omarchyTPM2TokenType || tok.Type == omarchyRecoveryTokenType) && len(tok.Keyslots) == 0 {
			ids = append(ids, id)
		}
	}
	return ids
}

// FirstFreeKeyslot returns the lowest unused LUKS2 keyslot in 0..31, or "" if none is free.
func (m *LUKSMetadata) FirstFreeKeyslot() string {
	if m == nil {
		return ""
	}
	for i := range 32 {
		s := strconv.Itoa(i)
		if _, used := m.Keyslots[s]; !used {
			return s
		}
	}
	return ""
}

// ParseLUKSVersion extracts the LUKS version number from `cryptsetup luksDump` output.
func ParseLUKSVersion(dump string) string {
	for line := range strings.Lines(dump) {
		if strings.HasPrefix(line, "Version:") {
			fields := strings.Fields(line)
			if len(fields) >= 2 {
				return fields[1]
			}
		}
	}
	return ""
}

// ParseLsblkAncestry parses `lsblk -nsrpo NAME,TYPE,FSTYPE` output for a root device.
// It returns (luksDevice, true) when crypto_LUKS is found, ("", true) when unencrypted,
// or ("", false) when a crypt device is present without a crypto_LUKS backing device.
func ParseLsblkAncestry(output string) (device string, ok bool) {
	foundCrypt := false
	for line := range strings.Lines(output) {
		fields := strings.Fields(line)
		if len(fields) >= 3 && fields[2] == "crypto_LUKS" {
			return fields[0], true
		}
		if len(fields) >= 2 && fields[1] == "crypt" {
			foundCrypt = true
		}
	}
	if foundCrypt {
		return "", false
	}
	return "", true
}

// SupportsOmarchySplashEncrypt reports whether resolved mkinitcpio HOOKS support
// Omarchy's splash-based TPM2 unlock (empty hooks pass; sd-encrypt disqualifies;
// otherwise omarchy-splash must be present).
func SupportsOmarchySplashEncrypt(hooks string) bool {
	fields := strings.Fields(hooks)
	if len(fields) == 0 {
		return true
	}
	if slices.Contains(fields, "sd-encrypt") {
		return false
	}
	return slices.Contains(fields, "omarchy-splash")
}

// GenerateRecoveryKey creates a 24-character recovery key formatted as 6 groups of 4
// (29 characters total, 120 bits of entropy, unambiguous Crockford-style alphabet).
func GenerateRecoveryKey() (string, error) {
	var buf [24]byte
	if _, err := rand.Read(buf[:]); err != nil {
		return "", err
	}
	var b strings.Builder
	b.Grow(29)
	for i, v := range buf {
		if i > 0 && i%4 == 0 {
			b.WriteByte('-')
		}
		// Alphabet length is 32 (power of 2), so v&31 is completely uniform.
		b.WriteByte(recoveryKeyAlphabet[v&31])
	}
	return b.String(), nil
}

func readNulField(br *bufio.Reader) (val string, eof bool, err error) {
	s, err := br.ReadString(0)
	if err == nil {
		return s[:len(s)-1], false, nil
	}
	if errors.Is(err, io.EOF) {
		return s, true, nil
	}
	return "", false, err
}

// ReadTwoSecrets reads up to two NUL-delimited secrets from r using a buffered
// reader and stops immediately after the second NUL terminator without waiting for EOF.
func ReadTwoSecrets(r io.Reader) (string, string) {
	if r == nil {
		return "", ""
	}
	br := bufio.NewReader(r)
	first, eof, err := readNulField(br)
	if err != nil {
		return "", ""
	}
	if eof {
		return first, ""
	}
	second, _, err := readNulField(br)
	if err != nil {
		return "", ""
	}
	return first, second
}

// ParseTwoSecrets splits up to two NUL-delimited secrets from raw stdin bytes.
func ParseTwoSecrets(raw []byte) (string, string) {
	return ReadTwoSecrets(bytes.NewReader(raw))
}

// TPM2State represents /var/lib/omarchy/tpm2.
type TPM2State struct {
	UUID        string
	Slot        string
	DisableSlot string
}

// ParseTPM2State parses key=value lines from /var/lib/omarchy/tpm2 and validates fields.
func ParseTPM2State(raw string) (TPM2State, bool) {
	var st TPM2State
	for line := range strings.Lines(raw) {
		line = strings.TrimRight(line, "\r\n")
		key, val, ok := strings.Cut(line, "=")
		if !ok {
			continue
		}
		switch key {
		case "UUID":
			st.UUID = val
		case "SLOT":
			st.Slot = val
		case "DISABLE_SLOT":
			st.DisableSlot = val
		}
	}
	valid := st.UUID != "" && isDigits(st.Slot) && (st.DisableSlot == "" || isDigits(st.DisableSlot))
	return st, valid
}

// Format encodes TPM2State in the canonical KEY=VALUE file format.
func (s TPM2State) Format() string {
	var b strings.Builder
	fmt.Fprintf(&b, "UUID=%s\nSLOT=%s\n", s.UUID, s.Slot)
	if s.DisableSlot != "" {
		fmt.Fprintf(&b, "DISABLE_SLOT=%s\n", s.DisableSlot)
	}
	return b.String()
}

// PendingEnrollment represents /var/lib/omarchy/tpm2.pending.
type PendingEnrollment struct {
	DeviceUUID         string
	PrePinSlots        []string
	PinRetired         bool
	PreBareSlots       []string
	RecoveryInProgress bool
	RecoverySlot       string
}

// Format encodes PendingEnrollment in the canonical KEY=VALUE file format.
func (p PendingEnrollment) Format() string {
	var b strings.Builder
	fmt.Fprintf(&b, "DEVICE_UUID=%s\nPRE_PIN_SLOTS=%s\n", p.DeviceUUID, strings.Join(p.PrePinSlots, " "))
	if p.PinRetired {
		b.WriteString("PIN_RETIRED=1\n")
	}
	if p.RecoveryInProgress {
		fmt.Fprintf(&b, "PRE_BARE_SLOTS=%s\nRECOVERY_IN_PROGRESS=1\n", strings.Join(p.PreBareSlots, " "))
		if p.RecoverySlot != "" {
			fmt.Fprintf(&b, "RECOVERY_SLOT=%s\n", p.RecoverySlot)
		}
	}
	return b.String()
}

// ParsePendingEnrollment parses /var/lib/omarchy/tpm2.pending.
func ParsePendingEnrollment(raw string) PendingEnrollment {
	var p PendingEnrollment
	for line := range strings.Lines(raw) {
		line = strings.TrimRight(line, "\r\n")
		key, val, ok := strings.Cut(line, "=")
		if !ok {
			continue
		}
		switch key {
		case "DEVICE_UUID":
			p.DeviceUUID = val
		case "PRE_PIN_SLOTS":
			p.PrePinSlots = strings.Fields(val)
		case "PIN_RETIRED":
			p.PinRetired = val == "1"
		case "PRE_BARE_SLOTS":
			p.PreBareSlots = strings.Fields(val)
		case "RECOVERY_IN_PROGRESS":
			p.RecoveryInProgress = val == "1"
		case "RECOVERY_SLOT":
			if isDigits(val) {
				p.RecoverySlot = val
			}
		}
	}
	return p
}

func isDigits(s string) bool {
	if s == "" {
		return false
	}
	for i := range len(s) {
		if s[i] < '0' || s[i] > '9' {
			return false
		}
	}
	return true
}

func appendUnique(dst []string, items ...string) []string {
	for _, item := range items {
		if item != "" && !slices.Contains(dst, item) {
			dst = append(dst, item)
		}
	}
	return dst
}
