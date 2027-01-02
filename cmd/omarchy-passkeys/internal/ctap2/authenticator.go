// Package ctap2 implements a FIDO2 (CTAP 2.1) authenticator whose keys live in
// the TPM and whose every use needs the PIN and a physical key press.
package ctap2

import (
	"context"
	"crypto/sha256"
	"errors"
	"sync"
	"time"

	"omarchy-passkeys/internal/ctaphid"
	"omarchy-passkeys/internal/pinuv"
	"omarchy-passkeys/internal/tpm"
	"omarchy-passkeys/internal/vault"
)

// Commands.
const (
	cmdMakeCredential       = 0x01
	cmdGetAssertion         = 0x02
	cmdGetInfo              = 0x04
	cmdClientPIN            = 0x06
	cmdReset                = 0x07
	cmdGetNextAssertion     = 0x08
	cmdCredentialManagement = 0x0A
	cmdSelection            = 0x0B
	cmdCredMgmtPreview      = 0x41
)

// Prompt describes what the user is asked to confirm.
type Prompt struct {
	Op   string
	RPID string
}

// Presence asks the user for a physical confirmation.
type Presence interface {
	Confirm(ctx context.Context, p Prompt) error
}

// Presence outcomes the authenticator distinguishes.
var (
	ErrPresenceTimeout = errors.New("presence timed out")
	ErrPresenceDenied  = errors.New("presence denied")
)

// Events receives notifications for the desktop.
type Events interface {
	Done(op, rpID string, ok bool)
	Wink()
	StateChanged()
}

// Config tunes the authenticator.
type Config struct {
	AAGUID       [16]byte
	MinPINLength int
	Firmware     uint64
	// DAReserve reserves TPM DA attempts for LUKS boot unlock; nil defaults to
	// min(2, max(0, maxAuthFail-1)).
	DAReserve *int
}

func (c Config) daReserveArg() int {
	if c.DAReserve == nil || *c.DAReserve < 0 {
		return -1
	}
	return *c.DAReserve
}

// Authenticator answers CTAP2 commands.
type Authenticator struct {
	cfg      Config
	vault    *vault.Vault
	presence Presence
	events   Events

	mu           sync.Mutex
	slot         chan struct{}
	manage       sync.Mutex
	manageQuiet  time.Time
	cancelManage context.CancelFunc
	pmu          sync.Mutex
	presenceMu   sync.Mutex
	ka           *pinuv.KeyAgreement
	tok          *token
	consecutive  int
	blockedAt    time.Time
	pending      *pendingAssertion
	enumRPs      *rpEnumeration
	enumCreds    *credEnumeration

	daMu   sync.Mutex
	lastDA tpm.DAStatus
}

// New builds an authenticator over an opened vault.
func New(cfg Config, v *vault.Vault, p Presence, e Events) (*Authenticator, error) {
	ka, err := pinuv.NewKeyAgreement()
	if err != nil {
		return nil, err
	}
	if cfg.MinPINLength < 4 {
		cfg.MinPINLength = 4
	}
	a := &Authenticator{cfg: cfg, vault: v, presence: p, events: e, ka: ka, slot: make(chan struct{}, 1)}
	if da, derr := v.DAStatus(cfg.daReserveArg()); derr == nil {
		a.setDASnapshot(da)
	}
	return a, nil
}

func (a *Authenticator) setDASnapshot(da tpm.DAStatus) {
	a.daMu.Lock()
	a.lastDA = da
	a.daMu.Unlock()
}

func (a *Authenticator) daSnapshot() tpm.DAStatus {
	a.daMu.Lock()
	defer a.daMu.Unlock()
	return a.lastDA
}

// checkDAHeadroom queries live TPM properties, updates the cached DA status,
// and emits StateChanged if the blocked/cooldown status changed.
func (a *Authenticator) checkDAHeadroom() (tpm.DAStatus, error) {
	da, err := a.vault.DAStatus(a.cfg.daReserveArg())
	if err != nil {
		return tpm.DAStatus{}, err
	}
	a.daMu.Lock()
	prev := a.lastDA
	a.lastDA = da
	a.daMu.Unlock()
	if (prev.Blocked() != da.Blocked() || prev.Cooldown != da.Cooldown || prev.LockoutCounter != da.LockoutCounter) && a.events != nil {
		a.events.StateChanged()
	}
	return da, nil
}

// RefreshDA refreshes the cached TPM dictionary-attack snapshot on demand.
func (a *Authenticator) RefreshDA() (tpm.DAStatus, error) {
	return a.checkDAHeadroom()
}

type request struct {
	ctx    context.Context
	status func(byte)
	manage bool
}

