package ctap2

import (
	"bytes"
	"context"
	"crypto/ecdh"
	"crypto/ecdsa"
	"crypto/elliptic"
	"crypto/rand"
	"crypto/sha256"
	"encoding/binary"
	"errors"
	"math/big"
	"os"
	"path/filepath"
	"sync/atomic"
	"testing"
	"time"

	"github.com/fxamacker/cbor/v2"
	"github.com/google/go-tpm/tpm2/transport/simulator"

	"omarchy-passkeys/internal/pinuv"
	"omarchy-passkeys/internal/tpm"
	"omarchy-passkeys/internal/vault"
)

type fakePresence struct {
	n      int
	refuse bool
	ops    []string
}

func (f *fakePresence) Confirm(_ context.Context, p Prompt) error {
	f.n++
	f.ops = append(f.ops, p.Op+":"+p.RPID)
	if f.refuse {
		return ErrPresenceDenied
	}
	return nil
}

type statusEvents struct{ a *Authenticator }

func (e *statusEvents) Done(_, _ string, _ bool) { e.a.AdminStatus() }
func (e *statusEvents) Wink()                    {}
func (e *statusEvents) StateChanged()            { e.a.AdminStatus() }

type harness struct {
	t         *testing.T
	a         *Authenticator
	k         *tpm.TPM
	pres      *fakePresence
	v         *vault.Vault
	vaultPath string
}

func openHarness(t *testing.T, widenDA bool, reserve *int) *harness {
	t.Helper()
	sim, err := simulator.OpenSimulator()
	if err != nil {
		t.Skipf("TPM simulator unavailable: %v", err)
	}
	if widenDA {
		lockoutAuth := []byte{0x00, 0x00, 0x00, 0x09, 0x40, 0x00, 0x00, 0x09, 0x00, 0x00, 0x00, 0x00, 0x00}
		params := append([]byte{0x80, 0x02, 0x00, 0x00, 0x00, 0x27, 0x00, 0x00, 0x01, 0x3A, 0x40, 0x00, 0x00, 0x0A}, lockoutAuth...)
		params = append(params, 0, 0, 0, 32, 0, 0, 0, 0, 0, 0, 0, 0)
		if rsp, err := sim.Send(params); err != nil || !bytes.Equal(rsp[6:10], []byte{0, 0, 0, 0}) {
			t.Fatalf("DictionaryAttackParameters: %x %v", rsp, err)
		}
	}
	k, err := tpm.New(sim)
	if err != nil {
		t.Fatal(err)
	}
	t.Cleanup(func() { _ = k.Close() })
	vaultPath := filepath.Join(t.TempDir(), "state.json")
	v, err := vault.Open(vaultPath, k)
	if err != nil {
		t.Fatal(err)
	}
	p := &fakePresence{}
	a, err := New(Config{AAGUID: [16]byte{1, 2, 3}, MinPINLength: 6, Firmware: 1, DAReserve: reserve}, v, p, nil)
	if err != nil {
		t.Fatal(err)
	}
	a.events = &statusEvents{a: a}
	return &harness{t: t, a: a, k: k, pres: p, v: v, vaultPath: vaultPath}
}

func newHarness(t *testing.T) *harness {
	return openHarness(t, true, nil)
}

func (h *harness) do(cmd byte, params any) (byte, map[int]cbor.RawMessage) {
	h.t.Helper()
	msg := []byte{cmd}
	if params != nil {
		msg = append(msg, encode(params)...)
	}
	resp := h.a.CBOR(context.Background(), msg, func(byte) {})
	if resp[0] != 0 || len(resp) == 1 {
		return resp[0], nil
	}
	var m map[int]cbor.RawMessage
	if err := cbor.Unmarshal(resp[1:], &m); err != nil {
		h.t.Fatalf("bad response CBOR: %v", err)
	}
	return 0, m
}

func (h *harness) must(cmd byte, params any) map[int]cbor.RawMessage {
	h.t.Helper()
	st, m := h.do(cmd, params)
	if st != 0 {
		h.t.Fatalf("command 0x%02x failed with status 0x%02x", cmd, st)
	}
	return m
}

type platform struct {
	proto  pinuv.Protocol
	key    *ecdh.PrivateKey
	secret []byte
}

func (h *harness) agree(version uint64) *platform {
	h.t.Helper()
	m := h.must(cmdClientPIN, map[int]any{1: version, 2: pinGetKeyAgreement})
	var cose map[int]cbor.RawMessage
	_ = cbor.Unmarshal(m[1], &cose)
	var x, y []byte
	_ = cbor.Unmarshal(cose[-2], &x)
	_ = cbor.Unmarshal(cose[-3], &y)
	peer, err := ecdh.P256().NewPublicKey(append(append([]byte{4}, x...), y...))
	if err != nil {
		h.t.Fatal(err)
	}
	key, _ := ecdh.P256().GenerateKey(rand.Reader)
	z, _ := key.ECDH(peer)
	p := pinuv.ByVersion(version)
	secret, _ := p.KDF(z)
	return &platform{proto: p, key: key, secret: secret}
}

func (p *platform) cose() map[int]any {
	raw := p.key.PublicKey().Bytes()
	return map[int]any{1: 2, 3: -25, -1: 1, -2: raw[1:33], -3: raw[33:]}
}

