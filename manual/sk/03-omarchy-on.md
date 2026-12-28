# Podporovaný hardvér a virtuálne stroje

Na PC s procesorom Intel alebo AMD nainštalujete Omarchy pomocou x86 ISO, ako je popísané v [Inštalácia Omarchy](02-getting-started.md). Táto kapitola pokrýva všetko ostatné: ARM stroje a Macy, ktoré Omarchy podporuje, ako si ho vyskúšať vo virtuálnom stroji a komunitné projekty, ktoré ho posúvajú ďalej.

## Podporované stroje

| Stroj | Ako nainštalovať | Poznámky |
| --- | --- | --- |
| Apple Silicon Macy (M1, M2, M3 a MacBook Neo) | Z macOS, popri macOS | Pozrite [Omarchy pre Apple Silicon](05-mac-support.md#omarchy-for-apple-silicon) |
| Intel Macy | x86 ISO | Nahrádza macOS. Pozrite [Intel Macy](05-mac-support.md#intel-macs) |
| Laptopy NVIDIA RTX Spark | ARM ISO | Pozrite [nižšie](#nvidia-rtx-spark-laptops) |
| NVIDIA DGX Spark | ARM ISO | Pozrite [nižšie](#nvidia-dgx-spark) |
| Laptopy Snapdragon | Snapdragon ISO | Pozrite [nižšie](#snapdragon-laptops) |
| Raspberry Pi 4 Model B | ARM ISO | Bluetooth a displeje až do 1440p |

### Laptopy NVIDIA RTX Spark

ASUS ProArt P14 a Dell XPS 16 Creator Edition sú plne podporované. Nainštalujte pomocou ARM ISO, ako v [Inštalácia Omarchy](02-getting-started.md).

Najprv aktualizujte firmvér laptopu: pri predprodukčnom firmvéri sa NVIDIA GPU nedokáže spustiť a desktop namiesto toho vykresľuje procesor.

### NVIDIA DGX Spark

DGX Spark prevádzkuje kompletný desktop Omarchy, takže môže byť vaším každodenným počítačom aj strojom na [lokálne modely](32-ai.md#local-models). Nainštalujte pomocou ARM ISO. Uspávanie a hibernácia sú na tomto stroji vypnuté, pozrite [napájanie, spánok a hibernácia](37-system-sleep.md#nvidia-dgx-spark-and-other-gb10-machines).

### Laptopy Snapdragon

Nainštalujte pomocou Snapdragon ISO. Omarchy nainštaluje firmvér zvuku, batérie a grafiky pre váš model, takže funguje aj na stroji, na ktorom nikdy nebol Windows.

| Ako dobre | Modely |
| --- | --- |
| Najlepšie podporované | ASUS Zenbook A14 a Zenbook A16 |
| Hneď za nimi | Lenovo Yoga Slim 7x |
| Fungujú tiež | ASUS Zenbook 14, Vivobook S 15 a S 16 a ProArt PZ13; Lenovo IdeaPad Slim 5x a IdeaCentre Mini; Microsoft Surface Laptop 7, Surface Laptop 8 a Surface Pro 11; HP OmniBook X 14 a OmniBook 3; Acer Aspire 16 AI; Samsung Galaxy Book4 Edge 14; Anduril BlueChip |

Viac nájdete na [Are We ARM Yet?](https://arewearmyet.com/).

### Raspberry Pi 4

Raspberry Pi 4 Model B prevádzkuje Omarchy z ARM ISO, s Bluetooth a displejmi až do 1440p.

## Virtuálne stroje

Virtuálny stroj (VM) vám umožní vyskúšať si Omarchy vnútri operačného systému, ktorý už používate, bez toho, aby ste čokoľvek inštalovali na svoj disk.

| Kde | Ako |
| --- | --- |
| Apple Silicon Mac | [Vyskúšajte Omarchy](https://github.com/omacom/try-omarchy) prevádzkuje Omarchy vo virtuálnom stroji na akomkoľvek Apple Silicon Macu s macOS 15 alebo novším, bez toho, aby ste museli čokoľvek deliť na partície alebo inštalovať popri macOS |
| VirtualBox | [Omarchy môžete spustiť aj v ňom](https://github.com/omacom/omarchy/discussions/176), ale výkon pravdepodobne nebude skvelý |
| VMware Workstation na Windows 11 | [Omarchy bolo nastavené aj v ňom](https://github.com/omacom/omarchy/discussions/572) |

Omarchy si môžete vyskúšať aj na skutočnom PC bez inštalácie: stlačte `Space` na uvítacej obrazovke inštalátora, ako je popísané v [Inštalácia Omarchy](02-getting-started.md).

## Komunitné projekty

Tieto vytvorili členovia komunity, nie samotné Omarchy.

### Steam Deck

Steam Deck beží na Arch, čo znamená, že Omarchy môžete spustiť aj na svojom Steam Decku. Altynbek Orumbayev má [kompletný inštalačný skript a vysvetlenie, ako na to](https://github.com/aorumbayev/deckarchy). Nie je to super!

### NixOS

Omarchy je v skutočnosti Arch + Hyprland, ale Henry Sipp [preniesol podstatu tohto nastavenia do NixOS](https://github.com/henrysipp/omarchy-nix). Takže ak ste prepadli Nixu, tu máte dobrý východiskový bod. Môže, ale nemusí zostať aktuálne voči najnovším zmenám v Omarchy, ale aj tak je to celkom super!

## Niečo iné!

Ak sa snažíte rozbehnúť Omarchy na konfigurácii, ktorá tu nie je pokrytá, pridajte sa do kanála #omarchy-on-other na [komunitnom Discorde](https://discord.gg/tXFUdasqhY).
