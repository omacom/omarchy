package usage

import (
	"runtime"
	"sync"
	"syscall"
	"unsafe"
)

// onceMap memoizes expensive per-key loads so concurrent cache misses for
// the same key execute load at most once while distinct keys run concurrently.
type onceMap[K comparable, V any] struct {
	mu      sync.Mutex
	entries map[K]func() V
}

func (m *onceMap[K, V]) get(key K, load func() V) V {
	m.mu.Lock()
	if m.entries == nil {
		m.entries = make(map[K]func() V)
	}
	fn, ok := m.entries[key]
	if !ok {
		fn = sync.OnceValue(load)
		m.entries[key] = fn
	}
	m.mu.Unlock()
	return fn()
}

type claudeScanKey struct {
	projects string
	useIndex bool
}

// SharedSnapshot caches parsed local stores in memory during a multi-agent
// update run so every shared store (pi/omp, opencode, claude transcripts,
// codex rollouts, minimax code, dsh, and routed harnesses) is scanned at most
// ONCE across all collectors, with bounded concurrency and idle priority.
type SharedSnapshot struct {
	ReuseCodex        bool
	RereadClaude      bool
	preferCodexNative bool

	scanSem     chan struct{}
	idleScans   bool
	idleProcess bool

	piRootsOnce sync.Once
	piDirs      []string
	piErr       error
	stamps      onceMap[transcriptStore, storeStamp]

	expectedRoutes map[string]any
	routesOnce     sync.Once
	routes         *localClassifier
	routesErr      error

	piScans      onceMap[string, *piRootScan]
	piPartitions onceMap[string, *piPartition]

	opencodeOnce      sync.Once
	opencodeSnap      *opencodeDBSnapshot
	opencodeCredsOnce sync.Once
	opencodeCreds     map[string]string

	cursorIDE onceMap[string, map[string]string]

	claudeScans onceMap[claudeScanKey, *claudeParsedStore]

	codexURLsOnce sync.Once
	codexURLs     map[string]string

	codexMu      sync.Mutex
	codexRecords map[string]*codexRolloutRecord
	codexOK      bool
	codexNative  bool

	mcodeOnce sync.Once
	mcodeSnap *mcodeSnapshot

	dshOnce sync.Once
	dshSnap *dshSnapshot

	kimiOnce sync.Once
	kimiSnap *kimiHarnessSnapshot

	qwenOnce sync.Once
	qwenSnap *qwenHarnessSnapshot

	vibeOnce sync.Once
	vibeSnap *vibeHarnessSnapshot

	hermesOnce sync.Once
	hermesSnap *hermesHarnessSnapshot
}

func NewSharedSnapshot(force bool) *SharedSnapshot {
	return &SharedSnapshot{
		ReuseCodex:   !force,
		RereadClaude: force,
		scanSem:      make(chan struct{}, 2),
	}
}

func newUpdateSnapshot(force bool) *SharedSnapshot {
	s := NewSharedSnapshot(force)
	s.idleScans = true
	return s
}

func (s *SharedSnapshot) withScanSlot(fn func()) {
	if s == nil || s.scanSem == nil {
		fn()
		return
	}
	s.scanSem <- struct{}{}
	defer func() { <-s.scanSem }()
	if !s.idleScans || s.idleProcess {
		fn()
		return
	}
	done := make(chan struct{})
	var panicVal any
	var panicked bool
	go func() {
		// Lock to a dedicated OS thread, lower its CPU/IO priority to idle
		// (matching chrt --idle / ionice -c 3), and exit without unlocking so
		// Go terminates the idle-priority thread cleanly after the scan.
		runtime.LockOSThread()
		setIdleThreadPriority()
		defer func() {
			if r := recover(); r != nil {
				panicVal = r
				panicked = true
			}
			close(done)
		}()
		fn()
	}()
	<-done
	if panicked {
		panic(panicVal)
	}
}

func setIdleThreadPriority() {
	const (
		schedIdle        = 5
		ioprioWhoProc    = 1
		ioprioClassIdle  = 3
		ioprioClassShift = 13
	)
	var param struct{ schedPriority int32 }
	_, _, _ = syscall.Syscall(syscall.SYS_SCHED_SETSCHEDULER, 0, schedIdle, uintptr(unsafe.Pointer(&param)))
	_, _, _ = syscall.Syscall(syscall.SYS_IOPRIO_SET, ioprioWhoProc, 0, ioprioClassIdle<<ioprioClassShift)
}

// AcceptFunc decides whether a reply from a shared store bills a collector.
type AcceptFunc func(provider, model string, entry map[string]any) bool
