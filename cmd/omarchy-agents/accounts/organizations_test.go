package accounts

import (
	"encoding/json"
	"os"
	"path/filepath"
	"slices"
	"strings"
	"testing"
)

// One claude.ai user in two organizations: a personal plan and a team.
const (
	orgUser     = "u-shared"
	orgEmail    = "me@example.com"
	orgPersonal = "org-personal"
	orgTeam     = "org-team"
)

// seedClaudeOrg signs home in as the shared user, in org unless it is "".
func seedClaudeOrg(t *testing.T, home, org, token string) {
	t.Helper()
	seedClaude(t, home, orgUser, orgEmail, token, "default_claude_max_5x")
	if org == "" {
		return
	}
	cfg := readJSONMap(claudeAccountFile(home))
	cfg["oauthAccount"].(map[string]any)["organizationUuid"] = org
	writeJSONTest(t, claudeAccountFile(home), cfg)
}

func homeOrg(home string) string {
	return strField(mapField(readJSONMap(claudeAccountFile(home)), "oauthAccount"), "organizationUuid")
}

func homeToken(home string) string {
	return strField(claudeOAuth(home), "accessToken")
}

func addClaudeOrg(t *testing.T, label, org, token string) *Account {
	t.Helper()
	pending, err := beginLogin("claude", label, 0)
	if err != nil {
		t.Fatal(err)
	}
	seedClaudeOrg(t, pending, org, token)
	entry, err := registerAccount("claude", label, pending)
	if err != nil {
		t.Fatalf("register %s: %v", label, err)
	}
	return entry
}

func reloginClaudeOrg(t *testing.T, target, org, token string) error {
	t.Helper()
	pending, err := beginLogin("claude", "", 0)
	if err != nil {
		t.Fatal(err)
	}
	seedClaudeOrg(t, pending, org, token)
	_, err = reloginAccount("claude", target, pending)
	return err
}

// savedOrgs reads each account's organization from the registry on disk.
func savedOrgs(t *testing.T) map[string]string {
	t.Helper()
	list, _ := readJSONMap(registryPath("claude"))["accounts"].([]any)
	orgs := map[string]string{}
	for _, item := range list {
		m := item.(map[string]any)
		orgs[strField(m, "id")] = strField(m, "orgId")
	}
	return orgs
}

func expectOrgs(t *testing.T, want map[string]string) {
	t.Helper()
	got := savedOrgs(t)
	if len(got) != len(want) {
		t.Fatalf("accounts = %v, want %v", got, want)
	}
	for id, org := range want {
		if got[id] != org {
			t.Fatalf("accounts = %v, want %v", got, want)
		}
	}
}

// dropSavedOrgs rewrites the registry as it was before organizations were recorded.
func dropSavedOrgs(t *testing.T) {
	t.Helper()
	reg := readJSONMap(registryPath("claude"))
	for _, item := range reg["accounts"].([]any) {
		delete(item.(map[string]any), "orgId")
	}
	writeJSONTest(t, registryPath("claude"), reg)
}

func setupTwoOrgs(t *testing.T) (primary, parked, team string) {
	t.Helper()
	setupTestEnv(t)
	seedClaudeOrg(t, primaryHome("claude"), orgPersonal, "tok-personal")
	addClaudeOrg(t, "Team", orgTeam, "tok-team")
	root := filepath.Join(accountsRoot(), "claude")
	return primaryHome("claude"), filepath.Join(root, ".primary"), filepath.Join(root, "team")
}

func TestClaudeOrganizationsRegisterSeparately(t *testing.T) {
	setupTwoOrgs(t)
	expectOrgs(t, map[string]string{"main": orgPersonal, "team": orgTeam})

	for _, org := range []string{orgPersonal, orgTeam, ""} {
		pending, err := beginLogin("claude", "Again", 0)
		if err != nil {
			t.Fatal(err)
		}
		seedClaudeOrg(t, pending, org, "tok-again")
		if _, err := registerAccount("claude", "Again", pending); err == nil {
			t.Fatalf("a second login for organization %q was added", org)
		}
	}
	if err := refreshProvider("claude"); err != nil {
		t.Fatal(err)
	}
	expectOrgs(t, map[string]string{"main": orgPersonal, "team": orgTeam})
}

