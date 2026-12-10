# Sinusuportahang Hardware at Mga Virtual Machine

Sa isang PC na may processor na Intel o AMD, ini-install mo ang Omarchy gamit ang x86 ISO gaya ng inilarawan sa [Pag-install ng Omarchy](02-getting-started.md). Saklaw ng kabanatang ito ang lahat ng iba pa: ang mga ARM na makina at Mac na sinusuportahan ng Omarchy, kung paano ito subukan sa isang virtual machine, at ang mga proyekto ng komunidad na mas pinalalawig pa ito.

## Mga sinusuportahang makina

| Makina | Paano i-install | Mga tala |
| --- | --- | --- |
| Mga Apple Silicon Mac (M1, M2, M3, at ang MacBook Neo) | Mula sa macOS, katabi ng macOS | Tingnan ang [Omarchy para sa Apple Silicon](05-mac-support.md#omarchy-for-apple-silicon) |
| Mga Intel Mac | x86 ISO | Pinapalitan ang macOS. Tingnan ang [Mga Intel Mac](05-mac-support.md#intel-macs) |
| Mga laptop na NVIDIA RTX Spark | ARM ISO | Tingnan ang [ibaba](#nvidia-rtx-spark-laptops) |
| NVIDIA DGX Spark | ARM ISO | Tingnan ang [ibaba](#nvidia-dgx-spark) |
| Mga laptop na Snapdragon | Snapdragon ISO | Tingnan ang [ibaba](#snapdragon-laptops) |
| Raspberry Pi 4 Model B | ARM ISO | Bluetooth at mga display hanggang 1440p |

### Mga laptop na NVIDIA RTX Spark

Ganap na sinusuportahan ang ASUS ProArt P14 at ang Dell XPS 16 Creator Edition. I-install gamit ang ARM ISO, gaya sa [Pag-install ng Omarchy](02-getting-started.md).

I-update muna ang firmware ng laptop: sa pre-release na firmware, hindi makapagsimula ang NVIDIA GPU, at ang processor ang gumuguhit sa desktop sa halip.

### NVIDIA DGX Spark

Pinapatakbo ng DGX Spark ang buong desktop ng Omarchy, kaya maaari itong maging pang-araw-araw mong computer pati na rin isang makina para sa [mga lokal na modelo](32-ai.md#local-models). I-install gamit ang ARM ISO. Naka-off ang suspend at hibernation sa makinang ito, tingnan ang [power, sleep at hibernation](37-system-sleep.md#nvidia-dgx-spark-and-other-gb10-machines).

### Mga laptop na Snapdragon

I-install gamit ang Snapdragon ISO. Ini-install ng Omarchy ang firmware para sa tunog, baterya, at graphics para sa modelo mo, kaya gumagana ito kahit sa isang makinang hindi kailanman nagkaroon ng Windows.

| Gaano kahusay | Mga modelo |
| --- | --- |
| Pinakamahusay na sinusuportahan | ASUS Zenbook A14 at Zenbook A16 |
| Sunod kaagad | Lenovo Yoga Slim 7x |
| Gumagana rin | ASUS Zenbook 14, Vivobook S 15 at S 16, at ProArt PZ13; Lenovo IdeaPad Slim 5x at IdeaCentre Mini; Microsoft Surface Laptop 7, Surface Laptop 8, at Surface Pro 11; HP OmniBook X 14 at OmniBook 3; Acer Aspire 16 AI; Samsung Galaxy Book4 Edge 14; Anduril BlueChip |

Tingnan ang [Are We ARM Yet?](https://arewearmyet.com/) para sa iba pa.

### Raspberry Pi 4

Pinapatakbo ng Raspberry Pi 4 Model B ang Omarchy mula sa ARM ISO, na may Bluetooth at mga display hanggang 1440p.

## Mga virtual machine

Hinahayaan ka ng isang virtual machine (VM) na subukan ang Omarchy sa loob ng operating system na ginagamit mo na, nang hindi nag-i-install ng kahit ano sa iyong disk.

| Saan | Paano |
| --- | --- |
| Apple Silicon Mac | Pinapatakbo ng [Subukan ang Omarchy](https://github.com/omacom/try-omarchy) ang Omarchy sa isang virtual machine sa anumang Apple Silicon Mac na may macOS 15 o mas bago, nang walang kailangang i-partition o i-install sa tabi ng macOS |
| VirtualBox | [Maaari mo ring patakbuhin ang Omarchy sa loob niyan](https://github.com/omacom/omarchy/discussions/176), pero malamang hindi magiging maganda ang performance |
| VMware Workstation sa Windows 11 | [Na-setup na rin ang Omarchy sa loob niyan](https://github.com/omacom/omarchy/discussions/572) |

Maaari mo ring subukan ang Omarchy sa isang tunay na PC nang hindi ito ini-install: pindutin ang `Space` sa welcome screen ng installer, gaya ng inilarawan sa [Pag-install ng Omarchy](02-getting-started.md).

## Mga proyekto ng komunidad

Gawa ang mga ito ng mga miyembro ng komunidad, hindi ng Omarchy mismo.

### Steam Deck

Naka-Arch ang Steam Deck, ibig sabihin maaari mong patakbuhin ang Omarchy sa iyong Steam Deck. May [buong setup script at paliwanag si Altynbek Orumbayev kung paano ito gawin](https://github.com/aorumbayev/deckarchy). Ang astig, 'di ba!

### NixOS

Ang Omarchy ay talagang Arch + Hyprland, pero [inilipat ni Henry Sipp ang diwa ng setup sa NixOS](https://github.com/henrysipp/omarchy-nix). Kaya kung na-nix-pill ka na, magandang panimula ito. Maaaring manatili itong updated o hindi sa pinakabagong mga pagbabago sa Omarchy, pero medyo astig pa rin ito kahit paano!

## Iba pa!

Kung sinusubukan mong patakbuhin ang Omarchy sa isang configuration na hindi saklaw dito, sumali sa #omarchy-on-other channel sa [Discord ng komunidad](https://discord.gg/tXFUdasqhY).
