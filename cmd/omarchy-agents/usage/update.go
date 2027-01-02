package usage

import (
	"bytes"
	"encoding/json"
	"errors"
	"fmt"
	"math"
	"os"
	"os/exec"
	"path/filepath"
	"runtime"
	"slices"
	"sort"
	"strconv"
	"strings"
	"sync"
	"sync/atomic"
	"time"
)

// CollectOptions configures a single agent usage collection.
type CollectOptions struct {
	Force        bool
	Reread       bool
	LimitsOnly   bool
	CacheSeconds *float64
	CheckKey     bool
	AuthPath     string
	APIBaseURL   string
	CopilotHome  string
	Snapshot     *SharedSnapshot
}

// CollectorFunc collects usage and limits for one agent.
type CollectorFunc func(CollectOptions) (map[string]any, error)

func wrapCollector(fn func(CollectOptions) map[string]any) CollectorFunc {
	return func(opts CollectOptions) (map[string]any, error) {
		return fn(opts), nil
	}
}

// Agents maps every built-in agent name to its collector function.
var Agents = map[string]CollectorFunc{
	"agy":        collectAgy,
	"claude":     collectClaude,
	"codex":      wrapCollector(collectCodex),
	"copilot":    wrapCollector(collectCopilot),
	"cursor":     wrapCollector(collectCursor),
	"deepseek":   wrapCollector(collectDeepSeek),
	"devin":      wrapCollector(collectDevin),
	"fireworks":  wrapCollector(collectFireworks),
	"grok":       wrapCollector(collectGrok),
	"grokbot":    wrapCollector(collectGrokBot),
	"hermes":     wrapCollector(collectHermes),
	"kimchi":     wrapCollector(collectKimchi),
	"kimi":       wrapCollector(collectKimi),
	"local":      wrapCollector(collectLocal),
	"minimax":    wrapCollector(collectMiniMax),
	"muse":       wrapCollector(collectMuse),
	"ollama":     wrapCollector(collectOllama),
	"opencode":   wrapCollector(collectOpenCode),
	"openrouter": wrapCollector(collectOpenRouter),
	"qwen":       wrapCollector(collectQwen),
	"synthetic":  wrapCollector(collectSynthetic),
	"vibe":       wrapCollector(collectVibe),
	"zai":        wrapCollector(collectZai),
}

// AgentNames lists all 23 built-in agents in alphabetical order (derived from Agents).
var AgentNames = func() []string {
	names := make([]string, 0, len(Agents))
	for name := range Agents {
		names = append(names, name)
	}
	sort.Strings(names)
	return names
}()

var errShowHelp = errors.New("show help")

// updateRunInProcess is set by unit tests so RunUpdate runs built-in
// collectors in-process rather than re-execing the test binary.
var updateRunInProcess bool

// Collect runs one built-in agent collector and returns its JSON-ready record.
func Collect(agent string, opts CollectOptions) (map[string]any, error) {
	fn, ok := Agents[agent]
	if !ok {
		return nil, fmt.Errorf("unknown agent: %s", agent)
	}
	return fn(opts)
}

