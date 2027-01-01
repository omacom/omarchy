# Text Extraction & Dictation

Two ways to get text without typing it: pull it out of anything on screen, or speak it.

### Text Extraction

Hit `Super + Ctrl + Print Screen` to select a region on the screen for text extraction. Tesseract, an open source OCR (text recognition) engine, will then quickly convert that selection into text and place it on the clipboard. Then you just hit `Super + V` to paste. It's also under _Trigger > Capture_ in the Omarchy menu, with the rest of the [capture tools](14-screenshots-recording.md).

This is very helpful for grabbing addresses out of image footers or phone numbers embedded in website headlines.

![A notification confirming that text from the selection was copied to the clipboard](images/text-extraction.webp)

### Dictation

Hold down `Right Alt` and talk, and the dictated text appears in the focused input area. Or press `Alt + Space` to start dictating and again to stop.

Two dictation backends (the programs that do the transcribing) are supported, and the same hotkeys work with both. Choose one through _Setup > Dictation > Engine_ in the Omarchy menu. Selecting a backend installs it if needed and makes it the default for dictation.

| Backend | How it works | Settings |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | The default on fresh installs in every other language, where pressing `Alt + Space` for the first time installs it (a 65MB download). Uses cloud processing without offline model downloads | Its own settings window, where you choose cloud or local processing. It's kept up to date by `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | The default on fresh installs in Arabic, Chinese, Dutch, English, French, German, Greek, Italian, Japanese, Korean, Polish, Portuguese, Spanish and Vietnamese, and it hears by itself which of them you speak. Runs entirely on your machine, with no account or background service. A 430MB download, plus about 440MB on Intel Panther Lake, where it runs on the NPU. Also takes out "um"s and false starts | Nothing to set up. It types all at once when you stop, or as you speak with _Setup > Dictation > Live_. Names in the window you dictate into come out right, as it reads the window while you talk, without storing or sending anything. List other names and terms it gets wrong under _Setup > Dictation > Words_, one to a line. While it listens, music and videos pause, a microphone icon shows in the top bar and a glow follows your voice along the bottom of the window |

Run `omarchy default dictation` to see which one is selected.

A few things to know about the keys:

- `Right Alt` also starts dictation when used together with another modifier, so use `Left Alt` for hotkeys that need Alt.
- On keyboard layouts where `Right Alt` is AltGr, including when such a layout is one you switch to, hold it on its own for a moment to dictate. AltGr pressed together with another key still types its character.
- Selecting Superwhisper disables its own hold hotkey and sets its own toggle to `Ctrl + Alt + Space`, keeping it separate from Omarchy's recording keys. Superwhisper requires at least one recording hotkey of its own, and its cancellation hotkey stays available. No Superwhisper configuration is needed in `~/.config/hypr/`.
- If you set up dictation before `Alt + Space` became the default, you may still have `F9` for push-to-talk or `Super + Ctrl + X` to toggle dictation. The agents panel also uses `Super + Ctrl + X`. To free those keys for apps and the panel, remove any legacy dictation bindings under _Setup > Keyboard > Keybindings_.

For your own hotkeys and scripts, use `omarchy dictation start`, `omarchy dictation stop`, and `omarchy dictation toggle`. The selected backend handles the recording and transcription.

### Checking the microphone before you speak

If your laptop has a microphone privacy switch, the built-in mic can be disconnected even when the sound settings say it's on. To warn you before you start talking, put an executable at `~/.config/omarchy/dictation-check`. It runs on `start`, before either backend starts recording. Exit with zero to record, or show a notification with `omarchy notification send` and exit with a nonzero status to skip this press and its matching `stop`. Keep the check quick: it times out after one second.

The check never runs on release or on `Alt + Space` (`toggle`), since either could be stopping a recording. Remove the executable to go back to the usual behavior.

### Adding another backend

Additional backends can integrate without changing Omarchy:

- Provide an executable named `omarchy-dictation-<backend>` on `PATH` that accepts `start`, `stop`, and `toggle` and returns promptly, with a nonzero status on failure. `stop` must succeed when the provider is idle or unavailable.
- Provide `omarchy-install-dictation-<backend>` for setup; `omarchy default dictation <backend>` launches it. It configures the provider and calls `omarchy-dictation-use <backend>` after successful setup, which stops the previous backend and saves the selection.
- Backend names use lowercase letters, digits, and hyphens.
- Add a menu entry under `setup.dictation.engine` through an Omarchy menu extension to call that selector.
- Optional desktop integration can live in `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
