# Terminal Apps

A TUI (terminal user interface) is a full-screen app that runs inside the terminal and is driven from the keyboard. Omarchy leans on them because they're fast, they follow your theme, and they work the same over SSH. These are the ones that come installed.

## Lazygit

[Lazygit](https://github.com/jesseduffield/lazygit) is a delightful alternative to something like the GitHub Desktop application, and it runs inside the terminal.

You can run it directly, by going to any directory managed by Git and running `lazygit`. Or you can run it inside [Neovim](30-neovim.md) where it can be started with `Space G G`.

You hop between the different panes using `Tab`. In the Files pane, you select files for staging using `Space`, and then you can create a new commit using `c`. You can see all the commands available using `?`.

## Btop

[Btop](https://github.com/aristocratos/btop) is a beautiful resource manager that shows memory, CPU, disk, and network usage. It also lists all active processes, and allows you to manage them.

Omarchy calls it Activity Monitor (the Task Manager, if you're coming from Windows), and you start it from the app launcher or by hitting `Super + Shift + T`. It opens as a floating window, which you can tile with `Super + T`.

## Herdr

[Herdr](https://herdr.dev) is a terminal workspace manager made for running coding [agents](32-ai.md). It gives you workspaces, tabs, and panes, and keeps them all running in a persistent session you can detach from and come back to later, much like [Tmux](25-terminal.md#tmux).

You start it (or reattach to your existing session) from the app launcher or with `Super + Ctrl + Return`. Omarchy ships a Herdr configuration that mirrors its Tmux config, so the prefix key is `Ctrl + Space` here too. You can browse all the hotkeys with `Super + Ctrl + K`.

## Fastfetch

[Fastfetch](https://github.com/fastfetch-cli/fastfetch) shows system information, like kernel version, uptime, theme, CPU, memory, and more. It's a successor to the popular neofetch tool.

Omarchy has packaged this as _System > About_ in the Omarchy menu (`Super + Space`).

## Your year in Omarchy

_System > Your Year_ draws the year so far in the terminal, in your current theme: how many days you were at the keyboard and your longest streak, a square for every day of the year, the system updates and packages you took, the screenshots and recordings you made, and the days you worked with an agent. Press `s` to turn it into a card to share. The card opens in the image viewer and lands on the clipboard, ready to paste into a post, and is kept as `~/Pictures/omarchy-2026.png`.

Everything on it is read from your own machine when you ask for it, from the package log, the names Omarchy gave your captures, the boots the journal remembers, and the agents panel. Nothing is tracked along the way or sent anywhere. From a terminal, `omarchy year` opens it in a floating window of its own, the way an update does (`omarchy year --terminal` draws it right there instead), `omarchy year 2025` shows an earlier year, `omarchy year --image` makes the card, and `omarchy year --save card.png` only saves it.

## Cliamp

[Cliamp](https://www.cliamp.stream/) is a retro terminal music player inspired by Winamp 2.x, complete with built-in radio stations for lo-fi beats. Launch it with `Super + Shift + Alt + M`, or from the Omarchy menu under _Apps_. Press `?` for the full list of keys.

## What about Wi-Fi and Bluetooth?

You won't find TUIs for Wi-Fi and Bluetooth. Those jobs belong to the panels in [the top bar](09-the-top-bar.md#the-panels). Click the Wi-Fi icon in the top bar (or hit `Super + Ctrl + N`) to see networks and connect, and click the Bluetooth icon (or hit `Super + Ctrl + B`) to pair and connect devices. See [networking](36-networking.md) for more.

## Adding your own

Any terminal program can get the full app treatment. Go to _Install > TUI_ in the Omarchy menu (`Super + Space`), give it a name, a launch command, a window style, and an icon, and it'll show up in the app launcher like any other application. You can remove it again under _Remove > TUI_.
