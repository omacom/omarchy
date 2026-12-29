package usage

import (
	"encoding/json"
	"os"
	"path/filepath"
)

type diskIndexFile[T any] struct {
	Version int          `json:"version"`
	Zone    []any        `json:"zone,omitempty"`
	Files   map[string]T `json:"files"`
}

func diskIndexPath(prefix, key string) string {
	cacheRoot, err := CacheRoot()
	if err != nil {
		return ""
	}
	return filepath.Join(cacheRoot, prefix+"-"+sha256Hex16(key)+".json")
}

func loadDiskIndex[T any](path string, version int, zone []any) map[string]T {
	if path == "" {
		return map[string]T{}
	}
	raw, err := os.ReadFile(path)
	if err != nil {
		return map[string]T{}
	}
	var idx diskIndexFile[T]
	if err := json.Unmarshal(raw, &idx); err != nil || idx.Version != version || idx.Files == nil {
		return map[string]T{}
	}
	if zone != nil && !matchEqual(idx.Zone, zone) {
		return map[string]T{}
	}
	return idx.Files
}

func saveDiskIndex[T any](path string, version int, zone []any, files map[string]T) {
	if path == "" {
		return
	}
	raw, err := json.Marshal(diskIndexFile[T]{Version: version, Zone: zone, Files: files})
	if err != nil {
		return
	}
	WithExclusiveLock(path+".lock", func() {
		_ = writeAtomicFile(path, raw, 0o700, 0o600, false)
	})
}
