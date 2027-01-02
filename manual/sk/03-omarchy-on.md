# Podporovaný hardvér a virtuálne stroje

Na PC s procesorom Intel alebo AMD nainštalujete Omarchy pomocou x86 ISO, ako je opísané v [Inštalácia Omarchy](02-getting-started.md). Táto kapitola pokrýva všetko ostatné: ARM stroje a Macy, ktoré Omarchy podporuje, a ako si ho vyskúšať vo virtuálnom stroji.

## Podporované stroje

| Stroj | Ako inštalovať | Poznámky |
| --- | --- | --- |
| Macy s Apple Silicon (M1, M2, M3 a MacBook Neo) | Z macOS, popri macOS | Pozrite si [Omarchy pre Apple Silicon](05-mac-support.md#omarchy-for-apple-silicon) |
| Macy s Intel | x86 ISO | Nahrádza macOS. Pozrite si [Macy s Intel](05-mac-support.md#intel-macs) |
| Laptopy NVIDIA RTX Spark | ARM ISO | Pozrite si [nižšie](#nvidia-rtx-spark-laptops) |
| NVIDIA DGX Spark | ARM ISO | Pozrite si [nižšie](#nvidia-dgx-spark) |
| Laptopy Snapdragon | Snapdragon ISO | Pozrite si [nižšie](#snapdragon-laptops) |
| Raspberry Pi 4 Model B | ARM ISO | Bluetooth a displeje až do 1440p |

### Laptopy NVIDIA RTX Spark

ASUS ProArt P14 a Dell XPS 16 Creator Edition sú plne podporované. Inštalujte pomocou ARM ISO, ako v [Inštalácia Omarchy](02-getting-started.md). Pracujeme na tom, aby sme čoskoro certifikovali aj stroje RTX Spark od MSI, Lenovo a HP.

Najprv aktualizujte firmvér laptopu: pri predprodukčnom firmvéri sa NVIDIA GPU nedokáže spustiť a pracovnú plochu namiesto nej vykresľuje procesor.

### NVIDIA DGX Spark

DGX Spark prevádzkuje kompletnú pracovnú plochu Omarchy, takže môže byť vaším každodenným počítačom aj strojom pre [lokálne modely](32-ai.md#local-models). Inštalujte pomocou ARM ISO. Uspávanie a hibernácia sú na tomto stroji vypnuté, pozrite si [napájanie, spánok a hibernácia](37-system-sleep.md#nvidia-dgx-spark-and-other-gb10-machines).

### Laptopy Snapdragon

Inštalujte pomocou Snapdragon ISO. Omarchy nainštaluje firmvér pre zvuk, batériu a grafiku pre váš model, takže funguje aj na stroji, na ktorom nikdy nebol Windows.

Najlepšie voľby sú **ASUS Zenbook A14** a **Zenbook A16** a **Lenovo Yoga Slim 7x**. Všetky overené modely:

| Generácia | Modely |
| --- | --- |
| Snapdragon X2 | Acer Swift Spin 14 AI; Anduril BlueChip; ASUS Zenbook A14 (UX3407NA) a Zenbook A16; HP OmniBook Ultra 14 a OmniBook X 14 (14-kr1); Lenovo ThinkPad T14s Gen 7, Yoga Slim 7x Gen 11 (14Q8Y11) a IdeaPad Slim 5 (15Q8Y11); Microsoft Surface Laptop 8 (13.8" a 15") a Surface Pro 12th Edition |
| Snapdragon X | Acer Aspire 16 AI; ASUS Zenbook A14 (UX3407QA/RA), Zenbook 14 (UX3480QA), Vivobook S 14, S 15 a S 16 a ProArt PZ13; Dell XPS 13 9345 (vrátane Googlebook) a Inspiron 14 5441; HP OmniBook X 14 (14-fe0), OmniBook 5 a OmniBook 3 (14-hz0 a 16-bz0); Lenovo Yoga Slim 7x (Gen 9, 14Q8X9), ThinkPad T14s Gen 6, IdeaPad Slim 5x a IdeaCentre Mini; Microsoft Surface Laptop 7 (13.8" a 15"), Surface Pro 11 a Surface Pro 12-inch; Samsung Galaxy Book4 Edge 14" a 16" |
| Snapdragon 7c+ | HP OmniBook 3 (16-ct0) |

Ďalšie informácie nájdete na [Are We ARM Yet?](https://arewearmyet.com/).

### Raspberry Pi 4

Raspberry Pi 4 Model B prevádzkuje Omarchy z ARM ISO, s Bluetooth a displejmi až do 1440p.

## Virtuálne stroje

Virtuálny stroj (VM) vám umožní vyskúšať si Omarchy vnútri operačného systému, ktorý už používate, bez toho, aby ste čokoľvek inštalovali na disk.

| Kde | Ako |
| --- | --- |
| Mac s Apple Silicon | [Try Omarchy](https://github.com/omacom/try-omarchy) prevádzkuje Omarchy vo virtuálnom stroji na každom Macu s Apple Silicon so systémom macOS 15 alebo novším, bez potreby čokoľvek deliť na partície alebo inštalovať popri macOS |
| VirtualBox | [Omarchy môžete spustiť aj vnútri neho](https://github.com/omacom/omarchy/discussions/176), ale výkon pravdepodobne nebude skvelý |
| VMware Workstation on Windows 11 | [Omarchy bol nastavený aj vnútri neho](https://github.com/omacom/omarchy/discussions/572) |

Už používate Omarchy? Omamox v ňom prevádzkuje ďalšie stroje s Omarchy, čo sa hodí, keď si chcete niečo vyskúšať alebo dať agentovi jeho vlastný počítač. Nainštalujte ho pomocou `omarchy pkg add omamox`, potom spustite `omarchy vm open`.

Omarchy si môžete vyskúšať aj na skutočnom PC bez inštalácie: stlačte `Space` na uvítacej obrazovke inštalátora, ako je opísané v [Inštalácia Omarchy](02-getting-started.md).

## Niečo iné!

Ak sa snažíte rozbehnúť Omarchy na konfigurácii, ktorá tu nie je pokrytá, pripojte sa ku kanálu #omarchy-on-other na [komunitnom Discorde](https://discord.gg/tXFUdasqhY).
