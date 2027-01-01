# Private dictation turns

`omarchy-dictation-capture` is a foreground interface for a caller editing a draft. It has no default binding, background service or fallback. **Capture is disabled in this revision.** Current Omawake lacks the restart guarantee below. Direct Dictate starts and Superwhisper's native shortcuts also bypass the shared lock. Upgrading Omawake alone cannot enable capture. Only isolated tests simulate cooperating providers.

## Caller

Use a new process with private pipes for each request. Limit stdout to 64 KiB and reject malformed, extra or out-of-order output. Each record is one LF-terminated JSON object.

1. Run `omarchy-dictation-capture --capabilities` without opening audio. Exit 0 and `{"version":1,"exclusive":true,"local":true,"listeners":["dictation","voice","wake"]}` indicate support. No lease is granted. An unsupported installation reports `exclusive: false` and an empty list.
2. On an explicit request, run `omarchy-dictation-capture --turn ID` as a direct child with a fresh random ID of 16–64 ASCII letters, digits, underscores or hyphens. Wait up to five seconds for `{"version":1,"turn":"ID","state":"recording","exclusive":true,"listeners":["dictation","voice","wake"]}`. This follows the first PCM samples.
3. Write `finish\n` once before 30 seconds and keep stdin open. Wait up to 60 seconds for the same fields with `state` set to `final` and one additional `text` string. Empty text means no speech. Accept only normal exit 0 and a matching, still-valid draft. Dictate can silently truncate a long transcript, so keep it editable and require a separate Send.
4. On cancellation, lock, loss of focus or changed privacy state, invalidate the turn immediately, close stdin, terminate and reap the child. Discard all results for that turn. Never retry automatically.

## Ownership

All participants must use the same private `XDG_RUNTIME_DIR`. Keep the inode of `omarchy-microphone.lock` in place for the entire login session. Ordinary listeners take nonblocking shared `flock` locks before opening audio and retain them through their last use, including in helpers that could outlive their launcher. This preserves the usual behavior between ordinary clients. A private turn takes an exclusive nonblocking lock and never queues.

The private process also locks Voice's `session.lock`, the dictation backend selection and Dictate's `dictate.turn` delivery lock. It requires the selected local Dictate backend and checks for an older recording after excluding new shortcut starts. Dictate's own `dictate.lock` contains a PID used for signalling and belongs solely to Dictate. Replacing a watched lock or wake socket aborts the turn. These locks cover cooperating desktop clients. They cannot exclude unrelated applications.

### Required dictation support

Before enabling this interface, require evidence that every native Dictate start and toggle honors the shared lock through final delivery. Switching the selected adapter stops an active Superwhisper recording but leaves its native shortcuts available. Those paths, including service restarts and any prewarmed microphone, must also cooperate or be reliably disabled for the entire turn. An idle snapshot, a selected backend or a missing process cannot establish this. Until provider support can be verified at runtime, the command refuses even a direct turn request before contacting any listener.

### Required wake support

The packaged `/usr/bin/omawake` must provide its same-user control socket at `$XDG_RUNTIME_DIR/omawake/control.sock`. Both protocol 1 `status` and `hold_pause` must echo the fresh request ID in a state reply with `details.capture_lock` equal to `omarchy-microphone.lock`. Advertise this field only when every capture path, including daemon startup, restart, resume and microphone tests, takes the shared lock before opening audio and retains it until release. A failed lock attempt must never start a recorder.

Acknowledge `hold_pause` with `state: "paused"` only after closing audio and releasing the shared lock. Keep the connection open and silent until the client disconnects. The private process then takes the exclusive lock and watches the connection through transcription. A lost hold aborts the turn. A restarting listener still cannot enter while the recorder or transcriber is exiting. The client never starts, stops or resumes a wake service.

### Local engine

The foreground process runs only packaged `pw-record` and `dictate file /dev/stdin` for audio. It passes 16 kHz mono S16_LE PCM through anonymous memory, disables live fragments and window OCR, and accepts one clean line from Dictate. Both children inherit the locks and receive a Linux parent-death signal. These programs must stay in the foreground and must not delegate recording or transcription to detached workers.
