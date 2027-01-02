package usage

import (
	"errors"
	"maps"
	"os"
	"path/filepath"
	"slices"
	"syscall"
)

func transcriptOwner(agent string) bool {
	return agent == "local" || agent == "pi-other" || agent == "opencode-other"
}

// Only a store with multiple readers can split a receipt during publication.
// Kimchi can also lose ownership to a sign-in copied to Pi.
func sharedStores(group map[string]string) transcriptStore {
	var seen, shared transcriptStore
	for agent := range group {
		stores := transcriptStores(agent)
		shared |= seen & stores
		seen |= stores
	}
	if shared&piStore != 0 {
		shared |= seen & kimchiStore
	}
	return shared
}

func refreshTranscripts(dir string, group map[string]string, s *SharedSnapshot, run func(string, map[string]string, *SharedSnapshot) bool) error {
	fd := openExclusiveLock(filepath.Join(dir, ".transcript-owners.lock"))
	if fd < 0 {
		return errors.New("cannot lock transcript owners")
	}
	defer syscall.Close(fd)
	stage, err := os.MkdirTemp(dir, ".transcript-owners.")
	if err != nil {
		return err
	}
	defer os.RemoveAll(stage)

	// Local provider settings and Pi root discovery belong to the snapshot,
	// not to whichever reader happens to reach the store first.
	for agent := range group {
		if transcriptOwner(agent) {
			if _, err := s.localRoutes(); err != nil {
				return err
			}
			break
		}
	}
	_, local := group["local"]
	s.expectedRoutes = map[string]any{}
	if local {
		s.expectedRoutes = localRouteMatch()
	}
	stores := sharedStores(group)
	before, err := s.generation(stores)
	if err != nil {
		return err
	}
	if !run(stage, group, s) {
		return errors.New("incomplete transcript refresh; keeping previous usage")
	}
	// Local may have hit its cache while Hermes read a broken profile. Check
	// the shared snapshot after every reader has finished, before any rename.
	if local && s.hermesSnap != nil && len(s.hermesSnap.unreadable) != 0 {
		return errors.New("incomplete Hermes scan; keeping previous usage")
	}
	after, err := NewSharedSnapshot(false).generation(stores)
	if err != nil {
		return err
	}
	if before != after || (local && !matchEqual(s.expectedRoutes, localRouteMatch())) {
		return errors.New("shared transcripts or routes changed during refresh; keeping previous usage")
	}

	// All JSON records have been validated and staged on this filesystem.
	// Catch blocked destinations before renaming the first record.
	agents := slices.Sorted(maps.Keys(group))
	for _, agent := range agents {
		info, err := os.Lstat(filepath.Join(dir, agent+".json"))
		if err != nil && !os.IsNotExist(err) {
			return err
		}
		if err == nil && info.IsDir() {
			return errors.New("usage destination is a directory")
		}
	}
	for _, agent := range agents {
		name := agent + ".json"
		if err := os.Rename(filepath.Join(stage, name), filepath.Join(dir, name)); err != nil {
			return err
		}
	}
	return nil
}
