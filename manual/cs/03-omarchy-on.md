# Podporovaný hardware a virtuální stroje

Na PC s procesorem Intel nebo AMD nainstalujete Omarchy pomocí x86 ISO, jak popisuje [Instalace Omarchy](02-getting-started.md). Tato kapitola pokrývá všechno ostatní: ARM počítače a Macy, které Omarchy podporuje, a jak si ho vyzkoušet ve virtuálním stroji.

## Podporované počítače

| Počítač | Jak nainstalovat | Poznámky |
| --- | --- | --- |
| Macy s Apple Silicon (M1, M2, M3 a MacBook Neo) | Z macOS, vedle macOS | Viz [Omarchy pro Apple Silicon](05-mac-support.md#omarchy-for-apple-silicon) |
| Macy s Intelem | x86 ISO | Nahradí macOS. Viz [Macy s Intelem](05-mac-support.md#intel-macs) |
| Notebooky NVIDIA RTX Spark | ARM ISO | Viz [níže](#nvidia-rtx-spark-laptops) |
| NVIDIA DGX Spark | ARM ISO | Viz [níže](#nvidia-dgx-spark) |
| Notebooky Snapdragon | Snapdragon ISO | Viz [níže](#snapdragon-laptops) |
| Raspberry Pi 4 Model B | ARM ISO | Bluetooth a displeje až do 1440p |

### Notebooky NVIDIA RTX Spark

ASUS ProArt P14 a Dell XPS 16 Creator Edition jsou plně podporované. Nainstalujte je pomocí ARM ISO, jak popisuje [Instalace Omarchy](02-getting-started.md). Pracujeme na tom, abychom brzy certifikovali i počítače RTX Spark od MSI, Lenovo a HP.

Nejprve aktualizujte firmware notebooku: s předprodukčním firmwarem se NVIDIA GPU nedokáže spustit a plochu místo ní vykresluje procesor.

### NVIDIA DGX Spark

Na DGX Spark běží kompletní desktop Omarchy, takže může být vaším každodenním počítačem i mašinou pro [lokální modely](32-ai.md#local-models). Nainstalujte ho pomocí ARM ISO. Uspání a hibernace jsou na tomto počítači vypnuté, viz [napájení, spánek a hibernace](37-system-sleep.md#nvidia-dgx-spark-and-other-gb10-machines).

### Notebooky Snapdragon

Nainstalujte je pomocí Snapdragon ISO. Omarchy nainstaluje firmware pro zvuk, baterii a grafiku pro váš model, takže funguje i na počítači, na kterém nikdy nebyl Windows.

Vlajkovými tipy jsou **ASUS Zenbook A14** a **Zenbook A16** a **Lenovo Yoga Slim 7x**. Všechny ověřené modely:

| Generace | Modely |
| --- | --- |
| Snapdragon X2 | Acer Swift Spin 14 AI; Anduril BlueChip; ASUS Zenbook A14 (UX3407NA) a Zenbook A16; HP OmniBook Ultra 14 a OmniBook X 14 (14-kr1); Lenovo ThinkPad T14s Gen 7, Yoga Slim 7x Gen 11 (14Q8Y11) a IdeaPad Slim 5 (15Q8Y11); Microsoft Surface Laptop 8 (13.8" a 15") a Surface Pro 12th Edition |
| Snapdragon X | Acer Aspire 16 AI; ASUS Zenbook A14 (UX3407QA/RA), Zenbook 14 (UX3480QA), Vivobook S 14, S 15 a S 16 a ProArt PZ13; Dell XPS 13 9345 (včetně Googlebook) a Inspiron 14 5441; HP OmniBook X 14 (14-fe0), OmniBook 5 a OmniBook 3 (14-hz0 a 16-bz0); Lenovo Yoga Slim 7x (Gen 9, 14Q8X9), ThinkPad T14s Gen 6, IdeaPad Slim 5x a IdeaCentre Mini; Microsoft Surface Laptop 7 (13.8" a 15"), Surface Pro 11 a Surface Pro 12-inch; Samsung Galaxy Book4 Edge 14" a 16" |
| Snapdragon 7c+ | HP OmniBook 3 (16-ct0) |

Další informace najdete na [Are We ARM Yet?](https://arewearmyet.com/).

### Raspberry Pi 4

Na Raspberry Pi 4 Model B běží Omarchy z ARM ISO, s Bluetooth a displeji až do 1440p.

## Virtuální stroje

Virtuální stroj (VM) vám umožní vyzkoušet si Omarchy uvnitř operačního systému, který už používáte, aniž byste cokoli instalovali na disk.

| Kde | Jak |
| --- | --- |
| Mac s Apple Silicon | [Try Omarchy](https://github.com/omacom/try-omarchy) spustí Omarchy ve virtuálním stroji na jakémkoli Macu s Apple Silicon s macOS 15 nebo novějším, aniž byste museli cokoli rozdělovat na disku nebo instalovat vedle macOS |
| VirtualBox | [Omarchy můžete spustit i v něm](https://github.com/omacom/omarchy/discussions/176), ale výkon pravděpodobně nebude nic moc |
| VMware Workstation ve Windows 11 | [Omarchy už někdo rozběhl i tam](https://github.com/omacom/omarchy/discussions/572) |

Už Omarchy používáte? Omamox v něm spustí další počítače s Omarchy, což se hodí, když si chcete něco vyzkoušet nebo dát agentovi jeho vlastní počítač. Nainstalujte ho příkazem `omarchy pkg add omamox` a pak spusťte `omarchy vm open`.

Omarchy si můžete vyzkoušet i na skutečném PC, aniž byste ho instalovali: na uvítací obrazovce instalátoru stiskněte `Space`, jak popisuje [Instalace Omarchy](02-getting-started.md).

## Něco jiného!

Pokud se snažíte rozběhnout Omarchy na konfiguraci, kterou tady nepokrýváme, připojte se ke kanálu #omarchy-on-other na [komunitním Discordu](https://discord.gg/tXFUdasqhY).
