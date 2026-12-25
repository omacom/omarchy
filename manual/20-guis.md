# Desktop Apps

These are the graphical apps that come with Omarchy, for the things you'd rather not do in a terminal. Most start from the Omarchy menu (`Super + Space`, then type the name), and the ones you'll use daily have a hotkey of their own. Browsers have [their own chapter](18-browsers.md), as do [web apps](19-web-apps.md) and [terminal apps](29-tuis.md).

## Files and disks

### Files

Files (Folio) is the graphical file manager. `Super + Shift + F` opens it, and `Super + Shift + Alt + F` opens it in the directory your terminal is sitting in, which saves a lot of clicking. `Ctrl + L` lets you type a path, and hitting `Space` on any file previews it at full size without opening it.

![Files showing the Pictures folder in columns with a preview and details of the selected image](images/guis-folio.webp)

Plug in a USB stick or an SD card and it's mounted automatically, so it just shows up in the sidebar. For anything more involved — formatting a drive, checking SMART health, creating partitions — launch _Disks_ from the Omarchy menu (`Super + Space`). SMART is the drive's own health report.

An encrypted drive asks for its password when it's plugged in. To have one unlock on its own:

1. Add a keyfile to it with `sudo cryptsetup luksAddKey /dev/sdX1 <keyfile>`.
2. Find the UUID of the encrypted partition with `lsblk -dno UUID /dev/sdX1`.
3. Put the keyfile at `~/.config/omarchy/drive-keys/<UUID>`, readable only by you (`chmod 600`).

If that keyfile is missing or refused, you're asked for the password as usual.

Double-clicking follows sensible defaults: pictures, videos, and music open in Omaview, PDFs in Document Viewer, Markdown in Omawrite, and plain text in your editor, Plain unless you pick another under _Setup > Defaults > Editor_.

#### Views, sorting, search, and navigation

Files offers three layouts depending on what you're working with: columns for browsing through nested folders and previewing the selected item, a list for scanning filenames and details, and a grid for browsing images and other files by thumbnail. Switch directly with `Ctrl + 1` (columns), `Ctrl + 2` (list), or `Ctrl + 3` (grid). The view button at the bottom of the sidebar cycles through them.

Make thumbnails or rows bigger with `Ctrl + =`, smaller with `Ctrl + -`, or return to the default size with `Ctrl + 0`. Files remembers the main pane's view and zoom between launches.

The sort button at the bottom of the sidebar offers Name, Kind, Newest, Oldest, and Size. `Ctrl + S` moves to the next sort order, `Ctrl + Shift + S` moves to the previous one, and `Ctrl + Alt + S` toggles folders first.

Start typing a filename to filter the current view. Press `/` to search the folder and its subfolders. Use `ext:jpg,png` to limit results to those filename extensions. `Ctrl + H` reveals hidden files, and `F5` refreshes the folder.

For moving files between directories, `Ctrl + Alt + N` splits the window into two panes. `Tab` and `Shift + Tab` move between the sidebar, panes and file details when available. `Ctrl + P` pins or unpins a folder in the sidebar. It acts on the selected folder, or the folder you're viewing if no folder is selected. Press `?` in Files to see the keyboard shortcut guide.

#### Other computers, network shares, and phones

