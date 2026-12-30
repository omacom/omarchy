# Terminal

The terminal is where you type commands, and in Omarchy you'll use it a lot. You start a new one using `Super + Return`.

[Foot](https://codeberg.org/dnkl/foot) is the default terminal for Omarchy. It's fast, lightweight, and compatible with even old computers. It does not, however, support native tabs or splits.

If you use [Tmux](#tmux), you may not mind, but if not, Omarchy fully supports _Alacritty_, _Ghostty_, and _Kitty_ as options as well, and supports _Witty_ in standard desktop sessions. (The current Witty build requires XWayland, so it will not open in [Tiny](50-troubleshooting.md#the-desktop-wont-start-or-the-machine-has-too-little-memory-for-it) mode; switch back to Foot or another Wayland terminal before entering Tiny.) Pick your preference under _Install > Terminal_ in the Omarchy menu. `Super + Return` will automatically point to whichever terminal you've installed that way, and you can switch between installed terminals under _Setup > Defaults > Terminal_.

## Tmux

Tmux splits one terminal into panes and windows (aka tabs), and keeps them running in a session after you close the terminal. It works the same regardless of your terminal, and even on remote hosts, so when you're SSH'ing into a server, you can use the same approach.

`Super + Alt + Return` opens Tmux in a fresh terminal. The first time, it starts a session called Work. Closing that terminal doesn't end the session, and the same hotkey drops you right back into it.

Most Tmux hotkeys start with the prefix key: press `Ctrl + Space`, let go, then press the next key. So `Ctrl + Space` then `s` shows all your active sessions.

Omarchy ships with an ergonomically-optimized Tmux configuration, which has a lot of hotkeys to learn, so keep [the cheatsheet handy](10-hotkeys.md#tmux) (`Super + Alt + K` shows it on screen).

## Tmux layout functions

Because Tmux is programmable, a single command can build a whole layout. Omarchy ships with four functions for common developer layouts. Run them inside a Tmux session. The short list is in [shell functions](28-shell-functions.md#dev-layouts).

`tdl [agent]` starts a three-way split IDE-like interface with your editor on the left, your chosen [AI agent](32-ai.md) on the right (like `c` for opencode or `cx` for Claude or `codex` for OpenAI), and then a terminal at the bottom.

The editor is whatever `$EDITOR` points to, so pick Neovim (or another terminal editor) under _Setup > Defaults > Editor_ first. Plain, the default on new installs, opens in its own window instead of the pane.

So `tdl c` would start this (or just `ic`):

![The tdl layout: editor on the left, an agent on the right, and a terminal along the bottom](images/tmux-tdl.webp)

You can also start a second agent with `tdl c cx` (opencode + claude) (or just `icx`):

![The tdl layout with two agents stacked on the right](images/tmux-tdl2.webp)

There's also `tds`, which starts a four-way square with Neovim top left, a live diff watcher top right, a terminal bottom left, and opencode bottom right. It needs Hunk from _Install > CLI_ and OpenCode from _Install > AI > CLI_.

You can also start this layout configuration for every subdirectory in the current directory using `tdlm [agent]`, then navigate using `Alt + 1/2/3/4/5/...`:

![The tdlm layout with one tmux window per project folder](images/tmux-tdlm.webp)

Finally, you can start a swarm of agents using `tsl [panes] [command]`. So `tsl 4 c` will give you a four-way grid of opencode agents:

![The tsl layout with four agents in a grid](images/tmux-tsl.webp)
