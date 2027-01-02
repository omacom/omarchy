package accounts

import (
	"encoding/json"
	"math"
	"sort"
	"strings"
	"time"
)

// LimitEntry matches one window entry inside a usage record's limits array.
type LimitEntry struct {
	Label    string   `json:"label"`
	Percent  *float64 `json:"percent"`
	ResetsAt string   `json:"resetsAt"`
}

func parseISO8601(raw string) (time.Time, bool) {
	s := strings.TrimSpace(raw)
	if s == "" {
		return time.Time{}, false
	}
	layouts := []string{
		time.RFC3339Nano,
		time.RFC3339,
		"2006-01-02T15:04:05.999999999",
		"2006-01-02T15:04:05",
		"2006-01-02 15:04:05.999999999Z07:00",
		"2006-01-02 15:04:05Z07:00",
		"2006-01-02 15:04:05",
	}
	for _, layout := range layouts {
		if t, err := time.Parse(layout, s); err == nil {
			return t.UTC(), true
		}
	}
	return time.Time{}, false
}

func windowOpen(l LimitEntry, now time.Time) bool {
	if l.ResetsAt == "" {
		return true
	}
	t, ok := parseISO8601(l.ResetsAt)
	if !ok {
		return true
	}
	return t.After(now)
}

func peak(limits []LimitEntry, now time.Time) (float64, bool) {
	var known []LimitEntry
	for _, l := range limits {
		if l.Percent != nil {
			known = append(known, l)
		}
	}
	if len(known) == 0 {
		return 0, false
	}
	hasOpen := false
	best := 0.0
	for _, l := range known {
		if !windowOpen(l, now) {
			continue
		}
		pct := *l.Percent * 100
		if !hasOpen || pct > best {
			best = pct
			hasOpen = true
		}
	}
	if !hasOpen {
		return 0, true
	}
	return best, true
}

func nextReset(limits []LimitEntry, now time.Time) (time.Time, bool) {
	var earliest time.Time
	found := false
	for _, l := range limits {
		when, ok := parseISO8601(l.ResetsAt)
		if !ok || !when.After(now) {
			continue
		}
		if !found || when.Before(earliest) {
			earliest = when
			found = true
		}
	}
	return earliest, found
}

func availableAt(limits []LimitEntry, threshold float64, now time.Time) (time.Time, bool) {
	var latest time.Time
	found := false
	for _, l := range limits {
		if l.Percent == nil || *l.Percent*100 < threshold || !windowOpen(l, now) {
			continue
		}
		when, ok := parseISO8601(l.ResetsAt)
		if !ok {
			return time.Time{}, false
		}
		if !found || when.After(latest) {
			latest = when
			found = true
		}
	}
	return latest, found
}

func formatDuration(delta time.Duration) string {
	minutes := int(math.Floor(delta.Seconds() / 60))
	if minutes < 1 {
		minutes = 1
	}
	hours := minutes / 60
	minutes = minutes % 60
	days := hours / 24
	hours = hours % 24
	if days > 0 {
		return tr("omarchy-i18n agents.durationDaysHours", "%1d %2h", days, hours)
	}
	if hours > 0 {
		return tr("omarchy-i18n battery.durationHoursMinutes", "%1h %2m", hours, minutes)
	}
	return tr("omarchy-i18n battery.durationMinutes", "%1m", minutes)
}

type alertDecision struct {
	Action      string // "clear", "notify", "exhausted"
	Release     bool
	Alert       string
	From        *Account
	To          *Account
	FromPeak    float64
	ToPeak      float64
	SoonestTime time.Time
	SoonestAcc  *Account
}

var farFuture = time.Date(9999, 12, 31, 23, 59, 59, 999999000, time.UTC)

