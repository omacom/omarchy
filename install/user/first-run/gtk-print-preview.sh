#!/bin/bash

# GTK's print preview looked for papers-previewer, falling back to evince, and
# does not use the default PDF handler; the switch from Papers to Omadoc removes
# both. Point the preview at the Omadoc wrapper (GTK substitutes %f with the
# document to preview, and the wrapper unlinks the temp file on exit) unless the
# user already chose a command.

set -euo pipefail

if omarchy-cmd-present omadoc; then
  for version in gtk-3.0 gtk-4.0; do
    if [[ -z $(omarchy-gtk-settings get "$version" gtk-print-preview-command) ]]; then
      omarchy-gtk-settings "$version" "gtk-print-preview-command=omarchy-print-preview %f"
    fi
  done
fi
