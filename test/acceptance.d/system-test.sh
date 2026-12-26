#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

status=0

verify_core_packages() {
  local package defaults
  local -a missing=()

  # Without this, a missing manifest or failing lookup reads as an empty
  # package list and the audit passes having checked nothing.
  defaults=$(omarchy-pkg-defaults) || fail "all Omarchy core packages are installed" "omarchy-pkg-defaults failed"
  [[ -n $defaults ]] || fail "all Omarchy core packages are installed" "omarchy-pkg-defaults returned no packages"

  while IFS= read -r package; do
    [[ -z $package ]] && continue
    pacman -Q "$package" >/dev/null 2>&1 || missing+=("$package")
  done <<<"$defaults"

  (( ${#missing[@]} == 0 )) || fail "all Omarchy core packages are installed" "missing packages: ${missing[*]}"
  pass "all Omarchy core packages are installed (${#missing[@]} missing)"
}

verify_kernel_headers() {
  local kernel=linux-omarchy
  local release
  release=$(uname -r)

  if omarchy-hw-aarch64-apple; then
    # The Mac's image and omarchy-mac-boot own its kernel and boot chain, and
    # headers are optional there, so only check headers that are installed.
    # Only bare-metal Macs report aarch64-apple, so this runs only with
    # OMARCHY_ACCEPTANCE_ALLOW_HOST=1 set on a Mac.
    kernel=$(cat "/usr/lib/modules/$release/pkgbase") ||
      fail "the running kernel names its package" "/usr/lib/modules/$release/pkgbase is missing"

    if omarchy-pkg-present "$kernel-headers"; then
      [[ $(cat "/usr/lib/modules/$release/build/include/config/kernel.release") == "$release" ]] ||
        fail "headers match the running kernel" "$release has mismatched headers"
      pass "the running $kernel kernel has matching headers ($release)"
    else
      pass "the running $kernel kernel has no optional headers installed ($release)"
    fi
  else
    omarchy-pkg-present linux-t2 && kernel=linux-t2

    [[ $(cat "/usr/lib/modules/$release/pkgbase") == "$kernel" ]] ||
      fail "the installed system boots the supported kernel" "$release is not $kernel"
    omarchy-pkg-present "$kernel-headers" || fail "kernel headers are installed" "$kernel-headers is missing"
    [[ $(cat "/usr/lib/modules/$release/build/include/config/kernel.release") == "$release" ]] ||
      fail "headers match the running kernel" "$release has missing or mismatched headers"
    pass "the running $kernel kernel has matching headers ($release)"
  fi
}

verify_defaults() {
  [[ $(omarchy-default-browser) == "chromium" ]] || fail "Chromium is the default browser"
  pass "Chromium is the default browser"

  [[ $(omarchy-default-terminal) == "foot" ]] || fail "Foot is the default terminal"
  pass "Foot is the default terminal"

  [[ $(omarchy-default-editor) == "plain" ]] || fail "Plain is the default editor"
  pass "Plain is the default editor"

  [[ $(omarchy-theme-current) != "Unknown" ]] || fail "a current theme is configured"
  pass "a current theme is configured"

  [[ $(omarchy-theme-bg-current) != "Unknown" ]] || fail "a current background is configured"
  pass "a current background is configured"

  [[ -n $(omarchy-font-current) ]] || fail "a monospace font is configured"
  pass "a monospace font is configured"

  [[ $(XDG_CURRENT_DESKTOP=Hyprland xdg-mime query default x-scheme-handler/http) == "omarchy-browser.desktop" ]] || fail "Hyprland routes HTTP links through the running default browser"
  [[ $(XDG_CURRENT_DESKTOP= xdg-mime query default x-scheme-handler/http) == "chromium.desktop" ]] || fail "HTTP MIME handling defaults to Chromium"
  [[ $(xdg-mime query default inode/directory) == "folio.desktop" ]] || fail "directory MIME handling uses Files"
  pass "desktop MIME handlers are configured"
}

verify_services() {
  local unit

  for unit in \
    avahi-daemon.service docker.socket \
    NetworkManager.service power-profiles-daemon.service greetd.service \
    systemd-resolved.service ufw.service; do
    systemctl is-enabled --quiet "$unit" || fail "core system services are enabled" "$unit is not enabled"
  done
  pass "core system services are enabled"

  for unit in NetworkManager.service systemd-resolved.service ufw.service; do
    systemctl is-active --quiet "$unit" || fail "critical system services are running" "$unit is not active"
  done
  pass "critical system services are running"

  systemctl --user is-active --quiet pipewire.service pipewire-pulse.service wireplumber.service ||
    fail "user audio services are running"
  pass "user audio services are running"
}

verify_runtime_tools() {
  # Docker access is intentionally NOT granted to the desktop user: the docker
  # group is root-equivalent, so a rogue process running as the user could
  # otherwise `docker run -v /:/host` its way to passwordless root. The daemon is
  # still enabled (docker.socket, checked in verify_services) and reached through
  # a polkit/sudo prompt; opting into sudoless Docker is a separate, warned step.
  command -v docker >/dev/null 2>&1 || fail "Docker CLI is installed"
  ! id -nG | grep -qw docker || fail "desktop user must not be in the docker group"
  # The group name being absent is not sufficient — a world-writable socket or an
  # ACL would still hand the user the root daemon. Prove it is actually
  # unreachable without elevation.
  if timeout 10 docker info >/dev/null 2>&1; then
    fail "desktop user must not reach the Docker daemon without elevation"
  fi
  pass "Docker is installed but unreachable by the desktop user without elevation"

  nvim --headless '+qa' >/dev/null 2>&1 || fail "Neovim starts headlessly"
  pass "Neovim starts headlessly"

  timeout 10 fastfetch --pipe false >/dev/null 2>&1 || fail "Fastfetch can read system information"
  pass "Fastfetch can read system information"

  git --version >/dev/null || fail "Git is installed and runnable"
  tmux -V >/dev/null || fail "Tmux is installed and runnable"
  mise --version >/dev/null || fail "Mise is installed and runnable"
  pass "core terminal tools are runnable"
}

verify_user_setup() {
  local directory

  for directory in DESKTOP DOCUMENTS DOWNLOAD PICTURES; do
    [[ -d $(xdg-user-dir "$directory") ]] || fail "XDG user directories exist" "$directory is missing"
  done
  pass "XDG user directories exist"

  [[ -e $HOME/.local/state/omarchy/current/theme ]] || fail "current theme state exists"
  [[ -e $HOME/.local/state/omarchy/current/background ]] || fail "current background state exists"
  [[ -s $HOME/.config/omarchy/shell.json ]] || fail "shell configuration exists"
  jq empty "$HOME/.config/omarchy/shell.json" || fail "shell configuration is valid JSON"
  pass "Omarchy user state and shell configuration exist"
}

for check in verify_core_packages verify_kernel_headers verify_defaults verify_services verify_runtime_tools verify_user_setup; do
  if ! ("$check"); then
    status=1
  fi
done

exit $status