func decideAlert(reg *Registry, usage map[string][]LimitEntry, now time.Time, stale map[string]bool) *alertDecision {
	threshold := float64(reg.Threshold)
	current := activeAccount(reg)
	currentPeak, hasCurrent := peak(usage[current.ID], now)
	if !hasCurrent || currentPeak < threshold {
		release := hasCurrent && !stale[current.ID] && reg.Held != ""
		if reg.Alert != "" || release {
			return &alertDecision{Action: "clear", Release: release}
		}
		return nil
	}
	if reg.Held == current.ID {
		return nil
	}

	type candidate struct {
		near    bool
		isStale bool
		level   float64
		reset   time.Time
		account *Account
	}
	var candidates []candidate
	for _, a := range reg.Accounts {
		if a.ID == current.ID {
			continue
		}
		level, ok := peak(usage[a.ID], now)
		if !ok || level >= threshold {
			continue
		}
		reset, hasReset := nextReset(usage[a.ID], now)
		if !hasReset {
			reset = farFuture
		}
		candidates = append(candidates, candidate{
			near:    level >= threshold-15,
			isStale: stale[a.ID],
			level:   level,
			reset:   reset,
			account: a,
		})
	}
	sort.SliceStable(candidates, func(i, j int) bool {
		ci, cj := candidates[i], candidates[j]
		if ci.near != cj.near {
			return !ci.near
		}
		if ci.isStale != cj.isStale {
			return !ci.isStale
		}
		if ci.level != cj.level {
			return ci.level < cj.level
		}
		return ci.reset.Before(cj.reset)
	})

	if len(candidates) > 0 {
		best := candidates[0]
		alertKey := "notify:" + current.ID + ":" + best.account.ID
		if reg.Alert == alertKey {
			return nil
		}
		return &alertDecision{
			Action:   "notify",
			Alert:    alertKey,
			From:     current,
			To:       best.account,
			FromPeak: currentPeak,
			ToPeak:   best.level,
		}
	}

	alertKey := "exhausted:" + current.ID
	if reg.Alert == alertKey || len(reg.Accounts) < 2 {
		return nil
	}
	for _, a := range reg.Accounts {
		if _, ok := peak(usage[a.ID], now); !ok {
			return nil
		}
	}
	var soonestTime time.Time
	var soonestAcc *Account
	for _, a := range reg.Accounts {
		reset, ok := availableAt(usage[a.ID], threshold, now)
		if ok && (soonestAcc == nil || reset.Before(soonestTime)) {
			soonestTime = reset
			soonestAcc = a
		}
	}
	return &alertDecision{
		Action:      "exhausted",
		Alert:       alertKey,
		From:        current,
		FromPeak:    currentPeak,
		SoonestTime: soonestTime,
		SoonestAcc:  soonestAcc,
	}
}

// usageByAccount also names the accounts whose subscription has ended.
func usageByAccount(provider string) (usage map[string][]LimitEntry, stale, ended map[string]bool) {
	usage = map[string][]LimitEntry{}
	stale = map[string]bool{}
	ended = map[string]bool{}
	raw := readJSONMap(usageRecordPath(provider))
	if raw == nil {
		return usage, stale, ended
	}
	rawAccs, ok := raw["accounts"].([]any)
	if !ok {
		return usage, stale, ended
	}
	for _, item := range rawAccs {
		m, ok := item.(map[string]any)
		if !ok {
			continue
		}
		id := strField(m, "id")
		if b, ok := m["subscribed"].(bool); ok && !b {
			ended[id] = true
			continue
		}
		if id == "" || strField(m, "usageStatusText") == "Waiting for auth" {
			continue
		}
		if b, ok := m["stale"].(bool); ok && b {
			stale[id] = true
		}
		if rawLimits, ok := m["limits"]; ok && rawLimits != nil {
			if encoded, err := json.Marshal(rawLimits); err == nil {
				var limits []LimitEntry
				if json.Unmarshal(encoded, &limits) == nil {
					usage[id] = limits
				}
			}
		}
	}
	return usage, stale, ended
}

// withoutEnded leaves out accounts with no subscription: they have no limits to
// run into, and would otherwise read as unknown and hold back the alert that
// every account is over.
func withoutEnded(reg *Registry, ended map[string]bool) *Registry {
	paid := *reg
	paid.Accounts = nil
	for _, a := range reg.Accounts {
		if !ended[a.ID] || a == activeAccount(reg) {
			paid.Accounts = append(paid.Accounts, a)
		}
	}
	return &paid
}

func runAlert(provider string, now time.Time) error {
	if now.IsZero() {
		now = time.Now().UTC()
	}
	name := providers[provider].Name
	return withLock(provider, true, func(reg *Registry) error {
		if len(reg.Accounts) < 2 {
			reg.Held = ""
			return nil
		}
		if err := catchUp(provider, reg); err != nil {
			return err
		}
		usage, stale, ended := usageByAccount(provider)
		decision := decideAlert(withoutEnded(reg, ended), usage, now, stale)
		if decision == nil {
			return nil
		}
		if decision.Action == "clear" {
			reg.Alert = ""
			if decision.Release {
				reg.Held = ""
			}
			return nil
		}
		reg.Alert = decision.Alert
		source := decision.From
		threshold := reg.Threshold
		if decision.Action == "exhausted" {
			var body string
			if decision.SoonestAcc != nil {
				body = tr("omarchy-i18n agents.stayingOnUntil", "Staying on %1. %2 resets in %3.", source.Label, decision.SoonestAcc.Label, formatDuration(decision.SoonestTime.Sub(now)))
			} else {
				body = tr("omarchy-i18n agents.stayingOn", "Staying on %1.", source.Label)
			}
			notify(provider, tr("omarchy-i18n agents.allOver", "All %1 accounts are over %2%", name, threshold), body, nil)
			return nil
		}
		target := decision.To
		headline := tr("omarchy-i18n agents.atLimit", "%1 is at %2% of a %3 limit", source.Label, int(math.RoundToEven(decision.FromPeak)), name)
		notify(
			provider,
			headline,
			tr("omarchy-i18n agents.offerSwitch", "%1 is at %2%. Click to switch new sessions to it.", target.Label, int(math.RoundToEven(decision.ToPeak))),
			[]string{"omarchy-agent-account-use", provider, target.ID},
		)
		return nil
	})
}
