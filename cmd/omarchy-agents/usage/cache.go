package usage

import (
	"crypto/sha1"
	"encoding/hex"
	"encoding/json"
	"path/filepath"
	"reflect"
	"strings"
	"time"
)

// -------------------------------------------------------------- scan cache

func ScanMaxAge(force, limitsOnly bool) float64 {
	if force {
		return 0
	}
	if limitsOnly {
		return LimitsOnlyReuseSeconds
	}
	return ScanReuseSeconds
}

func ScanCachePaths(agentID string, sources []string) (string, string, error) {
	root, err := CacheRoot()
	if err != nil {
		return "", "", err
	}
	identity := strings.Join(sources, "\x00")
	h := sha1.Sum([]byte(identity))
	digest := hex.EncodeToString(h[:])[:16]
	return filepath.Join(root, agentID+"-scan-"+digest+".json"),
		filepath.Join(root, agentID+"-scan-"+digest+".lock"), nil
}

func matchEqual(a, b any) bool {
	// Compare via canonical JSON so []string vs []any and int vs float64 match cleanly.
	ja, err1 := json.Marshal(a)
	jb, err2 := json.Marshal(b)
	if err1 != nil || err2 != nil {
		return reflect.DeepEqual(a, b)
	}
	return string(ja) == string(jb)
}

func ReadCachedScan(cacheFile string, maxAge float64, match map[string]any) map[string]any {
	cached := ReadJSON(cacheFile)
	if Number(cached["schemaVersion"]) != ScanCacheVersion {
		return nil
	}
	if Str(cached["scanDate"]) != Today() {
		return nil
	}
	for k, v := range match {
		if !matchEqual(cached[k], v) {
			return nil
		}
	}
	if !AgeBelow(float64(Stamp(cached["scannedAtMs"]))/1000.0, maxAge) {
		return nil
	}
	stats, ok := cached["stats"].(map[string]any)
	if !ok {
		return nil
	}
	for _, key := range statsKeys {
		if _, exists := stats[key]; !exists {
			return nil
		}
	}
	return stats
}

func CachedScan(agentID string, sources []string, maxAge float64, scan func() (map[string]any, bool), match map[string]any) (map[string]any, bool) {
	cacheFile, lockFile, err := ScanCachePaths(agentID, sources)
	if err != nil {
		Warn("cache unavailable (" + err.Error() + "); scanning directly")
		return scan()
	}
	if cached := ReadCachedScan(cacheFile, maxAge, match); cached != nil {
		return cached, true
	}
	var result map[string]any
	var complete bool
	WithExclusiveLock(lockFile, func() {
		if cached := ReadCachedScan(cacheFile, maxAge, match); cached != nil {
			result, complete = cached, true
			return
		}
		result, complete = scan()
		if complete {
			payload := map[string]any{
				"schemaVersion": ScanCacheVersion,
				"scanDate":      Today(),
				"scannedAtMs":   NowMs(),
				"stats":         result,
			}
			for k, v := range match {
				payload[k] = v
			}
			if err := WriteJSON(cacheFile, payload); err != nil {
				Warn("could not write usage cache (" + err.Error() + ")")
			}
		}
	})
	return result, complete
}

// ------------------------------------------------------------------ limits

func LimitsCachePath(agentID string, kind string, identity ...string) (string, error) {
	if kind == "" {
		kind = "limits"
	}
	root, err := CacheRoot()
	if err != nil {
		return "", err
	}
	digest := sha256Hex16(strings.Join(identity, "\x00"))
	return filepath.Join(root, agentID+"-"+kind+"-"+digest+".json"), nil
}

func LimitWindowOpen(entry map[string]any, now time.Time) bool {
	raw := Str(entry["resetsAt"])
	if raw == "" {
		return true
	}
	t, ok := parseISOUTC(raw)
	if !ok {
		return true
	}
	return t.After(now)
}

func OpenLimits(entries any) []map[string]any {
	raw := sliceOfMaps(entries)
	if len(raw) == 0 {
		return []map[string]any{}
	}
	now := time.Now().UTC()
	out := make([]map[string]any, 0, len(raw))
	for _, entry := range raw {
		cp := make(map[string]any, len(entry))
		for k, v := range entry {
			cp[k] = v
		}
		if !LimitWindowOpen(cp, now) {
			cp["percent"] = 0.0
			cp["resetsAt"] = ""
		}
		out = append(out, cp)
	}
	return out
}

type LimitsCache struct {
	Path      string
	LockPath  string
	Data      map[string]any
	FetchedAt int64
	Limits    []map[string]any
}

func NewLimitsCache(agentID, kind string, identity ...string) (*LimitsCache, error) {
	p, err := LimitsCachePath(agentID, kind, identity...)
	if err != nil {
		return nil, err
	}
	return LimitsCacheAt(p), nil
}

func LimitsCacheAt(path string) *LimitsCache {
	ext := filepath.Ext(path)
	lockPath := strings.TrimSuffix(path, ext) + ".lock"
	c := &LimitsCache{Path: path, LockPath: lockPath}
	c.Reload()
	return c
}

func (c *LimitsCache) Reload() {
	c.Data = ReadJSON(c.Path)
	c.FetchedAt = Stamp(c.Data["fetchedAtMs"])
	c.Limits = OpenLimits(c.Data["limits"])
}

func (c *LimitsCache) YoungerThan(seconds float64) bool {
	return AgeBelow(float64(c.FetchedAt)/1000.0, seconds)
}

func (c *LimitsCache) Fresh(force bool, seconds float64, allowEmpty bool) bool {
	if seconds <= 0 {
		seconds = ProbeMinIntervalSeconds
	}
	if force || !c.YoungerThan(seconds) {
		return false
	}
	return len(c.Limits) > 0 || (allowEmpty && c.FetchedAt > 0)
}

func (c *LimitsCache) Kept() ([]map[string]any, int64) {
	if len(c.Limits) == 0 {
		return []map[string]any{}, 0
	}
	return c.Limits, c.FetchedAt
}

func (c *LimitsCache) Save(limits []map[string]any, onlyIfNewer bool, extra map[string]any) int64 {
	if limits == nil {
		limits = []map[string]any{}
	}
	fetchedAt := NowMs()
	payload := map[string]any{
		"fetchedAtMs": fetchedAt,
		"limits":      limits,
	}
	for k, v := range extra {
		payload[k] = v
	}
	shouldWrite := true
	if onlyIfNewer {
		kept := Stamp(ReadJSON(c.Path)["fetchedAtMs"])
		if fetchedAt < kept && kept <= fetchedAt+300_000 {
			shouldWrite = false
		}
	}
	if shouldWrite {
		if err := WriteJSON(c.Path, payload); err != nil {
			Warn("could not write limits cache (" + err.Error() + ")")
		}
	}
	c.Data = payload
	c.FetchedAt = fetchedAt
	c.Limits = OpenLimits(limits)
	return fetchedAt
}

func (c *LimitsCache) WithLock(fn func()) {
	WithExclusiveLock(c.LockPath, fn)
}
