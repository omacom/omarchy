package usage

import "fmt"

// These readers have no account or quota. Keep the provider in the label
// because unrelated providers often expose the same model name.
func collectOther(id, name string) CollectorFunc {
	return func(opts CollectOptions) (map[string]any, error) {
		routes, err := opts.Snapshot.localRoutes()
		if err != nil {
			return nil, err
		}
		var sources []string
		if id == "pi-other" {
			sources = opts.Snapshot.piSessionRoots()
		} else {
			sources = []string{OpenCodeDB()}
		}
		stats, complete := opts.cachedScan(id, sources, ScanMaxAge(opts.Force, opts.LimitsOnly), func() (map[string]any, bool) {
			var rows []UsageRow
			var ok bool
			if id == "pi-other" {
				rows, ok = ScanPiSessions(opts.Snapshot, routes.acceptsOtherPi, sources)
			} else {
				rows, ok = ScanOpenCode(opts.Snapshot, routes.acceptsOtherOpenCode)
			}
			st := NewStats()
			for _, r := range rows {
				model := r.Model
				if model == "" {
					model = "unknown"
				}
				st.AddRow(r, r.Provider+"/"+model)
			}
			return st.Snapshot(), ok
		}, routes.cacheMatch())
		if !complete {
			return nil, fmt.Errorf("%s usage scan did not complete", name)
		}
		rec := BaseRecord(id, name, stats)
		inUse := hasModelUsage(stats) || Number(stats["totalPrompts"]) > 0
		rec["ready"], rec["hasLocalStats"] = inUse, inUse
		return rec, nil
	}
}