func (h *harness) setPIN(pin string) {
	h.t.Helper()
	p := h.agree(2)
	padded := make([]byte, 64)
	copy(padded, pin)
	enc, _ := p.proto.Encrypt(p.secret, padded)
	h.must(cmdClientPIN, map[int]any{1: 2, 2: pinSetPIN, 3: p.cose(), 4: p.proto.Authenticate(p.secret, enc), 5: enc})
}

func pinHashEnc(p *platform, pin string) []byte {
	sum := sha256.Sum256([]byte(pin))
	enc, _ := p.proto.Encrypt(p.secret, sum[:16])
	return enc
}

func (h *harness) token(pin string, perms uint64, rpID string) (byte, []byte, *platform) {
	h.t.Helper()
	p := h.agree(2)
	params := map[int]any{1: 2, 2: pinGetTokenWithPerms, 3: p.cose(), 6: pinHashEnc(p, pin), 9: perms}
	if rpID != "" {
		params[10] = rpID
	}
	st, m := h.do(cmdClientPIN, params)
	if st != 0 {
		return st, nil, p
	}
	var enc []byte
	_ = cbor.Unmarshal(m[2], &enc)
	tok, err := p.proto.Decrypt(p.secret, enc)
	if err != nil {
		h.t.Fatal(err)
	}
	return 0, tok, p
}

func cdh(s string) []byte {
	h := sha256.Sum256([]byte(s))
	return h[:]
}

type registered struct {
	id     []byte
	pubX   *big.Int
	pubY   *big.Int
	flags  byte
	ext    map[string]cbor.RawMessage
	aaguid []byte
}

func parseAuthData(t *testing.T, ad []byte) registered {
	t.Helper()
	var r registered
	r.flags = ad[32]
	rest := ad[37:]
	if r.flags&flagAT != 0 {
		r.aaguid = rest[:16]
		n := int(binary.BigEndian.Uint16(rest[16:18]))
		r.id = rest[18 : 18+n]
		rest = rest[18+n:]
		var key map[int]cbor.RawMessage
		rest2, err := cbor.UnmarshalFirst(rest, &key)
		if err != nil {
			t.Fatal(err)
		}
		var kx, ky []byte
		var kty, alg, crv int
		_ = cbor.Unmarshal(key[1], &kty)
		_ = cbor.Unmarshal(key[3], &alg)
		_ = cbor.Unmarshal(key[-1], &crv)
		_ = cbor.Unmarshal(key[-2], &kx)
		_ = cbor.Unmarshal(key[-3], &ky)
		if kty != 2 || alg != -7 || crv != 1 || len(key) != 5 {
			t.Fatalf("bad COSE key %v", key)
		}
		r.pubX, r.pubY = new(big.Int).SetBytes(kx), new(big.Int).SetBytes(ky)
		rest = rest2
	}
	if r.flags&flagED != 0 {
		if err := cbor.Unmarshal(rest, &r.ext); err != nil {
			t.Fatal(err)
		}
	}
	return r
}

func verifySig(t *testing.T, x, y *big.Int, authData, clientDataHash, sig []byte) {
	t.Helper()
	pub := &ecdsa.PublicKey{Curve: elliptic.P256(), X: x, Y: y}
	d := sha256.Sum256(append(append([]byte(nil), authData...), clientDataHash...))
	if !ecdsa.VerifyASN1(pub, d[:], sig) {
		t.Fatal("signature does not verify")
	}
}

func (h *harness) makeCred(pin, rpID string, userID []byte, name string, rk bool, ext map[string]any) registered {
	h.t.Helper()
	st, tok, p := h.token(pin, permMC|permGA, rpID)
	if st != 0 {
		h.t.Fatalf("token: 0x%02x", st)
	}
	hash := cdh("register " + name)
	params := map[int]any{
		1: hash,
		2: map[string]any{"id": rpID, "name": "Example"},
		3: map[string]any{"id": userID, "name": name, "displayName": "Display " + name},
		4: []map[string]any{{"type": "public-key", "alg": -8}, {"type": "public-key", "alg": -7}},
		7: map[string]bool{"rk": rk},
		8: p.proto.Authenticate(tok, hash),
		9: 2,
	}
	if ext != nil {
		params[6] = ext
	}
	m := h.must(cmdMakeCredential, params)
	var fmtName string
	var authData []byte
	var att map[string]cbor.RawMessage
	_ = cbor.Unmarshal(m[1], &fmtName)
	_ = cbor.Unmarshal(m[2], &authData)
	_ = cbor.Unmarshal(m[3], &att)
	if fmtName != "packed" {
		h.t.Fatalf("fmt %q", fmtName)
	}
	r := parseAuthData(h.t, authData)
	if r.flags&(flagUP|flagUV|flagAT) != flagUP|flagUV|flagAT {
		h.t.Fatalf("flags %08b", r.flags)
	}
	var sig []byte
	_ = cbor.Unmarshal(att["sig"], &sig)
	verifySig(h.t, r.pubX, r.pubY, authData, hash, sig)
	if !bytes.Equal(authData[:32], cdh(rpID)) {
		h.t.Fatal("rpIdHash")
	}
	return r
}

