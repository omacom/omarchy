# Windows & Workspaces

Omarchy is a tiling desktop: windows arrange themselves to fill the screen instead of overlapping, and you move between them, and between workspaces (virtual desktops), from the keyboard. Everything in Omarchy happens via the keyboard. _EVERYTHING!_

The quickest way to learn it is to let Omi show you: pick _Learn > Tour with Omi_ in the Omarchy menu, or click the notification you get on a new install. She opens a few apps, moves them around, and then has you try the hotkeys yourself. It takes a couple of minutes, turns your sound on if it's muted, and stops with `Super + D`.

When the system first starts, you get an empty workspace with the top bar and the dock, and you can click an app in the dock or the Omarchy logo in the top bar. But the fast way is to hit `Super + Space` to reveal the Omarchy menu, and from here you can do just about everything.

![An empty workspace with the top bar above and the dock of pinned apps below](images/navigation-dock.webp)

But the Omarchy menu is not even intended to be the main way to operate the system most of the time. You can get faster than that! All the most important apps are bound directly to individual hotkeys. You start the terminal with `Super + Return` and a browser with `Super + Shift + Return`. Try doing one after the other, and you'll see the magic of Hyprland's tiling in action:

![A browser and a terminal tiled side by side](images/navigation-browser-terminal.webp)

You can then hit `Super + J` to stack them on top of each other instead of side by side:

![The browser stacked on top of the terminal](images/navigation-stacked.webp)

Hit `Super + J` again to return them to their side-by-side positions. Then try `Super + Shift + Arrow Right` while in the browser to swap the windows.

Now try `Super + Shift + T` to start the Activity Monitor. That will appear as a floating window, with a titlebar to drag it by and buttons to minimize, maximize, tile, and close it. Every floating window gets one, wherever it is. You can tile it using its tile button or `Super + T` (and hit that again to make it floating again, since a tiled window has no titlebar). Now press `Super + Shift + F` to open the file manager. You'll have a neat four-way setup:

![Four tiled windows: browser, terminal, activity monitor, and file manager](images/navigation-fourway-tiling.webp)

### Moving around

These are the hotkeys you'll use all day. The full list is in [hotkeys](10-hotkeys.md), and `Super + K` shows it on screen.

| Hotkey | Function |
| --- | --- |
| `Super + Arrow` | Move focus to the window in that direction. The cursor moves to the center of it, and at the edge of a screen, focus carries on to the monitor on that side |
| `Super + Shift + Arrow` | Swap the window with the one in that direction |
| `Super + 2` | Go to the second workspace |
| `Super + Shift + 2` | Move the focused window to the second workspace (`Super + Shift + 1` moves it back) |
| `Super + Shift + Alt + 2` | Move the focused window to the second workspace without switching to it |
| `Super + W` or `Super + Q` | Close the window |
| `Ctrl + Alt + Delete` | Close all windows |
| `Super + F` | Full screen |
| `Super + Alt + F` | Full width, keeping the top bar |
| `Super + Ctrl + F` | Full screen within the window (good for YouTube!) |

If you hold down `Super` and use the mouse to click on a window, you'll be able to rearrange where it sits. If you hold `Super` and use the right button on the mouse, you can freely resize the window.

### More than one monitor

With more than one monitor, every monitor has workspaces 1 through 10 of its own, and each monitor's top bar shows its own workspaces and the one it's showing.

- `Super + 2` goes to the second workspace of the monitor you're on.
- `Super + Tab` cycles through the workspaces on the monitor you're on.
- `Super + Shift + Ctrl + Arrows` moves the window you're on to the monitor in that direction, onto the workspace it's showing.
- `Super + Shift + Alt + Arrows` moves the workspace you're on over to the monitor in that direction, where it takes the same number if it's free.

A monitor keeps its workspaces when you unplug it: they join another screen's, numbered after the ones it already has, and go back under their old numbers when the monitor returns.

### Dwindle vs scrolling layout

Omarchy's default layout is called dwindle. It keeps all the windows you open on a single workspace visible at all times, even if it has to shrink them down.

![The dwindle layout with three windows sharing one workspace](images/navigation-dwindle-layout.webp)

But you can also choose to turn a workspace into the scrolling layout where windows are lined up side-by-side, beyond the visible edge of the display. Or you can make it floating, where windows overlap freely and you place them yourself.