// ParseCollectArgs parses CLI flags for omarchy-agent-usage-<agent>.
func ParseCollectArgs(agent string, args []string) (CollectOptions, error) {
	var opts CollectOptions
	for i := 0; i < len(args); i++ {
		arg := args[i]
		val := ""
		hasEq := false
		if eq := strings.IndexByte(arg, '='); eq > 0 && strings.HasPrefix(arg, "--") {
			val = arg[eq+1:]
			arg = arg[:eq]
			hasEq = true
		}
		nextVal := func() (string, error) {
			if hasEq {
				return val, nil
			}
			if i+1 >= len(args) {
				return "", fmt.Errorf("%s requires a value", arg)
			}
			i++
			return args[i], nil
		}

		switch arg {
		case "-h", "--help":
			return opts, errShowHelp
		case "--force":
			opts.Force = true
			opts.Reread = true
		case "--refresh":
			opts.Force = true
		case "--limits-only":
			opts.LimitsOnly = true
		case "--cache-seconds":
			if agent != "claude" {
				return opts, fmt.Errorf("unknown flag: %s", arg)
			}
			s, err := nextVal()
			if err != nil {
				return opts, err
			}
			v, err := strconv.ParseFloat(s, 64)
			if err != nil || math.IsNaN(v) {
				return opts, fmt.Errorf("invalid --cache-seconds: %s", s)
			}
			opts.CacheSeconds = &v
		case "--check-key":
			if agent != "fireworks" {
				return opts, fmt.Errorf("unknown flag: %s", arg)
			}
			opts.CheckKey = true
		case "--auth-path":
			if agent != "fireworks" && agent != "cursor" {
				return opts, fmt.Errorf("unknown flag: %s", arg)
			}
			s, err := nextVal()
			if err != nil {
				return opts, err
			}
			opts.AuthPath = s
		case "--api-base-url":
			if agent != "fireworks" && agent != "cursor" && agent != "deepseek" && agent != "minimax" {
				return opts, fmt.Errorf("unknown flag: %s", arg)
			}
			s, err := nextVal()
			if err != nil {
				return opts, err
			}
			opts.APIBaseURL = s
		case "--base-url":
			if agent != "minimax" {
				return opts, fmt.Errorf("unknown flag: %s", arg)
			}
			s, err := nextVal()
			if err != nil {
				return opts, err
			}
			opts.APIBaseURL = s
		case "--copilot-home":
			if agent != "copilot" {
				return opts, fmt.Errorf("unknown flag: %s", arg)
			}
			s, err := nextVal()
			if err != nil {
				return opts, err
			}
			opts.CopilotHome = s
		default:
			return opts, fmt.Errorf("unrecognized argument: %s", args[i])
		}
	}
	return opts, nil
}

// RunCollect runs a single agent collector CLI and writes JSON to stdout.
func RunCollect(agent string, args []string) int {
	if _, ok := Agents[agent]; !ok {
		fmt.Fprintf(os.Stderr, "omarchy-agent-usage-%s: unknown agent\n", agent)
		return 2
	}
	opts, err := ParseCollectArgs(agent, args)
	if errors.Is(err, errShowHelp) {
		fmt.Fprintf(os.Stdout, "Usage: omarchy-agent-usage-%s [--refresh] [--force] [--limits-only]\n", agent)
		return 0
	}
	if err != nil {
		fmt.Fprintf(os.Stderr, "omarchy-agent-usage-%s: %v\n", agent, err)
		return 2
	}
	opts.Snapshot = NewSharedSnapshot(opts.Reread)
	rec, err := Agents[agent](opts)
	if err != nil {
		fmt.Fprintf(os.Stderr, "omarchy-agent-usage-%s: %v\n", agent, err)
		return 1
	}
	Emit(rec)
	return 0
}

// isSelfExecutable reports whether path refers to the currently running binary.
func isSelfExecutable(path string) bool {
	selfPath, err := os.Executable()
	if err != nil {
		return false
	}
	selfInfo, err := os.Stat(selfPath)
	if err != nil {
		return false
	}
	targetInfo, err := os.Stat(path)
	if err != nil {
		return false
	}
	return os.SameFile(selfInfo, targetInfo)
}

// isCoreWrapper reports whether path is a thin shell wrapper whose only
// executable statement delegates to `exec omarchy-agents-core <subcmdPrefix> ...`.
func isCoreWrapper(path, subcmdPrefix string) bool {
	info, err := os.Stat(path)
	if err != nil || info.IsDir() || info.Size() > 4096 {
		return false
	}
	raw, err := os.ReadFile(path)
	if err != nil {
		return false
	}
	want := "exec omarchy-agents-core " + subcmdPrefix
	found := false
	for _, line := range strings.Split(string(raw), "\n") {
		trimmed := strings.TrimSpace(line)
		if trimmed == "" || strings.HasPrefix(trimmed, "#") {
			continue
		}
		if found {
			return false
		}
		if trimmed == want || strings.HasPrefix(trimmed, want+" ") {
			found = true
		} else {
			return false
		}
	}
	return found
}

func writeAtomicUsageFile(usageDir, agent string, data []byte) error {
	if len(data) == 0 || data[len(data)-1] != '\n' {
		data = append(append([]byte(nil), data...), '\n')
	}
	return writeAtomicFile(filepath.Join(usageDir, agent+".json"), data, 0o755, 0o600, false)
}