func TestEndToEnd(t *testing.T) {
	h := newHarness(t)

	info := h.must(cmdGetInfo, nil)
	var opts map[string]bool
	_ = cbor.Unmarshal(info[4], &opts)
	if opts["clientPin"] || !opts["alwaysUv"] || !opts["pinUvAuthToken"] || !opts["credMgmt"] {
		t.Fatalf("options %v", opts)
	}
	if plat, ok := opts["plat"]; !ok || plat {
		t.Fatalf("expected plat: false in getInfo options, got %v (present=%v)", plat, ok)
	}
	var transports []string
	_ = cbor.Unmarshal(info[9], &transports)
	if len(transports) != 1 || transports[0] != "usb" {
		t.Fatalf("expected transports [usb], got %v", transports)
	}

	p := h.agree(2)
	padded := make([]byte, 64)
	copy(padded, "1234")
	enc, _ := p.proto.Encrypt(p.secret, padded)
	if st, _ := h.do(cmdClientPIN, map[int]any{1: 2, 2: pinSetPIN, 3: p.cose(), 4: p.proto.Authenticate(p.secret, enc), 5: enc}); st != ErrPINPolicyViolation {
		t.Fatalf("short PIN: 0x%02x", st)
	}
	before := h.pres.n
	h.setPIN("hunter22")
	if h.pres.n != before+1 {
		t.Fatal("setting the PIN did not ask for a key press")
	}
	info = h.must(cmdGetInfo, nil)
	_ = cbor.Unmarshal(info[4], &opts)
	if !opts["clientPin"] {
		t.Fatal("clientPin not reported after setPIN")
	}

	if st, _ := h.do(cmdMakeCredential, map[int]any{
		1: cdh("x"), 2: map[string]any{"id": "example.com"},
		3: map[string]any{"id": []byte{1}}, 4: []map[string]any{{"type": "public-key", "alg": -7}},
	}); st != ErrPUATRequired {
		t.Fatalf("makeCredential without PIN: 0x%02x", st)
	}

	before = h.pres.n
	alice := h.makeCred("hunter22", "example.com", []byte("alice-id"), "alice", true, map[string]any{"hmac-secret": true, "credProtect": 2})
	if h.pres.n != before+1 {
		t.Fatalf("registration took %d key presses", h.pres.n-before)
	}
	if string(alice.ext["hmac-secret"]) != "\xf5" {
		t.Fatalf("hmac-secret output %x", alice.ext["hmac-secret"])
	}
	bob := h.makeCred("hunter22", "example.com", []byte("bob-id"), "bob", true, nil)
	server := h.makeCred("hunter22", "example.com", []byte("carol-id"), "carol", false, nil)
	h.makeCred("hunter22", "other.org", []byte("alice-id"), "alice", true, nil)

	{
		st, tok, p := h.token("hunter22", permMC|permGA, "example.com")
		if st != 0 {
			t.Fatal(st)
		}
		hash := cdh("again")
		st, _ = h.do(cmdMakeCredential, map[int]any{
			1: hash, 2: map[string]any{"id": "example.com"},
			3: map[string]any{"id": []byte("alice-id")},
			4: []map[string]any{{"type": "public-key", "alg": -7}},
			5: []map[string]any{{"type": "public-key", "id": alice.id}},
			8: p.proto.Authenticate(tok, hash), 9: 2,
		})
		if st != ErrCredentialExcluded {
			t.Fatalf("excluded: 0x%02x", st)
		}
	}

	{
		st, m := h.do(cmdGetAssertion, map[int]any{
			1: "example.com", 2: cdh(""),
			3: []map[string]any{{"type": "public-key", "id": []byte("nope")}, {"type": "public-key", "id": server.id}},
			5: map[string]bool{"up": false},
		})
		if st != 0 {
			t.Fatalf("silent probe: 0x%02x", st)
		}
		var cred map[string]cbor.RawMessage
		_ = cbor.Unmarshal(m[1], &cred)
		var id, sig []byte
		_ = cbor.Unmarshal(cred["id"], &id)
		_ = cbor.Unmarshal(m[3], &sig)
		if !bytes.Equal(id, server.id) || !bytes.Equal(sig, nullSignature) {
			t.Fatal("silent probe returned the wrong credential or a real signature")
		}
		if st, _ := h.do(cmdGetAssertion, map[int]any{1: "example.com", 2: cdh(""), 5: map[string]bool{"up": false}}); st != ErrNoCredentials {
			t.Fatalf("silent discovery: 0x%02x", st)
		}
	}

	{
		st, tok, p := h.token("hunter22", permGA, "example.com")
		if st != 0 {
			t.Fatal(st)
		}
		hash := cdh("login")
		param := p.proto.Authenticate(tok, hash)
		if st, _ := h.do(cmdGetAssertion, map[int]any{
			1: "example.com", 2: hash, 3: []map[string]any{{"type": "public-key", "id": bob.id}},
			5: map[string]bool{"up": false}, 6: param, 7: 2,
		}); st != 0 {
			t.Fatalf("preflight with token: 0x%02x", st)
		}
		before := h.pres.n
		m := h.must(cmdGetAssertion, map[int]any{1: "example.com", 2: hash, 6: param, 7: 2})
		if h.pres.n != before {
			t.Fatal("sign-in asked for a second key press")
		}
		var count int
		_ = cbor.Unmarshal(m[5], &count)
		if count != 2 {
			t.Fatalf("numberOfCredentials %d", count)
		}
		var authData, sig []byte
		var user map[string]cbor.RawMessage
		_ = cbor.Unmarshal(m[2], &authData)
		_ = cbor.Unmarshal(m[3], &sig)
		_ = cbor.Unmarshal(m[4], &user)
		var uid []byte
		var uname string
		_ = cbor.Unmarshal(user["id"], &uid)
		_ = cbor.Unmarshal(user["name"], &uname)
		if string(uid) != "bob-id" || uname != "bob" {
			t.Fatalf("first account %q %q", uid, uname)
		}
		if authData[32] != flagUP|flagUV {
			t.Fatalf("assertion flags %08b", authData[32])
		}
		verifySig(t, bob.pubX, bob.pubY, authData, hash, sig)

		m = h.must(cmdGetNextAssertion, nil)
		_ = cbor.Unmarshal(m[2], &authData)
		_ = cbor.Unmarshal(m[3], &sig)
		verifySig(t, alice.pubX, alice.pubY, authData, hash, sig)
		if st, _ := h.do(cmdGetNextAssertion, nil); st != ErrNotAllowed {
			t.Fatalf("third getNextAssertion: 0x%02x", st)
		}
		if st, _ := h.do(cmdGetAssertion, map[int]any{1: "example.com", 2: hash, 6: param, 7: 2}); st != ErrPINAuthInvalid {
			t.Fatalf("reused token: 0x%02x", st)
		}
	}

	{
		_, tok, p := h.token("hunter22", permGA, "example.com")
		hash := cdh("x")
		if st, _ := h.do(cmdGetAssertion, map[int]any{1: "other.org", 2: hash, 6: p.proto.Authenticate(tok, hash), 7: 2}); st != ErrPINAuthInvalid {
			t.Fatalf("cross-site token: 0x%02x", st)
		}
	}

	prf := func(salt []byte) []byte {
		st, tok, p := h.token("hunter22", permGA, "example.com")
		if st != 0 {
			t.Fatal(st)
		}
		hash := cdh("prf")
		saltEnc, _ := p.proto.Encrypt(p.secret, salt)
		m := h.must(cmdGetAssertion, map[int]any{
			1: "example.com", 2: hash,
			3: []map[string]any{{"type": "public-key", "id": alice.id}},
			4: map[string]any{"hmac-secret": map[int]any{1: p.cose(), 2: saltEnc, 3: p.proto.Authenticate(p.secret, saltEnc), 4: 2}},
			6: p.proto.Authenticate(tok, hash), 7: 2,
		})
		var authData []byte
		_ = cbor.Unmarshal(m[2], &authData)
		r := parseAuthData(t, authData)
		var out []byte
		_ = cbor.Unmarshal(r.ext["hmac-secret"], &out)
		plain, err := p.proto.Decrypt(p.secret, out)
		if err != nil {
			t.Fatal(err)
		}
		return plain
	}
	s1 := bytes.Repeat([]byte{1}, 32)
	s2 := bytes.Repeat([]byte{2}, 32)
	a1, a2, b1 := prf(s1), prf(s1), prf(s2)
	if len(a1) != 32 || !bytes.Equal(a1, a2) || bytes.Equal(a1, b1) {
		t.Fatalf("PRF outputs unstable: %x %x %x", a1, a2, b1)
	}
	two := prf(append(append([]byte(nil), s1...), s2...))
	if !bytes.Equal(two[:32], a1) || !bytes.Equal(two[32:], b1) {
		t.Fatal("two-salt PRF output differs from single-salt outputs")
	}

	{
		st, tok, p := h.token("hunter22", permCM, "")
		if st != 0 {
			t.Fatal(st)
		}
		auth := func(sub byte, params any) []byte {
			msg := []byte{sub}
			if params != nil {
				msg = append(msg, encode(params)...)
			}
			return p.proto.Authenticate(tok, msg)
		}
		m := h.must(cmdCredentialManagement, map[int]any{1: cmGetCredsMetadata, 3: 2, 4: auth(cmGetCredsMetadata, nil)})
		var existing int
		_ = cbor.Unmarshal(m[1], &existing)
		if existing != 3 {
			t.Fatalf("discoverable count %d", existing)
		}
		m = h.must(cmdCredentialManagement, map[int]any{1: cmEnumerateRPsBegin, 3: 2, 4: auth(cmEnumerateRPsBegin, nil)})
		var total int
		_ = cbor.Unmarshal(m[5], &total)
		if total != 2 {
			t.Fatalf("RPs %d", total)
		}
		h.must(cmdCredentialManagement, map[int]any{1: cmEnumerateRPsNext})
		h.must(cmdCredentialManagement, map[int]any{1: cmEnumerateRPsBegin, 3: 2, 4: auth(cmEnumerateRPsBegin, nil)})
		h.a.tok.issued = h.a.tok.issued.Add(-time.Hour)
		if st, _ := h.do(cmdCredentialManagement, map[int]any{1: cmEnumerateRPsNext}); st != ErrNotAllowed {
			t.Fatalf("enumeration after token expiry: 0x%02x", st)
		}
		if h.a.enumRPs != nil {
			t.Fatal("pages survived the token")
		}
		st, tok, p = h.token("hunter22", permCM, "")
		if st != 0 {
			t.Fatal(st)
		}
		sp := map[int]any{1: cdh("example.com")}
		m = h.must(cmdCredentialManagement, map[int]any{1: cmEnumerateCredsBegin, 2: sp, 3: 2, 4: auth(cmEnumerateCredsBegin, sp)})
		_ = cbor.Unmarshal(m[9], &total)
		if total != 2 || m[8] == nil || m[10] == nil {
			t.Fatalf("credentials %d, publicKey %v credProtect %v", total, m[8] != nil, m[10] != nil)
		}
		del := map[int]any{2: map[string]any{"type": "public-key", "id": bob.id}}
		h.must(cmdCredentialManagement, map[int]any{1: cmDeleteCredential, 2: del, 3: 2, 4: auth(cmDeleteCredential, del)})
		if h.v.FindByID(bob.id) != nil {
			t.Fatal("bob still stored")
		}
	}

	for i := 0; i < 2; i++ {
		if st, _, _ := h.token("wrong-pin", permGA, "example.com"); st != ErrPINInvalid {
			t.Fatalf("wrong PIN %d: 0x%02x", i, st)
		}
	}
	if st, _, _ := h.token("wrong-pin", permGA, "example.com"); st != ErrPINAuthBlocked {
		t.Fatalf("third wrong PIN: 0x%02x", st)
	}
	if st, _, _ := h.token("hunter22", permGA, "example.com"); st != ErrPINAuthBlocked {
		t.Fatalf("blocked PIN entry: 0x%02x", st)
	}
	h.a.PowerCycle()
	if st, _, _ := h.token("hunter22", permGA, "example.com"); st != 0 {
		t.Fatalf("correct PIN after replug: 0x%02x", st)
	}
	if h.v.PINRetries() != vault.MaxPINRetries {
		t.Fatal("retries not restored")
	}

	h.pres.refuse = true
	if st, _, _ := h.token("hunter22", permGA, "example.com"); st != ErrOperationDenied {
		t.Fatalf("refused presence: 0x%02x", st)
	}
	if h.v.PINRetries() != vault.MaxPINRetries {
		t.Fatal("a refused key press cost a PIN retry")
	}
	if st, _ := h.do(cmdReset, nil); st != ErrOperationDenied {
		t.Fatalf("reset without presence: 0x%02x", st)
	}
	h.pres.refuse = false
	h.must(cmdReset, nil)
	if h.v.PINSet() {
		t.Fatal("PIN survived reset")
	}
	if _, total := h.v.Counts(); total != 0 {
		t.Fatal("credentials survived reset")
	}
}

