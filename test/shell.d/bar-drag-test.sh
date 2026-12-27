#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

require_quickshell "bar drag test"

# The bar syncs the compositor's blur to its background as it starts.
qml_fixture_scratch
printf '#!/bin/bash\nexit 0\n' >"$QML_FIXTURE_TMP/bin/omarchy-bar"
chmod +x "$QML_FIXTURE_TMP/bin/omarchy-bar"

run_qml_fixture bar-drag "dragged widgets land where dropped, as the instances dragged" Ui Commons
# Hundreds of rapid surface remaps recreate EGL contexts fast enough to exhaust
# Mesa iris's IRIS_MEMZONE_BINDER (~1 GiB) and hit an unchecked NULL dereference
# in iris_binder.c (binder_realloc -> iris_bo_map). Software GL still exercises
# the threaded QSGRenderThread and Wayland EGL/layer-shell reanchoring path.
LIBGL_ALWAYS_SOFTWARE=1 run_qml_fixture bar-position "moving the bar across edges while rendering reanchors without Wayland errors" Ui Commons