Machines on your [Tailscale](36-networking.md#tailscale) network show up in the sidebar of Files by themselves, and open over SFTP. That's the easiest way to reach your own computers.

A Windows share or a NAS takes one command in a terminal first. Omarchy ships with what's needed to mount them, but Files has no button for it:

```
gio mount smb://nas.local/photos
```

It asks for a username and password if the share wants them. The share then appears as a folder under `/run/user/$UID/gvfs/`, which you can open in Files by pressing `Ctrl + L` and typing that path, and pin with `Ctrl + P` so it's one click next time. NFS works the same way with `nfs://server/path`. `gio mount -u smb://nas.local/photos` disconnects it.

An Android phone works the same way over a USB cable. Set the phone to _File transfer_ when it asks what the cable is for, then run `gio mount -li` to see its address (it starts with `mtp://`), mount that with `gio mount`, and its storage appears in the same folder.

iPhones aren't supported over a cable. Use [LocalSend](#localsend) instead, which works with any phone on the same Wi-Fi and needs no cable at all.

#### Opening a file in a different app

To open one file in something other than the default, right-click it in Files (or press `Alt + Enter`) and choose to open it with another app.

Your browser, terminal, and editor are picked under _Setup > Defaults_ in the Omarchy menu, and every app follows that choice.

For any other kind of file, you change the default from a terminal. Say you want PDFs to open in Chrome instead of Document Viewer:

1. Ask what kind of file it is: `xdg-mime query filetype ~/Documents/report.pdf` answers `application/pdf`.
2. Find the app's name: `ls /usr/share/applications ~/.local/share/applications` lists every app as a `.desktop` file, and Chrome's is `google-chrome.desktop`.
3. Put the two together: `xdg-mime default google-chrome.desktop application/pdf`.

`xdg-mime query default application/pdf` shows what's set right now.

### Disktree

When the drive fills up and you have no idea what's eating it, launch [Disktree](https://github.com/tobi/disktree) from the Omarchy menu (`Super + Space`). It shows a graphical treemap of your home directory. Larger blocks take up more space; walk into directories with the keyboard or mouse, mark what should go, and review your selections before removing anything. Run `disktree --disk` to scan the whole disk.

## Writing and office

### Plain

[Plain](https://github.com/omacom/plain) is Omarchy's own dead-simple text editor for config files, with regular keys like `Ctrl + S`, `Ctrl + Z`, and `Ctrl + F`. It's the default editor on new installs, so it's what opens config and text files unless you pick another under _Setup > Defaults > Editor_.

![Plain editing a Lua config file with a file list in the sidebar](images/guis-plain.webp)

You start Plain with `Super + Shift + N`, or as _Text Editor_ via the Omarchy menu (`Super + Space`).

### Omawrite

[Omawrite](https://github.com/omacom-io/omawrite) is Omarchy's own dead-simple Markdown writing app. No vaults, no plugins, just you and the words.

You start Omawrite with `Super + Shift + W`.

### Obsidian

[Obsidian](https://obsidian.md/) is a free and highly extensible note taking application that uses simple Markdown files for storage.

Obsidian is free for all purposes, including personal, commercial, and non-profit use. It also offers a [commercial add-on for syncing](https://obsidian.md/sync) with mobile apps on iOS and Android (see [pricing](https://obsidian.md/pricing)).

You start Obsidian with `Super + Shift + O`. To have it follow your Omarchy theme, select the Omarchy theme via _Appearance > Themes_ inside the app.

### LibreOffice

[LibreOffice](https://www.libreoffice.org/) is a complete office package with word processor, spreadsheet, presentations, drawing application, and more. It's compatible with files from Microsoft Office, so this is a great way to be able to open those Word documents.

You start LibreOffice via the Omarchy menu (`Super + Space`).

### Hype

[Hype](https://github.com/omacom/hype) is Omarchy's own presentation app. Your deck is a single Markdown file with its images and videos beside it: write each slide below a live preview, drag slides into order, then present fullscreen or export to PDF and PowerPoint. It even picks up your Omarchy theme.

![Hype editing a slide, with slide thumbnails on the left and the slide's Markdown below the preview](images/guis-hype.webp)

You start Hype via the Omarchy menu (`Super + Space`). Press `?` inside it to see every hotkey.

### Signed

[Signed](https://github.com/omacom/signed) is Omarchy's own way to sign PDFs and fill them in. Put your saved signature, text, and today's date anywhere on a page, then save a signed copy beside the original. See [Filling out PDFs](21-filling-out-pdfs.md) for how.

![Signed with a rental agreement filled in with dates and a signature](images/guis-signed.webp)

You start Signed via the Omarchy menu (`Super + Space`), or open a PDF with it from the file manager.

## Pictures, video and music

### Omaview

[Omaview](https://github.com/omacom/omaview) is Omarchy's own picture viewer and media player: one window for your photos, videos, and music. Open a photo and the arrow keys step through the rest of its folder, `N` and `P` do it for anything, and `Ctrl + M` shows the whole folder as a grid. It shows HEIC, AVIF, and JPEG XL photos too, and picks up where you left off in anything long.

![Omaview showing a folder of pictures as a grid of thumbnails](images/guis-omaview.webp)

Press `F` for fullscreen, `E` to edit a picture in Omasnap or trim a video in Omacut, `Ctrl + P` to print a picture, and `Delete` to move a file to the Trash (`Ctrl + Z` brings it back). Press `?` inside it to see every hotkey.

You start Omaview as _Media Viewer_ via the Omarchy menu (`Super + Space`), or just double-click a picture, video, or song in the file manager.

### Omacut

[Omacut](https://github.com/omacom-io/omacut) is Omarchy's own video trimmer. When all you need is to cut the start and end off a clip, it beats firing up a full video editor.

You start Omacut via the Omarchy menu (`Super + Space`).

### Monologue

[Monologue](https://github.com/omacom/monologue) is Omarchy's own webcam recorder. Choose your camera and microphone once, then press `Space` to record, and again to pause and resume the same take. It always records at your camera's highest resolution, with a live microphone meter so you can check your levels before you start.

Stop the take and it opens right away in a built-in editor. Double-click a clip to split it, drag the handles to trim each piece, and remove the parts you don't want. Then save it as an MP4. Your original recording is kept until you discard it, so you can always come back and cut it differently.

You start Monologue via the Omarchy menu (`Super + Space`).

### Fantasi

[Fantasi](https://github.com/omacom/fantasi) makes pictures, video clips, and songs on your own machine with Omarchy's [local models](32-ai.md#local-models). Describe a picture and watch it appear, then change it by saying what should change.

![Fantasi showing a generated image with earlier results down the side](images/guis-fantasi.webp)

You start Fantasi via the Omarchy menu (`Super + Space`).

### Flowtunes

[Flowtunes](https://github.com/omacom/flowtunes) plays endless music in the genre you pick, made on your own machine by the local music model.

![Flowtunes playing a lo-fi tune with a waveform and playback controls](images/guis-flowtunes.webp)

You start Flowtunes via the Omarchy menu (`Super + Space`).

## Sharing and messaging

### LocalSend

[LocalSend](https://localsend.org/) lets you send files to other devices on the same network running the app, like Apple's AirDrop. It's cross-platform, though, so you can send files to and from Windows, macOS, Android, iOS, and of course Linux.

You can open the Share menu on `Super + Ctrl + S` or under _Trigger > Share_ in the Omarchy menu. It gives you four options:

- **Clipboard** sends whatever you've copied as a text file. Great for getting a link or a snippet onto your phone without emailing yourself.
- **File** opens a file picker where you can select several at once.
- **Folder** sends an entire directory.
- **Receive** opens LocalSend proper so another device can send something to you.

The same thing works from the terminal with `omarchy share clipboard`, `omarchy share file [path]`, and `omarchy share folder [path]`. Leave the path off and you get the picker.

You can also send straight from the file manager: right-click any selection in Files and share it with LocalSend.

Omarchy's firewall is closed by default except for LocalSend's port, so this works out of the box on a fresh install. See [security](49-security.md).

### Signal

[Signal](https://signal.org/) is the pioneer of end-to-end encrypted messaging, and a great communication option for anyone who'd prefer not to go through one of the big tech conglomerates.

You start Signal with `Super + Shift + G`. It's not part of the base install, so the first time you hit that, Omarchy will offer to install it for you (it's also under _Install > Service_ in the Omarchy menu).

## Utilities and games

### Omacalc

[Omacalc](https://github.com/omacom-io/omacalc) is Omarchy's own calculator, which opens in a floating window.

You start Omacalc with `Super + Shift + Q` (or the calculator key, if your keyboard has one).

### Aether

[Aether](https://github.com/bjarneo/aether) is a theming application that can extract colors from a background image and turn them into a complete, cohesive theme. It's the easiest way to [make your own theme](43-making-your-own-theme.md).

You start Aether via the Omarchy menu (`Super + Space`).

### Game Vibes

Game Vibes, in the Omarchy menu (`Super + Space`), is where Omarchy's little games live. Each is a single web page that follows your theme:

![The Game Vibes launcher with Cards selected and more games to the right](images/guis-game-vibes.webp)

- **Checkmate** is a 3D chess game against a friend or the built-in opponent.
- **Cards** is Klondike solitaire.
- **Death Wish** is a pixel-precise platformer of ten rooms full of spikes and saws.
- **Neon Swarm** is an arcade shooter.

Game Vibes opens full screen: `Super + F` makes it a window, and `Super + W` closes it.

| Key | Function |
| --- | --- |
| Arrows and `Return` | Pick a game |
| `Esc` from a game's title screen, or `Q` while it's paused | Come back to the list |
| `N` in the list | Start a new game with your [agent](32-ai.md) |
| `T` in the list | Switch the launcher's theme: Cracktro, Synthwave, Arcade, or Terminal |
| `V` on a game | Open it with the agent chat beside it and keep working on it live |

The games you make with an agent show up here too: choose _Vibe Studios > Game_ in the agents panel and describe one, or name a game already in Game Vibes to keep working on it. The agent copies it into `~/Games/vibes`, where it's yours to change, and opens it when it's done. You can make that copy yourself with `omarchy games vibes copy <game>`.

A game someone else shares installs like a theme: choose _Install > Gaming > Game Vibes_ and paste its git address, or run `omarchy games vibes install <git-repo-url>`. _Remove > Gaming_ takes one out again, and _Update > Game Vibes Games_ fetches new versions. Games use the copy of three.js that comes with Omarchy, so they play without a connection.