// isValidRecordJSON matches `jq -e .` on collector output: valid JSON and truthy
// (not empty, null, or false).
func isValidRecordJSON(raw []byte) bool {
	trimmed := bytes.TrimSpace(raw)
	if len(trimmed) == 0 {
		return false
	}
	var v any
	if err := json.Unmarshal(trimmed, &v); err != nil {
		return false
	}
	if v == nil {
		return false
	}
	if b, ok := v.(bool); ok && !b {
		return false
	}
	return true
}

func runExternalCollector(path string, flags []string) ([]byte, error) {
	// Match bash's idle CPU + IO priority for external subprocess collectors.
	script := `chrt --idle -p 0 $$ 2>/dev/null; ionice -c 3 -p $$ 2>/dev/null; exec "$@"`
	cmdArgs := append([]string{"-c", script, "_", path}, flags...)
	cmd := exec.Command("/bin/sh", cmdArgs...)
	cmd.Stderr = os.Stderr
	out, err := cmd.Output()
	if err != nil {
		return nil, err
	}
	if !isValidRecordJSON(out) {
		return nil, errors.New("invalid JSON output")
	}
	return bytes.TrimRight(out, "\r\n"), nil
}

func execExternal(path string, args []string) {
	cmd := exec.Command(path, args...)
	cmd.Stdout = os.Stdout
	cmd.Stderr = os.Stderr
	_ = cmd.Run()
}

func invokeAccountState(args []string, inProcess func([]string) int) {
	omarchyPath := os.Getenv("OMARCHY_PATH")
	if omarchyPath != "" {
		candidate := filepath.Join(omarchyPath, "bin", "omarchy-agent-account-state")
		if info, err := os.Stat(candidate); err == nil && !info.IsDir() && info.Mode()&0o111 != 0 {
			if !isSelfExecutable(candidate) && !isCoreWrapper(candidate, "account state") {
				execExternal(candidate, args)
				return
			}
		}
	}
	if pathBin, err := exec.LookPath("omarchy-agent-account-state"); err == nil {
		omarchyBin := ""
		if omarchyPath != "" {
			omarchyBin = filepath.Clean(filepath.Join(omarchyPath, "bin"))
			if resolved, err := filepath.EvalSymlinks(omarchyBin); err == nil {
				omarchyBin = filepath.Clean(resolved)
			}
		}
		isSystemDir := func(d string) bool {
			d = filepath.Clean(d)
			return d == "/bin" || d == "/usr/bin" || (omarchyBin != "" && d == omarchyBin)
		}
		isSystem := isSystemDir(filepath.Dir(pathBin))
		if !isSystem {
			if resolved, err := filepath.EvalSymlinks(pathBin); err == nil {
				isSystem = isSystemDir(filepath.Dir(resolved))
			}
		}
		if !isSystem && !isSelfExecutable(pathBin) && !isCoreWrapper(pathBin, "account state") {
			execExternal(pathBin, args)
			return
		}
	}
	if inProcess != nil {
		_ = inProcess(args)
	}
}