func TestChangePIN(t *testing.T) {
	h := newHarness(t)
	h.setPIN("hunter22")
	cred := h.makeCred("hunter22", "example.com", []byte("u"), "u", true, nil)

	p := h.agree(1)
	padded := make([]byte, 64)
	copy(padded, "correct horse")
	newEnc, _ := p.proto.Encrypt(p.secret, padded)
	oldEnc := pinHashEnc(p, "hunter22")
	h.must(cmdClientPIN, map[int]any{1: 1, 2: pinChangePIN, 3: p.cose(), 4: p.proto.Authenticate(p.secret, append(append([]byte(nil), newEnc...), oldEnc...)), 5: newEnc, 6: oldEnc})

	if st, _, _ := h.token("hunter22", permGA, "example.com"); st != ErrPINInvalid {
		t.Fatalf("old PIN still works: 0x%02x", st)
	}
	st, tok, pp := h.token("correct horse", permGA, "example.com")
	if st != 0 {
		t.Fatalf("new PIN: 0x%02x", st)
	}
	hash := cdh("after change")
	m := h.must(cmdGetAssertion, map[int]any{1: "example.com", 2: hash, 6: pp.proto.Authenticate(tok, hash), 7: 2})
	var authData, sig []byte
	_ = cbor.Unmarshal(m[2], &authData)
	_ = cbor.Unmarshal(m[3], &sig)
	verifySig(t, cred.pubX, cred.pubY, authData, hash, sig)
}

