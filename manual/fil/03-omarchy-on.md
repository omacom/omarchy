# Hardware na Suportado at mga Virtual Machine

Sa PC na may Intel o AMD na processor, ini-install mo ang Omarchy gamit ang x86 ISO gaya ng inilalarawan sa [Pag-install ng Omarchy](02-getting-started.md). Saklaw ng kabanatang ito ang lahat ng iba pa: ang mga ARM na machine at mga Mac na sinusuportahan ng Omarchy, paano ito subukan sa isang virtual machine, at ang mga proyekto ng komunidad na mas nagpapaunlad pa rito.

## Mga suportadong machine

| Machine | Paano i-install | Mga tala |
| --- | --- | --- |
| Mga Apple Silicon Mac (M1, M2, M3, at ang MacBook Neo) | Mula sa macOS, katabi ng macOS | Tingnan ang [Omarchy para sa Apple Silicon](05-mac-support.md#omarchy-for-apple-silicon) |
| Mga Intel Mac | x86 ISO | Papalitan ang macOS. Tingnan ang [Mga Intel Mac](05-mac-support.md#intel-macs) |
| Mga NVIDIA RTX Spark laptop | ARM ISO | Tingnan ang [ibaba](#nvidia-rtx-spark-laptops) |
| NVIDIA DGX Spark | ARM ISO | Tingnan ang [ibaba](#nvidia-dgx-spark) |
| Mga Snapdragon laptop | Snapdragon ISO | Tingnan ang [ibaba](#snapdragon-laptops) |
| Raspberry Pi 4 Model B | ARM ISO | Bluetooth at mga display hanggang 1440p |

### NVIDIA RTX Spark laptops

Ganap na suportado ang ASUS ProArt P14 at ang Dell XPS 16 Creator Edition. I-install gamit ang ARM ISO, gaya ng nasa [Pag-install ng Omarchy](02-getting-started.md).

I-update muna ang firmware ng laptop: sa pre-release na firmware, hindi makakapagsimula ang NVIDIA GPU, at ang processor na lang ang gumuguhit ng desktop.

### NVIDIA DGX Spark

Pinapatakbo ng DGX Spark ang buong Omarchy desktop, kaya maaari itong maging pang-araw-araw mong computer pati na rin box para sa [mga lokal na modelo](32-ai.md#local-models). I-install gamit ang ARM ISO. Naka-off ang suspend at hibernation sa machine na ito, tingnan ang [power, pagtulog at hibernation](37-system-sleep.md#nvidia-dgx-spark-and-other-gb10-machines).

### Snapdragon laptops

I-install gamit ang Snapdragon ISO. Ini-install ng Omarchy ang firmware para sa tunog, baterya, at graphics para sa modelo mo, kaya gagana ito kahit sa machine na hindi kailanman nagkaroon ng Windows.

Ang mga pangunahing pagpipilian ay ang **ASUS Zenbook A14** at **Zenbook A16**, at malapit na sumusunod ang **Lenovo Yoga Slim 7x**. Lahat ng na-verify na modelo:

| Henerasyon | Mga modelo |
| --- | --- |
| Snapdragon X2 | Acer Swift Spin 14 AI; Anduril BlueChip; ASUS Zenbook A14 (UX3407NA) at Zenbook A16; HP OmniBook Ultra 14 at OmniBook X 14 (14-kr1); Lenovo ThinkPad T14s Gen 7, Yoga Slim 7x Gen 11 (14Q8Y11), at IdeaPad Slim 5 (15Q8Y11); Microsoft Surface Laptop 8 (13.8" at 15") at Surface Pro 12th Edition |
| Snapdragon X | Acer Aspire 16 AI; ASUS Zenbook A14 (UX3407QA/RA), Zenbook 14 (UX3480QA), Vivobook S 14, S 15, at S 16, at ProArt PZ13; Dell XPS 13 9345 (kasama ang Googlebook) at Inspiron 14 5441; HP OmniBook X 14 (14-fe0), OmniBook 5, at OmniBook 3 (14-hz0 at 16-bz0); Lenovo Yoga Slim 7x (Gen 9, 14Q8X9), ThinkPad T14s Gen 6, IdeaPad Slim 5x, at IdeaCentre Mini; Microsoft Surface Laptop 7 (13.8" at 15"), Surface Pro 11, at Surface Pro 12-inch; Samsung Galaxy Book4 Edge 14" at 16" |
| Snapdragon 7c+ | HP OmniBook 3 (16-ct0) |

Tingnan ang [Are We ARM Yet?](https://arewearmyet.com/) para sa higit pa.

### Raspberry Pi 4

Pinapatakbo ng Raspberry Pi 4 Model B ang Omarchy mula sa ARM ISO, na may Bluetooth at mga display hanggang 1440p.

## Mga virtual machine

Hinahayaan ka ng virtual machine (VM) na subukan ang Omarchy sa loob ng operating system na ginagamit mo na, nang hindi nag-i-install ng kahit ano sa disk mo.

| Saan | Paano |
| --- | --- |
| Apple Silicon Mac | Pinapatakbo ng [Subukan ang Omarchy](https://github.com/omacom/try-omarchy) ang Omarchy sa isang virtual machine sa anumang Apple Silicon Mac na may macOS 15 o mas bago, nang walang kailangang i-partition o i-install katabi ng macOS |
| VirtualBox | [Maaari mo ring patakbuhin ang Omarchy sa loob niyan](https://github.com/omacom/omarchy/discussions/176), pero malamang hindi magiging maganda ang performance |
| VMware Workstation sa Windows 11 | [Na-set up na rin ang Omarchy sa loob niyan](https://github.com/omacom/omarchy/discussions/572) |

Maaari mo ring subukan ang Omarchy sa totoong PC nang hindi ito ini-install: pindutin ang `Space` sa welcome screen ng installer, gaya ng inilalarawan sa [Pag-install ng Omarchy](02-getting-started.md).

## Mga proyekto ng komunidad

Ginawa ang mga ito ng mga miyembro ng komunidad, hindi ng Omarchy mismo.

### Steam Deck

Tumatakbo ang Steam Deck sa Arch, na nangangahulugang maaari mong patakbuhin ang Omarchy sa Steam Deck mo. May [buong setup script at paliwanag kung paano ito gawin](https://github.com/aorumbayev/deckarchy) si Altynbek Orumbayev. Ang astig, 'di ba!

### NixOS

Sa totoo lang, Arch + Hyprland ang Omarchy, pero [inilipat ni Henry Sipp ang esensya ng setup sa NixOS](https://github.com/henrysipp/omarchy-nix). Kaya kung nix-pilled ka na, magandang panimula ito. Maaaring manatili itong up-to-date o hindi sa pinakabagong mga pagbabago sa Omarchy, pero medyo astig pa rin ito gayunpaman!

## May iba pa!

Kung sinusubukan mong patakbuhin ang Omarchy sa configuration na hindi saklaw dito, sumali sa #omarchy-on-other channel sa [Discord ng komunidad](https://discord.gg/tXFUdasqhY).
