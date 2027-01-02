package accounts

import (
	"os"
	"path/filepath"
	"strings"
	"sync"
	"syscall"
	"testing"
	"time"
)

// loginAs signs a Claude home in with a token alone, as a real login does:
// nobody has asked Anthropic whose it is yet.
func loginAs(t *testing.T, home, token string, expiresAt int64) {
	t.Helper()
	writeJSONTest(t, filepath.Join(home, ".credentials.json"), map[string]any{
		"claudeAiOauth": map[string]any{"accessToken": token, "expiresAt": expiresAt, "subscriptionType": "pro"},
	})
}

func tokenIn(home string) string { return strField(claudeOAuth(home), "accessToken") }

// Claude Desktop writes its own account over the CLI's in .claude.json, so both
// homes claim to be Work here while only Work's login is.
func TestClaudeIdentityComesFromTheLogin(t *testing.T) {
	home, _ := setupTestEnv(t)
	primary, work := primaryHome("claude"), filepath.Join(home, "work")
	for dir, token := range map[string]string{primary: "tok-main", work: "tok-work"} {
		loginAs(t, dir, token, 0)
		writeJSONTest(t, claudeAccountFile(dir), map[string]any{"oauthAccount": map[string]any{"accountUuid": "work", "emailAddress": "work@example.com"}})
	}
	writeJSONTest(t, registryPath("claude"), map[string]any{"active": "main", "seated": "main", "accounts": []any{
		map[string]any{"id": "main", "label": "Main", "primary": true, "accountId": "work"},
		map[string]any{"id": "work", "label": "Work", "home": work, "accountId": "work"},
	}})
	down := false
	var one sync.Mutex // Logins are asked about together, and mustn't find each other's lock.
	answerProfiles(t, func(token string) *ClaudeProfile {
		one.Lock()
		defer one.Unlock()
		// A switch waits on this lock, so nothing may ask Anthropic while holding it.
		lock, err := os.OpenFile(filepath.Join(accountsRoot(), ".claude.lock"), os.O_CREATE|os.O_WRONLY, 0o600)
		if err != nil {
			t.Error(err)
			return nil
		}
		defer lock.Close()
		if err := syscall.Flock(int(lock.Fd()), syscall.LOCK_EX|syscall.LOCK_NB); err != nil {
			t.Error("asked Anthropic while holding the registry")
		}
		if down {
			return nil
		}
		name := strings.TrimPrefix(token, "tok-")
		return &ClaudeProfile{AccountID: name, Email: name + "@example.com", Tier: "default_claude_max_5x"}
	})

	refresh := func() {
		t.Helper()
		if err := refreshProvider("claude", false); err != nil {
			t.Fatal(err)
		}
		for _, a := range loadRegistry("claude").Accounts {
			if a.AccountID != a.ID || a.Email != a.ID+"@example.com" || a.Plan != "Pro 5x" {
				t.Fatalf("%s is signed in as %+v", a.ID, a)
			}
		}
	}
	refresh()
	profile := claudeProfileCache(claudeOAuth(primary))
	saved, err := os.ReadFile(profile)
	if err != nil || strings.Contains(string(saved), "tok-main") {
		t.Fatalf("saved profile = %s, %v", saved, err)
	}
	// With nobody to ask and nothing saved, the registry keeps what it knew.
	down = true
	if err := os.RemoveAll(filepath.Dir(profile)); err != nil {
		t.Fatal(err)
	}
	refresh()
}

func TestClaudeReauthBeforeFirstRefresh(t *testing.T) {
	setupTestEnv(t)
	primary := primaryHome("claude")
	loginAs(t, primary, "old", 0)
	writeJSONTest(t, registryPath("claude"), map[string]any{"accounts": []any{
		map[string]any{"id": "main", "primary": true, "accountId": "work"},
	}})
	answerProfiles(t, func(token string) *ClaudeProfile {
		return &ClaudeProfile{AccountID: map[string]string{"old": "main", "renewed": "main", "other": "work"}[token]}
	})
	renew := func(token string) error {
		pending, err := beginLogin("claude", "", 0)
		if err != nil {
			t.Fatal(err)
		}
		loginAs(t, pending, token, 0)
		_, err = reloginAccount("claude", "main", pending)
		return err
	}
	if err := renew("other"); err == nil || tokenIn(primary) != "old" {
		t.Fatal("reauth accepted Desktop's account in place of the CLI login")
	}
	if err := renew("renewed"); err != nil || tokenIn(primary) != "renewed" {
		t.Fatalf("reauth refused the CLI login: %v", err)
	}
}