func TestVaultIsUselessWithoutPIN(t *testing.T) {
	h := newHarness(t)
	h.setPIN("hunter22")
	cred := h.makeCred("hunter22", "secret-bank.example", []byte("u"), "u", true, nil)
	c := h.v.FindByID(cred.id)
	for _, needle := range [][]byte{[]byte("secret-bank"), []byte("Display u")} {
		if bytes.Contains(c.Sealed, needle) {
			t.Fatal("metadata stored in clear")
		}
	}
	if _, err := h.v.Unlock(bytes.Repeat([]byte{9}, 16)); err != vault.ErrWrongPIN {
		t.Fatalf("unlock with wrong PIN: %v", err)
	}
}

func TestEnumerationEndsWithToken(t *testing.T) {
	for _, expire := range []string{"idle", "lifetime", "timer"} {
		t.Run(expire, func(t *testing.T) {
			h := newHarness(t)
			h.setPIN("hunter22")
			h.makeCred("hunter22", "a.example", []byte("u1"), "u1", true, nil)
			h.makeCred("hunter22", "b.example", []byte("u2"), "u2", true, nil)
			h.makeCred("hunter22", "b.example", []byte("u3"), "u3", true, nil)

			st, tok, p := h.token("hunter22", permCM, "")
			if st != 0 {
				t.Fatal(st)
			}
			auth := func(sub byte, params any) []byte {
				msg := []byte{sub}
				if params != nil {
					msg = append(msg, encode(params)...)
				}
				return p.proto.Authenticate(tok, msg)
			}
			ageToken := func() {
				switch expire {
				case "idle":
					h.a.tok.lastUse = h.a.tok.lastUse.Add(-tokenInitialLimit - time.Second)
				case "lifetime":
					h.a.tok.issued = h.a.tok.issued.Add(-tokenMaxUsage - time.Second)
				case "timer":
					h.a.lastExpire()
				}
			}

			h.must(cmdCredentialManagement, map[int]any{1: cmEnumerateRPsBegin, 3: 2, 4: auth(cmEnumerateRPsBegin, nil)})
			ageToken()
			if st, _ := h.do(cmdCredentialManagement, map[int]any{1: cmEnumerateRPsNext}); st != ErrNotAllowed {
				t.Fatalf("RP page after expiry: 0x%02x", st)
			}

			st, tok, p = h.token("hunter22", permCM, "")
			if st != 0 {
				t.Fatal(st)
			}
			sp := map[int]any{1: cdh("b.example")}
			h.must(cmdCredentialManagement, map[int]any{1: cmEnumerateCredsBegin, 2: sp, 3: 2, 4: auth(cmEnumerateCredsBegin, sp)})
			ageToken()
			if st, _ := h.do(cmdCredentialManagement, map[int]any{1: cmEnumerateCredsNext}); st != ErrNotAllowed {
				t.Fatalf("account page after expiry: 0x%02x", st)
			}
			if h.a.enumRPs != nil || h.a.enumCreds != nil {
				t.Fatal("decrypted pages still cached")
			}
		})
	}
}