func TestClaudeOrganizationsRecover(t *testing.T) {
	setupTestEnv(t)
	seedClaudeOrg(t, primaryHome("claude"), orgPersonal, "tok-personal")

	// A finished login whose terminal closed before it was registered.
	pending, err := beginLogin("claude", "Team", 0)
	if err != nil {
		t.Fatal(err)
	}
	seedClaudeOrg(t, pending, orgTeam, "tok-team")
	if got := recoverProvider("claude"); len(got) != 1 || got[0].ID != "team" {
		t.Fatalf("pending login of the second organization not recovered: %+v", got)
	}

	// Homes moved into place before a crash kept them out of the registry.
	crash := func(id, org string) string {
		home := filepath.Join(accountsRoot(), "claude", id)
		seedClaudeOrg(t, home, org, "tok-"+id)
		if err := writeReceipt(home, &loginReceiptData{Label: id, Entry: &Account{ID: id, Label: id, Home: home}}); err != nil {
			t.Fatal(err)
		}
		return home
	}
	seedClaudeOrg(t, primaryHome("claude"), "", "tok-personal")
	crash("third", "org-third")
	duplicate := crash("duplicate", orgTeam)
	if got := recoverProvider("claude"); len(got) != 1 || got[0].ID != "third" {
		t.Fatalf("recovered = %+v, want only the third organization", got)
	}
	if pathExists(duplicate) {
		t.Fatal("a second home for a registered organization was kept")
	}
	expectOrgs(t, map[string]string{"main": orgPersonal, "team": orgTeam, "third": "org-third"})
}

func TestClaudeRefreshRetainsOrganization(t *testing.T) {
	primary, _, _ := setupTwoOrgs(t)
	seedClaudeOrg(t, primary, "", "tok-personal")
	if err := refreshProvider("claude"); err != nil {
		t.Fatal(err)
	}
	expectOrgs(t, map[string]string{"main": orgPersonal, "team": orgTeam})
}

func TestClaudeOrganizationsReauthenticate(t *testing.T) {
	primary, _, team := setupTwoOrgs(t)

	for _, tc := range []struct{ name, target, org string }{
		{"seated account, the other account's organization", "main", orgTeam},
		{"seated account, unknown organization", "main", "org-stranger"},
		{"seated account, no organization named", "main", ""},
		{"parked account, the other account's organization", "team", orgPersonal},
		{"parked account, unknown organization", "team", "org-stranger"},
		{"parked account, no organization named", "team", ""},
	} {
		if err := reloginClaudeOrg(t, tc.target, tc.org, "tok-wrong"); err == nil {
			t.Errorf("%s: login was accepted", tc.name)
		}
		if homeToken(primary) != "tok-personal" || homeOrg(primary) != orgPersonal || homeToken(team) != "tok-team" || homeOrg(team) != orgTeam {
			t.Fatalf("%s: a refused login changed a saved one", tc.name)
		}
	}

	if err := reloginClaudeOrg(t, "main", orgPersonal, "tok-personal-2"); err != nil {
		t.Fatal(err)
	}
	if err := reloginClaudeOrg(t, "team", orgTeam, "tok-team-2"); err != nil {
		t.Fatal(err)
	}
	if homeToken(primary) != "tok-personal-2" || homeToken(team) != "tok-team-2" {
		t.Fatalf("fresh logins not installed: %s, %s", homeToken(primary), homeToken(team))
	}
	expectOrgs(t, map[string]string{"main": orgPersonal, "team": orgTeam})
}

// With no other account to compare against, a login that names no organization
// still can't stand in for an account whose organization is known.
func TestClaudeOrganizationReauthenticationNeedsOrganization(t *testing.T) {
	setupTestEnv(t)
	primary := primaryHome("claude")
	seedClaudeOrg(t, primary, orgPersonal, "tok-personal")
	if err := refreshProvider("claude"); err != nil {
		t.Fatal(err)
	}
	if err := reloginClaudeOrg(t, "main", "", "tok-wrong"); err == nil {
		t.Fatal("a login naming no organization was accepted")
	}
	if homeToken(primary) != "tok-personal" || homeOrg(primary) != orgPersonal {
		t.Fatal("a refused login changed the saved one")
	}
}

