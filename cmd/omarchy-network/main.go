package main

import (
	"bytes"
	"context"
	"encoding/json"
	"errors"
	"fmt"
	"os"
	"os/exec"
	"strings"
	"time"
)

type usageError struct {
	msg string
}

func (e usageError) Error() string { return e.msg }

type cancelledError struct{}

func (e cancelledError) Error() string { return "cancelled" }

type cmdResult struct {
	stdout   string
	stderr   string
	exitCode int
}

func cEnv() []string {
	env := os.Environ()
	out := make([]string, 0, len(env)+1)
	replaced := false
	for _, kv := range env {
		if strings.HasPrefix(kv, "LC_ALL=") {
			out = append(out, "LC_ALL=C")
			replaced = true
		} else {
			out = append(out, kv)
		}
	}
	if !replaced {
		out = append(out, "LC_ALL=C")
	}
	return out
}

func runCmdCtx(ctx context.Context, args []string, stdinText string, check bool, timeout time.Duration) (cmdResult, error) {
	if timeout > 0 {
		var cancel context.CancelFunc
		ctx, cancel = context.WithTimeout(ctx, timeout)
		defer cancel()
	}
	cmd := exec.CommandContext(ctx, args[0], args[1:]...)
	cmd.Env = cEnv()
	if stdinText != "" {
		cmd.Stdin = strings.NewReader(stdinText)
	}
	var stdout, stderr bytes.Buffer
	cmd.Stdout = &stdout
	cmd.Stderr = &stderr

	err := cmd.Run()
	if errors.Is(ctx.Err(), context.Canceled) {
		return cmdResult{}, cancelledError{}
	}
	if errors.Is(ctx.Err(), context.DeadlineExceeded) {
		return cmdResult{}, fmt.Errorf("command timed out: %s", strings.Join(args, " "))
	}

	res := cmdResult{
		stdout: stdout.String(),
		stderr: stderr.String(),
	}
	if err != nil {
		var exitErr *exec.ExitError
		if errors.As(err, &exitErr) {
			res.exitCode = exitErr.ExitCode()
		} else {
			return res, err
		}
	}
	if check && res.exitCode != 0 {
		raw := res.stderr
		if raw == "" {
			raw = res.stdout
		}
		msg := strings.TrimSpace(raw)
		if msg == "" {
			msg = fmt.Sprintf("%s exited with status %d", args[0], res.exitCode)
		}
		return res, errors.New(msg)
	}
	return res, nil
}

func runCmd(args []string, check bool) (cmdResult, error) {
	return runCmdCtx(context.Background(), args, "", check, 0)
}

func nmSplitEscaped(line string) []string {
	var fields []string
	var cur strings.Builder
	esc := false
	for i := 0; i < len(line); i++ {
		ch := line[i]
		if esc {
			cur.WriteByte(ch)
			esc = false
		} else if ch == '\\' {
			esc = true
		} else if ch == ':' {
			fields = append(fields, cur.String())
			cur.Reset()
		} else {
			cur.WriteByte(ch)
		}
	}
	if esc {
		cur.WriteByte('\\')
	}
	fields = append(fields, cur.String())
	return fields
}

func nmParseKV(output string) map[string][]string {
	result := make(map[string][]string)
	for _, line := range strings.Split(output, "\n") {
		line = strings.TrimSuffix(line, "\r")
		k, v, ok := strings.Cut(line, ":")
		if !ok {
			continue
		}
		k = strings.TrimSpace(k)
		v = strings.TrimSpace(v)
		if v == "" || v == "--" {
			continue
		}
		result[k] = append(result[k], v)
	}
	return result
}

func defaultRouteInterface() string {
	res, err := runCmd([]string{"ip", "-j", "route", "get", "1.1.1.1"}, false)
	if err != nil || res.exitCode != 0 {
		return ""
	}
	var routes []struct {
		Dev string `json:"dev"`
	}
	if err := json.Unmarshal([]byte(res.stdout), &routes); err != nil || len(routes) == 0 {
		return ""
	}
	return routes[0].Dev
}

func writeJSON(v any) error {
	enc := json.NewEncoder(os.Stdout)
	enc.SetEscapeHTML(false)
	return enc.Encode(v)
}

func stripDoubleDash(args []string) []string {
	if len(args) > 0 && args[0] == "--" {
		return args[1:]
	}
	return args
}

func wantsHelp(argv []string) bool {
	lim := len(argv)
	if lim > 2 {
		lim = 2
	}
	hasHelp := false
	for _, a := range argv[:lim] {
		if a == "--" {
			return false
		}
		if a == "-h" || a == "--help" {
			hasHelp = true
		}
	}
	return hasHelp
}

func main() {
	if len(os.Args) < 2 {
		fmt.Fprintln(os.Stderr, "omarchy-network-core: expected subcommand (wifi | ethernet)")
		os.Exit(2)
	}
	sub := os.Args[1]
	args := os.Args[2:]
	var err error
	prefix := "omarchy-network-" + sub
	switch sub {
	case "wifi":
		err = runWifi(args)
	case "ethernet":
		err = runEthernet(args)
	default:
		fmt.Fprintf(os.Stderr, "omarchy-network-core: unknown subcommand '%s'\n", sub)
		os.Exit(2)
	}
	if err != nil {
		var ce cancelledError
		if errors.As(err, &ce) {
			os.Exit(143)
		}
		fmt.Fprintf(os.Stderr, "%s: %s\n", prefix, err.Error())
		var ue usageError
		if errors.As(err, &ue) {
			os.Exit(2)
		}
		os.Exit(1)
	}
}
