# Podporovaný hardware a virtuální stroje

Na PC s procesorem Intel nebo AMD nainstalujete Omarchy pomocí x86 ISO, jak je popsáno v [Instalace Omarchy](02-getting-started.md). Tato kapitola se věnuje všemu ostatnímu: ARM počítačům a Macům, které Omarchy podporuje, tomu, jak si ji vyzkoušet ve virtuálním stroji, a komunitním projektům, které ji posouvají dál.

## Podporované počítače

| Počítač | Jak nainstalovat | Poznámky |
| --- | --- | --- |
| Macy s Apple Silicon (M1, M2, M3 a MacBook Neo) | Z macOS, vedle macOS | Viz [Omarchy pro Apple Silicon](05-mac-support.md#omarchy-for-apple-silicon) |
| Macy s Intelem | x86 ISO | Nahradí macOS. Viz [Macy s Intelem](05-mac-support.md#intel-macs) |
| Notebooky NVIDIA RTX Spark | ARM ISO | Viz [níže](#nvidia-rtx-spark-laptops) |
| NVIDIA DGX Spark | ARM ISO | Viz [níže](#nvidia-dgx-spark) |
| Notebooky se Snapdragonem | Snapdragon ISO | Viz [níže](#snapdragon-laptops) |
| Raspberry Pi 4 Model B | ARM ISO | Bluetooth a displeje až do 1440p |

### Notebooky NVIDIA RTX Spark

ASUS ProArt P14 a Dell XPS 16 Creator Edition jsou plně podporované. Nainstalujte pomocí ARM ISO, jako v [Instalace Omarchy](02-getting-started.md).

Nejprve aktualizujte firmware notebooku: s předběžnou verzí firmwaru se NVIDIA GPU nedokáže spustit a plochu místo ní vykresluje procesor.

### NVIDIA DGX Spark

Na DGX Spark běží plná plocha Omarchy, takže to může být váš každodenní počítač i stroj pro [lokální modely](32-ai.md#local-models). Nainstalujte pomocí ARM ISO. Režim spánku a hibernace jsou na tomto počítači vypnuté, viz [napájení, spánek a hibernace](37-system-sleep.md#nvidia-dgx-spark-and-other-gb10-machines).

### Notebooky se Snapdragonem

Nainstalujte pomocí Snapdragon ISO. Omarchy nainstaluje firmware pro zvuk, baterii a grafiku pro váš model, takže funguje i na počítači, na kterém nikdy nebyl Windows.

Špičkovou volbou jsou **ASUS Zenbook A14** a **Zenbook A16**, hned za nimi je **Lenovo Yoga Slim 7x**. Všechny ověřené modely:

| Generace | Modely |
| --- | --- |
| Snapdragon X2 | Acer Swift Spin 14 AI; Anduril BlueChip; ASUS Zenbook A14 (UX3407NA) a Zenbook A16; HP OmniBook Ultra 14 a OmniBook X 14 (14-kr1); Lenovo ThinkPad T14s Gen 7 a Yoga Slim 7 (14Q8Y11); Microsoft Surface Laptop 8 (13.8" a 15") a Surface Pro 12th Edition |
| Snapdragon X | Acer Aspire 16 AI; ASUS Zenbook A14 (UX3407QA/RA), Zenbook 14 (UX3480QA), Vivobook S 14, S 15 a S 16 a ProArt PZ13; Dell XPS 13 9345 (včetně Googlebook) a Inspiron 14 5441; HP OmniBook X 14 (14-fe0), OmniBook 5 a OmniBook 3; Lenovo Yoga Slim 7x, ThinkPad T14s Gen 6, IdeaPad Slim 5x a IdeaCentre Mini; Microsoft Surface Laptop 7 (13.8" a 15"), Surface Pro 11 a Surface Pro 12-inch; Samsung Galaxy Book4 Edge 14" a 16" |
| Snapdragon 7c+ | HP OmniBook 3 (16-ct0) |

Další informace najdete na [Are We ARM Yet?](https://arewearmyet.com/).

### Raspberry Pi 4

Raspberry Pi 4 Model B provozuje Omarchy z ARM ISO, s Bluetooth a displeji až do 1440p.

## Virtuální stroje

Virtuální stroj (VM) vám umožní vyzkoušet si Omarchy uvnitř operačního systému, který už používáte, aniž byste cokoli instalovali na disk.

| Kde | Jak |
| --- | --- |
| Mac s Apple Silicon | [Try Omarchy](https://github.com/omacom/try-omarchy) spustí Omarchy ve virtuálním stroji na libovolném Macu s Apple Silicon s macOS 15 nebo novějším, aniž byste museli cokoli rozdělovat na oddíly nebo instalovat vedle macOS |
| VirtualBox | [Omarchy můžete spustit i v něm](https://github.com/omacom/omarchy/discussions/176), ale výkon pravděpodobně nebude skvělý |
| VMware Workstation na Windows 11 | [Omarchy už někdo zprovoznil i v něm](https://github.com/omacom/omarchy/discussions/572) |

Omarchy si můžete vyzkoušet i na skutečném PC, aniž byste ji instalovali: na uvítací obrazovce instalátoru stiskněte `Space`, jak je popsáno v [Instalace Omarchy](02-getting-started.md).

## Komunitní projekty

Tyto projekty vytvořili členové komunity, ne samotná Omarchy.

### Steam Deck

Steam Deck běží na Archu, což znamená, že na svém Steam Decku můžete spustit Omarchy. Altynbek Orumbayev má [kompletní skript pro nastavení a vysvětlení, jak na to](https://github.com/aorumbayev/deckarchy). Jak je to skvělé!

### NixOS

Omarchy je ve skutečnosti Arch + Hyprland, ale Henry Sipp [přenesl podstatu tohoto nastavení do NixOS](https://github.com/henrysipp/omarchy-nix). Takže pokud jste propadli Nixu, máte tady dobrý výchozí bod. Možná bude, možná nebude držet krok s nejnovějšími změnami v Omarchy, ale i tak je to docela paráda!

## Něco jiného!

Pokud se snažíte rozjet Omarchy na konfiguraci, která tady není popsaná, připojte se do kanálu #omarchy-on-other na [komunitním Discordu](https://discord.gg/tXFUdasqhY).
