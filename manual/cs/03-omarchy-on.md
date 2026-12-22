# Podporovaný hardware a virtuální počítače

Na PC s procesorem Intel nebo AMD nainstalujete Omarchy pomocí x86 ISO, jak je popsáno v [Instalace Omarchy](02-getting-started.md). Tato kapitola pokrývá všechno ostatní: ARM počítače a Macy, které Omarchy podporuje, jak si ji vyzkoušet ve virtuálním počítači a komunitní projekty, které ji posouvají dál.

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

ASUS ProArt P14 a Dell XPS 16 Creator Edition jsou plně podporované. Nainstalujte pomocí ARM ISO, stejně jako v [Instalace Omarchy](02-getting-started.md).

Nejprve aktualizujte firmware notebooku: na předběžném firmwaru se NVIDIA GPU nedokáže spustit a plochu místo ní vykresluje procesor.

### NVIDIA DGX Spark

DGX Spark spustí kompletní plochu Omarchy, takže to může být váš každodenní počítač i mašina pro [lokální modely](32-ai.md#local-models). Nainstalujte pomocí ARM ISO. Režim spánku a hibernace jsou na tomto počítači vypnuté, viz [napájení, spánek a hibernace](37-system-sleep.md#nvidia-dgx-spark-and-other-gb10-machines).

### Notebooky se Snapdragonem

Nainstalujte pomocí Snapdragon ISO. Omarchy nainstaluje firmware pro zvuk, baterii a grafiku pro váš model, takže funguje i na počítači, na kterém nikdy nebyl Windows.

| Jak dobře | Modely |
| --- | --- |
| Nejlépe podporované | ASUS Zenbook A14 a Zenbook A16 |
| Hned za nimi | Lenovo Yoga Slim 7x |
| Také fungují | ASUS Zenbook 14, Vivobook S 15 a S 16 a ProArt PZ13; Lenovo IdeaPad Slim 5x a IdeaCentre Mini; Microsoft Surface Laptop 7, Surface Laptop 8 a Surface Pro 11; HP OmniBook X 14 a OmniBook 3; Acer Aspire 16 AI; Samsung Galaxy Book4 Edge 14; Anduril BlueChip |

Další informace najdete na [Are We ARM Yet?](https://arewearmyet.com/).

### Raspberry Pi 4

Raspberry Pi 4 Model B spustí Omarchy z ARM ISO, s Bluetooth a displeji až do 1440p.

## Virtuální počítače

Virtuální počítač (VM) vám umožní vyzkoušet Omarchy uvnitř operačního systému, který už používáte, aniž byste cokoli instalovali na disk.

| Kde | Jak |
| --- | --- |
| Mac s Apple Silicon | [Try Omarchy](https://github.com/omacom/try-omarchy) spustí Omarchy ve virtuálním počítači na jakémkoli Macu s Apple Silicon s macOS 15 nebo novějším, aniž byste museli cokoli rozdělovat na oddíly nebo instalovat vedle macOS |
| VirtualBox | [Omarchy spustíte i v něm](https://github.com/omacom/omarchy/discussions/176), ale výkon asi nebude skvělý |
| VMware Workstation ve Windows 11 | [Omarchy se podařilo zprovoznit i v něm](https://github.com/omacom/omarchy/discussions/572) |

Omarchy si můžete vyzkoušet i na skutečném PC, aniž byste ji instalovali: na uvítací obrazovce instalátoru stiskněte `Space`, jak je popsáno v [Instalace Omarchy](02-getting-started.md).

## Komunitní projekty

Ty vytvářejí členové komunity, ne samotná Omarchy.

### Steam Deck

Steam Deck běží na Archu, což znamená, že na svém Steam Decku můžete spustit Omarchy. Altynbek Orumbayev má [kompletní instalační skript a vysvětlení, jak na to](https://github.com/aorumbayev/deckarchy). Není to paráda!

### NixOS

Omarchy je ve skutečnosti Arch + Hyprland, ale Henry Sipp [podstatu tohoto nastavení přenesl na NixOS](https://github.com/henrysipp/omarchy-nix). Takže pokud jste už úplně propadli Nixu, tady máte dobrý výchozí bod. Možná bude držet krok s nejnovějšími změnami v Omarchy, možná ne, ale i tak je to docela paráda!

## Něco jiného!

Pokud se snažíte zprovoznit Omarchy na konfiguraci, která tu není popsaná, připojte se ke kanálu #omarchy-on-other na [komunitním Discordu](https://discord.gg/tXFUdasqhY).
