//go:build omarchy_passkeys_testpresence

package main

import (
	"context"
	"log/slog"
	"os"
	"strconv"
	"time"

	"omarchy-passkeys/internal/ctap2"
	"omarchy-passkeys/internal/presenceclient"
	"omarchy-passkeys/internal/status"
)

// newPresence supports deterministic OMARCHY_PASSKEYS_TEST_PRESENCE=auto|deny
// in test-tagged builds only; release builds do not compile this file.
func newPresence(cl *presenceclient.Client, publish func(any)) promptPresence {
	real := &presenceBridge{client: cl, publish: publish}
	mode := os.Getenv("OMARCHY_PASSKEYS_TEST_PRESENCE")
	if mode != "auto" && mode != "deny" {
		return real
	}
	slog.Warn("TEST BUILD: user presence is simulated", "mode", mode)
	return &fakePresence{bridge: real, deny: mode == "deny"}
}

func testDelay() time.Duration {
	if ms, err := strconv.Atoi(os.Getenv("OMARCHY_PASSKEYS_TEST_DELAY_MS")); err == nil && ms >= 0 {
		return time.Duration(ms) * time.Millisecond
	}
	return 300 * time.Millisecond
}

type fakePresence struct {
	bridge *presenceBridge
	deny   bool
}

func (f *fakePresence) Current() *status.Prompt { return f.bridge.Current() }

func (f *fakePresence) Confirm(ctx context.Context, pr ctap2.Prompt) error {
	var labels []string
	if f.bridge.client != nil && f.bridge.client.Combo != nil {
		labels = f.bridge.client.Combo.Labels
	}
	p := &status.Prompt{ID: f.bridge.next.Add(1), Op: pr.Op, RPID: pr.RPID, TimeoutMs: 30000, Keys: labels}
	f.bridge.publish(map[string]any{"type": "prompt", "prompt": p})
	select {
	case <-ctx.Done():
		f.bridge.publish(map[string]any{"type": "prompt-end", "id": p.ID, "result": "cancelled"})
		return ctap2.ErrPresenceDenied
	case <-time.After(testDelay()):
	}
	if f.deny {
		f.bridge.publish(map[string]any{"type": "prompt-end", "id": p.ID, "result": "denied"})
		return ctap2.ErrPresenceDenied
	}
	f.bridge.publish(map[string]any{"type": "prompt-end", "id": p.ID, "result": "confirmed"})
	return nil
}
