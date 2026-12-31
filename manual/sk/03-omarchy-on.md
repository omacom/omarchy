# Podporovaný hardvér a virtuálne stroje

Na PC s procesorom Intel alebo AMD nainštalujete Omarchy pomocou x86 ISO, ako je opísané v [Inštalácia Omarchy](02-getting-started.md). Táto kapitola pokrýva všetko ostatné: ARM stroje a Macy, ktoré Omarchy podporuje, ako si ju vyskúšať vo virtuálnom stroji a komunitné projekty, ktoré ju posúvajú ďalej.

## Podporované stroje

| Stroj | Ako nainštalovať | Poznámky |
| --- | --- | --- |
| Macy s Apple Silicon (M1, M2, M3 a MacBook Neo) | Z macOS, popri macOS | Pozri [Omarchy pre Apple Silicon](05-mac-support.md#omarchy-for-apple-silicon) |
| Macy s Intelom | x86 ISO | Nahradí macOS. Pozri [Macy s Intelom](05-mac-support.md#intel-macs) |
| Laptopy NVIDIA RTX Spark | ARM ISO | Pozri [nižšie](#nvidia-rtx-spark-laptops) |
| NVIDIA DGX Spark | ARM ISO | Pozri [nižšie](#nvidia-dgx-spark) |
| Laptopy Snapdragon | Snapdragon ISO | Pozri [nižšie](#snapdragon-laptops) |
| Raspberry Pi 4 Model B | ARM ISO | Bluetooth a displeje až do 1440p |

### NVIDIA RTX Spark laptops

ASUS ProArt P14 a Dell XPS 16 Creator Edition sú plne podporované. Nainštalujte pomocou ARM ISO, ako v [Inštalácia Omarchy](02-getting-started.md).

Najprv aktualizujte firmvér laptopu: na predbežnom firmvéri sa NVIDIA GPU nedokáže spustiť a pracovnú plochu namiesto toho vykresľuje procesor.

### NVIDIA DGX Spark

DGX Spark prevádzkuje kompletnú pracovnú plochu Omarchy, takže môže byť vaším každodenným počítačom aj strojom pre [lokálne modely](32-ai.md#local-models). Nainštalujte pomocou ARM ISO. Uspávanie a hibernácia sú na tomto stroji vypnuté, pozri [napájanie, spánok a hibernácia](37-system-sleep.md#nvidia-dgx-spark-and-other-gb10-machines).

### Snapdragon laptops

Nainštalujte pomocou Snapdragon ISO. Omarchy nainštaluje firmvér zvuku, batérie a grafiky pre váš model, takže funguje aj na stroji, ktorý na sebe nikdy nemal Windows.

Vlajkovými voľbami sú **ASUS Zenbook A14** a **Zenbook A16**, hneď za nimi je **Lenovo Yoga Slim 7x**. Všetky overené modely:

| Generácia | Modely |
| --- | --- |
| Snapdragon X2 | Acer Swift Spin 14 AI; Anduril BlueChip; ASUS Zenbook A14 (UX3407NA) a Zenbook A16; HP OmniBook Ultra 14 a OmniBook X 14 (14-kr1); Lenovo ThinkPad T14s Gen 7 a Yoga Slim 7 (14Q8Y11); Microsoft Surface Laptop 8 (13.8" a 15") a Surface Pro 12th Edition |
| Snapdragon X | Acer Aspire 16 AI; ASUS Zenbook A14 (UX3407QA/RA), Zenbook 14 (UX3480QA), Vivobook S 14, S 15 a S 16 a ProArt PZ13; Dell XPS 13 9345 (vrátane Googlebook) a Inspiron 14 5441; HP OmniBook X 14 (14-fe0), OmniBook 5 a OmniBook 3; Lenovo Yoga Slim 7x, ThinkPad T14s Gen 6, IdeaPad Slim 5x a IdeaCentre Mini; Microsoft Surface Laptop 7 (13.8" a 15"), Surface Pro 11 a Surface Pro 12-inch; Samsung Galaxy Book4 Edge 14" a 16" |
| Snapdragon 7c+ | HP OmniBook 3 (16-ct0) |

Viac nájdete na [Are We ARM Yet?](https://arewearmyet.com/).

### Raspberry Pi 4

Raspberry Pi 4 Model B prevádzkuje Omarchy z ARM ISO, s Bluetooth a displejmi až do 1440p.

## Virtuálne stroje

Virtuálny stroj (VM) vám umožní vyskúšať Omarchy vnútri operačného systému, ktorý už používate, bez toho, aby ste si čokoľvek inštalovali na disk.

| Kde | Ako |
| --- | --- |
| Mac s Apple Silicon | [Try Omarchy](https://github.com/omacom/try-omarchy) prevádzkuje Omarchy vo virtuálnom stroji na ľubovoľnom Macu s Apple Silicon s macOS 15 alebo novším, bez potreby čokoľvek deliť na partície alebo inštalovať popri macOS |
| VirtualBox | [Omarchy môžete spustiť aj v ňom](https://github.com/omacom/omarchy/discussions/176), ale výkon pravdepodobne nebude skvelý |
| VMware Workstation na Windows 11 | [Omarchy sa podarilo rozbehnúť aj v nej](https://github.com/omacom/omarchy/discussions/572) |

Omarchy si môžete vyskúšať aj na skutočnom PC bez inštalácie: stlačte `Space` na uvítacej obrazovke inštalátora, ako je opísané v [Inštalácia Omarchy](02-getting-started.md).

## Komunitné projekty

Tieto vytvárajú členovia komunity, nie samotná Omarchy.

### Steam Deck

Steam Deck beží na Archu, čo znamená, že na svojom Steam Decku môžete spustiť Omarchy. Altynbek Orumbayev má [kompletný inštalačný skript a vysvetlenie, ako na to](https://github.com/aorumbayev/deckarchy). Nie je to super!

### NixOS

Omarchy je v skutočnosti Arch + Hyprland, ale Henry Sipp [preniesol podstatu tohto nastavenia do NixOS](https://github.com/henrysipp/omarchy-nix). Takže ak ste prepadli Nixu, tu máte dobrý východiskový bod. Môže, ale nemusí zostať aktuálny voči najnovším zmenám v Omarchy, ale aj tak je dosť super!

## Niečo iné!

Ak sa snažíte rozbehnúť Omarchy na konfigurácii, ktorá tu nie je pokrytá, pripojte sa ku kanálu #omarchy-on-other na [komunitnom Discorde](https://discord.gg/tXFUdasqhY).