func (a *Authenticator) lastExpire() {
	if t := a.tok; t != nil {
		t.lastUse = t.lastUse.Add(-tokenInitialLimit - time.Second)
		a.expireToken(t)
	}
}

type blockingPresence struct{ started chan string }

func (b *blockingPresence) Confirm(ctx context.Context, p Prompt) error {
	b.started <- p.Op
	if p.Op == "manage" {
		<-ctx.Done()
		return ErrPresenceDenied
	}
	return nil
}

func TestManagerYieldsToBrowser(t *testing.T) {
	h := newHarness(t)
	h.setPIN("hunter22")
	bp := &blockingPresence{started: make(chan string, 8)}
	h.a.presence = bp

	done := make(chan error, 1)
	go func() {
		_, err := h.a.UserList(context.Background(), "hunter22")
		done <- err
	}()
	if op := <-bp.started; op != "manage" {
		t.Fatalf("first prompt %q", op)
	}
	if _, err := h.a.UserList(context.Background(), "hunter22"); err != ErrManageBusy {
		t.Fatalf("second manager request: %v", err)
	}
	resp := h.a.CBOR(context.Background(), []byte{cmdSelection}, func(byte) {})
	if resp[0] != StatusOK {
		t.Fatalf("selection while the manager waited: 0x%02x", resp[0])
	}
	select {
	case err := <-done:
		if err != ErrNotConfirmed {
			t.Fatalf("withdrawn manager request: %v", err)
		}
	case <-time.After(5 * time.Second):
		t.Fatal("the manager prompt was not withdrawn")
	}
	if _, err := h.a.UserList(context.Background(), "hunter22"); err != ErrManageQuiet {
		t.Fatalf("immediate re-raise: %v", err)
	}
}

func TestVaultRollsBackOnFailedWrite(t *testing.T) {
	h := newHarness(t)
	h.setPIN("hunter22")
	cred := h.makeCred("hunter22", "example.com", []byte("u"), "u", true, nil)
	dir := filepath.Dir(h.vaultPath)
	if err := os.Chmod(dir, 0o500); err != nil {
		t.Fatal(err)
	}
	defer os.Chmod(dir, 0o700)
	if err := h.v.Delete(cred.id); err == nil {
		t.Skip("directory still writable (running as root?)")
	}
	if h.v.FindByID(cred.id) == nil {
		t.Fatal("credential gone from memory although the delete was not saved")
	}
	if err := h.v.Reset(); err == nil {
		t.Fatal("reset succeeded without writing")
	}
	if !h.v.PINSet() {
		t.Fatal("PIN gone from memory although the reset was not saved")
	}
}

func TestRefundPINRetry(t *testing.T) {
	h := newHarness(t)
	h.setPIN("hunter22")
	_, _ = h.v.ConsumePINRetry()
	_, _ = h.v.ConsumePINRetry()
	_ = h.v.RefundPINRetry()
	if got := h.v.PINRetries(); got != vault.MaxPINRetries-1 {
		t.Fatalf("retries %d", got)
	}
	_ = h.v.RefundPINRetry()
	_ = h.v.RefundPINRetry()
	if got := h.v.PINRetries(); got != vault.MaxPINRetries {
		t.Fatalf("refund above the maximum: %d", got)
	}
}

