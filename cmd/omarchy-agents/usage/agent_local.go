package usage

import (
	"errors"
	"maps"
	"os"
	"path/filepath"
	"slices"
	"strings"
	"unicode/utf8"
)

const localPairedPrefix = "omarchy-local-"

var knownLocalProviders = map[string]bool{
	"gpt4all": true, "jan": true, "koboldcpp": true, "llama-cpp": true, "llamacpp": true,
	"llamafile": true, "lm-studio": true, "lmstudio": true, "local": true, "localai": true,
	"mlx": true, "ollama": true, "omarchy-local": true, "openai-local": true, "oss": true,
	"sglang": true, "tabby": true, "text-generation-webui": true, "vllm": true,
}

// Dedicated collectors match exact provider IDs, except for Kimchi, Z.ai
// and Qwen plans which also accept ASCII case variants. Use their own sets
// here so a new plan can't be booked by its collector and a fallback.
var ClaimedProviders = func() map[string]bool {
	ids := map[string]bool{
		"anthropic": true, "deepseek": true, "devin": true, "fireworks": true, "fireworks-ai": true,
		"google-antigravity": true, "kimchi": true, "kimchi-dev": true, "kimchi-experimental": true,
		"meta": true, "muse-code": true, "mistral": true, "ollama-cloud": true, "openai": true,
		"openai-codex": true, "openrouter": true, "synthetic": true,
	}
	for _, set := range []map[string]bool{kimiProviders, minimaxProviderSet, opencodeProviderSet, qwenProviders, zaiProviders} {
		maps.Copy(ids, set)
	}
	return ids
}()

func foldProvider(id string) string {
	return strings.Map(func(r rune) rune {
		if r >= 'A' && r <= 'Z' {
			return r + 'a' - 'A'
		}
		return r
	}, id)
}

func piOnly(id string) bool { return id == "openai-codex" || id == "google-antigravity" }

func claimedProvider(id string) bool {
	key := foldProvider(id)
	return (ClaimedProviders[id] && !piOnly(id)) || qwenProviders[key] || zaiProviders[key] || kimchiRoute(id, "", nil)
}

func claimedTranscript(provider, model string) bool {
	return claimedProvider(provider) || (provider == "ollama" && CloudModel(model))
}

type localClassifier struct {
	ids map[string]bool
}

// Missing settings use defaults. Never silently reassign usage when the
// settings exist but are unreadable, malformed or a dangling link.
func optionalSettings(path string) (map[string]any, error) {
	info, err := os.Stat(path)
	if missingPath(path, err) {
		return nil, nil
	}
	if err != nil || !info.Mode().IsRegular() {
		return nil, os.ErrInvalid
	}
	raw, err := os.ReadFile(path)
	if err != nil || !utf8.Valid(raw) {
		return nil, os.ErrInvalid
	}
	cfg := parseJSONMap(raw)
	if cfg == nil {
		return nil, os.ErrInvalid
	}
	return cfg, nil
}

func newLocalClassifier(endpoints map[string]string) (*localClassifier, error) {
	invalid := errors.New("cannot read Local provider settings (local.json)")
	ids := maps.Clone(knownLocalProviders)
	cfg, err := optionalSettings(filepath.Join(ConfigHome(), "omarchy", "agents", "local.json"))
	if err != nil {
		return nil, invalid
	}
	if v, ok := cfg["providers"]; ok {
		names, ok := v.([]any)
		if !ok {
			return nil, invalid
		}
		for _, name := range names {
			id, ok := name.(string)
			if !ok {
				return nil, invalid
			}
			if id = strings.ToLower(strings.TrimSpace(id)); id != "" {
				ids[id] = true
			}
		}
	}
	for pid, u := range endpoints {
		if u != "" && SelfHosted(u) && !CodexNativeKey(pid) {
			ids[pid] = true
		}
	}
	for pid := range ids {
		if claimedProvider(pid) {
			delete(ids, pid)
		}
	}
	return &localClassifier{ids: ids}, nil
}

func (s *SharedSnapshot) localRoutes() (*localClassifier, error) {
	if s == nil {
		return newLocalClassifier(s.getCodexURLs())
	}
	s.routesOnce.Do(func() { s.routes, s.routesErr = newLocalClassifier(s.getCodexURLs()) })
	return s.routes, s.routesErr
}

func (c *localClassifier) providerIsLocal(provider string) bool {
	pid := strings.ToLower(strings.TrimSpace(provider))
	return (c.ids[pid] && !piOnly(pid)) || strings.HasPrefix(pid, localPairedPrefix)
}