![The scrolling layout with two full-height windows and a notice that the workspace layout is set to scrolling](images/navigation-scrolling-layout.webp)

Pressing `Super + L` turns a single workspace floating, pressing it again turns it scrolling, and a third press returns it to dwindle. `Super + Alt + L` goes through them the other way.

The top bar marks the workspace you're on with its layout: a square for dwindle, a triangle for floating, and a circle for scrolling. Clicking that mark cycles the layout too, and so does the display key on laptops that have one.

The choice is per workspace, and it sticks. So you can keep workspace 1 on dwindle for browsing and workspace 2 on scrolling for code, and they'll come back that way after a restart.

A window that floats anyway (one you popped out with `Super + T`, or an app that always opens floating) keeps floating when the workspace goes back to tiling.

### The default layout

New workspaces, and any you haven't given a layout of their own with `Super + L`, use the default layout. Pick it under _Appearance > Workspace Layout_: Tiling, Floating, or Scrolling. `omarchy hyprland workspace layout default scrolling` sets it from a terminal.

Changing the default resets every workspace without windows to it, while one with windows on it keeps the layout it has. A window minimized to the dock still counts as a window on the workspace it left.

### Floating workspaces

A floating workspace works like a traditional desktop: windows overlap, and you move and size them yourself. Each window gets a titlebar in your theme's colors, with buttons to minimize, maximize, tile, and close.

![A floating workspace with overlapping windows, each with a titlebar and minimize, maximize, tile, and close buttons](images/navigation-floating-workspace.webp)

- Click a window to bring it forward.
- Resize it from any edge or corner.
- Double-click a titlebar to maximize the window while keeping the top bar in view, and again to get its old size back.
- `Super + M` minimizes the focused window too. A minimized window waits in the dock; click its app to bring it back.

Chrome and other Chromium-based browsers get the same titlebar, because Omarchy sets them to use the system title bar. A browser you've switched back to its own frame skips the titlebar and uses its own header instead; `Super + Alt + F` maximizes it, and `Super + M` minimizes it.

### Snapping windows

Turn on _Appearance > Windows > Window Snapping_ to have floating windows snap into place, the way they do on Windows and KDE.

- Drag a window to a side edge and it snaps to that half. Near a corner it takes that quarter, and at the top edge it maximizes. An outline shows where it will land before you let go.
- On an edge shared with another monitor, rest a moment before it snaps, so you can still drag across.
- Drag a snapped window away and it gets back the size it had before.
- On a floating workspace, `Super + Arrow` snaps the window instead of moving focus: to that half, then to a quarter (`Super + Left`, then `Super + Up` is the top-left corner). Toward the edge the window is already against it maximizes, and `Super + Left/Right` on a maximized window gives that half again. There is no top or bottom half, so `Super + Up/Down` on a window that isn't on either side still moves focus. On tiling and scrolling workspaces, and with Window Snapping off, `Super + Arrow` moves focus as always.
- A `Super + Arrow` you have bound to something of your own in `~/.config/hypr/bindings.lua` stays yours. To snap with other keys, bind them there: `o.bind("SUPER + Y", "Snap left", o.snap.key("left"))`, with `left`, `right`, `up` or `down`.
- On a floating workspace, a new window opens beside the one already there: that one moves to the left half, or stays on the right when it sits well to that side, and the new window takes the other half. A maximized window comes back out first. With two or more windows there and none snapped, nothing is arranged.
- A new window opens beside snapped ones in the half or quarter they leave free. When they fill the screen, the half you used last shares its space with it.
- Close a window on a quarter and the window sharing that half grows back into it.
- A window too large for a half or quarter, like Files on a small screen, goes against that side at the smallest size it takes, reaching past the middle. One too large for the screen stays as it is.
- Arranging only moves windows into halves and quarters they fit. One too large for its tile stays where it is, and so does the window that would have made room for it.

### The dock

Every workspace has a dock, with your pinned apps, everything that's running, and an apps button that opens a grid of every app. `Super + Alt + Space` and _Apps_ in the Omarchy menu open that grid too. The dock stays out while a workspace is empty, and once the workspace has a window it hides until the pointer reaches its edge. A fullscreen window hides it altogether.

![The dock shown over two tiled windows, the file manager and Neovim](images/navigation-dock-windows.webp)

