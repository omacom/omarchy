package accounts

import (
	"cmp"
	"crypto/sha256"
	"encoding/hex"
	"io"
	"net/http"
	"os"
	"path/filepath"
	"regexp"
	"strconv"
	"strings"
	"sync"
	"time"
)

const (
	claudeProfileEndpoint = "https://api.anthropic.com/api/oauth/profile"
	claudeProfileFresh    = 15 * time.Minute
)

// ClaudeProfile is who a Claude login belongs to, as Anthropic answers for its
// token. The oauthAccount in .claude.json can't say: Claude Desktop writes its
// own account there and leaves the CLI's login alone.
type ClaudeProfile struct {
	AccountID string `json:"accountId"`
	Email     string `json:"email"`
	Org       string `json:"org"`
	Tier      string `json:"tier"`
}

// ProfileClient asks for profiles. It gives up quickly, since a saved profile
// does when there is one, and follows no redirect with the token.
var ProfileClient = &http.Client{
	Timeout: 3 * time.Second,
	CheckRedirect: func(*http.Request, []*http.Request) error {
		return http.ErrUseLastResponse
	},
}

// ClaudeTokenKey names a login in cache files without giving its token away,
// "" when it has none.
func ClaudeTokenKey(login map[string]any) string {
	token, _ := login["accessToken"].(string)
	if token == "" {
		return ""
	}
	sum := sha256.Sum256([]byte(token))
	return hex.EncodeToString(sum[:])
}

func claudeProfileCache(login map[string]any) string {
	key := ClaudeTokenKey(login)
	if key == "" {
		return ""
	}
	base := cmp.Or(os.Getenv("XDG_CACHE_HOME"), filepath.Join(userHome(), ".cache"))
	return filepath.Join(base, "omarchy", "agent-usage", "claude-profiles", key+".json")
}

// saveClaudeProfile keeps only display metadata, bound to the token rather than
// to a home: it follows the login when it's seated elsewhere, and still names it
// once the token has expired.
func saveClaudeProfile(login map[string]any, profile ClaudeProfile) {
	path := claudeProfileCache(login)
	if path == "" {
		return
	}
	if encoded, err := marshalCompact(profile); err == nil {
		_ = WriteAtomicFile(path, filepath.Base(path)+".", encoded, 0o700, 0o600, false)
	}
}

func savedClaudeProfile(login map[string]any) ClaudeProfile {
	path := claudeProfileCache(login)
	if path == "" {
		return ClaudeProfile{}
	}
	saved := readJSONMap(path)
	return ClaudeProfile{
		AccountID: strField(saved, "accountId"),
		Email:     strField(saved, "email"),
		Org:       strField(saved, "org"),
		Tier:      strField(saved, "tier"),
	}
}

func claudeTokenExpired(login map[string]any) bool {
	at, err := strconv.ParseFloat(strField(login, "expiresAt"), 64)
	return err == nil && at > 0 && at <= float64(time.Now().UnixMilli())
}

// ClaudeOAuthProfile asks Anthropic who a login belongs to, or answers from
// what it said within the last quarter of an hour unless force. With no answer
// it's the last one known for this token, whose AccountID is "" if there is none.
func ClaudeOAuthProfile(login map[string]any, force bool) ClaudeProfile {
	saved := savedClaudeProfile(login)
	if saved.AccountID != "" && !force {
		if info, err := os.Stat(claudeProfileCache(login)); err == nil {
			// A clock stepped back leaves a file from the future, which says nothing about its age.
			if age := time.Since(info.ModTime()); age >= 0 && age < claudeProfileFresh {
				return saved
			}
		}
	}
	if ClaudeTokenKey(login) == "" || claudeTokenExpired(login) {
		return saved
	}
	profile := fetchClaudeProfile(strField(login, "accessToken"))
	if profile.AccountID == "" {
		return saved
	}
	saveClaudeProfile(login, profile)
	return profile
}

func fetchClaudeProfile(token string) ClaudeProfile {
	request, err := http.NewRequest(http.MethodGet, claudeProfileEndpoint, nil)
	if err != nil {
		return ClaudeProfile{}
	}
	request.Header.Set("Authorization", "Bearer "+token)
	request.Header.Set("anthropic-beta", "oauth-2025-04-20")
	request.Header.Set("Accept", "application/json")
	response, err := ProfileClient.Do(request)
	if err != nil {
		return ClaudeProfile{}
	}
	defer response.Body.Close()
	raw, err := io.ReadAll(io.LimitReader(response.Body, 64*1024))
	if err != nil || response.StatusCode != http.StatusOK {
		return ClaudeProfile{}
	}
	var payload map[string]any
	if err := decodeJSONStrict(raw, &payload); err != nil {
		return ClaudeProfile{}
	}
	account, organization := mapField(payload, "account"), mapField(payload, "organization")
	id, _ := account["uuid"].(string)
	return ClaudeProfile{
		AccountID: id,
		Email:     strField(account, "email"),
		Org:       strField(organization, "name"),
		// A seat with no tier of its own is limited by its organization, which
		// is the shape a personal Max subscription takes.
		Tier: cmp.Or(strField(account, "rate_limit_tier"), strField(organization, "rate_limit_tier")),
	}
}

// prefetchClaudeProfiles asks about every registered login at once, before the
// registry is locked: a switch must never wait on the network.
func prefetchClaudeProfiles(provider string, reg *Registry) {
	if provider != "claude" {
		return
	}
	var asking sync.WaitGroup
	for _, a := range reg.Accounts {
		login := claudeOAuth(loginHome(provider, reg, a))
		asking.Go(func() { ClaudeOAuthProfile(login, false) })
	}
	asking.Wait()
}

var maxTierRe = regexp.MustCompile(`(?i)max_(\d+x)`)

// ClaudePlan names a login's plan. The rate-limit tier is the ceiling, not the
// plan: a Team premium seat runs on default_claude_max_5x while paying for Team.
// So the subscription leads and the multiplier qualifies it. An upgrade doesn't
// restamp the tier in the credentials, so the profile's is asked first.
func ClaudePlan(login map[string]any, profile ClaudeProfile) string {
	plan := strField(login, "subscriptionType")
	if plan != "" {
		plan = strings.ToUpper(plan[:1]) + plan[1:]
	}
	for _, tier := range []string{profile.Tier, strField(login, "rateLimitTier")} {
		if m := maxTierRe.FindStringSubmatch(tier); m != nil {
			return cmp.Or(plan, "Max") + " " + m[1]
		}
	}
	return plan
}

func claudeIdentity(login map[string]any, profile ClaudeProfile) Identity {
	return Identity{
		AccountID: profile.AccountID,
		Email:     profile.Email,
		Org:       profile.Org,
		Plan:      ClaudePlan(login, profile),
	}
}
