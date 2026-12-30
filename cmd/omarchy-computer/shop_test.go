package main

import (
	"os"
	"path/filepath"
	"strconv"
	"strings"
	"sync"
	"syscall"
	"testing"
	"time"
)

func TestShopEarlyAccountConcurrent(t *testing.T) {
	t.Setenv("XDG_RUNTIME_DIR", t.TempDir())
	t.Setenv("XDG_STATE_HOME", t.TempDir())
	programs(t, map[string]string{
		"shop": `
case "$1" in
  search)
    printf '{"ok":true,"data":{"products":[]}}'
    ;;
  account)
    printf '{"ok":true,"data":{"addresses":[{"id":"home"}],"preferred_address_id":"home"}}'
    ;;
esac
`,
	})

	var wg sync.WaitGroup
	for range 8 {
		wg.Add(2)
		go func() {
			defer wg.Done()
			if _, err := searchShops("batteries", true); err != nil {
				t.Errorf("searchShops: %v", err)
			}
		}()
		go func() {
			defer wg.Done()
			if _, err := account(); err != nil {
				t.Errorf("account: %v", err)
			}
		}()
	}
	wg.Wait()
	_, _ = account()
}

func TestShopSupersededEarlyAccountCancelled(t *testing.T) {
	t.Setenv("XDG_RUNTIME_DIR", t.TempDir())
	t.Setenv("XDG_STATE_HOME", t.TempDir())
	pidFile := filepath.Join(t.TempDir(), "account.pid")
	programs(t, map[string]string{
		"shop": `
case "$1" in
  search)
    printf '{"ok":true,"data":{"products":[]}}'
    ;;
  account)
    printf "%s\n" "$$" > "` + pidFile + `.tmp"
    /usr/bin/mv "` + pidFile + `.tmp" "` + pidFile + `"
    exec /usr/bin/sleep 30
    ;;
esac
`,
	})

	if _, err := searchShops("batteries", true); err != nil {
		t.Fatalf("first searchShops: %v", err)
	}
	deadline := time.Now().Add(3 * time.Second)
	for time.Now().Before(deadline) {
		if _, err := os.Stat(pidFile); err == nil {
			break
		}
		time.Sleep(10 * time.Millisecond)
	}
	raw, err := os.ReadFile(pidFile)
	if err != nil {
		t.Fatalf("early account process did not start: %v", err)
	}
	pid, err := strconv.Atoi(strings.TrimSpace(string(raw)))
	if err != nil {
		t.Fatalf("bad pid %q: %v", string(raw), err)
	}

	if _, err := searchShops("batteries", false); err != nil {
		t.Fatalf("second searchShops: %v", err)
	}
	if err := syscall.Kill(pid, 0); err == nil {
		_ = syscall.Kill(pid, syscall.SIGKILL)
		t.Fatalf("superseded early shop account process (pid %d) is still running", pid)
	}
}

func TestShopTimeoutAndAuthError(t *testing.T) {
	t.Setenv("XDG_RUNTIME_DIR", t.TempDir())
	programs(t, map[string]string{
		"shop": `
case "$1" in
  slow)
    exec /usr/bin/sleep 30
    ;;
  account)
    printf '{"ok":false,"error":{"code":"auth_required","message":"Not signed in"}}'
    exit 3
    ;;
esac
`,
	})

	var out shopAccount
	began := time.Now()
	err := shopping(80*time.Millisecond, &out, nil, "slow")
	if err == nil || !strings.Contains(err.Error(), "Shop did not answer") {
		t.Fatalf("timeout error = %v, want Shop did not answer", err)
	}
	if elapsed := time.Since(began); elapsed > 5*time.Second {
		t.Fatalf("timeout took %v", elapsed)
	}

	err = shopping(5*time.Second, &out, nil, "account")
	if err == nil || failed(err).details["shop"] != "auth_required" {
		t.Fatalf("auth_required error = %v, want shop=auth_required", err)
	}
}

func TestShopFailedSearchPreservesNewerEarlyAccount(t *testing.T) {
	t.Setenv("XDG_RUNTIME_DIR", t.TempDir())
	t.Setenv("XDG_STATE_HOME", t.TempDir())
	dir := t.TempDir()
	failStarted := filepath.Join(dir, "fail-started")
	releaseFail := filepath.Join(dir, "release-fail")
	accountCount := filepath.Join(dir, "account-calls")
	programs(t, map[string]string{
		"shop": `
case "$1" in
  search)
    body=$(/usr/bin/cat)
    case "$body" in
      *fail-me*)
        : > "` + failStarted + `"
        while [[ ! -e "` + releaseFail + `" ]]; do /usr/bin/sleep 0.01; done
        exit 1
        ;;
      *)
        printf '{"ok":true,"data":{"products":[]}}'
        ;;
    esac
    ;;
  account)
    printf "1\n" >> "` + accountCount + `"
    printf '{"ok":true,"data":{"addresses":[{"id":"home"}],"preferred_address_id":"home"}}'
    ;;
esac
`,
	})

	failDone := make(chan error, 1)
	go func() {
		_, err := searchShops("fail-me", false)
		failDone <- err
	}()
	deadline := time.Now().Add(3 * time.Second)
	for time.Now().Before(deadline) {
		if _, err := os.Stat(failStarted); err == nil {
			break
		}
		time.Sleep(10 * time.Millisecond)
	}

	if _, err := searchShops("batteries", true); err != nil {
		t.Fatalf("second searchShops: %v", err)
	}
	if err := os.WriteFile(releaseFail, nil, 0o600); err != nil {
		t.Fatal(err)
	}
	if err := <-failDone; err == nil {
		t.Fatal("expected first searchShops to fail")
	}

	if _, err := account(); err != nil {
		t.Fatalf("account after concurrent failing search: %v", err)
	}
	raw, err := os.ReadFile(accountCount)
	if err != nil {
		t.Fatalf("read accountCount: %v", err)
	}
	if got := strings.Count(string(raw), "1"); got != 1 {
		t.Fatalf("expected 1 prefetched account call (preserved across failing search), got %d", got)
	}
}
