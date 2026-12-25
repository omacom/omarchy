# Windows VM

When there's a Windows program you absolutely must have, like Microsoft Office, you can run Windows 11 in a virtual machine (VM) right on your Omarchy desktop. By default it uses software 2D graphics, and on x86_64 machines with an AMD or Intel GPU you can opt into experimental shared-GPU Direct3D 11 acceleration for desktop and productivity apps. Neither mode is GPU passthrough, so it's not suitable for gaming or heavy video editing. It's available on x86_64 and aarch64 machines (installing Windows 11 on Arm on aarch64, including Apple Silicon Macs running Omarchy).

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
omarchy windows vm gpu       # check or toggle experimental GPU acceleration
```

## Hardware GPU acceleration (experimental)

On bare-metal x86_64 machines with a Vulkan 1.3-capable AMD (`amdgpu`) or Intel (`i915`/`xe`) GPU, you can opt into experimental shared-GPU acceleration during `omarchy windows vm install`, or toggle it on an existing VM at any time:

```bash
omarchy windows vm gpu status
omarchy windows vm gpu on
omarchy windows vm gpu off
```

Shared-GPU mode renders guest Direct3D 11 (WDDM 2.0, Feature Level 11_0) workloads on your host GPU via a patched QEMU VMware SVGA3D (`vmvga`) device and DXVK while Linux keeps normal use of the GPU. A few important limits and trade-offs apply:

- **Platform and driver support.** Supported on bare-metal x86_64 hosts with AMD or Intel GPUs (Vulkan 1.3 with `VK_KHR_maintenance5` and `VK_EXT_robustness2`). Not available on `aarch64` (VMware SVGA and its KVM backdoor port are x86-only) or NVIDIA-only hosts (the container ships Mesa Vulkan ICDs only). On laptops with multiple Mesa GPUs, passing `/dev/dri` lets DXVK choose the GPU automatically, which may wake a discrete GPU.
- **Guest drivers and existing VMs.** Fresh installs automatically apply the Windows Remote Desktop hardware GPU policy (`bEnumerateHWBeforeSW = 1`) and use Dockur's pre-installed VMware SVGA 3D display driver (whose kernel binaries are Microsoft-signed and whose catalog is signed by Dockur's certificate imported during Windows Setup). If you enable GPU acceleration on an existing VM, run the one-line PowerShell command printed by `omarchy windows vm gpu on` inside Windows and restart it (VMs created before Dockur 6.06 may also need the VMware SVGA 3D driver installed from VMware Tools).
- **Capabilities and browsers.** Only Direct3D 11 (no Direct3D 12 or guest Vulkan) is accelerated, and RDP video encoding stays on the guest CPU. Chromium-based browsers (Edge, Chrome) blocklist PCI vendor `0x15AD` by default; enable `edge://flags/#ignore-gpu-blocklist` (or launch with `--ignore-gpu-blocklist`) if you want hardware WebGL inside the VM. Battery impact has not yet been benchmarked against software 2D mode.
- **Host kernel setting and isolation.** Enabling GPU mode writes `/etc/modprobe.d/omarchy-kvm-vmware-backdoor.conf` (`options kvm enable_vmware_backdoor=1`), which applies to all KVM guests on the host and allows guest user-mode code to reach the VMware backdoor I/O ports; a reboot is required if `kvm` cannot be reloaded live, and after `omarchy windows vm gpu off` the setting remains active in the running kernel until reboot. Turning GPU acceleration on also widens the guest-to-host attack surface compared to default 2D mode because guest-controlled SVGA3D command buffers and shaders are processed by out-of-tree QEMU `vmvga` code and the host GPU driver inside the container.

## Sharing files

The directory `~/Windows` in your home directory is automatically shared with the VM. Put files there if you want them accessible to Windows. The VM's own virtual disk lives in `~/.windows`.

Windows can reach nothing else on your file system, so in the default 2D mode you're well isolated from anything nasty on the Windows side (experimental GPU mode widens this boundary as noted above). Nothing on your network can reach Windows either: its ports only answer on localhost, and the web console on port 8006 asks for the Windows username and password, so another local account can't drive the VM.

Both folders can be symlinks to directories you own, which is handy when you want the virtual disk on a bigger drive. The installer measures free space on the filesystem that actually holds `~/.windows`. Keep the two as separate directories, and don't put one inside the other: removal empties the disk directory and keeps the shared one, and Omarchy refuses to remove anything if it can't tell the two apart.

## Licensing

The version installed is Windows 11 Pro, unactivated. You'll need your own license key to use the gated features.

If this computer shipped with Windows, the OEM key is still in firmware even after installing Omarchy. Print it with `omarchy windows key`. That key is bound to this machine. It will activate Windows reinstalled on this hardware, but it usually will not activate the VM.

## Changing or removing it

To change the resource allocation later, run `omarchy windows vm install` in a terminal, which rewrites the VM's configuration from your answers.

The VM's Docker Compose file lives at `/var/lib/omarchy/windows/docker-compose.yml` and is owned by root, so a process running as you can't rewrite it. If you need to hand-edit it (for example to mount a USB device), edit it with `sudo` and see all the options on [the Dockur Windows project](https://github.com/dockur/windows).

To get rid of the whole thing, use _Remove > Windows_ from the Omarchy menu. That deletes the VM's disk in `~/.windows` and everything installed inside Windows, so copy anything you need out of the VM first. Your shared `~/Windows` folder is left alone.