func TestClaudeProfileReuse(t *testing.T) {
	setupTestEnv(t)
	asked := 0
	name := "first"
	answerProfiles(t, func(string) *ClaudeProfile {
		asked++
		if name == "" {
			return nil
		}
		return &ClaudeProfile{AccountID: name}
	})
	login := map[string]any{"accessToken": "tok"}
	aged := func(age time.Duration) {
		at := time.Now().Add(-age)
		if err := os.Chtimes(claudeProfileCache(login), at, at); err != nil {
			t.Fatal(err)
		}
	}
	expect := func(what string, force bool, wantName string, wantAsked int) {
		t.Helper()
		asked = 0
		if got := ClaudeOAuthProfile(login, force); got.AccountID != wantName || asked != wantAsked {
			t.Fatalf("%s: %q after asking %d times, want %q after %d", what, got.AccountID, asked, wantName, wantAsked)
		}
	}
	expect("a new login", false, "first", 1)
	name = "second"
	expect("a fresh answer", false, "first", 0)
	expect("a forced refresh", true, "second", 1)
	name = "third"
	aged(time.Hour)
	expect("an old answer", false, "third", 1)
	name = "fourth"
	aged(-time.Hour)
	expect("an answer from the future", false, "fourth", 1)
	name = ""
	aged(time.Hour)
	expect("an outage", false, "fourth", 1)
	login["expiresAt"] = 1
	expect("an expired login", true, "fourth", 0)
}

func TestUnverifiedClaudeSignInIsKept(t *testing.T) {
	setupTestEnv(t)
	known := map[string]string{"tok-main": "main"}
	answerProfiles(t, func(token string) *ClaudeProfile {
		if known[token] == "" {
			return nil
		}
		return &ClaudeProfile{AccountID: known[token]}
	})
	primary := primaryHome("claude")
	begin := func(token string) string {
		t.Helper()
		pending, err := beginLogin("claude", "Work", 0)
		if err != nil {
			t.Fatal(err)
		}
		loginAs(t, pending, token, 0)
		return pending
	}
	loginAs(t, primary, "tok-main", 0)

	pending := begin("tok-work")
	if _, err := registerAccount("claude", "Work", pending); err == nil || tokenIn(pending) != "tok-work" {
		t.Fatalf("a sign-in nobody could verify was added or lost: %v", err)
	}
	known["tok-work"] = "work"
	recovered, err := recoverLogins("claude", true)
	if err != nil || len(recovered) != 1 || recovered[0].AccountID != "work" {
		t.Fatalf("recovered %+v, %v", recovered, err)
	}

	// Main's login expired before anyone asked whose it is, so it could be the
	// very account being added.
	loginAs(t, primary, "tok-expired", 1)
	pending = begin("tok-again")
	known["tok-again"] = "main"
	if _, err := registerAccount("claude", "Again", pending); err == nil || tokenIn(pending) != "tok-again" {
		t.Fatalf("a possible duplicate was added or lost: %v", err)
	}
	if a := findAccount(loadRegistry("claude"), "main"); a.AccountID != "main" {
		t.Fatalf("Main's saved identity became %q", a.AccountID)
	}
	os.RemoveAll(pending)

	// Signing in again during an outage is finished later, wherever the login is
	// by then, but not once a newer one took its place.
	loginAs(t, primary, "tok-main", 0)
	renew := func(token string) string {
		t.Helper()
		pending := begin(token)
		if _, err := reloginAccount("claude", "main", pending); err == nil || tokenIn(pending) != token {
			t.Fatalf("an unverified renewal was installed or lost: %v", err)
		}
		return pending
	}
	renew("tok-renewed")
	if _, _, _, err := useAccount("claude", "work"); err != nil {
		t.Fatal(err)
	}
	known["tok-renewed"] = "main"
	parked := filepath.Join(accountsRoot(), "claude", ".primary")
	if _, err := recoverLogins("claude", true); err != nil || tokenIn(parked) != "tok-renewed" || tokenIn(primary) != "tok-work" {
		t.Fatalf("recovered Main as %q beside %q, %v", tokenIn(parked), tokenIn(primary), err)
	}
	pending = renew("tok-stale")
	loginAs(t, parked, "tok-newest", 0)
	known["tok-stale"], known["tok-newest"] = "main", "main"
	if _, err := recoverLogins("claude", true); err != nil || tokenIn(parked) != "tok-newest" || pathExists(pending) {
		t.Fatalf("a stale renewal left Main on %q, %v", tokenIn(parked), err)
	}

	// A login changed by hand while its renewal was in the browser is kept.
	pending = begin("tok-late")
	answerProfiles(t, func(string) *ClaudeProfile {
		loginAs(t, parked, "tok-by-hand", 0)
		return &ClaudeProfile{AccountID: "main"}
	})
	if _, err := reloginAccount("claude", "main", pending); err == nil || tokenIn(parked) != "tok-by-hand" {
		t.Fatalf("a renewal replaced a newer login with %q, %v", tokenIn(parked), err)
	}
}

