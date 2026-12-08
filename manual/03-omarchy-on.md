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

| How well | Models |
| --- | --- |
| Best supported | ASUS Zenbook A14 and Zenbook A16 |
| Right behind | Lenovo Yoga Slim 7x |
| Also work | ASUS Zenbook 14, Vivobook S 15 and S 16, and ProArt PZ13; Lenovo IdeaPad Slim 5x and IdeaCentre Mini; Microsoft Surface Laptop 7, Surface Laptop 8, and Surface Pro 11; HP OmniBook X 14 and OmniBook 3; Acer Aspire 16 AI; Samsung Galaxy Book4 Edge 14; Anduril BlueChip |

See [Are We ARM Yet?](https://arewearmyet.com/) for more.

### Raspberry Pi 4

The Raspberry Pi 4 Model B runs Omarchy from the ARM ISO, with Bluetooth and displays up to 1440p.

## Virtual machines

A virtual machine (VM) lets you try Omarchy inside the operating system you already run, without installing anything to your disk.

| Where | How |
| --- | --- |
| Apple Silicon Mac | [Try Omarchy](https://github.com/omacom/try-omarchy) runs Omarchy in a virtual machine on any Apple Silicon Mac with macOS 15 or newer, with nothing to partition or install beside macOS |
| VirtualBox | See [VirtualBox troubleshooting](#virtualbox-troubleshooting) for guest utilities, display settings, and black desktop recovery |
| VMware Workstation on Windows 11 | [Omarchy has been set up inside of that as well](https://github.com/omacom/omarchy/discussions/572) |

You can also try Omarchy on a real PC without installing it: press `Space` on the installer's welcome screen, as described in [Installing Omarchy](02-getting-started.md).

### VirtualBox troubleshooting

You can run Omarchy in [VirtualBox](https://github.com/omacom/omarchy/discussions/7758), though graphics performance and guest integration have limitations.

#### Display settings and guest utilities

For an x86 VirtualBox guest, use the VMSVGA graphics controller with 3D acceleration enabled. A black desktop can still occur with these settings; distinguish a shell rendering failure from a compositor that never starts before changing the VM configuration.

In the installed guest, check the package and service directly:

```bash
pacman -Q virtualbox-guest-utils
systemctl is-active vboxservice.service
```

If the package is missing or the service is inactive, install the distribution package and enable its service:

```bash
omarchy pkg add virtualbox-guest-utils
sudo systemctl enable --now vboxservice.service
```

Use the package in the guest rather than installing another copy from the Guest Additions CD. A version reported by the host does not establish that the installed guest's service is running. A running service also does not guarantee every integration feature works under Wayland.

#### Black desktop with only a pointer

Switch to a text console with `Ctrl+Alt+F3` and log in as your normal user. If VirtualBox does not pass the shortcut through, use its soft keyboard. Start `bash` before running the commands below if your login shell is different.

```bash
systemctl --user status wayland-wm@hyprland.desktop.service --no-pager
hyprctl instances
journalctl --user -b -t omarchy-shell --no-pager -n 80
```

If Hyprland is running but the shell repeatedly exits with `Could not create EGL surface`, `eglSwapBuffers failed`, or a fatal Wayland `Invalid argument`, software OpenGL rendering can work around the VMSVGA client rendering failure. This does not diagnose every black screen: if there is no Hyprland instance, inspect the compositor's startup errors first.

Follow these commands from the text console if `hyprctl instances` shows a single running instance.

```bash
export HYPRLAND_INSTANCE_SIGNATURE="$(hyprctl -j instances | jq -r '.[0].instance')"
hyprctl eval 'hl.env("LIBGL_ALWAYS_SOFTWARE", "1")'
omarchy restart shell
hyprctl layers
```

The `omarchy-background` and `omarchy-bar` layers should appear. Return to the graphical console, usually `Ctrl+Alt+F1`, and check the wallpaper and top bar.

For subsequent logins, back up `~/.config/hypr/hyprland.lua` and add this after its bootstrap `dofile(...)`, **before** the line that loads `default.hypr.omarchy`:

```lua
hl.on("hyprland.start", function()
  hl.env("LIBGL_ALWAYS_SOFTWARE", "1")
end)
```

To check the edit, run `hyprctl reload` and `hyprctl configerrors` from the graphical session. If you see configuration errors after the edit, restore your backup and reload again. The handler runs at the next login.

With this handler, OpenGL clients inherit the software rendering setting and Hyprland can still initialize its renderer on the GPU. Software rendering can increase CPU use and reduce graphics performance. Omarchy's startup check also inherits the setting and can turn off animations, blur and shadows. **Appearance > Animations On** restores them. To remove the workaround, save your work, delete the handler and restart the guest to clear the session environment.

#### Windows or panels do not fit

Check the monitor's resolution and scale with `hyprctl monitors`. A 1280×800 output at scale 2 has only 640×400 logical desktop space, so a larger floating window can extend beyond the screen.

Choose scale 1 in the top bar's display panel, or run this with the output name shown by `hyprctl monitors`.

```bash
omarchy hyprland monitor scaling --monitor Virtual-1 1
```

If the resolution is still too small, choose a larger mode in the display panel. For modes the panel omits, use an output name and mode shown by `hyprctl monitors all`.

```bash
omarchy hyprland monitor resolution --monitor Virtual-1 1600x900
```

Replace `Virtual-1` and `1600x900` with values your guest advertises. Saved settings apply on reload and reconnect. You may need to move a floating window back on-screen or reopen oversized GTK apps to pick up the [new GTK scale](34-monitors.md#when-some-apps-come-out-oversized).

If you turned off saved settings, set the resolution and scale in `~/.config/hypr/monitors.lua`. Set `hl.env("GDK_SCALE", "1")` in the same file for 1× GTK scaling. The [Monitors chapter](34-monitors.md#arranging-multiple-screens) covers manual settings.

## Community projects

These are made by members of the community, not by Omarchy itself.

### Steam Deck

The Steam Deck runs on Arch, which means you can run Omarchy on your Steam Deck. Altynbek Orumbayev has [a full setup script and explanation on how to do it](https://github.com/aorumbayev/deckarchy). How cool is that!

### NixOS

Omarchy is really Arch + Hyprland, but Henry Sipp has [ported the essence of the setup to NixOS](https://github.com/henrysipp/omarchy-nix). So if you've been nix-pilled, here's a good starting point. It may or may not stay up-to-date with the latest Omarchy changes, but it's pretty cool none the less!

## Something else!

If you're trying to get Omarchy running on a configuration that isn't covered here, join the #omarchy-on-other channel on [the community Discord](https://discord.gg/tXFUdasqhY).
