#!/bin/bash

# Answer providers in the real menu: a menu clone that also ships answers asks
# its own, and a plugin's question never shows the calculation placeholder.

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

require_quickshell "menu answers"

run_qml_fixture menu-answers "a menu asks its own answer provider, and a plugin's question has a neutral placeholder" \
  Ui Commons services plugins
