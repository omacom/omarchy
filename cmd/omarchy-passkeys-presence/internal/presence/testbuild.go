//go:build omarchy_passkeys_testpresence

package presence

// AllowVirtualForTests makes virtual keyboards count in test builds only.
func (w *Watcher) AllowVirtualForTests() { w.allowVirtual = true }
