package main

import (
	"encoding/json"
	"os"
	"path/filepath"
)

// runtimeDir is where the desktop commands keep what one leaves for the next, until the person logs out.
func runtimeDir() (string, error) {
	dir := filepath.Join(hostRuntimeDir(), "omarchy-computer")
	if s := sessionID(); s != "" {
		dir = filepath.Join(dir, s)
	}
	return dir, os.MkdirAll(dir, 0o700)
}

// controlsFile is one window's own listing, or without an address the last one shown.
func controlsFile(address string) (string, error) {
	name := "controls.json"
	if address != "" {
		name = "controls." + address + ".json"
	}
	if dir := os.Getenv("OMARCHY_COMPUTER_LISTINGS"); dir != "" {
		return filepath.Join(dir, name), nil
	}
	dir, err := runtimeDir()
	return filepath.Join(dir, name), err
}

// lastListed is the window whose controls were shown last.
func lastListed() string {
	var kept struct{ Address string }
	if path, err := controlsFile(""); err == nil {
		said, _ := os.ReadFile(path)
		json.Unmarshal(said, &kept)
	}
	return kept.Address
}
