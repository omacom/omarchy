# GUIs

## Files

Files (Folio) is the graphical file manager. `Super + Shift + F` opens it, and `Super + Shift + Alt + F` opens it in the directory your terminal is sitting in, which saves a lot of clicking. `Ctrl + L` lets you type a path, and hitting `Space` on any file previews it at full size without opening it.

Plug in a USB stick or an SD card and it's mounted automatically, so it just shows up in the sidebar. For anything more involved — formatting a drive, checking SMART health, creating partitions — launch _Disks_ from the app launcher (`Super + Space`).

An encrypted drive asks for its password when it's plugged in. To have one unlock on its own, add a keyfile to it with `sudo cryptsetup luksAddKey /dev/sdX1 <keyfile>` and put that keyfile at `~/.config/omarchy/drive-keys/<UUID>`, named by the UUID that `lsblk -dno UUID /dev/sdX1` prints for the encrypted partition, and readable only by you (`chmod 600`). If that keyfile is missing or refused, you're asked for the password as usual.

Double-clicking follows sensible defaults: pictures, videos, and music open in Omaview, PDFs in Document Viewer, Markdown in Omawrite, and plain text in your editor, Plain unless you pick another under _Setup > Defaults > Editor_.

## Disktree

When the drive fills up and you have no idea what's eating it, launch [Disktree](https://github.com/tobi/disktree) from the app launcher (`Super + Space`). It shows a graphical treemap of your home directory. Larger blocks take up more space; walk into directories with the keyboard or mouse, mark what should go, and review your selections before removing anything. Run `disktree --disk` to scan the whole disk.

## Obsidian