// CBOR implements ctaphid.Handler.
func (a *Authenticator) CBOR(ctx context.Context, msg []byte, status func(byte)) []byte {
	select {
	case a.slot <- struct{}{}:
	case <-ctx.Done():
		return []byte{ErrKeepaliveCancel}
	}
	defer func() { <-a.slot }()
	a.mu.Lock()
	defer a.mu.Unlock()
	if ctx.Err() != nil {
		return []byte{ErrKeepaliveCancel}
	}
	if len(msg) == 0 {
		return []byte{ErrInvalidLength}
	}
	r := &request{ctx: ctx, status: status}
	resp, err := a.dispatch(r, msg[0], msg[1:])
	if err != nil {
		var e Error
		if errors.As(err, &e) {
			return []byte{byte(e)}
		}
		return []byte{ErrOther}
	}
	if resp == nil {
		return []byte{StatusOK}
	}
	return append([]byte{StatusOK}, encode(resp)...)
}

// Wink implements ctaphid.Handler.
func (a *Authenticator) Wink() {
	if a.events != nil {
		a.events.Wink()
	}
}

func (a *Authenticator) dispatch(r *request, cmd byte, params []byte) (any, error) {
	if cmd != cmdGetNextAssertion {
		a.dropPending()
	}
	if cmd != cmdCredentialManagement && cmd != cmdCredMgmtPreview {
		a.enumRPs, a.enumCreds = nil, nil
	}
	switch cmd {
	case cmdGetInfo:
		if len(params) != 0 {
			return nil, Error(ErrInvalidLength)
		}
		return a.getInfo(), nil
	case cmdMakeCredential:
		return a.makeCredential(r, params)
	case cmdGetAssertion:
		return a.getAssertion(r, params)
	case cmdGetNextAssertion:
		return a.getNextAssertion()
	case cmdClientPIN:
		return a.clientPIN(r, params)
	case cmdReset:
		return a.reset(r)
	case cmdCredentialManagement, cmdCredMgmtPreview:
		return a.credentialManagement(r, params)
	case cmdSelection:
		if err := a.confirm(r, Prompt{Op: "select"}, true); err != nil {
			return nil, err
		}
		return nil, nil
	}
	return nil, Error(ErrInvalidCommand)
}

func (a *Authenticator) getInfo() map[int]any {
	disc, _ := a.vault.Counts()
	pinSet := a.vault.PINSet()
	return map[int]any{
		1: []string{"FIDO_2_0", "FIDO_2_1"},
		2: []string{"credProtect", "hmac-secret"},
		3: a.cfg.AAGUID[:],
		4: map[string]bool{
			"rk":               true,
			"up":               true,
			"plat":             false,
			"clientPin":        pinSet,
			"pinUvAuthToken":   true,
			"credMgmt":         true,
			"alwaysUv":         true,
			"makeCredUvNotRqd": false,
		},
		5:  ctaphid.MaxMessage,
		6:  []uint64{2, 1},
		7:  32,
		8:  128,
		9:  []string{"usb"},
		10: []map[string]any{{"alg": -7, "type": "public-key"}},
		13: a.cfg.MinPINLength,
		14: a.cfg.Firmware,
		20: vault.MaxDiscoverable - disc,
	}
}

func (a *Authenticator) confirm(r *request, p Prompt, selection bool) error {
	r.status(ctaphid.StatusUPNeeded)
	defer r.status(ctaphid.StatusProcessing)
	if !r.manage {
		a.pmu.Lock()
		if a.cancelManage != nil {
			a.cancelManage()
		}
		a.pmu.Unlock()
		a.presenceMu.Lock()
	} else if !a.presenceMu.TryLock() {
		return Error(ErrOperationDenied)
	}
	err := a.presence.Confirm(r.ctx, p)
	a.presenceMu.Unlock()
	switch {
	case err == nil:
		return nil
	case r.ctx.Err() != nil:
		return Error(ErrKeepaliveCancel)
	case errors.Is(err, ErrPresenceTimeout) && selection:
		return Error(ErrUserActionTimeout)
	}
	return Error(ErrOperationDenied)
}

func (a *Authenticator) reset(r *request) (any, error) {
	if err := a.confirm(r, Prompt{Op: "reset"}, false); err != nil {
		return nil, err
	}
	if err := a.vault.Reset(); err != nil {
		return nil, Error(ErrOther)
	}
	a.stopToken()
	a.consecutive = 0
	a.blockedAt = time.Time{}
	if ka, err := pinuv.NewKeyAgreement(); err == nil {
		a.ka = ka
	}
	if a.events != nil {
		a.events.StateChanged()
		a.events.Done("reset", "", true)
	}
	return nil, nil
}

// PowerCycle forgets volatile state as unplugging a key would.
func (a *Authenticator) PowerCycle() {
	a.mu.Lock()
	defer a.mu.Unlock()
	a.stopToken()
	a.dropPending()
	a.enumRPs, a.enumCreds = nil, nil
	a.consecutive = 0
	a.blockedAt = time.Time{}
	if ka, err := pinuv.NewKeyAgreement(); err == nil {
		a.ka = ka
	}
	_, _ = a.checkDAHeadroom()
}

func rpHash(rpID string) []byte {
	h := sha256.Sum256([]byte(rpID))
	return h[:]
}
