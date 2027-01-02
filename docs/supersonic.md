# Supersonic bar widget

`omarchy.supersonic` is an optional bar widget for an already-running Supersonic 0.22.1. It provides now-playing metadata, exact-track timing and basic playback controls using Supersonic's local UNIX HTTP IPC. It does not install or launch the app, read server configuration or credentials, replace the global MPRIS service, or redirect global media shortcuts.

## Display and controls

The horizontal label is `Artist | "Song" | Album [CurrentTrack/TotalAlbumTracks] | AlbumYear | [CurrentTime/TrackTime]`, for example `Artist | "Song" | Album [3/12] | 2001 | [1:01/3:37]`. Titles and all other metadata are plain text, including embedded quotes and markup-like characters. Times use `m:ss` or `h:mm:ss`; unknown or mismatched timing is `[--:--/--:--]` rather than another player's or previous track's duration.

Times, track numbers, album totals and years use the digits of the shell language, including leading zeros. Digits in artist names, song titles and album names stay as supplied by the player.

The glyph indicates the **observed current state**, not the action the next click will perform: play while playing, pause while paused, and a neutral media glyph when the state is unavailable. Left-click toggles playback. Middle-click advances, and scrolling selects previous/next. There is no Supersonic right-click handler, library popup, search field, or selected-song/album playback API.

An unavailable/closed app hides the widget and its layout space; the widget returns when the app opens its socket again. An available but idle app remains visible for playback controls. Labels use natural width up to 1000 theme units by default, additionally capped to 60% of a horizontal bar's window width; `maxLabelWidth` accepts 120–1600. Vertical bars show only the state glyph and tooltip.

Track numbers come from current-track metadata. The album total comes from a bounded album-name lookup with a unique exact album-ID match, never queue length; counts are cached for the current album and missing values display `?`. Switching albums clears the count and ignores late replies. The current-track endpoint lacks a year; a bounded title lookup supplies a year only for a unique exact track-ID match within the first 40 returned rows, otherwise displaying **Year unknown**. This metadata-only lookup remains; interactive library browsing and search were removed. Transport replies acknowledge a request, not successful audible playback.

## Optional placement

The manifest is automatically available in the native Media widget catalog. No default layout or existing user plugin is changed by adding this source.

After this checkout has been reviewed and deployed through the usual source-development workflow, place it with `omarchy bar put omarchy.supersonic --section center`. Remove it with `omarchy plugin disable omarchy.supersonic`. Placement is a live desktop configuration action, separate from building/testing the source.

This ports the existing A La Carchy widget into the canonical Omarchy source tree. Its previous deployment identity, `alacarchy.supersonic`, is not silently renamed or overwritten. Do not place both copies on the same bar when migrating. A La Carchy staging/configurator code is not required for this native widget.

## Transport boundaries

The helper uses only the same-user, non-symlink `$XDG_RUNTIME_DIR/supersonic.sock` and validates Linux `SO_PEERCRED` after connecting. It rejects writable/foreign runtime directories, unfamiliar socket types and invalid input. Only status, timing, current-album count lookup, exact-track year lookup, play/pause, next and previous operations are accepted. Removed library-search and play-selected operations are refused before contacting the socket. Metadata queries are URL-encoded, and QML sends private arguments as JSON on stdin rather than shell interpolation or command arguments. There is no TCP, proxy, credential-store access or fallback runtime directory.

Requests have a two-second deadline, a 512 KiB response cap and an 8 KiB input cap. QML allows one request at a time per category: status, timing, album lookup, year lookup or playback control. Different categories can run concurrently. Each helper has a 3.5-second watchdog. Metadata and year-lookup rows are capped; no library result list is retained or displayed.

## Updates across displays

All bar instances share one service, including metadata lookups and the in-flight transport request. The first widget starts one `inotifywait` watch for the socket name and an initial status check. While the socket is absent there is no periodic status check. The last widget stops the watch. `inotify-tools` is already in the Omarchy base package set.

Socket changes, Supersonic MPRIS events and transport completions trigger refreshes. Bursts are combined, and a change during a request queues a fresh read. An open IPC-only player has no MPRIS events, so the service checks its status every ten seconds. It also retries transient IPC errors at this interval.

If a year or album lookup times out or the helper or server fails, the widget retries that lookup once after ten seconds. Supersonic 0.22.1 reports search errors as HTTP 500 with an error string. These get one retry even if the message describes denied access. A direct HTTP 401 or 403 from the socket or a completed search with no unique exact match gets no retry. A different song or album can be looked up immediately.

Timing starts from a typed, read-only D-Bus `GetAll` snapshot of exactly `org.mpris.MediaPlayer2.Supersonic`, matched to the IPC track with Supersonic's UTF-8/base32 track-ID contract. The call disables D-Bus service auto-start. A missing player or mismatched ID leaves timing unknown. Each request captures a generation that changes on track-ID changes or loss/reappearance, rejecting stale A-B-A replies while retaining requests across same-ID metadata refreshes. During playback one shared display timer advances a verified position using elapsed time, without starting a helper each second. Pausing stops that timer. If a player omits a seek or track-change signal, the next refresh corrects the display.

## Verification

Run `bash test/shell.d/supersonic-test.sh`. It verifies native manifest/catalog invariants, refusal of removed operations without socket calls, private UNIX mock-server transport cases, and real offscreen Quickshell metadata, timing, visibility, playback-request and state-glyph behavior. Two widgets exercise socket arrival after an absent interval, shared lookups, competing transport requests and local time advancement. Fixtures use this checkout's Ui/Commons, disposable HOME/runtime/config roots, mocked timing sources and no live app, desktop bus or credentials. Quickshell-unavailable coverage is explicitly skipped.

Headless fixture proof is not live desktop acceptance. Before activating a deployment, verify the actual bar's title quotes, bracketed timing, observed-state glyph, narrow/vertical layout and disappearance/reappearance with the running app. Do not interrupt real playback merely to exercise a fixture. Keep source development, user-plugin deployment and activation separate.
