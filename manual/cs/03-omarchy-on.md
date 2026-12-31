# Podporovaný hardware a virtuální počítače

Na PC s procesorem Intel nebo AMD nainstalujete Omarchy pomocí x86 ISO, jak je popsáno v [Instalace Omarchy](02-getting-started.md). Tato kapitola pokrývá všechno ostatní: počítače s ARM a Macy, které Omarchy podporuje, jak si ji vyzkoušet ve virtuálním počítači a komunitní projekty, které ji posouvají dál.

## Podporované počítače

| Počítač | Jak nainstalovat | Poznámky |
| --- | --- | --- |
| Macy s Apple Silicon (M1, M2, M3 a MacBook Neo) | Z macOS, vedle macOS | Viz [Omarchy pro Apple Silicon](05-mac-support.md#omarchy-for-apple-silicon) |
| Macy s Intelem | x86 ISO | Nahrazuje macOS. Viz [Macy s Intelem](05-mac-support.md#intel-macs) |
| Notebooky NVIDIA RTX Spark | ARM ISO | Viz [níže](#nvidia-rtx-spark-laptops) |
| NVIDIA DGX Spark | ARM ISO | Viz [níže](#nvidia-dgx-spark) |
| Notebooky se Snapdragonem | Snapdragon ISO | Viz [níže](#snapdragon-laptops) |
| Raspberry Pi 4 Model B | ARM ISO | Bluetooth a displeje až do 1440p |

### Notebooky NVIDIA RTX Spark

ASUS ProArt P14 a Dell XPS 16 Creator Edition jsou plně podporované. Nainstalujte je pomocí ARM ISO, stejně jako v [Instalace Omarchy](02-getting-started.md).

Nejprve aktualizujte firmware notebooku: s předběžnou verzí firmwaru se NVIDIA GPU nedokáže spustit a plochu místo ní vykresluje procesor.

### NVIDIA DGX Spark

Na DGX Spark běží kompletní desktop Omarchy, takže může sloužit jako váš každodenní počítač i jako stroj pro [lokální modely](32-ai.md#local-models). Nainstalujte pomocí ARM ISO. Režim spánku a hibernace jsou na tomto počítači vypnuté, viz [napájení, spánek a hibernace](37-system-sleep.md#nvidia-dgx-spark-and-other-gb10-machines).

### Notebooky se Snapdragonem

Nainstalujte pomocí Snapdragon ISO. Omarchy nainstaluje firmware pro zvuk, baterii a grafiku určený pro váš model, takže funguje i na počítači, na kterém nikdy nebyl Windows.

Nejlepší volbou jsou **ASUS Zenbook A14** a **Zenbook A16**, těsně za nimi je **Lenovo Yoga Slim 7x**. Všechny ověřené modely:

| Generace | Modely |
| --- | --- |
| Snapdragon X2 | Acer Swift Spin 14 AI; Anduril BlueChip; ASUS Zenbook A14 (UX3407NA) a Zenbook A16; HP OmniBook Ultra 14 a OmniBook X 14 (14-kr1); Lenovo ThinkPad T14s Gen 7, Yoga Slim 7x Gen 11 (14Q8Y11) a IdeaPad Slim 5 (15Q8Y11); Microsoft Surface Laptop 8 (13.8" a 15") a Surface Pro 12th Edition |
| Snapdragon X | Acer Aspire 16 AI; ASUS Zenbook A14 (UX3407QA/RA), Zenbook 14 (UX3480QA), Vivobook S 14, S 15 a S 16 a ProArt PZ13; Dell XPS 13 9345 (včetně Googlebook) a Inspiron 14 5441; HP OmniBook X 14 (14-fe0), OmniBook 5 a OmniBook 3 (14-hz0 a 16-bz0); Lenovo Yoga Slim 7x (Gen 9, 14Q8X9), ThinkPad T14s Gen 6, IdeaPad Slim 5x a IdeaCentre Mini; Microsoft Surface Laptop 7 (13.8" a 15"), Surface Pro 11 a Surface Pro 12-inch; Samsung Galaxy Book4 Edge 14" a 16" |
| Snapdragon 7c+ | HP OmniBook 3 (16-ct0) |

Další informace najdete na [Are We ARM Yet?](https://arewearmyet.com/).

### Raspberry Pi 4

Na Raspberry Pi 4 Model B běží Omarchy z ARM ISO, s Bluetooth a displeji až do 1440p.

## Virtuální počítače

Virtuální počítač (VM) vám umožní vyzkoušet Omarchy uvnitř operačního systému, který už používáte, aniž byste cokoli instalovali na disk.

| Kde | Jak |
| --- | --- |
| Mac s Apple Silicon | [Try Omarchy](https://github.com/omacom/try-omarchy) spustí Omarchy ve virtuálním počítači na jakémkoli Macu s Apple Silicon a macOS 15 nebo novějším, aniž byste museli cokoli rozdělovat na disku nebo instalovat vedle macOS |
| VirtualBox | [Omarchy můžete spustit i v něm](https://github.com/omacom/omarchy/discussions/176), ale výkon pravděpodobně nebude skvělý |
| VMware Workstation na Windows 11 | [Omarchy byla zprovozněna i v ní](https://github.com/omacom/omarchy/discussions/572) |

Omarchy si můžete vyzkoušet i na skutečném PC, aniž byste ji instalovali: na uvítací obrazovce instalátoru stiskněte `Space`, jak je popsáno v [Instalace Omarchy](02-getting-started.md).

## Komunitní projekty

Tyto projekty vytvářejí členové komunity, ne samotná Omarchy.

### Steam Deck

Steam Deck běží na Archu, což znamená, že na svém Steam Decku můžete spustit Omarchy. Altynbek Orumbayev k tomu má [kompletní instalační skript a vysvětlení, jak na to](https://github.com/aorumbayev/deckarchy). No není to skvělé!

### NixOS

Omarchy je ve skutečnosti Arch + Hyprland, ale Henry Sipp [přenesl podstatu tohoto nastavení do NixOS](https://github.com/henrysipp/omarchy-nix). Takže pokud jste propadli Nixu, tady máte dobrý výchozí bod. Může, ale nemusí držet krok s nejnovějšími změnami v Omarchy, ale i tak je to docela super!

## Něco jiného!

Pokud se snažíte rozběhnout Omarchy na konfiguraci, kterou tady nepokrýváme, připojte se ke kanálu #omarchy-on-other na [komunitním Discordu](https://discord.gg/tXFUdasqhY).