func (c *localClassifier) acceptsPi(provider, model string, entry map[string]any) bool {
	return c.providerIsLocal(provider) && !CloudModel(model)
}

func antigravityRow(provider, model string) bool {
	return strings.HasPrefix(provider, "google") && strings.HasPrefix(model, "antigravity-")
}

func (c *localClassifier) acceptsOpenCode(provider, model string, entry map[string]any) bool {
	pid := strings.ToLower(strings.TrimSpace(provider))
	return (c.ids[pid] || strings.HasPrefix(pid, localPairedPrefix)) && !CloudModel(model) && !antigravityRow(provider, model)
}

func (c *localClassifier) acceptsOtherPi(provider, model string, entry map[string]any) bool {
	_, named := entry["provider"].(string)
	// Direct OpenAI isn't a Codex subscription in Pi. Sign-in replies were
	// reserved by the shared scanner even when they named another provider.
	return named && strings.TrimSpace(provider) != "" && !piOnly(provider) &&
		(provider == "openai" || !claimedTranscript(provider, model)) && !c.acceptsPi(provider, model, entry)
}

func (c *localClassifier) acceptsOtherOpenCode(provider, model string, entry map[string]any) bool {
	return !claimedTranscript(provider, model) && !antigravityRow(provider, model) && !c.acceptsOpenCode(provider, model, entry)
}

func (c *localClassifier) cacheMatch() map[string]any {
	return map[string]any{"localProviders": slices.Sorted(maps.Keys(c.ids))}
}

func localModelName(raw string) string {
	s := strings.TrimSpace(raw)
	if s == "" {
		return "local"
	}
	return s
}

func localRouteMatch() map[string]any {
	match := RoutedMatch()
	maps.Copy(match, KimiHarnessMatch())
	maps.Copy(match, QwenHarnessMatch())
	maps.Copy(match, VibeHarnessMatch())
	return match
}

func collectLocal(opts CollectOptions) (map[string]any, error) {
	cls, err := opts.Snapshot.localRoutes()
	if err != nil {
		return nil, err
	}
	endpoints := opts.Snapshot.getCodexURLs()

	sources := []string{homeDir(), CodexHome(), OpenCodeDB()}
	sources = append(sources, opts.Snapshot.piSessionRoots()...)
	sources = append(sources, RoutedSources()...)
	sources = append(sources, HermesHarnessSources()...)
	sources = append(sources, KimiHarnessSources()...)
	sources = append(sources, QwenHarnessSources()...)
	sources = append(sources, vibeScanSources(opts.Snapshot)...)
	match := localRouteMatch()
	maps.Copy(match, cls.cacheMatch())

	maxAge := ScanMaxAge(opts.Force, opts.LimitsOnly)
	stats, complete := opts.cachedScan("local", sources, maxAge, func() (map[string]any, bool) {
		st := NewStats()
		urls, records, codexOK := opts.Snapshot.getCodexData(maxAge > 0, CodexNativeRouted(endpoints))
		for _, rec := range records {
			for day, models := range rec.Days {
				for model, t := range models {
					owner := CodexRouteOwner(rec.Provider, model, urls)
					if owner == "local" || (owner == "" && cls.providerIsLocal(rec.Provider) && !CloudModel(model)) {
						st.Add(day, rec.Session, rec.HasSession, model, t[0], t[1], t[2], t[3], t[4], 0)
					}
				}
			}
		}

		piRows, piOK := ScanPiSessions(opts.Snapshot, cls.acceptsPi, nil)
		dbRows, dbOK := ScanOpenCode(opts.Snapshot, cls.acceptsOpenCode)
		routedRows, routedOK := ScanRouted(opts.Snapshot, "local", maxAge > 0)
		hRows, hUnreadable := HermesHarnessRows(opts.Snapshot, "local")
		kRows, kOK := KimiHarnessRows(opts.Snapshot, "local")
		qRows, qOK := QwenHarnessRows(opts.Snapshot, "local")
		vRows, vOK := VibeHarnessRows(opts.Snapshot, "local")
		addRows(st, localModelName, piRows, dbRows, routedRows, hRows, kRows, qRows, vRows)

		return st.Snapshot(), codexOK && piOK && dbOK && routedOK && len(hUnreadable) == 0 && kOK && qOK && vOK
	}, match)
	if !complete {
		return nil, errors.New("Local usage scan did not complete")
	}

	inUse := Number(stats["totalSessions"]) > 0
	rec := BaseRecord("local", "Local models", map[string]any{
		"ready":         inUse,
		"hasLocalStats": inUse,
	})
	mergeInto(rec, stats)
	return rec, nil
}