// RunUpdate implements omarchy-agent-usage-update.
// Built-in collectors share a single in-memory SharedSnapshot and run concurrently
// in goroutines; external executable scripts in $OMARCHY_PATH/bin run as idle-priority
// subprocesses capped at 2 concurrent jobs.
func RunUpdate(args []string, runAccountState func([]string) int) int {
	usageDir := filepath.Join(StateHome(), "omarchy", "agents", "usage")
	if err := os.MkdirAll(usageDir, 0o755); err != nil {
		fmt.Fprintf(os.Stderr, "omarchy-agent-usage-update: %v\n", err)
		return 1
	}

	var (
		force      bool
		reread     bool
		limitsOnly bool
		flags      []string
		extFlags   []string
		only       []string
		excluded   = map[string]bool{}
	)

	for i := 0; i < len(args); i++ {
		switch args[i] {
		case "--force":
			force = true
			reread = true
			flags = append(flags, "--force")
			extFlags = append(extFlags, "--force")
		case "--refresh":
			force = true
			flags = append(flags, "--refresh")
			extFlags = append(extFlags, "--force")
		case "--limits-only":
			limitsOnly = true
			flags = append(flags, "--limits-only")
			extFlags = append(extFlags, "--limits-only")
		case "--except":
			if i+1 >= len(args) || args[i+1] == "" {
				fmt.Fprintln(os.Stderr, "--except needs an agent")
				return 1
			}
			i++
			excluded[args[i]] = true
		default:
			only = append(only, args[i])
		}
	}

	wanted := func(agent string) bool {
		if excluded[agent] {
			return false
		}
		if len(only) == 0 {
			return true
		}
		for _, c := range only {
			if c == agent {
				return true
			}
		}
		return false
	}

	idleWorker := os.Getenv("OMARCHY_AGENT_USAGE_IDLE_WORKER") == "1"

	accountsDir := filepath.Join(StateHome(), "omarchy", "agents", "accounts")
	if !idleWorker {
		if info, err := os.Stat(accountsDir); err == nil && info.IsDir() {
			invokeAccountState([]string{"refresh"}, runAccountState)
		}
	}

	if os.Getenv("OMARCHY_AGENT_USAGE_REFRESH_AT") == "" || !idleWorker {
		refreshAt := fmt.Sprintf("%.6f", float64(time.Now().UnixNano())/1e9)
		_ = os.Setenv("OMARCHY_AGENT_USAGE_REFRESH_AT", refreshAt)
	}

	type externalTarget struct {
		agent string
		path  string
	}
	var builtinTargets []string
	var externalTargets []externalTarget

	if idleWorker {
		for _, agent := range only {
			if Agents[agent] != nil && !excluded[agent] {
				builtinTargets = append(builtinTargets, agent)
			}
		}
	} else if omarchyPath := os.Getenv("OMARCHY_PATH"); omarchyPath != "" {
		binDir := filepath.Join(omarchyPath, "bin")
		if entries, err := os.ReadDir(binDir); err == nil {
			for _, e := range entries {
				name := e.Name()
				if !strings.HasPrefix(name, "omarchy-agent-usage-") || name == "omarchy-agent-usage-update" {
					continue
				}
				fullPath := filepath.Join(binDir, name)
				info, err := os.Stat(fullPath)
				if err != nil || info.IsDir() || info.Mode()&0o111 == 0 {
					continue
				}
				agent := strings.TrimPrefix(name, "omarchy-agent-usage-")
				if !wanted(agent) {
					continue
				}
				if Agents[agent] != nil && (isSelfExecutable(fullPath) || isCoreWrapper(fullPath, "usage collect "+agent)) {
					builtinTargets = append(builtinTargets, agent)
				} else {
					externalTargets = append(externalTargets, externalTarget{agent: agent, path: fullPath})
				}
			}
		}
	} else {
		for _, agent := range AgentNames {
			if wanted(agent) {
				builtinTargets = append(builtinTargets, agent)
			}
		}
	}

	var failed atomic.Bool
	var wg sync.WaitGroup

	// Built-in Go collectors: when invoked outside go test, run all built-ins
	// in a single SCHED_IDLE + IOPRIO_CLASS_IDLE child process with GOMAXPROCS=2
	// so Go GC workers and every child subprocess (sqlite3, agy, codex, gh, zstd)
	// inherit idle priority while keeping the parent and post-update alerts at
	// normal SCHED_OTHER priority.
	if len(builtinTargets) > 0 {
		runInProcess := idleWorker || updateRunInProcess
		if !runInProcess {
			if exe, err := os.Executable(); err == nil && !strings.HasSuffix(filepath.Base(exe), ".test") {
				wg.Add(1)
				go func() {
					defer wg.Done()
					if err := runIdleBuiltinWorker(exe, flags, builtinTargets); err != nil {
						var exitErr *exec.ExitError
						if !errors.As(err, &exitErr) {
							fmt.Fprintf(os.Stderr, "omarchy-agent-usage-update: %v\n", err)
						}
						failed.Store(true)
					}
				}()
			} else {
				runInProcess = true
			}
		}
		if runInProcess {
			snap := newUpdateSnapshot(reread)
			snap.idleProcess = idleWorker
			snap.preferCodexNative = slices.Contains(builtinTargets, "codex")
			builtinSem := make(chan struct{}, 6)
			for _, agent := range builtinTargets {
				wg.Add(1)
				go func(agent string) {
					defer wg.Done()
					builtinSem <- struct{}{}
					defer func() { <-builtinSem }()
					defer func() {
						if r := recover(); r != nil {
							fmt.Fprintf(os.Stderr, "omarchy-agent-usage-update: %s collector panicked: %v\n", agent, r)
							failed.Store(true)
						}
					}()
					opts := CollectOptions{
						Force:      force,
						Reread:     reread,
						LimitsOnly: limitsOnly,
						Snapshot:   snap,
					}
					rec, err := Agents[agent](opts)
					if err != nil {
						fmt.Fprintf(os.Stderr, "omarchy-agent-usage-update: %s collector failed\n", agent)
						failed.Store(true)
						return
					}
					raw, err := MarshalRecord(rec)
					if err != nil || !isValidRecordJSON(raw) {
						fmt.Fprintf(os.Stderr, "omarchy-agent-usage-update: %s collector failed\n", agent)
						failed.Store(true)
						return
					}
					if err := writeAtomicUsageFile(usageDir, agent, raw); err != nil {
						fmt.Fprintf(os.Stderr, "omarchy-agent-usage-update: %s collector failed\n", agent)
						failed.Store(true)
						return
					}
				}(agent)
			}
		}
	}

	// External collectors in $OMARCHY_PATH/bin: preserve 2-job pool & idle priority.
	if len(externalTargets) > 0 {
		sem := make(chan struct{}, 2)
		for _, target := range externalTargets {
			wg.Add(1)
			go func(t externalTarget) {
				defer wg.Done()
				sem <- struct{}{}
				defer func() { <-sem }()
				out, err := runExternalCollector(t.path, extFlags)
				if err != nil {
					fmt.Fprintf(os.Stderr, "omarchy-agent-usage-update: %s collector failed\n", t.agent)
					failed.Store(true)
					return
				}
				if err := writeAtomicUsageFile(usageDir, t.agent, out); err != nil {
					fmt.Fprintf(os.Stderr, "omarchy-agent-usage-update: %s collector failed\n", t.agent)
					failed.Store(true)
					return
				}
			}(target)
		}
	}

	wg.Wait()

	if !idleWorker {
		// Fresh limits are when an account near a limit gets announced (normal priority).
		for _, agent := range []string{"claude", "codex", "grok", "agy"} {
			if wanted(agent) {
				if info, err := os.Stat(filepath.Join(accountsDir, agent+".json")); err == nil && !info.IsDir() {
					invokeAccountState([]string{"alert", agent}, runAccountState)
				}
			}
		}
	}

	if failed.Load() {
		return 1
	}
	return 0
}