func TestClaudeOrganizationsInterruptedSwitch(t *testing.T) {
	primary, parked, team := setupTwoOrgs(t)

	if _, _, followed, err := useAccount("claude", "team"); err != nil || !followed.Moved {
		t.Fatalf("switch to team: %+v, %v", followed, err)
	}
	if homeOrg(primary) != orgTeam || homeOrg(parked) != orgPersonal {
		t.Fatalf("after a switch: seated %s, parked %s", homeOrg(primary), homeOrg(parked))
	}

	// Switching back stops after the credentials land in ~/.claude and before
	// the profile does, so ~/.claude.json still names the team.
	teamLogin, err := takeLogin("claude", primary)
	if err != nil {
		t.Fatal(err)
	}
	if err := putSeated("claude", team, teamLogin); err != nil {
		t.Fatal(err)
	}
	credentials, err := os.ReadFile(filepath.Join(parked, ".credentials.json"))
	if err != nil {
		t.Fatal(err)
	}
	if err := os.WriteFile(filepath.Join(primary, ".credentials.json"), credentials, 0o600); err != nil {
		t.Fatal(err)
	}

	if err := refreshProvider("claude"); err != nil {
		t.Fatal(err)
	}
	if homeToken(primary) != "tok-personal" || homeOrg(primary) != orgPersonal {
		t.Fatalf("~/.claude holds %s with the profile of %s", homeToken(primary), homeOrg(primary))
	}
	if reg := loadRegistry("claude"); reg.seatedID() != "main" {
		t.Fatalf("seated = %s, want main", reg.seatedID())
	}
	if homeToken(team) != "tok-team" || homeOrg(team) != orgTeam {
		t.Fatal("the team's login was lost")
	}
	expectOrgs(t, map[string]string{"main": orgPersonal, "team": orgTeam})
}

func TestClaudeOrganizationsLegacyRegistry(t *testing.T) {
	t.Run("the saved profile names the organization", func(t *testing.T) {
		primary, _, team := setupTwoOrgs(t)
		dropSavedOrgs(t)
		// Reauthentication reads it even with the credentials gone.
		if err := os.WriteFile(filepath.Join(primary, ".credentials.json"), []byte(`["invalid"]`), 0o600); err != nil {
			t.Fatal(err)
		}
		if err := reloginClaudeOrg(t, "main", orgTeam, "tok-wrong"); err == nil {
			t.Fatal("the team's login was accepted for the personal account")
		}
		if err := reloginClaudeOrg(t, "main", orgPersonal, "tok-personal-2"); err != nil {
			t.Fatal(err)
		}
		if err := refreshProvider("claude"); err != nil {
			t.Fatal(err)
		}
		if homeToken(primary) != "tok-personal-2" || homeToken(team) != "tok-team" {
			t.Fatal("a saved login was lost")
		}
		expectOrgs(t, map[string]string{"main": orgPersonal, "team": orgTeam})
	})

	t.Run("nothing names the organization", func(t *testing.T) {
		home, _ := setupTestEnv(t)
		primary := primaryHome("claude")
		seedClaudeOrg(t, primary, "", "tok-old")
		pending, err := beginLogin("claude", "Other", 0)
		if err != nil {
			t.Fatal(err)
		}
		seedClaude(t, pending, "u-other", "other@example.com", "tok-other", "default_claude_max_5x")
		if _, err := registerAccount("claude", "Other", pending); err != nil {
			t.Fatal(err)
		}
		if raw, _ := os.ReadFile(registryPath("claude")); strings.Contains(string(raw), "orgId") {
			t.Fatalf("an unknown organization was written: %s", raw)
		}

		// The account still belongs to its user, so nobody is locked out of it...
		pending, err = beginLogin("claude", "Again", 0)
		if err != nil {
			t.Fatal(err)
		}
		seedClaudeOrg(t, pending, orgPersonal, "tok-again")
		if _, err := registerAccount("claude", "Again", pending); err == nil {
			t.Fatal("the account's own login was added a second time")
		}
		if err := reloginClaudeOrg(t, "main", "", "tok-old-2"); err != nil {
			t.Fatal(err)
		}
		// ...and the next login that names an organization settles which it is.
		if err := reloginClaudeOrg(t, "main", orgPersonal, "tok-personal"); err != nil {
			t.Fatal(err)
		}
		if homeToken(primary) != "tok-personal" {
			t.Fatalf("token = %s in %s", homeToken(primary), home)
		}
		expectOrgs(t, map[string]string{"main": orgPersonal, "other": ""})
		addClaudeOrg(t, "Team", orgTeam, "tok-team")
	})

	t.Run("a login already saved as another account", func(t *testing.T) {
		primary, _, _ := setupTwoOrgs(t)
		seedClaudeOrg(t, primary, "", "tok-old")
		dropSavedOrgs(t)
		if err := reloginClaudeOrg(t, "main", orgTeam, "tok-wrong"); err == nil {
			t.Fatal("the team's login was accepted for an account of unknown organization")
		}
		if homeToken(primary) != "tok-old" {
			t.Fatal("a refused login changed the saved one")
		}
	})
}

func exportClaude(t *testing.T) []byte {
	t.Helper()
	payload, err := exportAccounts([]string{"claude"})
	if err != nil {
		t.Fatal(err)
	}
	raw, err := marshalCompact(payload)
	if err != nil {
		t.Fatal(err)
	}
	return raw
}

