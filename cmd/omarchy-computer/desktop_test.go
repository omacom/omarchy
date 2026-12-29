package main

import (
	"os"
	"path/filepath"
	"slices"
	"strings"
	"testing"
)

func TestSessionBusConfigIsolatesA11y(t *testing.T) {
	dir := t.TempDir()
	confPath, err := sessionBusConfig(dir)
	if err != nil {
		t.Fatalf("sessionBusConfig failed: %v", err)
	}
	if confPath != filepath.Join(dir, "session.conf") {
		t.Fatalf("unexpected conf path: %s", confPath)
	}

	rtDir := filepath.Join(dir, "a11y-runtime")
	info, err := os.Stat(rtDir)
	if err != nil || !info.IsDir() {
		t.Fatalf("expected a11y-runtime dir at %s: %v", rtDir, err)
	}
	if info.Mode().Perm() != 0o700 {
		t.Fatalf("expected 0700 on a11y-runtime, got %o", info.Mode().Perm())
	}

	svcBytes, err := os.ReadFile(filepath.Join(dir, "dbus-services", "org.a11y.Bus.service"))
	if err != nil {
		t.Fatalf("read org.a11y.Bus.service: %v", err)
	}
	svc := string(svcBytes)
	wantExec := "Exec=/usr/bin/env XDG_RUNTIME_DIR=" + rtDir + " /usr/lib/at-spi-bus-launcher"
	if !strings.Contains(svc, "Name=org.a11y.Bus\n") || !strings.Contains(svc, wantExec) {
		t.Fatalf("unexpected service file:\n%s", svc)
	}
	if strings.Contains(svc, "SystemdService=") {
		t.Fatalf("override service must not delegate to host systemd unit:\n%s", svc)
	}

	confBytes, err := os.ReadFile(confPath)
	if err != nil {
		t.Fatalf("read session.conf: %v", err)
	}
	conf := string(confBytes)
	svcTag := "<servicedir>" + filepath.Join(dir, "dbus-services") + "</servicedir>"
	incTag := "<include>/usr/share/dbus-1/session.conf</include>"
	svcIdx, incIdx := strings.Index(conf, svcTag), strings.Index(conf, incTag)
	if svcIdx < 0 || incIdx < 0 || svcIdx > incIdx {
		t.Fatalf("expected servicedir before include in session.conf:\n%s", conf)
	}

	cmd, err := desktopCommand(dir)
	if err != nil {
		t.Fatalf("desktopCommand failed: %v", err)
	}
	if !slices.Contains(cmd, "--config-file="+confPath) {
		t.Fatalf("desktopCommand missing --config-file=%s: %v", confPath, cmd)
	}
}
