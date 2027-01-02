package tpm

import (
	"bytes"
	"crypto/ecdsa"
	"crypto/elliptic"
	"crypto/hmac"
	"crypto/sha256"
	"errors"
	"math/big"
	"testing"

	"github.com/google/go-tpm/tpm2"
	"github.com/google/go-tpm/tpm2/transport/simulator"
)

func openSim(t *testing.T) *TPM {
	t.Helper()
	sim, err := simulator.OpenSimulator()
	if err != nil {
		t.Skipf("TPM simulator unavailable: %v", err)
	}
	k, err := New(sim)
	if err != nil {
		t.Fatal(err)
	}
	t.Cleanup(func() { _ = k.Close() })
	return k
}

func TestSealUnseal(t *testing.T) {
	k := openSim(t)
	secret := bytes.Repeat([]byte{7}, 32)
	auth := []byte("correct horse battery staple 123")
	b, err := k.Seal(secret, auth)
	if err != nil {
		t.Fatal(err)
	}
	got, err := k.Unseal(b, auth)
	if err != nil {
		t.Fatal(err)
	}
	if !bytes.Equal(got, secret) {
		t.Fatalf("unsealed %x, want %x", got, secret)
	}
	if _, err := k.Unseal(b, []byte("wrong")); !errors.Is(err, ErrBadAuth) {
		t.Fatalf("wrong auth: got %v, want ErrBadAuth", err)
	}
	info, err := k.Info()
	if err != nil {
		t.Fatal(err)
	}
	if info.LockoutCounter == 0 {
		t.Fatalf("a wrong auth value did not count towards the lockout: %+v", info)
	}
}

func TestSignVerifies(t *testing.T) {
	k := openSim(t)
	auth := bytes.Repeat([]byte{1}, 32)
	b, x, y, err := k.CreateSigningKey(auth)
	if err != nil {
		t.Fatal(err)
	}
	digest := sha256.Sum256([]byte("hello"))
	r, s, err := k.Sign(b, auth, digest[:])
	if err != nil {
		t.Fatal(err)
	}
	pub := &ecdsa.PublicKey{Curve: elliptic.P256(), X: new(big.Int).SetBytes(x), Y: new(big.Int).SetBytes(y)}
	if !ecdsa.Verify(pub, digest[:], new(big.Int).SetBytes(r), new(big.Int).SetBytes(s)) {
		t.Fatal("TPM signature does not verify")
	}
	if _, _, err := k.Sign(b, []byte("nope"), digest[:]); !errors.Is(err, ErrBadAuth) {
		t.Fatalf("wrong auth: got %v, want ErrBadAuth", err)
	}
}

func TestHMACIsStable(t *testing.T) {
	k := openSim(t)
	auth := bytes.Repeat([]byte{2}, 32)
	b, err := k.CreateHMACKey(auth)
	if err != nil {
		t.Fatal(err)
	}
	a1, err := k.HMAC(b, auth, []byte("salt"))
	if err != nil {
		t.Fatal(err)
	}
	a2, err := k.HMAC(b, auth, []byte("salt"))
	if err != nil {
		t.Fatal(err)
	}
	other, err := k.HMAC(b, auth, []byte("other"))
	if err != nil {
		t.Fatal(err)
	}
	if !bytes.Equal(a1, a2) || bytes.Equal(a1, other) || len(a1) != 32 {
		t.Fatalf("hmac outputs unstable or wrong size: %x %x %x", a1, a2, other)
	}
	b2, err := k.CreateHMACKey(auth)
	if err != nil {
		t.Fatal(err)
	}
	c, _ := k.HMAC(b2, auth, []byte("salt"))
	if bytes.Equal(a1, c) {
		t.Fatal("two HMAC keys produced the same output")
	}
	mac := hmac.New(sha256.New, nil)
	if bytes.Equal(mac.Sum(nil), a1) {
		t.Fatal("hmac with empty key")
	}
}

func TestProtectLockout(t *testing.T) {
	k := openSim(t)
	if err := k.ProtectLockout([]byte("short")); err == nil {
		t.Fatal("a malformed code was accepted")
	}
	code := AuthValue(bytes.Repeat([]byte{7}, 24))
	if err := k.ProtectLockout(code); err != nil {
		t.Fatal(err)
	}
	info, err := k.Info()
	if err != nil || !info.LockoutAuthSet {
		t.Fatalf("lockout auth not set: %+v %v", info, err)
	}
	if err := k.ProtectLockout(code); !errors.Is(err, ErrLockoutAuthSet) {
		t.Fatalf("second protect: %v", err)
	}
	b, err := k.Seal([]byte("x"), []byte("auth-value"))
	if err != nil {
		t.Fatal(err)
	}
	if _, err := k.Unseal(b, []byte("auth-value")); err != nil {
		t.Fatal(err)
	}
}