func TestTransferCarriesVerifiedClaudeIdentity(t *testing.T) {
	expired := map[string]any{"accessToken": "tok-work", "expiresAt": 1, "subscriptionType": "max"}
	files := func(home string) {
		writeJSONTest(t, filepath.Join(home, ".credentials.json"), map[string]any{"claudeAiOauth": expired})
	}
	setupTestEnv(t)
	files(primaryHome("claude"))
	stale := map[string]any{"oauthAccount": map[string]any{"accountUuid": "desktop"}}
	writeJSONTest(t, claudeAccountFile(primaryHome("claude")), stale)
	if _, err := exportAccounts([]string{"claude"}); err == nil || !strings.Contains(err.Error(), "source machine") {
		t.Fatalf("an unverified login was skipped or exported: %v", err)
	}
	saveClaudeProfile(expired, ClaudeProfile{AccountID: "work", Email: "work@example.com"})
	payload, err := exportAccounts([]string{"claude"})
	if err != nil {
		t.Fatal(err)
	}
	encoded, err := marshalCompact(payload)
	if err != nil {
		t.Fatal(err)
	}
	parsed, err := parseAndValidateTransfer(encoded)
	if err != nil {
		t.Fatal(err)
	}
	incoming := parsed["claude"]
	// A receiver from before the profile was carried compares these two.
	if exported := string(incoming.Accounts[0].Files[".claude.json"]); incoming.Accounts[0].AccountID != "work" || !strings.Contains(exported, `"accountUuid":"work"`) {
		t.Fatalf("exported %s as %s", exported, incoming.Accounts[0].AccountID)
	}

	// Another machine can't ask about an expired login, so it takes the source's word.
	setupTestEnv(t)
	for _, replace := range []bool{false, false, true} {
		if _, err := importProvider("claude", incoming, replace); err != nil {
			t.Fatal(err)
		}
	}
	if reg := loadRegistry("claude"); len(reg.Accounts) != 1 || reg.Accounts[0].AccountID != "work" {
		t.Fatalf("imported %+v", reg.Accounts)
	}

	// A missing .claude.json doesn't mean the CLI is signed out.
	setupTestEnv(t)
	primary := primaryHome("claude")
	loginAs(t, primary, "tok-local", 1)
	saveClaudeProfile(claudeOAuth(primary), ClaudeProfile{AccountID: "work"})
	if _, err := importProvider("claude", incoming, false); err != nil || tokenIn(primary) != "tok-local" {
		t.Fatalf("copy without --replace changed a login with no local profile: %v", err)
	}

	// The same login already there, though nobody has said whose it is.
	setupTestEnv(t)
	files(primaryHome("claude"))
	writeJSONTest(t, claudeAccountFile(primaryHome("claude")), stale)
	if _, err := importProvider("claude", incoming, false); err != nil || len(loadRegistry("claude").Accounts) != 1 {
		t.Fatalf("a matching login was copied twice: %v", err)
	}

	setupTestEnv(t)
	loginAs(t, primaryHome("claude"), "tok-other", 1)
	if _, err := importProvider("claude", incoming, true); err == nil || !strings.Contains(err.Error(), "destination machine") || tokenIn(primaryHome("claude")) != "tok-other" {
		t.Fatalf("a login that could be the same account was replaced or duplicated: %v", err)
	}

	setupTestEnv(t)
	incoming.Accounts[0].ClaudeProfile = nil
	if _, err := importProvider("claude", incoming, false); err == nil || !strings.Contains(err.Error(), "source machine") || pathExists(registryPath("claude")) {
		t.Fatalf("an unverifiable login was imported: %v", err)
	}
}
