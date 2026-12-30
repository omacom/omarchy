package usage

import (
	"crypto/sha256"
	"fmt"
	"io/fs"
	"maps"
	"os"
	"strings"
)

// A saved scan belongs to one generation of the stores it reads. For
// example, a new OpenCode V2 row can displace a legacy reply, and a
// new Pi sign-in can retire a copy in Kimchi without changing that file.
type transcriptStore uint8

const (
	piStore transcriptStore = 1 << iota
	openCodeStore
	kimchiStore
)

func transcriptStores(agent string) transcriptStore {
	switch agent {
	case "opencode-other":
		return openCodeStore
	case "pi-other":
		return piStore
	case "kimchi", "openrouter":
		return piStore | openCodeStore | kimchiStore
	case "local", "agy", "claude", "codex", "deepseek", "devin", "kimi", "minimax", "muse", "ollama", "opencode", "qwen", "synthetic", "vibe", "zai":
		return piStore | openCodeStore
	default:
		return 0
	}
}

type storeStamp struct {
	value string
	err   error
}

// Use metadata, never transcript contents, for the outer cache. WalkDir
// visits files in lexical order. Only the digest leaves this function.
func (s *SharedSnapshot) storeStamp(store transcriptStore) (string, error) {
	h := sha256.New()
	if store == openCodeStore {
		path := resolvePath(OpenCodeDB())
		db, ok := statOpenCodeFile(path)
		wal, walOK := statOpenCodeWAL(path + "-wal")
		if !ok || !walOK {
			return "", fmt.Errorf("cannot check OpenCode database")
		}
		fmt.Fprintf(h, "%s\x00%v:%v", path, db, wal)
	} else {
		roots := []string{KimchiSessionsRoot()}
		if store == piStore {
			// Invalidate scans made before linked files and harness copies
			// were assigned by their discovery roots.
			h.Write([]byte("pi-discovery-v2\x00"))
			roots = s.piSessionRoots()
			if s.piErr != nil {
				return "", fmt.Errorf("cannot discover all Pi and omp sessions: %w", s.piErr)
			}
		}
		for _, root := range roots {
			info, err := os.Stat(root)
			if missingPath(root, err) {
				continue
			}
			if err != nil || !info.IsDir() {
				return "", fmt.Errorf("cannot check session directory %s", root)
			}
			err = walkDirFollowRoot(root, func(path string, d fs.DirEntry, err error) error {
				if err != nil {
					return err
				}
				if d.IsDir() || !strings.HasSuffix(d.Name(), ".jsonl") {
					return nil
				}
				info, err := os.Stat(path)
				if os.IsNotExist(err) && d.Type()&fs.ModeSymlink != 0 {
					return nil
				}
				if err != nil {
					return err
				}
				if info.Mode().IsRegular() {
					fmt.Fprintf(h, "%s\x00%v\n", path, fileSignature(info))
				}
				return nil
			})
			if err != nil {
				return "", err
			}
		}
	}
	return fmt.Sprintf("%x", h.Sum(nil)), nil
}

// Do each walk once per snapshot, including on --force. In particular a late
// reader must never cache an earlier in-memory snapshot under a newer stamp.
func (s *SharedSnapshot) generation(stores transcriptStore) (string, error) {
	var key string
	for _, store := range []transcriptStore{piStore, openCodeStore, kimchiStore} {
		if stores&store == 0 {
			continue
		}
		stamp := s.stamps.get(store, func() storeStamp {
			value, err := s.storeStamp(store)
			return storeStamp{value, err}
		})
		if stamp.err != nil {
			return "", stamp.err
		}
		key += stamp.value
	}
	return key, nil
}

func routesAgree(match, expected map[string]any) bool {
	for k, v := range expected {
		if got, ok := match[k]; ok && !matchEqual(got, v) {
			return false
		}
	}
	return true
}

// Standalone collectors can display partial statistics. An update must not
// replace a complete receipt with them, even for collectors which normally
// only consume the first result of CachedScan.
func (opts CollectOptions) cachedScan(agent string, sources []string, maxAge float64, scan func() (map[string]any, bool), match map[string]any) (map[string]any, bool) {
	s := opts.Snapshot
	if s == nil {
		s = NewSharedSnapshot(opts.Force)
	}
	if !routesAgree(match, s.expectedRoutes) {
		if opts.scanErr != nil {
			*opts.scanErr = fmt.Errorf("%s routes changed during refresh", agent)
		}
		return NewStats().Snapshot(), false
	}
	stamp, err := s.generation(transcriptStores(agent))
	if err != nil {
		if opts.scanErr != nil {
			*opts.scanErr = err
		}
		stats, _ := scan()
		return stats, false
	}
	if stamp != "" {
		stamped := map[string]any{"transcriptStamp": stamp, "zone": currentZoneKey()}
		maps.Copy(stamped, match)
		match = stamped
	}
	// Never label newly scanned data with an endpoint that changed while
	// it was being read. Cached hits are checked again before publication.
	checked := func() (map[string]any, bool) {
		stats, ok := scan()
		if ok && s.expectedRoutes != nil && (match["codexRoutes"] != nil || match["claudeCodeEndpoint"] != nil) {
			ok = routesAgree(match, RoutedMatch())
		}
		return stats, ok
	}
	stats, complete := CachedScan(agent, sources, maxAge, checked, match)
	if !complete && opts.scanErr != nil {
		*opts.scanErr = fmt.Errorf("%s usage scan did not complete", agent)
	}
	return stats, complete
}
