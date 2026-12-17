#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

require_command node
require_command stat

tmp_dir=$(mktemp -d)
trap 'rm -rf "$tmp_dir"' EXIT

ollama_action=$(node -e '
  const fs = require("fs")
  const path = require("path")
  const menu = require(path.join(process.env.ROOT, "shell/plugins/menu/MenuModel.js"))
  const items = menu.parseMenuJsonc(fs.readFileSync(path.join(process.env.ROOT, "default/omarchy/omarchy-menu.jsonc"), "utf8"))
  process.stdout.write(items.find(item => item.id === "install.ai.cli.ollama").action)
')

mkdir -p "$tmp_dir/bin" "$tmp_dir/sys"
ln -s "$(type -P stat)" "$tmp_dir/sys/stat"
cat >"$tmp_dir/bin/omarchy-install-app" <<'SCRIPT'
#!/bin/bash
printf '%s\n' "$2"
SCRIPT
chmod +x "$tmp_dir/bin/omarchy-install-app"

assert_ollama_package() {
  local description="$1" expected="$2" extra_bin="${3:-}"
  local path_prefix="$tmp_dir/bin"
  [[ -n $extra_bin ]] && path_prefix="$extra_bin:$path_prefix"

  local actual
  actual=$(PATH="$path_prefix:$ROOT/bin:$tmp_dir/sys" /bin/bash -c "$ollama_action") ||
    fail "$description" "install.ai.cli.ollama exited non-zero"

  [[ $actual == "$expected" ]] ||
    fail "$description" "install.ai.cli.ollama: expected $expected, got $actual"

  pass "$description"
}

assert_platform_package() {
  local platform="$1" expected="$2" description="$3"

  fake_platform "$tmp_dir/$platform" "$platform"
  OMARCHY_PROC_ROOT="$tmp_dir/$platform/proc" \
    assert_ollama_package "$description" "$expected" "$tmp_dir/$platform/bin"
}

mkdir -p "$tmp_dir/nvidia" "$tmp_dir/rocm"
printf '#!/bin/bash\nexit 0\n' >"$tmp_dir/nvidia/nvidia-smi"
printf '#!/bin/bash\nexit 0\n' >"$tmp_dir/rocm/rocminfo"
chmod +x "$tmp_dir/nvidia/nvidia-smi" "$tmp_dir/rocm/rocminfo"

assert_ollama_package "Ollama installs CUDA when nvidia-smi is present" ollama-cuda "$tmp_dir/nvidia"
assert_ollama_package "Ollama installs ROCm when rocminfo is present" ollama-rocm "$tmp_dir/rocm"

require_platform_fixtures "Ollama cases that can reach Apple platform detection"

assert_platform_package aarch64-apple ollama-vulkan "Ollama installs the Vulkan build on an Apple Silicon Mac"
assert_platform_package aarch64-qualcomm ollama "Ollama installs the CPU build on a Snapdragon laptop"
assert_platform_package x86 ollama "Ollama installs the CPU build on x86_64 without GPU tools"
