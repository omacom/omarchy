package ctap2

import (
	"crypto/rand"
	"time"

	"omarchy-passkeys/internal/pinuv"
	"omarchy-passkeys/internal/vault"
)

const (
	permMC   = 0x01
	permGA   = 0x02
	permCM   = 0x04
	permBE   = 0x08
	permLBW  = 0x10
	permACFG = 0x20
)

const (
	tokenInitialLimit = 30 * time.Second
	tokenMaxUsage     = 10 * time.Minute
	userPresentLimit  = 30 * time.Second
)

type token struct {
	value        []byte
	protocol     pinuv.Protocol
	permissions  uint64
	rpID         string
	hasRPID      bool
	userPresent  bool
	presentAt    time.Time
	userVerified bool
	issued       time.Time
	lastUse      time.Time
	unlocked     *vault.Unlocked
	timer        *time.Timer
}

func (a *Authenticator) beginToken(p pinuv.Protocol, perms uint64, rpID string, hasRPID bool, u *vault.Unlocked, userPresent bool) ([]byte, error) {
	a.stopToken()
	value := make([]byte, 32)
	if _, err := rand.Read(value); err != nil {
		return nil, err
	}
	now := time.Now()
	t := &token{
		value: value, protocol: p, permissions: perms, rpID: rpID, hasRPID: hasRPID,
		userPresent: userPresent, presentAt: now, userVerified: true,
		issued: now, lastUse: now, unlocked: u,
	}
	t.timer = time.AfterFunc(tokenInitialLimit, func() { a.expireToken(t) })
	a.tok = t
	return value, nil
}

func (a *Authenticator) expireToken(t *token) {
	a.mu.Lock()
	defer a.mu.Unlock()
	if a.tok == t && !t.valid(time.Now()) {
		a.stopToken()
	}
}

func (t *token) valid(now time.Time) bool {
	return now.Sub(t.issued) < tokenMaxUsage && now.Sub(t.lastUse) < tokenInitialLimit
}

func (a *Authenticator) current() *token {
	t := a.tok
	if t == nil {
		return nil
	}
	if !t.valid(time.Now()) {
		a.stopToken()
		return nil
	}
	return t
}

func (a *Authenticator) stopToken() {
	if a.tok == nil {
		return
	}
	a.tok.timer.Stop()
	clear(a.tok.value)
	a.tok.unlocked.Wipe()
	a.tok = nil
	a.enumRPs, a.enumCreds = nil, nil
}

func (a *Authenticator) verifyToken(protocol uint64, message, param []byte) (*token, error) {
	t := a.current()
	if t == nil || t.protocol.Version() != protocol {
		return nil, Error(ErrPINAuthInvalid)
	}
	if !t.protocol.Verify(t.value, message, param) {
		return nil, Error(ErrPINAuthInvalid)
	}
	t.lastUse = time.Now()
	t.timer.Reset(tokenInitialLimit)
	return t, nil
}

func (t *token) present() bool {
	return t.userPresent && time.Since(t.presentAt) < userPresentLimit
}

func (a *Authenticator) consumeToken() {
	a.stopToken()
}
