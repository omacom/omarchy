# Supported Hardware & Virtual Machines

On a PC with an Intel or AMD processor, you install Omarchy with the x86 ISO as described in [Installing Omarchy](02-getting-started.md). This chapter covers everything else: the ARM machines and Macs Omarchy supports, how to try it in a virtual machine, and the community projects that take it further.

## Supported machines

| Machine | How to install | Notes |
| --- | --- | --- |
| Apple Silicon Macs (M1, M2, M3, and the MacBook Neo) | From macOS, next to macOS | See [Omarchy for Apple Silicon](05-mac-support.md#omarchy-for-apple-silicon) |
| Intel Macs | x86 ISO | Replaces macOS. See [Intel Macs](05-mac-support.md#intel-macs) |
| NVIDIA RTX Spark laptops | ARM ISO | See [below](#nvidia-rtx-spark-laptops) |
| NVIDIA DGX Spark | ARM ISO | See [below](#nvidia-dgx-spark) |
| Snapdragon laptops | Snapdragon ISO | See [below](#snapdragon-laptops) |
| Raspberry Pi 4 Model B | ARM ISO | Bluetooth and displays up to 1440p |

### NVIDIA RTX Spark laptops

The ASUS ProArt P14 and the Dell XPS 16 Creator Edition are fully supported. Install with the ARM ISO, as in [Installing Omarchy](02-getting-started.md).

Update the laptop's firmware first: on pre-release firmware the NVIDIA GPU can't start, and the desktop is drawn by the processor instead.

### NVIDIA DGX Spark

The DGX Spark runs the full Omarchy desktop, so it can be your everyday computer as well as a box for [local models](32-ai.md#local-models). Install with the ARM ISO. Suspend and hibernation are turned off on this machine, see [power, sleep and hibernation](37-system-sleep.md#nvidia-dgx-spark-and-other-gb10-machines).

### Snapdragon laptops

Install with the Snapdragon ISO. Omarchy installs the sound, battery, and graphics firmware for your model, so it works even on a machine that never had Windows on it.

The flagship picks are the **ASUS Zenbook A14** and **Zenbook A16**, with the **Lenovo Yoga Slim 7x** right behind. All verified models:

| Generation | Models |
| --- | --- |
| Snapdragon X2 | Acer Swift Spin 14 AI; Anduril BlueChip; ASUS Zenbook A14 (UX3407NA) and Zenbook A16; HP OmniBook Ultra 14 and OmniBook X 14 (14-kr1); Lenovo ThinkPad T14s Gen 7, Yoga Slim 7x Gen 11 (14Q8Y11), and IdeaPad Slim 5 (15Q8Y11); Microsoft Surface Laptop 8 (13.8" and 15") and Surface Pro 12th Edition |
| Snapdragon X | Acer Aspire 16 AI; ASUS Zenbook A14 (UX3407QA/RA), Zenbook 14 (UX3480QA), Vivobook S 14, S 15, and S 16, and ProArt PZ13; Dell XPS 13 9345 (including Googlebook) and Inspiron 14 5441; HP OmniBook X 14 (14-fe0), OmniBook 5, and OmniBook 3 (14-hz0 and 16-bz0); Lenovo Yoga Slim 7x (Gen 9, 14Q8X9), ThinkPad T14s Gen 6, IdeaPad Slim 5x, and IdeaCentre Mini; Microsoft Surface Laptop 7 (13.8" and 15"), Surface Pro 11, and Surface Pro 12-inch; Samsung Galaxy Book4 Edge 14" and 16" |
| Snapdragon 7c+ | HP OmniBook 3 (16-ct0) |

See [Are We ARM Yet?](https://arewearmyet.com/) for more.

### Raspberry Pi 4

The Raspberry Pi 4 Model B runs Omarchy from the ARM ISO, with Bluetooth and displays up to 1440p.

## Virtual machines

A virtual machine (VM) lets you try Omarchy inside the operating system you already run, without installing anything to your disk.

| Where | How |
| --- | --- |
| Apple Silicon Mac | [Try Omarchy](https://github.com/omacom/try-omarchy) runs Omarchy in a virtual machine on any Apple Silicon Mac with macOS 15 or newer, with nothing to partition or install beside macOS |
| VirtualBox | [You can run Omarchy inside that too](https://github.com/omacom/omarchy/discussions/176), but performance probably won't be great |
| VMware Workstation on Windows 11 | [Omarchy has been set up inside of that as well](https://github.com/omacom/omarchy/discussions/572) |

When the host machine sleeps or pauses the VM, the guest clock can lag behind. Omarchy ships `omarchy-vm-clock-recover.timer` for this: it compares the system clock against the virtual RTC every 10 seconds and steps the system time forward when the RTC is ahead (never backward). The diagnostic is `timedatectl show -p TimeUSec -p RTCTimeUSec`.

You can also try Omarchy on a real PC without installing it: press `Space` on the installer's welcome screen, as described in [Installing Omarchy](02-getting-started.md).

## Community projects

These are made by members of the community, not by Omarchy itself.

### Steam Deck

The Steam Deck runs on Arch, which means you can run Omarchy on your Steam Deck. Altynbek Orumbayev has [a full setup script and explanation on how to do it](https://github.com/aorumbayev/deckarchy). How cool is that!

### NixOS

Omarchy is really Arch + Hyprland, but Henry Sipp has [ported the essence of the setup to NixOS](https://github.com/henrysipp/omarchy-nix). So if you've been nix-pilled, here's a good starting point. It may or may not stay up-to-date with the latest Omarchy changes, but it's pretty cool none the less!

## Something else!

If you're trying to get Omarchy running on a configuration that isn't covered here, join the #omarchy-on-other channel on [the community Discord](https://discord.gg/tXFUdasqhY).
