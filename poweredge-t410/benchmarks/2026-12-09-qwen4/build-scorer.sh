#!/bin/bash
# Build only the HellaSwag client. Link to the stock runner libraries.
set -euo pipefail
work=$(realpath "$1")
bin="$work/llama-b12977"
report=$(dirname "$(realpath "$0")")
src=$(mktemp -d)
trap 'rm -rf -- "$src"' EXIT
tar -xf "$work/llama.cpp-b12977.tar.gz" --strip-components=1 -C "$src"
patch -d "$src" -p1 < "$report/hellaswag.patch"
g++ -std=c++17 -O2 -pthread -I"$src/include" -I"$src/common" -I"$src/ggml/include" \
  -I"$src/vendor" "$src/tools/perplexity/perplexity.cpp" "$src/tools/perplexity/main.cpp" \
  -L"$bin" -Wl,-rpath-link,"$bin" -lllama-common -lllama -lggml -lggml-base \
  -o "$work/hellaswag-b12977"