func TestDAHeadroomTightFirmware(t *testing.T) {
	// Default TPM simulator has MaxAuthFail == 3, leaving 2 reserved for LUKS.
	h := openHarness(t, false, nil)
	info, err := h.k.Info()
	if err != nil {
		t.Fatal(err)
	}
	if info.MaxAuthFail != 3 {
		t.Fatalf("expected reference simulator MaxAuthFail=3, got %d", info.MaxAuthFail)
	}
	h.setPIN("hunter22")

	// First wrong guess increments hardware LockoutCounter from 0 -> 1 and
	// drops MaxPINRetries from 8 -> 7.
	st, _, _ := h.token("wrong-1", permGA, "example.com")
	if st != ErrPINInvalid {
		t.Fatalf("first wrong PIN: got 0x%02x, want ErrPINInvalid", st)
	}
	if got := h.v.PINRetries(); got != vault.MaxPINRetries-1 {
		t.Fatalf("PINRetries after 1 miss = %d, want %d", got, vault.MaxPINRetries-1)
	}
	info, _ = h.k.Info()
	if info.LockoutCounter != 1 || info.InLockout {
		t.Fatalf("unexpected TPM state after 1 miss: %+v", info)
	}

	// Headroom guard must now engage (3 - 1 == 2 <= reserve 2) and block both
	// browser PIN checks and admin/manage unlocks WITHOUT calling TPM2_Unseal,
	// WITHOUT requesting presence, and WITHOUT decrementing PINRetries.
	ast := h.a.AdminStatus()
	if !ast.DACooldown || ast.TPMInLockout || ast.DAReserve != 2 || ast.TPMLockoutCounter != 1 {
		t.Fatalf("unexpected AdminStatus in cooldown: %+v", ast)
	}

	presBefore := h.pres.n
	if st, _, _ := h.token("hunter22", permGA, "example.com"); st != ErrPINAuthBlocked {
		t.Fatalf("token in DA headroom cooldown: got 0x%02x, want ErrPINAuthBlocked", st)
	}
	if h.pres.n != presBefore {
		t.Fatalf("presence prompted while DA headroom blocked (%d -> %d)", presBefore, h.pres.n)
	}
	if got := h.v.PINRetries(); got != vault.MaxPINRetries-1 {
		t.Fatalf("PINRetries decremented during DA block: got %d, want %d", got, vault.MaxPINRetries-1)
	}
	info, _ = h.k.Info()
	if info.LockoutCounter != 1 || info.InLockout {
		t.Fatalf("TPM touched while DA headroom blocked: %+v", info)
	}

	if _, err := h.a.AdminList("hunter22"); !errors.Is(err, ErrAdminDAHeadroom) {
		t.Fatalf("AdminList in DA headroom: got %v, want ErrAdminDAHeadroom", err)
	}
	if _, err := h.a.UserList(context.Background(), "hunter22"); !errors.Is(err, ErrAdminDAHeadroom) {
		t.Fatalf("UserList in DA headroom: got %v, want ErrAdminDAHeadroom", err)
	}
	if h.pres.n != presBefore {
		t.Fatalf("UserList prompted presence while DA headroom blocked")
	}
	if got := h.v.PINRetries(); got != vault.MaxPINRetries-1 {
		t.Fatalf("AdminList/UserList decremented PINRetries during DA block: %d", got)
	}

	// Reset must still succeed so a user can recover their passkey vault.
	h.must(cmdReset, nil)
	if h.v.PINSet() {
		t.Fatal("reset failed during DA cooldown")
	}
}

func TestDAHeadroomZeroReserveAllowsUntilLockout(t *testing.T) {
	zero := 0
	h := openHarness(t, false, &zero)
	h.setPIN("hunter22")

	for i := 0; i < 2; i++ {
		if st, _, _ := h.token("wrong-pin", permGA, "example.com"); st != ErrPINInvalid {
			t.Fatalf("miss %d with da_reserve=0: got 0x%02x, want ErrPINInvalid", i+1, st)
		}
	}
	ast := h.a.AdminStatus()
	if ast.DACooldown || ast.TPMInLockout || ast.TPMLockoutCounter != 2 {
		t.Fatalf("unexpected status after 2 misses with reserve=0: %+v", ast)
	}

	// Third miss triggers hardware lockout.
	if st, _, _ := h.token("wrong-pin", permGA, "example.com"); st != ErrPINAuthBlocked {
		t.Fatalf("3rd miss triggering hardware lockout: got 0x%02x, want ErrPINAuthBlocked", st)
	}
	ast = h.a.AdminStatus()
	if !ast.TPMInLockout || ast.DACooldown {
		t.Fatalf("expected TPMInLockout=true DACooldown=false, got %+v", ast)
	}

	// Subsequent attempt is fail-closed before touching presence or burning retries.
	retriesBefore := h.v.PINRetries()
	presBefore := h.pres.n
	if st, _, _ := h.token("hunter22", permGA, "example.com"); st != ErrPINAuthBlocked {
		t.Fatalf("attempt during InLockout: got 0x%02x, want ErrPINAuthBlocked", st)
	}
	if h.v.PINRetries() != retriesBefore || h.pres.n != presBefore {
		t.Fatalf("InLockout touched retries (%d->%d) or presence (%d->%d)",
			retriesBefore, h.v.PINRetries(), presBefore, h.pres.n)
	}
}

