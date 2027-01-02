# Capture and Sharing

Read this before taking screenshots or screen recordings, extracting text from
the screen, or sharing files with other machines.

## Screenshots

```bash
omarchy screenshot                            # Interactive smart-region flow
omarchy capture screenshot region             # Select a region
omarchy capture screenshot windows            # Pick a window
omarchy capture screenshot fullscreen save    # Full screen, straight to disk (no editor)
omarchy capture screenshot scroll             # Capture and stitch a scrolling region
omarchy screenshot --editor=overlay           # Opt into annotation before output
```

The first argument picks the Omasnap mode (`smart|region|windows|fullscreen|scroll`). By default, a capture saves to disk, copies to the clipboard, and shows a notification with the shot's thumbnail and Open and Edit buttons. Use its Edit button to annotate, or pass `--editor=overlay` or `--editor=window` to edit before output. A second argument of `copy` or `save` sends the screenshot straight to that destination. Saved screenshots land in `~/Pictures/Screenshots` by default (override with `OMASNAP_SCREENSHOT_DIR`; the legacy `OMARCHY_SCREENSHOT_DIR` is also honored by the Omarchy command). Set `[output] autosave = false` in `~/.config/omasnap/omasnap.conf` to disable automatic saving; captures are then only copied and shown in a 10-second preview.

## Screen Recording

```bash
omarchy screenrecord --fullscreen             # Start recording the full screen
# ...exercise whatever you want on film...
omarchy screenrecord --stop-recording         # Stop; prints the saved path
```

Optional flags: `--with-desktop-audio`, `--with-microphone-audio`,
`--with-webcam` (plus `--webcam-device=` and `--webcam-size=`), and
`--resolution=<size>`. Without `--fullscreen` a region picker opens first.
Recordings land in the configured Videos directory (override with
`OMARCHY_SCREENRECORD_DIR`). Resize a live webcam overlay with
`omarchy capture webcam resize <smaller|larger|reset|small|medium|large>`.
Recording uses gpu-screen-recorder's hardware encoder (NVENC on NVIDIA, VAAPI
on AMD/Intel) by default, with a silent CPU fallback. To control the encoder or
codec, set an environment variable; the defaults keep gpu-screen-recorder's own
behaviour, so nothing needs setting on a working GPU.

- `OMARCHY_SCREENRECORD_ENCODER=auto|gpu|cpu` — `auto` (default) keeps the
  automatic CPU fallback for AMD Polaris; `gpu` forces the GPU encoder (NVENC)
  and skips the wf-recorder fallback; `cpu` forces software encoding.
- `OMARCHY_SCREENRECORD_CODEC=auto|h264|hevc|av1|vp9` — `auto` (default)
  lets gpu-screen-recorder pick the codec.
- `OMARCHY_SCREENRECORD_FALLBACK_CPU=yes|no` — `yes` (default) silently drops
  to software encoding when the GPU encoder is unavailable; `no` fails instead
  and does not drop to wf-recorder.
  A GPU encoder can be unavailable when the installed ffmpeg and the NVIDIA
  driver expose mismatched NVENC API versions, in which case a gpu-screen-recorder
  flatpak or AppImage (bundled ffmpeg) restores hardware encoding.

Set these in `~/.config/environment.d/*.conf` to make them persist.

If recording fails to start, rerun with `OMARCHY_SCREENRECORD_DEBUG=true` to
collect a log at `$XDG_RUNTIME_DIR/omarchy-screenrecord.log` (or `${XDG_STATE_HOME:-$HOME/.local/state}/omarchy/omarchy-screenrecord.log` without a session runtime directory) worth attaching to a bug
report.

## Text Capture (OCR)

```bash
omarchy capture text    # Select a region; extracted text goes to the clipboard
omarchy capture qr      # Select a QR code; its contents go to the clipboard
```

## Sharing Files

```bash
omarchy share clipboard               # Share the clipboard via LocalSend
omarchy share file <path...>          # Share files with nearby devices
omarchy share folder <path>           # Share a folder

omarchy tailscale send <machine> [file...]    # Taildrop to a tailnet machine (picker without files)
omarchy tailscale receive [--once] [directory]  # Save incoming Taildrop files
```

## Media Transcoding, Upscaling and Transcribing

Shrink large captures before sharing them, or upscale images and transcribe audio and video using local models (`omarchy models use best upscale` and `omarchy models use best voice` set them up):

```bash
omarchy media transcode [input] [format] [resolution]   # Re-encode pictures/videos for sharing (alias: omarchy transcode)
omarchy media upscale photo.png --5k                    # Upscale an image to 5K (alias: omarchy upscale)
omarchy media upscale *.jpg --5k --in-place             # Batch-upscale images in place
omarchy media transcribe meeting.m4a                    # Print what's said in audio or video (alias: omarchy transcribe)
omarchy media transcribe talk.mp4 -o talk.srt           # Make subtitles
omarchy media ascii logo.svg logo.txt                   # Render an image as ASCII/Unicode art
```
