# Windows VM

When there's a Windows program you absolutely must have, like Microsoft Office, you can run Windows 11 in a virtual machine (VM) right on your Omarchy desktop. It's meant for regular applications: there's no GPU passthrough, so it's not suitable for gaming or video editing. It's available on x86_64 and aarch64 machines (installing Windows 11 on Arm on aarch64, including Apple Silicon Macs running Omarchy).

## Installing

Before you start, check two things:

- **Virtualization.** Your machine needs KVM, the virtualization built into Linux, which most machines support. On x86_64 it's sometimes switched off in the BIOS; on aarch64 Linux must boot with access to hypervisor mode (EL2). The installer will tell you if KVM isn't available.
- **Disk space.** You need whatever you give Windows, plus about 10GB for the image itself.

Then:

1. Pick _Install > Windows_ from the Omarchy menu (`Super + Space`).
2. Answer how much RAM, how many CPU cores, and how much disk to hand over (64GB or more is the sensible floor).
3. Pick a Windows username and password. Leave those blank and you get `omarchy` / `admin`. An existing VM keeps its original credentials.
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

## Changing or removing it

To change the resource allocation later, run `omarchy windows vm install` in a terminal, which rewrites the VM's configuration from your answers.

Windows uses rootful Podman for KVM and asks for authorization. If an update kept Docker for a project that needs manual transfer, `omarchy windows vm status` and `omarchy windows vm stop` still work. Finish [moving your containers](31-development-tools.md#moving-existing-containers) before installing, launching or removing Windows, so two engines never write to the same disk.

The VM's Compose file lives at `/var/lib/omarchy/windows/docker-compose.yml` and is owned by root, so a process running as you can't rewrite it. If you need to hand-edit it (for example to mount a USB device), edit it with `sudo` and see all the options on [the Dockur Windows project](https://github.com/dockur/windows).

To get rid of the whole thing, use _Remove > Windows_ from the Omarchy menu. That deletes the VM's disk in `~/.windows` and everything installed inside Windows, so copy anything you need out of the VM first. Your shared `~/Windows` folder is left alone.
