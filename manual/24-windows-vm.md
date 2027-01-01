# Windows VM

When there's a Windows program you absolutely must have, like Microsoft Office, you can run Windows 11 in a virtual machine (VM) right on your Omarchy desktop. It's meant for regular applications: there's no GPU passthrough, so it's not suitable for gaming or video editing. It's available on x86_64 and aarch64 machines (installing Windows 11 on Arm on aarch64, including Apple Silicon Macs running Omarchy).

## Installing

Before you start, check two things:

- **Virtualization.** Your machine needs KVM, the virtualization built into Linux, which most machines support. On x86_64 it's sometimes switched off in the BIOS; on aarch64 Linux must boot with access to hypervisor mode (EL2). The installer will tell you if KVM isn't available.
- **Disk space.** You need whatever you give Windows, plus about 10GB for the image itself.

Then:

1. Pick _Install > Windows_ from the Omarchy menu (`Super + Space`).
2. Answer how much RAM, how many CPU cores, and how much disk to hand over (64GB or more is the sensible floor).
3. Pick a Windows username and password. Leave those blank and you get `docker` / `admin`.
4. Wait for the download. 10-15 minutes is normal, and you can follow the progress in the browser at `http://127.0.0.1:8006`. The browser prompts for the same username and password before opening the console.

![A Windows desktop with Outlook open, running in a window on Omarchy](images/windows-vm.webp)

## Using it

Once it's installed, launch _Windows_ from the Omarchy menu (`Super + Space`). That starts the VM if it isn't already running and connects you to it full screen over RDP, Windows' own remote desktop protocol. Give it 15-30 seconds on a cold start.

The session carries sound, your microphone, and a shared clipboard, so copying text between Linux and Windows just works. The resolution follows your window, and Omarchy passes your display scaling through, so it's not a blurry mess on a HiDPI screen.

When you close the window, the VM shuts down automatically. If you'd rather leave it running, say you've got something working away in there, launch it with `omarchy windows vm launch --keep-alive` instead.

The rest of the controls are on the same command:

```bash
omarchy windows vm status    # is it running?
omarchy windows vm stop      # shut it down
omarchy windows vm launch    # start and connect
```

## Sharing files

The directory `~/Windows` in your home directory is automatically shared with the VM. Put files there if you want them accessible to Windows. The VM's own virtual disk lives in `~/.windows`.

Windows can reach nothing else on your file system, so you're safe from anything nasty on the Windows side. Nothing on your network can reach Windows either: its ports only answer on localhost, and the web console on port 8006 asks for the Windows username and password, so another local account can't drive the VM.

Both folders can be symlinks to directories you own, which is handy when you want the virtual disk on a bigger drive. The installer measures free space on the filesystem that actually holds `~/.windows`. Keep the two as separate directories, and don't put one inside the other: removal empties the disk directory and keeps the shared one, and Omarchy refuses to remove anything if it can't tell the two apart.

## Licensing

The version installed is Windows 11 Pro, unactivated. You'll need your own license key to use the gated features.

If this computer shipped with Windows, the OEM key is still in firmware even after installing Omarchy. Print it with `omarchy windows key`. That key is bound to this machine. It will activate Windows reinstalled on this hardware, but it usually will not activate the VM.

## USB devices

Garmin watches pass through. A VM installed before that support picks Garmin up, along with access to the USB bus, the next time Windows starts from a stopped state. If Windows is already running, stop it and launch it again once so those settings load. For any other USB device, run `omarchy windows usb`. With no arguments it opens a menu of what is plugged in: add it, remove it, look at the saved list, or apply that list again.

On x86_64, printers and other USB 1.1 devices need the USB 2.0 controller inside Windows. On aarch64 they use the same controller as everything else. USB 3 devices use the VM's normal controller on both. The menu recommends one from the device. Adding a device that is already in the list updates it instead of adding a second copy.

If Windows is running, you are asked before it restarts. The USB 2.0 controller can only be added at startup, so the first full-speed device waits for that restart. Once that controller is there, plugging the device in, or moving it to the other controller, attaches it without restarting Windows. A device stays with Linux while the VM is stopped: nothing unbinds its driver until Windows is running.

```bash
omarchy windows usb            # menu
omarchy windows usb list
omarchy windows usb add
omarchy windows usb remove
omarchy windows usb sync
```

## Changing or removing it

To change the resource allocation later, run `omarchy windows vm install` in a terminal, which rewrites the VM's configuration from your answers. A USB device list you already saved is kept, and the next install uses it again.

The VM's Docker Compose file lives at `/var/lib/omarchy/windows/docker-compose.yml` and is owned by root, so a process running as you can't rewrite it. Pass USB devices with `omarchy windows usb` rather than editing that file. Other options are on [the Dockur Windows project](https://github.com/dockur/windows).

To get rid of the whole thing, use _Remove > Windows_ from the Omarchy menu. That deletes the VM's disk in `~/.windows` and everything installed inside Windows, so copy anything you need out of the VM first. It also removes the USB rules installed for the VM, so a printer goes back to Linux. Your shared `~/Windows` folder is left alone.