func TestLockoutResetAttack(t *testing.T) {
	k := openSim(t)
	auth := []byte("pin-derived-auth")
	b, err := k.Seal([]byte("secret"), auth)
	if err != nil {
		t.Fatal(err)
	}
	for i := 0; i < 3; i++ {
		_, _ = k.Unseal(b, []byte("wrong"))
	}
	before, _ := k.Info()
	if before.LockoutCounter == 0 {
		t.Fatal("wrong guesses did not count")
	}
	reset := func() error {
		k.mu.Lock()
		defer k.mu.Unlock()
		cmd := []byte{0x80, 0x02, 0x00, 0x00, 0x00, 0x1B, 0x00, 0x00, 0x01, 0x39,
			0x40, 0x00, 0x00, 0x0A, 0x00, 0x00, 0x00, 0x09,
			0x40, 0x00, 0x00, 0x09, 0x00, 0x00, 0x00, 0x00, 0x00}
		rsp, err := k.t.Send(cmd)
		if err != nil {
			return err
		}
		if rc := tpm2.TPMRC(uint32(rsp[6])<<24 | uint32(rsp[7])<<16 | uint32(rsp[8])<<8 | uint32(rsp[9])); rc != 0 {
			return rc
		}
		return nil
	}
	if err := reset(); err != nil {
		t.Fatalf("reset with empty lockout auth failed unexpectedly: %v", err)
	}
	if info, _ := k.Info(); info.LockoutCounter != 0 {
		t.Fatalf("counter not reset: %d", info.LockoutCounter)
	}
	if err := k.ProtectLockout(AuthValue(bytes.Repeat([]byte{9}, 24))); err != nil {
		t.Fatal(err)
	}
	_, _ = k.Unseal(b, []byte("wrong"))
	if err := reset(); err == nil {
		t.Fatal("root could still reset the counter after ProtectLockout")
	}
	if info, _ := k.Info(); info.LockoutCounter == 0 {
		t.Fatal("the counter was reset after ProtectLockout")
	}
}

func TestEvaluateDAHeadroom(t *testing.T) {
	if got := DefaultDAReserve(0); got != 0 {
		t.Fatalf("DefaultDAReserve(0) = %d, want 0", got)
	}
	if got := DefaultDAReserve(1); got != 0 {
		t.Fatalf("DefaultDAReserve(1) = %d, want 0", got)
	}
	if got := DefaultDAReserve(3); got != 2 {
		t.Fatalf("DefaultDAReserve(3) = %d, want 2", got)
	}
	if got := DefaultDAReserve(32); got != 2 {
		t.Fatalf("DefaultDAReserve(32) = %d, want 2", got)
	}

	// Tight firmware (MaxAuthFail == 3): 0 misses -> allowed; 1 miss -> blocked leaving 2 for LUKS.
	st := EvaluateDAHeadroom(Info{MaxAuthFail: 3, LockoutCounter: 0}, -1)
	if st.Blocked() || st.Cooldown || st.Reserve != 2 || st.Remaining != 3 {
		t.Fatalf("MaxAuthFail=3 Counter=0: %+v", st)
	}
	st = EvaluateDAHeadroom(Info{MaxAuthFail: 3, LockoutCounter: 1}, -1)
	if !st.Blocked() || !st.Cooldown || st.InLockout || st.Reserve != 2 || st.Remaining != 2 {
		t.Fatalf("MaxAuthFail=3 Counter=1: %+v", st)
	}
	// Disabled when configured reserve is 0.
	st = EvaluateDAHeadroom(Info{MaxAuthFail: 3, LockoutCounter: 1}, 0)
	if st.Blocked() || st.Cooldown {
		t.Fatalf("reserve=0 should allow Counter=1/3: %+v", st)
	}
	// Disabled when MaxAuthFail == 0 (even if reserve requested).
	st = EvaluateDAHeadroom(Info{MaxAuthFail: 0, LockoutCounter: 0}, -1)
	if st.Blocked() || st.Cooldown || st.Reserve != 0 {
		t.Fatalf("MaxAuthFail=0 should disable guard: %+v", st)
	}
	// Hardware lockout always blocks and sets InLockout rather than Cooldown.
	st = EvaluateDAHeadroom(Info{MaxAuthFail: 3, LockoutCounter: 3, InLockout: true}, -1)
	if !st.Blocked() || !st.InLockout || st.Cooldown {
		t.Fatalf("InLockout=true: %+v", st)
	}
}
