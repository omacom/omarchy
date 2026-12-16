#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

require_command node

tmp_dir=$(mktemp -d)
trap 'rm -rf "$tmp_dir"' EXIT

ollama_action=$(node -e '
  const fs = require("fs")
  const path = require("path")
  const menu = require(path.join(process.env.ROOT, "shell/plugins/menu/MenuModel.js"))
  const items = menu.parseMenuJsonc(fs.readFileSync(path.join(process.env.ROOT, "default/omarchy/omarchy-menu.jsonc"), "utf8"))
  process.stdout.write(items.find(item => item.id === "install.ai.cli.ollama").action)
')

mkdir -p "$tmp_dir/bin" "$tmp_dir/empty_sys"
cat >"$tmp_dir/bin/omarchy-install-app" <<'SCRIPT'
#!/bin/bash
printf '%s\n' "$2"
SCRIPT
cat >"$tmp_dir/bin/uname" <<'SCRIPT'
#!/bin/bash
printf '%s\n' "$TEST_ARCH"
SCRIPT
chmod +x "$tmp_dir/bin/omarchy-install-app" "$tmp_dir/bin/uname"

assert_ollama_package() {
  local description="$1" expected="$2" arch="${3:-x86_64}" extra_bin="${4:-}"
  local path_prefix="$tmp_dir/bin"
  [[ -n $extra_bin ]] && path_prefix="$extra_bin:$path_prefix"

  local actual
  actual=$(TEST_ARCH="$arch" PATH="$path_prefix:$ROOT/bin:/usr/bin:/bin" bash -c "$ollama_action")

  [[ $actual == "$expected" ]] ||
    fail "$description" "install.ai.cli.ollama: expected $expected, got $actual"

  pass "$description"
}

mkdir -p "$tmp_dir/nvidia" "$tmp_dir/rocm"
printf '#!/bin/bash\nexit 0\n' >"$tmp_dir/nvidia/nvidia-smi"
printf '#!/bin/bash\nexit 0\n' >"$tmp_dir/rocm/rocminfo"
chmod +x "$tmp_dir/nvidia/nvidia-smi" "$tmp_dir/rocm/rocminfo"

assert_ollama_package "Ollama installs CUDA when nvidia-smi is present" ollama-cuda x86_64 "$tmp_dir/nvidia"
assert_ollama_package "Ollama installs ROCm when rocminfo is present" ollama-rocm x86_64 "$tmp_dir/rocm"

require_platform_fixtures "Ollama cases that can reach Apple platform detection"

fake_platform "$tmp_dir/apple" aarch64-apple
OMARCHY_PROC_ROOT="$tmp_dir/apple/proc" assert_ollama_package "Ollama installs the Vulkan build on an Apple Silicon Mac" ollama-vulkan aarch64

fake_platform "$tmp_dir/qualcomm" aarch64-qualcomm
OMARCHY_PROC_ROOT="$tmp_dir/qualcomm/proc" assert_ollama_package "Ollama installs the CPU build on a Snapdragon laptop" ollama aarch64

OMARCHY_PROC_ROOT="$tmp_dir/empty_sys" assert_ollama_package "Ollama installs the CPU build on x86_64 without GPU tools" ollama x86_64
