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
| `Return` | Paste the entry, or pin or delete it when that button is selected |
| `Shift + Return` | Only copy it to the clipboard |
| `Alt + Return` | Open it |
| `Tab` / `Shift + Tab` | Move between the entry, its pin, and delete |
| `Delete` | Remove it from the history |
| `Shift + Delete` | Clear the whole history (pinned entries are kept) |

Pinned entries stay at the top of the list, are never pushed out by new copies, and survive clearing the history. A filled pin stays on a pinned entry. The outline pin and delete show on the highlighted row; Tab moves onto them, and Return uses the one that is selected.

![The clipboard history listing recent copies with a preview of the selected one](images/clipboard-history.webp)

You can also search the history just by starting to type:

![The clipboard history narrowed to one entry by typing "reminder"](images/clipboard-history-search.webp)
