package usage

import (
	"encoding/json"
	"path/filepath"
	"sort"
	"strings"
)

const localPairedPrefix = "omarchy-local-"

var knownLocalProviders = map[string]bool{
	"gpt4all": true, "jan": true, "koboldcpp": true, "llama-cpp": true, "llamacpp": true,
	"llamafile": true, "lm-studio": true, "lmstudio": true, "local": true, "localai": true,
	"mlx": true, "ollama": true, "omarchy-local": true, "openai-local": true, "oss": true,
	"sglang": true, "tabby": true, "text-generation-webui": true, "vllm": true,
}

// ClaimedProviders lists provider ids owned by dedicated provider collectors so
// local never double-counts them, even if named in local.json.
var ClaimedProviders = map[string]bool{
	"anthropic":                  true,
	"deepseek":                   true,
	"devin":                      true,
	"fireworks":                  true,
	"fireworks-ai":               true,
	"kimi-coding":                true,
	"kimi-code":                  true,
	"kimi-code-plan-global":      true,
	"kimi-code-plan-cn":          true,
	"moonshotai":                 true,
	"moonshotai-cn":              true,
	"moonshot":                   true,
	"google-antigravity":         true,
	"kimchi":                     true,
	"kimchi-dev":                 true,
	"kimchi-experimental":        true,
	"meta":                       true,
	"muse-code":                  true,
	"minimax":                    true,
	"minimax-cn":                 true,
	"minimax-coding-plan":        true,
	"minimax-cn-coding-plan":     true,
	"mistral":                    true,
	"ollama-cloud":               true,
	"openai":                     true,
	"openai-codex":               true,
	"opencode":                   true,
	"opencode-go":                true,
	"openrouter":                 true,
	"alibaba-coding-plan":        true,
	"alibaba-coding-plan-cn":     true,
	"alibaba-token-plan":         true,
	"alibaba-token-plan-cn":      true,
	"qwen-token-plan":            true,
	"qwen-token-plan-cn":         true,
	"qwen-token-plan-individual": true,
	"qwen-portal":                true,
	"synthetic":                  true,
	"zai":                        true,
	"zhipu":                      true,
	"zai-coding-cn":              true,
	"zai-coding-plan":            true,
	"zhipu-coding-plan":          true,
	"zhipuai":                    true,
	"zhipuai-coding-plan":        true,
}

var claimedPrefixes = []string{"kimchi-dev/"}

type localClassifier struct {
	endpoints map[string]string
	localIDs  map[string]bool
}

func newLocalClassifier(endpoints map[string]string) *localClassifier {
	ids := map[string]bool{}
	for k := range knownLocalProviders {
		ids[k] = true
	}
	cfg := ReadJSON(filepath.Join(ConfigHome(), "omarchy", "agents", "local.json"))
	for _, name := range stringSlice(cfg["providers"]) {
		if clean := strings.ToLower(strings.TrimSpace(name)); clean != "" {
			ids[clean] = true
		}
	}
	for pid, u := range endpoints {
		if u != "" && SelfHosted(u) && !CodexNativeKey(pid) {
			ids[pid] = true
		}
	}
	localIDs := map[string]bool{}
	for pid := range ids {
		if ClaimedProviders[pid] {
			continue
		}
		claimed := false
		for _, pfx := range claimedPrefixes {
			if strings.HasPrefix(pid, pfx) {
				claimed = true
				break
			}
		}
		if !claimed {
			localIDs[pid] = true
		}
	}
	return &localClassifier{endpoints: endpoints, localIDs: localIDs}
}

func (c *localClassifier) providerIsLocal(provider string) bool {
	pid := strings.ToLower(strings.TrimSpace(provider))
	return c.localIDs[pid] || strings.HasPrefix(pid, localPairedPrefix)
}

func (c *localClassifier) accepts(provider, model string) bool {
	return c.providerIsLocal(provider) && !CloudModel(model)
}

func (c *localClassifier) fingerprint() string {
	list := make([]string, 0, len(c.localIDs))
	for pid := range c.localIDs {
		list = append(list, pid)
	}
	sort.Strings(list)
	b, _ := json.Marshal(list)
	return string(b)
}

func localModelName(raw string) string {
	s := strings.TrimSpace(raw)
	if s == "" {
		return "local"
	}
	return s
}

func localAntigravityRow(provider, model string) bool {
	return strings.HasPrefix(strings.ToLower(strings.TrimSpace(provider)), "google") && strings.HasPrefix(model, "antigravity-")
}

func collectLocal(opts CollectOptions) map[string]any {
	var endpoints map[string]string
	if opts.Snapshot != nil {
		opts.Snapshot.codexMu.Lock()
		if opts.Snapshot.codexURLs == nil {
			opts.Snapshot.codexURLs = CodexProviderURLs()
		}
		endpoints = opts.Snapshot.codexURLs
		opts.Snapshot.codexMu.Unlock()
	} else {
		endpoints = CodexProviderURLs()
	}
	cls := newLocalClassifier(endpoints)

	sources := []string{homeDir(), CodexHome(), OpenCodeDB()}
	sources = append(sources, PiSessionRoots()...)
	sources = append(sources, RoutedSources()...)
	sources = append(sources, HermesHarnessSources()...)
	sources = append(sources, KimiHarnessSources()...)
	sources = append(sources, QwenHarnessSources()...)
	sources = append(sources, VibeScanSources()...)
	sources = append(sources, cls.fingerprint())

	match := RoutedMatch()
	for k, v := range KimiHarnessMatch() {
		match[k] = v
	}
	for k, v := range QwenHarnessMatch() {
		match[k] = v
	}
	for k, v := range VibeHarnessMatch() {
		match[k] = v
	}

	maxAge := ScanMaxAge(opts.Force, opts.LimitsOnly)
	stats, _ := CachedScan("local", sources, maxAge, func() (map[string]any, bool) {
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

		acceptPi := func(provider, model string, msg map[string]any) bool {
			if strings.HasPrefix(Str(msg["api"]), "openai-codex") {
				return false
			}
			return cls.accepts(provider, model)
		}
		piRows, piOK := ScanPiSessions(opts.Snapshot, acceptPi, nil)
		acceptOC := func(provider, model string, entry map[string]any) bool {
			return cls.accepts(provider, model) && !localAntigravityRow(provider, model)
		}
		dbRows, dbOK := ScanOpenCode(opts.Snapshot, acceptOC)
		routedRows, routedOK := ScanRouted(opts.Snapshot, "local", maxAge > 0)
		for _, list := range [][]UsageRow{piRows, dbRows, routedRows} {
			for _, r := range list {
				st.AddRow(r, localModelName(r.Model))
			}
		}

		// Harnesses: hermes, kimi, qwen, vibe
		hRows, hUnreadable := HermesHarnessRows(opts.Snapshot, "local")
		kRows, kOK := KimiHarnessRows(opts.Snapshot, "local")
		qRows, qOK := QwenHarnessRows(opts.Snapshot, "local")
		vRows, vOK := VibeHarnessRows(opts.Snapshot, "local")
		for _, list := range [][]UsageRow{hRows, kRows, qRows, vRows} {
			for _, r := range list {
				st.AddRow(r, localModelName(r.Model))
			}
		}

		return st.Snapshot(), codexOK && piOK && dbOK && routedOK && len(hUnreadable) == 0 && kOK && qOK && vOK
	}, match)

	inUse := Number(stats["totalSessions"]) > 0
	rec := BaseRecord("local", "Local models", map[string]any{
		"ready":         inUse,
		"hasLocalStats": inUse,
	})
	for k, v := range stats {
		rec[k] = v
	}
	return rec
}
