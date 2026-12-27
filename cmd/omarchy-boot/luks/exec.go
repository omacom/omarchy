package luks

import (
	"bytes"
	"errors"
	"fmt"
	"io"
	"os"
	"os/exec"
	"os/signal"
	"path/filepath"
	"strings"
	"sync"
	"syscall"
)

const rootSafePath = "/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin"

// exitError carries a process exit status up through nested helper calls.
type exitError struct {
	code int
}

func (e exitError) Error() string {
	return fmt.Sprintf("exit status %d", e.code)
}

func exitCodeFromErr(err error) int {
	if err == nil {
		return 0
	}
	var ex exitError
	if errors.As(err, &ex) {
		return ex.code
	}
	return 1
}

// cmdSpec describes an external command invocation.
type cmdSpec struct {
	name          string
	args          []string
	stdin         io.Reader
	stdout        io.Writer
	stderr        io.Writer
	extraEnv      []string
	useRootPath   bool
	captureStdout bool
	captureStderr bool
	combineOutput bool
}

// cmdResult holds captured output and exit code from running a command.
type cmdResult struct {
	stdout string
	stderr string
	code   int
}

// runner abstracts external command execution so pure and stateful flows can be unit-tested.
type runner interface {
	run(spec cmdSpec) cmdResult
	lookPath(name string, useRootPath bool) (string, error)
}

type osRunner struct{}

func (osRunner) lookPath(name string, useRootPath bool) (string, error) {
	if strings.ContainsRune(name, '/') {
		info, err := os.Stat(name)
		if err != nil || info.IsDir() || info.Mode()&0o111 == 0 {
			return "", os.ErrNotExist
		}
		return name, nil
	}
	if !useRootPath {
		return exec.LookPath(name)
	}
	for dir := range strings.SplitSeq(rootSafePath, ":") {
		if dir == "" {
			continue
		}
		candidate := filepath.Join(dir, name)
		if info, err := os.Stat(candidate); err == nil && !info.IsDir() && info.Mode()&0o111 != 0 {
			return candidate, nil
		}
	}
	return "", exec.ErrNotFound
}

func (r osRunner) run(spec cmdSpec) cmdResult {
	bin := spec.name
	if spec.useRootPath && !strings.ContainsRune(bin, '/') {
		resolved, err := r.lookPath(bin, true)
		if err != nil {
			return cmdResult{code: 127}
		}
		bin = resolved
	}

	cmd := exec.Command(bin, spec.args...)
	cmd.Stdin = spec.stdin
	if spec.useRootPath || len(spec.extraEnv) > 0 {
		env := os.Environ()
		if spec.useRootPath {
			env = setEnvVar(env, "PATH", rootSafePath)
		}
		for _, kv := range spec.extraEnv {
			if k, v, ok := strings.Cut(kv, "="); ok {
				env = setEnvVar(env, k, v)
			}
		}
		cmd.Env = env
	}

	var outBuf, errBuf bytes.Buffer
	if spec.combineOutput {
		cmd.Stdout = &outBuf
		cmd.Stderr = &outBuf
	} else {
		if spec.captureStdout {
			cmd.Stdout = &outBuf
		} else {
			cmd.Stdout = spec.stdout
		}
		if spec.captureStderr {
			cmd.Stderr = &errBuf
		} else {
			cmd.Stderr = spec.stderr
		}
	}

	err := cmd.Run()
	res := cmdResult{stdout: outBuf.String(), stderr: errBuf.String()}
	if err != nil {
		var exitErr *exec.ExitError
		if errors.As(err, &exitErr) {
			if ws, ok := exitErr.Sys().(syscall.WaitStatus); ok && ws.Signaled() {
				res.code = 128 + int(ws.Signal())
			} else {
				res.code = exitErr.ExitCode()
			}
		} else {
			res.code = 127
		}
	}
	return res
}

func setEnvVar(env []string, key, val string) []string {
	prefix := key + "="
	out := make([]string, 0, len(env)+1)
	replaced := false
	for _, entry := range env {
		if strings.HasPrefix(entry, prefix) {
			if !replaced {
				out = append(out, prefix+val)
				replaced = true
			}
			continue
		}
		out = append(out, entry)
	}
	if !replaced {
		out = append(out, prefix+val)
	}
	return out
}

// termWatcher records SIGHUP, SIGINT, or SIGTERM without spawning a concurrent
// cleanup goroutine, letting the owning goroutine finish any in-flight command
// and roll back deterministically.
type termWatcher struct {
	ch       <-chan os.Signal
	caught   syscall.Signal
	stopFunc func()
}

func watchTermSignals(ch chan os.Signal) *termWatcher {
	if ch != nil {
		return &termWatcher{ch: ch}
	}
	sigCh := make(chan os.Signal, 1)
	signal.Notify(sigCh, syscall.SIGHUP, syscall.SIGINT, syscall.SIGTERM)
	var stopOnce sync.Once
	return &termWatcher{
		ch: sigCh,
		stopFunc: func() {
			stopOnce.Do(func() {
				signal.Stop(sigCh)
			})
		},
	}
}

func (w *termWatcher) signal() syscall.Signal {
	if w == nil {
		return 0
	}
	if w.caught == 0 {
		select {
		case s := <-w.ch:
			if sig, ok := s.(syscall.Signal); ok {
				w.caught = sig
			} else {
				w.caught = syscall.SIGTERM
			}
		default:
		}
	}
	return w.caught
}

func (w *termWatcher) exitCode() int {
	if sig := w.signal(); sig != 0 {
		return 128 + int(sig)
	}
	return 0
}

func (w *termWatcher) stop() {
	if w != nil && w.stopFunc != nil {
		w.stopFunc()
	}
}

// writeAtomicFile writes body to a temp file in dst's directory with exact permissions,
// fsyncs the file, renames it over dst, and fsyncs the parent directory.
func writeAtomicFile(dst string, mode os.FileMode, body []byte) error {
	dir := filepath.Dir(dst)
	if err := os.MkdirAll(dir, 0o755); err != nil {
		return err
	}
	tmp, err := os.CreateTemp(dir, filepath.Base(dst)+".*")
	if err != nil {
		return err
	}
	tmpName := tmp.Name()
	cleanup := true
	defer func() {
		if cleanup {
			os.Remove(tmpName)
		}
	}()

	if err := tmp.Chmod(mode); err != nil {
		tmp.Close()
		return err
	}
	if _, err := tmp.Write(body); err != nil {
		tmp.Close()
		return err
	}
	if err := errors.Join(tmp.Sync(), tmp.Close()); err != nil {
		return err
	}
	if err := os.Rename(tmpName, dst); err != nil {
		return err
	}
	cleanup = false
	return syncDir(dir)
}

func syncDir(dir string) error {
	f, err := os.Open(dir)
	if err != nil {
		return err
	}
	return errors.Join(f.Sync(), f.Close())
}

func pathExists(path string) bool {
	_, err := os.Stat(path)
	return err == nil
}

func isRegularFile(path string) bool {
	info, err := os.Stat(path)
	return err == nil && info.Mode().IsRegular()
}

func isRegularNonSymlink(path string) bool {
	info, err := os.Lstat(path)
	return err == nil && info.Mode().IsRegular()
}

func isDirNonSymlink(path string) bool {
	info, err := os.Lstat(path)
	return err == nil && info.IsDir()
}

func isNonEmptyFile(path string) bool {
	info, err := os.Stat(path)
	return err == nil && info.Mode().IsRegular() && info.Size() > 0
}
