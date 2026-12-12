# Clipboard

Omarchy gives you one set of clipboard hotkeys that work (almost) everywhere, including the terminal, plus a clipboard history that holds both text and images.

| Hotkey | Function |
| ------- | ----------- |
| `Super + A` | Select all |
| `Super + C` | Copy |
| `Super + X` | Cut |
| `Super + V` | Paste |
| `Super + Ctrl + V` | Clipboard history |

Usually on Linux, you need `Ctrl + Shift + C/V` to copy'n'paste in the terminal and `Ctrl + C/V` to do it everywhere else. That's hard to get used to for anyone who hasn't been born and bred on Linux! So too is the switch from Super to Ctrl, if you're coming from the Mac. The unified hotkeys tackle both problems.

Use `Super + A`, then `Super + C` to copy everything in a focused text field or other app that supports `Ctrl + A`. In a terminal, `Ctrl + A` moves to the start of the command line instead of selecting its text.

_Note that most [coding agents](32-ai.md) will use `Ctrl + V` for pasting images, but `Super + V` for pasting text._

### Clipboard history

`Super + Ctrl + V` opens the clipboard history, which is provided by the Omarchy shell and works for both text and images.

| Key | Function |
| --- | --- |
| `Return` | Paste the entry straight into the app you were in |
| `Shift + Return` | Only copy it to the clipboard |
| `Alt + Return` | Open it |
| `Ctrl + P` | Pin or unpin it |
| `Delete` | Remove it from the history, even if it's pinned |
| `Shift + Delete` | Clear the whole history, pins included, after you confirm |

![The clipboard history listing recent copies with a preview of the selected one](images/clipboard-history.webp)

You can also search the history just by starting to type:

![The clipboard history narrowed to one entry by typing "reminder"](images/clipboard-history-search.webp)

### Pinned entries

Pin the things you paste again and again, like a snippet, an address or a screenshot, so they stay at the top of the clipboard history instead of scrolling away. Select an entry and press `Ctrl + P`, or click **Pin** beside it. Pinned entries can be text or images, still show up when you search, and survive logging out, restarting and powering off.

You can keep up to 10 pins. Press `Ctrl + P` again or click **Unpin** to free a slot. Once all 10 are in use, unpin one before pinning another: Omarchy never replaces a pin on its own.

To pin whatever is on the clipboard right now from a terminal:

```bash
omarchy clipboard pin
```

Or copy and pin text from a command in one step:

```bash
printf '%s' 'Keep this text' | omarchy clipboard pin --copy
```

Pins are kept with the rest of the history in `~/.local/state/omarchy/clipboard-history.json` (under `$XDG_STATE_HOME` if you set it). A pinned image keeps its own copy of the picture, but a pinned file link only keeps the link, so the file itself still has to exist. Anything an app marks as sensitive, like a password from a password manager, is never pinned from the clipboard, just as it never enters the history. With `--copy`, the text you pipe in is pinned no matter what is on the clipboard.
