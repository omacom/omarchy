//go:build !omarchy_passkeys_testpresence

package main

import "omarchy-passkeys/internal/presenceclient"

// newPresence requires confirmation via the isolated physical-keyboard helper.
func newPresence(cl *presenceclient.Client, publish func(any)) promptPresence {
	return &presenceBridge{client: cl, publish: publish}
}
