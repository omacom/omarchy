# Unified Clipboard & History

Usually on Linux, you need `Ctrl + Shift + C/V` to copy'n'paste in the terminal and `Ctrl + C/V` to do it everywhere else. That's hard to get used to for anyone who hasn't been born and bred on Linux! So too is the switch from super to ctrl, if you're coming from the Mac.

Omarchy tackles both problems with unified clipboard hotkeys that work (almost) everywhere. They are:

| Hotkey | Command |
| ------- | ----------- |
| Super + C | Copy |
| Super + X | Cut |
| Super + V | Paste |
| Super + Ctrl + V | Clipboard history |

_Note that most agent harnesses will use `Ctrl + V` for pasting images, but `Super + V` for pasting text._

### Clipboard history

The clipboard history is provided by the Omarchy shell and works for both text and images. You trigger it by `Super + Ctrl + V`, select your entry with return, and then that'll be placed on the clipboard ready to paste on `Super + V`.

 ![clipboard-history](images/clipboard-history.webp)

You can also search the history just by starting to type:

 ![clipboard-history-search](images/clipboard-history-search.webp)

### Middle-click: the selection buffer

Linux carries a second clipboard alongside the one Super + C / Super + V uses: the *primary selection* buffer. Highlighting text anywhere puts it in that buffer with no key press at all, and a middle mouse button click pastes it — the classic X11 behavior.

Omarchy fills this buffer from selections in apps that speak the primary-selection protocol (foot, the browsers, Zed). A small `omarchy-clipboard-mirror` service also copies anything that lands on the regular clipboard into it, so text copied inside apps that only write the clipboard — pi, Electron apps — is middle-clickable too.

The buffers stay out of each other's way: Super + V / Ctrl + V keeps pasting the regular clipboard, and selecting text never overwrites it.