func runIdleBuiltinWorker(exe string, flags, targets []string) error {
	args := make([]string, 0, 3+len(flags)+len(targets))
	args = append(args, "omarchy-agents-core", "usage", "update")
	args = append(args, flags...)
	args = append(args, targets...)

	env := make([]string, 0, len(os.Environ())+2)
	for _, kv := range os.Environ() {
		if strings.HasPrefix(kv, "GOMAXPROCS=") || strings.HasPrefix(kv, "OMARCHY_AGENT_USAGE_IDLE_WORKER=") {
			continue
		}
		env = append(env, kv)
	}
	env = append(env, "GOMAXPROCS=2", "OMARCHY_AGENT_USAGE_IDLE_WORKER=1")

	cmd := exec.Command(exe)
	cmd.Args = args
	cmd.Env = env
	cmd.Stderr = os.Stderr

	startErr := make(chan error, 1)
	go func() {
		// Lock to a fresh OS thread, drop it to SCHED_IDLE + IOPRIO_CLASS_IDLE
		// so the forked child inherits both across all Go runtime/GC threads,
		// and exit without unlocking so Go terminates this thread cleanly.
		runtime.LockOSThread()
		setIdleThreadPriority()
		startErr <- cmd.Start()
	}()
	if err := <-startErr; err != nil {
		return err
	}
	return cmd.Wait()
}
