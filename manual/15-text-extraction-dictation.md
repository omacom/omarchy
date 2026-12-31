# Text Extraction & Dictation

Two ways to get text without typing it: pull it out of anything on screen, or speak it.

### Text Extraction

Hit `Super + Ctrl + Print Screen` to select a region on the screen for text extraction. Tesseract, an open source OCR (text recognition) engine, will then quickly convert that selection into text and place it on the clipboard. Then you just hit `Super + V` to paste. It's also under _Trigger > Capture_ in the Omarchy menu, with the rest of the [capture tools](14-screenshots-recording.md).

This is very helpful for grabbing addresses out of image footers or phone numbers embedded in website headlines.

![A notification confirming that text from the selection was copied to the clipboard](images/text-extraction.webp)

### Dictation

Hold down `Right Alt` and talk, and the dictated text appears in the focused input area. Or press `Alt + Space` to start dictating and again to stop.

Four dictation backends (the programs that do the transcribing) are supported, and the same hotkeys work with every one. Choose one through _Setup > Dictation > Engine_ in the Omarchy menu. Selecting a backend installs it if needed and makes it the default for dictation.

| Backend | How it works | Settings |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | The default on fresh installs in every other language, where pressing `Alt + Space` for the first time installs it (a 65MB download). Uses cloud processing without offline model downloads | Its own settings window, where you choose cloud or local processing. It's kept up to date by `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | The default on fresh installs in Arabic, Chinese, Dutch, English, French, German, Greek, Italian, Japanese, Korean, Polish, Portuguese, Spanish and Vietnamese, and it hears by itself which of them you speak. Runs entirely on your machine, with no account or background service. A 430MB download, plus about 440MB on Intel Panther Lake, where it runs on the NPU. Also takes out "um"s and false starts | Nothing to set up. It types all at once when you stop, or as you speak with _Setup > Dictation > Live_. Names in the window you dictate into come out right, as it reads the window while you talk, without storing or sending anything. List other names and terms it gets wrong under _Setup > Dictation > Words_, one to a line. While it listens, music and videos pause, a microphone icon shows in the top bar and a glow follows your voice along the bottom of the window |
| [Voxtype](https://voxtype.io/) | Runs on your machine. Loads a base English model that takes up 150MB | Change the model with `voxtype setup model`, and other settings in `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Runs on your machine. Downloads its speech model during setup and runs as the `hex.service` user service | Open its window from the tray icon in the top bar or by running `hex` to change the model and other settings |

Run `omarchy default dictation` to see which one is selected.

A few things to know about the keys:

- `Right Alt` also starts dictation when used together with another modifier, so use `Left Alt` for hotkeys that need Alt.
- On keyboard layouts where `Right Alt` is AltGr, including when such a layout is one you switch to, hold it on its own for a moment to dictate. AltGr pressed together with another key still types its character.
- Selecting Superwhisper disables its own hold hotkey and sets its own toggle to `Ctrl + Alt + Space`, keeping it separate from Omarchy's recording keys. Superwhisper requires at least one recording hotkey of its own, and its cancellation hotkey stays available. No Superwhisper configuration is needed in `~/.config/hypr/`.
- If you set up dictation before `Alt + Space` became the default, you may still have `F9` for push-to-talk or `Super + Ctrl + X` to toggle dictation. The agents panel also uses `Super + Ctrl + X`. To free those keys for apps and the panel, remove any legacy dictation bindings under _Setup > Keyboard > Keybindings_.

For your own hotkeys and scripts, use `omarchy dictation start`, `omarchy dictation stop`, and `omarchy dictation toggle`. The selected backend handles the recording and transcription.

If you already have audio, `omarchy dictation transcribe < clip.pcm` reads up to 30 seconds of raw 16 kHz mono PCM (signed 16-bit little-endian) from standard input. It always uses the locally installed Omarchy Dictation, regardless of the selected backend. It never opens the microphone, reads the focused window, types, or touches the clipboard.

Close the input to finish the clip. The command prints one line of text on success. Silence or a reported error gives a nonzero exit status and no text on standard output. If the model reaches its output limit, it can cut the text short without reporting an error.

### Adding another backend

Additional backends can integrate without changing Omarchy:

- Provide an executable named `omarchy-dictation-<backend>` on `PATH` that accepts `start`, `stop`, and `toggle` and returns promptly, with a nonzero status on failure. `stop` must succeed when the provider is idle or unavailable.
- Provide `omarchy-install-dictation-<backend>` for setup; `omarchy default dictation <backend>` launches it. It configures the provider and calls `omarchy-dictation-use <backend>` after successful setup, which stops the previous backend and saves the selection.
- Backend names use lowercase letters, digits, and hyphens.
- Add a menu entry under `setup.dictation.engine` through an Omarchy menu extension to call that selector.
- Optional desktop integration can live in `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
