# Installing and Removing Software

Omarchy is built on Arch, which has an amazing wealth of software packaged and ready to install. There are two sources: the official Arch repositories, and the Arch User Repository (AUR), where the community packages nearly everything else.

Everything goes through the Omarchy menu (`Super + Space`):

| You want to | Menu | Terminal |
| --- | --- | --- |
| Install an official package | _Install > Package_ | `omarchy pkg add [package]` |
| Install from the AUR | _Install > AUR_ | |
| Remove a package | _Remove > Package_ | `omarchy pkg drop [package]` |

Each menu entry opens a list of packages and fuzzy filters it as you type. To remove an app you can see in the apps grid, there's a quicker way: see [uninstalling an app](#uninstalling-an-app). Removing a package also removes the system-wide config files it installed and any automatically installed dependencies that no other package needs. Your own settings for it, in your home directory, stay.

Just remember that the AUR isn't vetted by the Arch team. It's like RubyGems or npm. Anyone can upload.

The _Install_ menu also has one-click installers for the common picks, set up to fit Omarchy: see [browsers](18-browsers.md), [development tools](31-development-tools.md), [AI](32-ai.md), [commercial apps and services](22-commercial-apps-services.md), [web apps](19-web-apps.md), and [gaming](23-gaming.md). To clear out the software Omarchy came with, see [the FAQ](51-faq.md#how-do-i-get-rid-of-all-the-extra-software).

## Files you download

A file you downloaded yourself installs by opening it in Files (Folio): double-click it and confirm. An AppImage is put in `~/Applications` with its icon and a launcher in the apps grid, an Arch package (`.pkg.tar.zst`) installs with pacman, and a Flatpak bundle installs with Flatpak. From a terminal, `omarchy install file <path>` does the same, and `omarchy install file --check <path>` only says what kind of file it is.

## Flatpak

Omarchy doesn't set up Flatpak out of the box, because nearly everything is already an Arch or AUR package, and those are kept current by the same update as the rest of the system. But some apps only come as a Flatpak, and adding it takes one command:

```
omarchy install flatpak
```

After that, `flatpak install` works as it does anywhere else, and the apps show up in the Omarchy menu and the apps grid next to everything else. They aren't touched by Omarchy's own updates, so run `flatpak update` yourself now and then. NVIDIA GeForce NOW, under _Install > Gaming_, comes as a Flatpak and sets this up for you.

## AppImages

An AppImage is a single file that is the whole app. Opened in Files it installs with its icon and a launcher (see [Files you download](#files-you-download)); to just run it without installing, make it executable and run it.

```
chmod +x ~/Downloads/Something.AppImage
~/Downloads/Something.AppImage
```

If it complains about FUSE, run it with `--appimage-extract-and-run` added, or install the piece it's missing with `omarchy pkg add fuse2`.

It won't be in the Omarchy menu or the apps grid, and it updates itself or not at all. If the same app is in the AUR, that's usually the better route.

## Uninstalling an app

The quickest way to remove an app is from the apps grid (`Super + Alt + Space`): right-click the app, or select it and press `Delete`. That works whether it came from a package, a Flatpak, or is one of your [web apps](19-web-apps.md).

Most of what you install through the _Install_ menu has a matching entry under _Remove_, and _Remove > Package_ handles anything else.