![The apps grid with a search field and an icon for every installed app](images/navigation-apps-grid.webp)

| Do this | To |
| --- | --- |
| Click an app | Open it, or bring its window forward. Click again to cycle through its windows |
| Middle-click an app | Open a new window |
| Right-click an app | Keep it in the dock, take it out, or quit it |
| Drag an icon along the dock | Move it. Dragging a running app in among the others keeps it there |
| Drag the apps button toward another edge of the screen | Move the dock there |
| Right-click the apps button | Set _Position_, _Layout_, _Visibility_, and _Background_ |
| Right-click an app on the grid, or press `Delete` | Uninstall it |

A few apps answer a click differently. Files only brings back a window from the workspace you're on and otherwise opens a new one. Terminal and Agent always start another window, though a minimized window comes back first. Apps you keep in the dock are faded while they aren't running.

The apps button's menu, _Appearance_ in the Omarchy menu, and commands in a terminal all change the same settings:

| Setting | What it does | In the Omarchy menu | From a terminal |
| --- | --- | --- | --- |
| _Position_ | Picks the edge of the screen the dock sits on | _Appearance > Dock > Position_ | `omarchy dock position left` |
| _Layout_ | Sets [the default layout](#the-default-layout) | _Appearance > Workspace Layout_ | `omarchy hyprland workspace layout default scrolling` |
| _Visibility_ | Keeps the dock always on, has the first app hide it, or keeps it always hidden | _Appearance > Dock > Visibility_ | `omarchy dock visibility always` |
| _Background_ | Keeps the icons _Glassy_ or _Clear_ always | _Appearance > Dock > Background_ | `omarchy dock background glassy` |

Unless you set a background, the icons stand bare on an empty workspace, and on a glassy shelf that blurs whatever is behind them once the workspace has a window.

To turn the dock off, use _Appearance > Dock > Visibility > Disable_ or `omarchy dock visibility off`. It then only comes out while a window is minimized, so you can get that window back, unless the bar has a [window list or menu bar](09-the-top-bar.md#a-taskbar-or-a-menu-bar).

### Desktop icons

The desktop is bare as it comes. _Appearance > Desktop Icons_ puts icons down the left or right side of it, for your computer, home folder, documents, disk, network, browser, terminal, settings and trash. Double-click one to open it.

To have only some of them, name the ones you want, in order:

```bash
omarchy desktop icons left home documents trash
omarchy desktop icons off
```

### Grouping windows

A group is several windows sharing one tile, like tabs. You group windows using `Super + G`. Once you're in a group, every window you start while that's active will belong to the group. You can move between these grouped windows using `Super + Ctrl + Arrow Left/Right` or `Super + Alt + 1/2/3/4` to go directly to grouped windows in order.

You can move a window out of the grouping with `Super + Alt + G` or disassemble the entire group by hitting `Super + G` again. Finally, you can move windows outside the group into it with `Super + Alt + Arrows`.

### Popping windows

You can pop a window out of its workspace allocation with `Super + O`. That'll pin it as a floating window that follows you on whatever workspace you go to. Great for video players and the like.

![The activity monitor popped out and floating above two tiled windows](images/navigation-popped-window.webp)

### Scratchpad workspace

There's a special full-size scratchpad workspace that overlays whatever workspace you're currently on. You access what's on it using `Super + S`, and you place windows there using `Super + Alt + S`.

It works well for controls or a terminal you want to interact with quickly without leaving the current workspace.

### Quake console

Finally, there's a half-height Quake console that drops down over whatever workspace you're currently on. Toggle it with `Super + the key above Tab` (grave on US layouts), and place a window there using `Super + Shift + the key above Tab`.

The first time it opens, it starts a terminal. If you'd rather have your default [agent](32-ai.md) there, pick it under _Setup > Keyboard > Qconsole_. Machines installed before this setting existed stay on the agent until you change it.

While the console holds a single window, it drops down as a centered panel rather than spanning the screen. Put a second app on it and it goes back to the full width, so the two have room to sit side by side.

To move a window off either the scratchpad or the console, send it directly to another workspace with something like `Super + Shift + 1`.

### It takes some getting used to!

It takes a little while to get used to navigating your desktop like this, but once you do, it'll be hard to go back to a traditional mouse-driven desktop experience!