func importClaude(t *testing.T, raw []byte, replace bool) ([]string, error) {
	t.Helper()
	parsed, err := parseAndValidateTransfer(raw)
	if err != nil {
		t.Fatalf("stream refused: %v", err)
	}
	return importProvider("claude", parsed["claude"], replace)
}

// savedLogins maps each saved login's token to its organization.
func savedLogins() map[string]string {
	reg := loadRegistry("claude")
	logins := map[string]string{}
	for _, a := range reg.Accounts {
		home := loginHome("claude", reg, a)
		logins[homeToken(home)] = homeOrg(home)
	}
	return logins
}

func TestClaudeOrganizationsTransfer(t *testing.T) {
	setupTwoOrgs(t)
	stream := exportClaude(t)
	both := func(t *testing.T) {
		t.Helper()
		if got := savedLogins(); len(got) != 2 || got["tok-personal"] != orgPersonal || got["tok-team"] != orgTeam {
			t.Fatalf("saved logins = %v", got)
		}
		expectOrgs(t, map[string]string{"main": orgPersonal, "team": orgTeam})
	}

	t.Run("fresh destination, then again", func(t *testing.T) {
		setupTestEnv(t)
		if _, err := importClaude(t, stream, false); err != nil {
			t.Fatal(err)
		}
		both(t)
		lines, err := importClaude(t, stream, false)
		if err != nil || len(lines) != 2 || !slices.ContainsFunc(lines, func(l string) bool { return strings.Contains(l, "kept Team") }) {
			t.Fatalf("second copy: %v, %v", lines, err)
		}
		both(t)
	})

	t.Run("destination signed in to one of them", func(t *testing.T) {
		setupTestEnv(t)
		seedClaudeOrg(t, primaryHome("claude"), orgTeam, "tok-local")
		if _, err := importClaude(t, stream, false); err != nil {
			t.Fatal(err)
		}
		if got := savedLogins(); len(got) != 2 || got["tok-local"] != orgTeam || got["tok-personal"] != orgPersonal {
			t.Fatalf("saved logins = %v", got)
		}
	})

	t.Run("destination login names no organization", func(t *testing.T) {
		setupTestEnv(t)
		seedClaudeOrg(t, primaryHome("claude"), "", "tok-local")
		if _, err := importClaude(t, stream, false); err == nil {
			t.Fatal("two organizations were copied onto one login")
		}
		if homeToken(primaryHome("claude")) != "tok-local" || len(loadRegistry("claude").Accounts) != 1 {
			t.Fatal("a refused copy changed the destination")
		}
		if _, err := importClaude(t, stream, true); err != nil {
			t.Fatal(err)
		}
		both(t)
	})

	t.Run("stream from before organizations", func(t *testing.T) {
		setupTestEnv(t)
		seedClaudeOrg(t, primaryHome("claude"), "", "tok-old")
		old := exportClaude(t)
		setupTestEnv(t)
		seedClaudeOrg(t, primaryHome("claude"), orgPersonal, "tok-local")
		lines, err := importClaude(t, old, false)
		if err != nil || len(lines) != 1 || !strings.Contains(lines[0], "kept") {
			t.Fatalf("copy of the same user: %v, %v", lines, err)
		}
	})

	t.Run("ambiguous legacy source", func(t *testing.T) {
		setupTestEnv(t)
		seedClaudeOrg(t, primaryHome("claude"), "", "tok-old")
		old := exportClaude(t)
		setupTwoOrgs(t)
		for _, replace := range []bool{false, true} {
			if _, err := importClaude(t, old, replace); err == nil {
				t.Errorf("matched a login to one of two organizations with replace=%v", replace)
			}
			both(t)
		}
	})

	t.Run("exact match after a legacy login", func(t *testing.T) {
		primary, _, _ := setupTwoOrgs(t)
		seedClaudeOrg(t, primary, "", "tok-personal")
		dropSavedOrgs(t)
		if _, err := importClaude(t, stream, false); err != nil {
			t.Fatal(err)
		}
	})

	t.Run("stream naming one subscription twice", func(t *testing.T) {
		for _, org := range []any{orgPersonal, nil} {
			var payload map[string]any
			if err := json.Unmarshal(stream, &payload); err != nil {
				t.Fatal(err)
			}
			accounts := payload["providers"].(map[string]any)["claude"].(map[string]any)["accounts"].([]any)
			files := accounts[1].(map[string]any)["files"].(map[string]any)
			files[".claude.json"].(map[string]any)["oauthAccount"].(map[string]any)["organizationUuid"] = org
			raw, err := json.Marshal(payload)
			if err != nil {
				t.Fatal(err)
			}
			if _, err := parseAndValidateTransfer(raw); err == nil {
				t.Fatalf("accepted with the second organization %v", org)
			}
		}
	})
}