type failSignBackend struct {
	vault.Backend
	failSign bool
}

func (b *failSignBackend) Sign(blob tpm.Blob, auth, digest []byte) ([]byte, []byte, error) {
	if b.failSign {
		return nil, nil, errors.New("injected TPM signing error")
	}
	return b.Backend.Sign(blob, auth, digest)
}

func TestReplaceCredentialSignFailurePreservesOld(t *testing.T) {
	sim, err := simulator.OpenSimulator()
	if err != nil {
		t.Skipf("TPM simulator unavailable: %v", err)
	}
	k, err := tpm.New(sim)
	if err != nil {
		t.Fatal(err)
	}
	defer k.Close()

	fb := &failSignBackend{Backend: k}
	v, err := vault.Open(filepath.Join(t.TempDir(), "state.json"), fb)
	if err != nil {
		t.Fatal(err)
	}
	p := &fakePresence{}
	a, err := New(Config{AAGUID: [16]byte{1, 2, 3}, MinPINLength: 6, Firmware: 1}, v, p, nil)
	if err != nil {
		t.Fatal(err)
	}
	h := &harness{t: t, a: a, k: k, pres: p, v: v}
	h.setPIN("hunter22")

	oldCred := h.makeCred("hunter22", "example.com", []byte("user-1"), "alice", true, nil)
	if h.v.FindByID(oldCred.id) == nil {
		t.Fatal("initial credential missing")
	}

	fb.failSign = true
	_, tok, plat := h.token("hunter22", permMC, "example.com")
	hash := sha256.Sum256([]byte("client-data-2"))
	st, _ := h.do(cmdMakeCredential, map[int]any{
		1: hash[:],
		2: map[string]any{"id": "example.com", "name": "Example"},
		3: map[string]any{"id": []byte("user-1"), "name": "alice", "displayName": "Alice"},
		4: []map[string]any{{"type": "public-key", "alg": -7}},
		7: map[string]any{"rk": true},
		8: plat.proto.Authenticate(tok, hash[:]),
		9: 2,
	})
	if st != ErrOther {
		t.Fatalf("MakeCredential on Sign error: got 0x%02x, want ErrOther", st)
	}
	if h.v.FindByID(oldCred.id) == nil {
		t.Fatal("old discoverable credential was deleted despite failed replacement signing")
	}

	fb.failSign = false
	_, gaTok, gaPlat := h.token("hunter22", permGA, "example.com")
	gaHash := sha256.Sum256([]byte("assertion-challenge"))
	st, resp := h.do(cmdGetAssertion, map[int]any{
		1: "example.com",
		2: gaHash[:],
		6: gaPlat.proto.Authenticate(gaTok, gaHash[:]),
		7: 2,
	})
	if st != StatusOK || len(resp) == 0 {
		t.Fatalf("old credential no longer authenticates: st=0x%02x", st)
	}
}

func TestBrowserManagePreemptsDesktopManage(t *testing.T) {
	h := newHarness(t)
	h.setPIN("hunter22")
	var call atomic.Int32
	started := make(chan string, 8)
	h.a.presence = presenceFunc(func(ctx context.Context, p Prompt) error {
		n := call.Add(1)
		started <- p.Op
		if n == 1 {
			<-ctx.Done()
			return ErrPresenceDenied
		}
		return nil
	})

	done := make(chan error, 1)
	go func() {
		_, err := h.a.UserList(context.Background(), "hunter22")
		done <- err
	}()
	if op := <-started; op != "manage" {
		t.Fatalf("first prompt %q", op)
	}

	// Browser ClientPIN with permCM also uses Prompt{Op: "manage"} but is NOT the desktop
	// manage socket; it must preempt UserList cleanly instead of failing with CTAP2_ERR_OTHER.
	p := h.agree(2)
	params := map[int]any{1: 2, 2: pinGetTokenWithPerms, 3: p.cose(), 6: pinHashEnc(p, "hunter22"), 9: permCM}
	stCh := make(chan byte, 1)
	go func() {
		resp := h.a.CBOR(context.Background(), append([]byte{cmdClientPIN}, encode(params)...), func(byte) {})
		stCh <- resp[0]
	}()
	if op := <-started; op != "manage" {
		t.Fatalf("second prompt %q", op)
	}
	select {
	case st := <-stCh:
		if st != StatusOK {
			t.Fatalf("browser permCM failed with 0x%02x instead of preempting desktop manage", st)
		}
	case <-time.After(5 * time.Second):
		t.Fatal("browser permCM hung waiting for desktop manage")
	}
	select {
	case err := <-done:
		if !errors.Is(err, ErrNotConfirmed) {
			t.Fatalf("preempted desktop UserList returned %v, want ErrNotConfirmed", err)
		}
	case <-time.After(5 * time.Second):
		t.Fatal("preempted desktop UserList did not exit")
	}
}

type presenceFunc func(context.Context, Prompt) error

func (f presenceFunc) Confirm(ctx context.Context, p Prompt) error { return f(ctx, p) }
