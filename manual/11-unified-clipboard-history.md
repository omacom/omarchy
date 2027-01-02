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
| `Delete` | Remove it from the history |
| `Shift + Delete` | Clear the whole history |

![The clipboard history listing recent copies with a preview of the selected one](images/clipboard-history.webp)

You can also search the history just by starting to type:

![The clipboard history narrowed to one entry by typing "reminder"](images/clipboard-history-search.webp)

### Clipboard history settings

The entry count and age limits can be changed in `~/.config/omarchy/clipboard.json` (create the file if it does not exist):

```json
{
  "retentionDays": 0,
  "maxEntries": 500
}
```

`maxEntries` caps how many entries history keeps; `0` means unlimited. `retentionDays` removes entries older than that many days; `0` means entries never expire by age. Entries saved before capture timestamps were recorded are never removed by age. Changes take effect immediately, and a malformed settings file keeps the previous settings.
