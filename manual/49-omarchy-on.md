# Omarchy on...

### Apple Silicon Macs

Omarchy for Apple Silicon runs on M1, M2 and M3 Macs and the MacBook Neo, and installs next to macOS. See [Omarchy for Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon) in the Mac support chapter.

### Try Omarchy on a Mac

[Try Omarchy](https://github.com/omacom/try-omarchy) runs Omarchy in a virtual machine on any Apple Silicon Mac with macOS 15 or newer, with nothing to partition or install beside macOS.

### NVIDIA RTX Spark laptops

The ASUS ProArt P14 and the Dell XPS 16 Creator Edition are fully supported. Install with the ARM ISO, as in [Getting Started](02-getting-started.md). Update the laptop's firmware first: on pre-release firmware the NVIDIA GPU can't start, and the desktop is drawn by the processor instead.

### NVIDIA DGX Spark

The DGX Spark runs the full Omarchy desktop, so it can be your everyday computer as well as a box for [local models](17-ai.md#local-models). Install with the ARM ISO.

### Snapdragon laptops

Install with the Snapdragon ISO. The ASUS Zenbook A14 and Zenbook A16 are the best supported, with the Lenovo Yoga Slim 7x right behind. These work too: the ASUS Zenbook 14, Vivobook S 15 and S 16, and ProArt PZ13; the Lenovo IdeaPad Slim 5x and IdeaCentre Mini; the Microsoft Surface Laptop 7, Surface Laptop 8, and Surface Pro 11; the HP OmniBook X 14 and OmniBook 3; the Acer Aspire 16 AI; the Samsung Galaxy Book4 Edge 14; and the Anduril BlueChip. See [Are We ARM Yet?](https://arewearmyet.com/) for more.

Omarchy installs the sound, battery, and graphics firmware for your model, so it works even on a machine that never had Windows on it.

### Raspberry Pi 4

The Raspberry Pi 4 Model B runs Omarchy from the ARM ISO, with Bluetooth and displays up to 1440p.

### VirtualBox

VirtualBox is a popular VM runner. [You can run Omarchy inside that too](https://github.com/omacom/omarchy/discussions/176). But performance probably won't be great.

### VMware Workstation on Windows 11

Another popular VM runner for Windows. [Omarchy has been setup inside of that as well](https://github.com/omacom/omarchy/discussions/572).

### Steam Deck

The Steam Deck runs on Arch, which means you can run Omarchy on your Steam Deck. Altynbek Orumbayev has [a full setup script and explanation on how to do it](https://github.com/aorumbayev/deckarchy). How cool is that!

### NixOS

Omarchy is really Arch + Hyprland, but Henry Sipp has [ported the essence of the setup to NixOS](https://github.com/henrysipp/omarchy-nix). So if you've been nix-pilled, here's a good starting point. It may or may not stay up-to-date with the latest Omarchy changes, but it's pretty cool none the less!

### Something else!

If you're trying to get Omarchy running on a configuration that isn't the default, you should join the #omarchy-on-other channel on [our community Discord](https://discord.gg/tXFUdasqhY).