[Obsidian](https://obsidian.md/) is a free and highly extensible note taking application that uses simple Markdown files for storage.

Obsidian is free for all purposes, including personal, commercial, and non-profit use.

Obsidian also offers a [commercial add-on for syncing](https://obsidian.md/sync) with mobile apps on iOS and Android. (https://obsidian.md/pricing).

You start Obsidian with `Super + Shift + O`. To use theme syncing, you must select the `Omarchy` theme under settings.

## Omawrite

[Omawrite](https://github.com/omacom-io/omawrite) is Omarchy's own dead-simple Markdown writing app. No vaults, no plugins, just you and the words.

You start Omawrite with `Super + Shift + W`.

## Plain

[Plain](https://github.com/omacom/plain) is Omarchy's own dead-simple text editor for config files, with regular keys like `Ctrl + S`, `Ctrl + Z`, and `Ctrl + F`. It's the default editor on new installs, so it's what opens config and text files unless you pick another under _Setup > Defaults > Editor_.

You start Plain with `Super + Shift + N`, or as _Text Editor_ via the application launcher (`Super + Space`).

## Fantasi

[Fantasi](https://github.com/omacom/fantasi) makes pictures, video clips, and songs on your own machine with Omarchy's [local models](17-ai.md#local-models). Describe a picture and watch it appear, then change it by saying what should change.

You start Fantasi via the application launcher (`Super + Space`).

## Flowtunes

[Flowtunes](https://github.com/omacom/flowtunes) plays endless music in the genre you pick, made on your own machine by the local music model.

You start Flowtunes via the application launcher (`Super + Space`).

## Pinta

[Pinta](https://www.pinta-project.com/) is a basic image editing tool that's great for cropping, resizing, and other basic manipulations. Just don't expect a Photoshop alternative. But it's still got a Magic Wand and layers!

You start Pinta via the application launcher (`Super + Space`).

## Aether

[Aether](https://github.com/bjarneo/aether) is a theming application that can extract colors from a background image and turn them into a complete, cohesive theme. It's the easiest way to [make your own theme](43-making-your-own-theme.md).

You start Aether via the application launcher (`Super + Space`).

## LocalSend

[LocalSend](https://localsend.org/) lets you send files to other devices on the same network running the app, like Apple's AirDrop. It's cross-platform, though, so you can send files to and from Windows, macOS, Android, iOS, and of course Linux.

You can open the Share menu on `Super + Ctrl + S` or under _Trigger > Share_ in the Omarchy menu. It gives you four options:

- **Clipboard** sends whatever you've copied as a text file. Great for getting a link or a snippet onto your phone without emailing yourself.
- **File** opens a file picker where you can select several at once.
- **Folder** sends an entire directory.
- **Receive** opens LocalSend proper so another device can send something to you.

The same thing works from the terminal with `omarchy share clipboard`, `omarchy share file [path]`, and `omarchy share folder [path]`. Leave the path off and you get the picker.

You can also send straight from the file manager: right-click any selection in Files and share it with LocalSend.

Omarchy's firewall is closed by default except for LocalSend's port, so this works out of the box on a fresh install. See [security](48-security.md).

## LibreOffice

[LibreOffice](https://www.libreoffice.org/) is a complete office package with word processor, spreadsheet, presentations, drawing application, and more. It's compatible with files from Microsoft Office, so this is a great way to be able to open those Word documents.

You start LibreOffice via the application launcher (`Super + Space`).

## Hype

[Hype](https://github.com/omacom/hype) is Omarchy's own dead-simple presentation app. Your deck is a single Markdown file with its images and videos beside it: write each slide below a live preview, drag slides into order, then present fullscreen or export to PDF and PowerPoint. It even picks up your Omarchy theme.

You start Hype via the application launcher (`Super + Space`). Press `?` inside it to see every shortcut.

## Signed

[Signed](https://github.com/omacom/signed) is Omarchy's own dead-simple way to sign PDFs and fill them in. Put your saved signature, text, and today's date anywhere on a page, then save a signed copy beside the original. See [Filling out PDFs](27-filling-out-pdfs.md) for how.

You start Signed via the application launcher (`Super + Space`), or open a PDF with it from the file manager.

## Fantasi

[Fantasi](https://github.com/omacom/fantasi) is Omarchy's own dead-simple image maker. Describe an image and watch it sharpen, then change it by saying what should change, start from a picture of your own, or combine up to four. It runs on the image model [omarchy-local-ai](https://github.com/omacom/omarchy-local-ai) serves on your own machine, and offers to start or set one up when none is running. Every image is kept in `~/Pictures/Generated` with its prompt.

You start Fantasi via the application launcher (`Super + Space`), or from an image model's line in the local models panel. Press `F1` inside it to see every shortcut.

## Game Vibes

Game Vibes, in the application launcher (`Super + Space`), is where Omarchy's little games live: Checkmate, a 3D chess game against a friend or the built-in opponent; Cards, Klondike solitaire; Death Wish, a pixel-precise platformer of ten rooms full of spikes and saws; and Neon Swarm, an arcade shooter. Each is a single web page that follows your theme. Pick one with the arrows and `Enter`, and come back to the list with `Esc` from a game's title screen or `Q` while it's paused. It opens full screen: `Super + F` makes it a window, and `Super + W` closes it. Press `N` in the list to start a new game with your agent, or `V` on a game to open it with the agent chat beside it and keep working on it live.

The games you make with an agent show up here too: choose _Make something cool → Game_ in the agents panel and describe one, or name a game already in Game Vibes to keep working on it. The agent copies it into `~/Games/vibes`, where it's yours to change, and opens it when it's done. You can make that copy yourself with `omarchy games vibes copy <game>`. A game someone else shares installs like a theme: choose _Install > Gaming > Game Vibes_ and paste its git address, or run `omarchy games vibes install <git-repo-url>`. _Remove > Gaming_ takes one out again, and _Update > Game Vibes Games_ fetches new versions. Games use the copy of three.js that comes with Omarchy, so they play without a connection.

## Omacalc

[Omacalc](https://github.com/omacom-io/omacalc) is Omarchy's own dead-simple calculator, which opens in a floating window.

You start Omacalc with `Super + Shift + Q` (or the calculator key, if your keyboard has one).

## Signal

[Signal](https://signal.org/) is the pioneer of E2E encrypted messaging, and a great communication option for anyone who'd prefer not to go through one of the big tech conglomerates.

You start Signal with `Super + Shift + G`. It's not part of the base install, so the first time you hit that, Omarchy will offer to install it for you (it's also under _Install > Service_ in the Omarchy menu).

## Omaview

[Omaview](https://github.com/omacom/omaview) is Omarchy's own dead-simple picture viewer and media player: one window for your photos, videos, and music. Open a photo and the arrow keys step through the rest of its folder, `N` and `P` do it for anything, and `Ctrl + M` shows the whole folder as a grid. It shows HEIC, AVIF, and JPEG XL photos too, and picks up where you left off in anything long.

Press `F` for fullscreen, `E` to edit a picture in Omasnap or trim a video in Omacut, `Ctrl + P` to print a picture, and `Delete` to move a file to the Trash (`Ctrl + Z` brings it back). Press `?` inside it to see every shortcut.

You start Omaview as _Media Viewer_ via the application launcher (`Super + Space`), or just double-click a picture, video, or song in the file manager.

## Omacut

[Omacut](https://github.com/omacom-io/omacut) is Omarchy's own dead-simple video trimmer. When all you need is to cut the start and end off a clip, it beats firing up a full video editor.

You start Omacut via the application launcher (`Super + Space`).

## Monologue

[Monologue](https://github.com/omacom/monologue) is Omarchy's own dead-simple webcam recorder. Choose your camera and microphone once, then press `Space` to record, and again to pause and resume the same take. It always records at your camera's highest resolution, with a live microphone meter so you can check your levels before you start.

Stop the take and it opens right away in a built-in editor. Double-click a clip to split it, drag the handles to trim each piece, and remove the parts you don't want. Then save it as an MP4. Your original recording is kept until you discard it, so you can always come back and cut it differently.

You start Monologue via the application launcher (`Super + Space`).
