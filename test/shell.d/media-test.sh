#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

run_node_test <<'JS'
const media = requireFromRoot('shell/plugins/services/media/MediaModel.js')

// Chrome blanks its metadata for a moment while skipping: the skip OSD must wait
// for the next title instead of naming the player.
const before = media.trackSignature({ trackTitle: 'Satin', trackArtist: 'Silje' })
assert(!media.trackChanged(before, { identity: 'Chrome' }), 'media skip ignores blank metadata mid-skip')
assert(media.trackChanged(before, { trackTitle: 'Next', trackArtist: 'Other', identity: 'Chrome' }), 'media skip accepts the next titled track')
JS
