package usage

import (
	"bytes"
	"encoding/json"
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
	if local && !matchEqual(s.expectedRoutes, localRouteMatch()) {
		return errors.New("local routes changed during refresh; keeping previous usage")
	}

	// All JSON records have been validated and staged on this filesystem.
	// Catch blocked destinations before renaming the first record.
	agents := slices.Sorted(maps.Keys(group))
	for _, agent := range agents {
		info, err := os.Lstat(filepath.Join(dir, agent+".json"))
		if err != nil && !os.IsNotExist(err) {
			return err
		}
		if err == nil && !info.Mode().IsRegular() {
			return errors.New("usage destination is not a regular file")
		}
	}
	if before != after {
		// Even --limits-only can rescan a changed store. Keep the previous
		// transcript generation, but don't starve probes while a session is busy.
		var probes []string
		for _, agent := range agents {
			if group[agent] != "" || transcriptOwner(agent) || agent == "hermes" {
				continue
			}
			ok, err := stageProbe(dir, stage, agent)
			if err != nil {
				return err
			}
			if ok {
				probes = append(probes, agent)
			}
		}
		if len(probes) == 0 {
			return errors.New("shared transcripts changed during refresh; keeping previous usage")
		}
		agents = probes
	}
	for _, agent := range agents {
		name := agent + ".json"
		if err := os.Rename(filepath.Join(stage, name), filepath.Join(dir, name)); err != nil {
			return err
		}
	}
	return nil
}

// Replace only the subscription part of a record. In particular, carry the
// account list with its limits, never a new reading under an old account name.
func stageProbe(dir, stage, agent string) (bool, error) {
	read := func(root string) (map[string]any, error) {
		raw, err := os.ReadFile(filepath.Join(root, agent+".json"))
		if err != nil {
			return nil, err
		}
		dec := json.NewDecoder(bytes.NewReader(raw))
		dec.UseNumber() // Preserve large counters and nested model stats exactly.
		var record map[string]any
		if !json.Valid(raw) || dec.Decode(&record) != nil || record["id"] != agent {
			return nil, errors.New("invalid usage record for " + agent)
		}
		return record, nil
	}
	probe, err := read(stage)
	if err != nil {
		return false, err
	}
	fresh := probe["limitsStale"] != true && (len(sliceOfMaps(probe["limits"])) > 0 || probe["balance"] != nil)
	for _, account := range sliceOfMaps(probe["accounts"]) {
		if account["stale"] != true && len(sliceOfMaps(account["limits"])) > 0 {
			fresh = true
		}
	}
	if !fresh {
		return false, nil
	}
	prior, err := read(dir)
	if os.IsNotExist(err) {
		prior = BaseRecord(agent, Str(probe["name"]), map[string]any{"hasPromptStats": false})
	} else if err != nil {
		return false, err
	}
	if Stamp(probe["limitsFetchedAt"]) < Stamp(prior["limitsFetchedAt"]) {
		return false, nil
	}
	for _, key := range []string{
		"limits", "balance", "limitsStale", "limitsFetchedAt", "tierLabel", "resetCredits",
		"accountName", "accountSwitch", "accounts", "ready", "usageStatusText", "authHelpText", "retryAdvised",
	} {
		if value, ok := probe[key]; ok {
			prior[key] = value
		} else {
			delete(prior, key)
		}
	}
	raw, err := json.Marshal(prior)
	if err != nil {
		return false, err
	}
	return true, writeAtomicUsageFile(stage, agent, raw)
}
