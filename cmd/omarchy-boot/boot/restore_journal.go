package boot

import (
	"errors"
	"fmt"
	"os"
	"path/filepath"
	"strings"
)

// restoreState represents the persisted STATE value in $STORE/restore/journal.
// Only pending and swapping execute in default/initcpio/hooks/omarchy-restore;
// staging and cancelling bracket pending so crashes during staging or teardown
// never expose an incomplete or deleted @restore-<tx> to the hook.
type restoreState string

const (
	restoreNone       restoreState = ""
	restoreStaging    restoreState = "staging"
	restorePending    restoreState = "pending"
	restoreCancelling restoreState = "cancelling"
	restoreSwapping   restoreState = "swapping"
	restoreSwapped    restoreState = "swapped"
	restoreFailed     restoreState = "failed"
	restoreDone       restoreState = "done"
)

func parseRestoreState(raw string) (restoreState, bool) {
	switch st := restoreState(strings.TrimSpace(raw)); st {
	case restoreNone, restoreStaging, restorePending, restoreCancelling, restoreSwapping, restoreSwapped, restoreFailed, restoreDone:
		return st, true
	default:
		return st, false
	}
}

func (st restoreState) blocksNewRestore() bool {
	switch st {
	case restoreStaging, restorePending, restoreCancelling, restoreSwapping, restoreSwapped:
		return true
	default:
		return false
	}
}

func (st restoreState) emitsBootEntries() bool {
	switch st {
	case restoreStaging, restorePending, restoreSwapping, restoreSwapped:
		return true
	default:
		return false
	}
}

func (st restoreState) canCancel() bool {
	switch st {
	case restoreStaging, restorePending, restoreCancelling:
		return true
	default:
		return false
	}
}

func canTransitionRestoreState(cur, next restoreState) bool {
	switch next {
	case restorePending:
		return cur == restoreStaging
	case restoreCancelling:
		return cur.canCancel()
	default:
		return false
	}
}

// restoreJournal encapsulates persistence and validated transitions on
// $STORE/restore/journal and its archived siblings.
type restoreJournal struct {
	dir  string
	path string
}

type restoreStageFields struct {
	TX            string
	Source        string
	Staged        string
	StagedUUID    string
	RootUUID      string
	Backup        string
	Children      string
	Image         string
	PreviousImage string
}

func (s *Syncer) restoreJournal() restoreJournal {
	dir := filepath.Join(s.Store, "restore")
	return restoreJournal{
		dir:  dir,
		path: filepath.Join(dir, "journal"),
	}
}

func (j restoreJournal) exists() bool {
	return IsRegularFile(j.path)
}

func (j restoreJournal) get(key string) (string, error) {
	return KVGet(j.path, key)
}

func (j restoreJournal) set(key, value string) error {
	return KVSet(j.path, key, value)
}

func (j restoreJournal) setIfChanged(key, value string) error {
	cur, err := j.get(key)
	if err != nil {
		return err
	}
	if cur == value {
		return nil
	}
	return j.set(key, value)
}

func (j restoreJournal) state() (restoreState, error) {
	raw, err := j.get("STATE")
	if err != nil {
		return restoreNone, err
	}
	st, ok := parseRestoreState(raw)
	if !ok {
		return st, fmt.Errorf("unknown restore journal state %q", raw)
	}
	return st, nil
}

func (j restoreJournal) writeStaging(f restoreStageFields) error {
	var buf strings.Builder
	fmt.Fprintf(&buf, "TX=%s\n", f.TX)
	fmt.Fprintf(&buf, "STATE=%s\n", restoreStaging)
	fmt.Fprintf(&buf, "SOURCE=%s\n", f.Source)
	fmt.Fprintf(&buf, "STAGED=%s\n", f.Staged)
	fmt.Fprintf(&buf, "STAGED_UUID=%s\n", f.StagedUUID)
	fmt.Fprintf(&buf, "ROOT_UUID=%s\n", f.RootUUID)
	fmt.Fprintf(&buf, "BACKUP=%s\n", f.Backup)
	fmt.Fprintf(&buf, "CHILDREN=%s\n", f.Children)
	fmt.Fprintf(&buf, "IMAGE=%s\n", f.Image)
	fmt.Fprintf(&buf, "PREVIOUS_IMAGE=%s\n", f.PreviousImage)
	if err := WriteFileAtomic(j.path, []byte(buf.String()), 0o644); err != nil {
		if curTX, txErr := j.get("TX"); txErr == nil && curTX == f.TX {
			_ = j.remove()
		}
		return err
	}
	return nil
}

func (j restoreJournal) transition(next restoreState) error {
	cur, err := j.state()
	if err != nil {
		return err
	}
	if !canTransitionRestoreState(cur, next) {
		return fmt.Errorf("illegal restore journal transition %q -> %q", cur, next)
	}
	if cur == next {
		return nil
	}
	return j.set("STATE", string(next))
}

func (j restoreJournal) archive(prefix, tx string) (string, error) {
	dst := filepath.Join(j.dir, prefix+"-"+tx)
	if err := renameFile(j.path, dst); err != nil {
		return "", err
	}
	if err := syncPath(j.dir); err != nil {
		return "", err
	}
	return dst, nil
}

func (j restoreJournal) remove() error {
	if err := os.Remove(j.path); err != nil {
		return err
	}
	return syncPath(j.dir)
}

const restoreSleepConfName = "90-omarchy-restore-pending.conf"

func (s *Syncer) writeHibernationBlock() error {
	if err := os.MkdirAll(s.SleepConfDir, 0o755); err != nil {
		return err
	}
	sleepConf := []byte("[Sleep]\nAllowHibernation=no\nAllowHybridSleep=no\nAllowSuspendThenHibernate=no\n")
	primary := filepath.Join(s.SleepConfDir, restoreSleepConfName)
	if err := WriteFileAtomic(primary, sleepConf, 0o644); err != nil {
		return err
	}
	if IsDir(filepath.Join(s.Top, "@/etc")) {
		atDir := filepath.Join(s.Top, "@/etc/systemd/sleep.conf.d")
		sameDir := false
		if fi1, err1 := os.Stat(s.SleepConfDir); err1 == nil {
			if fi2, err2 := os.Stat(atDir); err2 == nil && os.SameFile(fi1, fi2) {
				sameDir = true
			}
		}
		if !sameDir {
			if err := os.MkdirAll(atDir, 0o755); err != nil {
				return err
			}
			if err := WriteFileAtomic(filepath.Join(atDir, restoreSleepConfName), sleepConf, 0o644); err != nil {
				return err
			}
		}
	}
	return nil
}

func (s *Syncer) dropHibernationBlock() {
	paths := []string{filepath.Join(s.SleepConfDir, restoreSleepConfName)}
	if s.Top != "" {
		paths = append(paths, filepath.Join(s.Top, "@/etc/systemd/sleep.conf.d", restoreSleepConfName))
	}
	for _, p := range paths {
		if err := os.Remove(p); err != nil && !errors.Is(err, os.ErrNotExist) {
			s.warn("could not unblock hibernation (%s): %v", p, err)
		}
	}
}
