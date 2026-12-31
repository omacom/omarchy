# Podporovaný hardvér a virtuálne stroje

Na PC s procesorom Intel alebo AMD nainštalujete Omarchy pomocou x86 ISO, ako je popísané v časti [Inštalácia Omarchy](02-getting-started.md). Táto kapitola pokrýva všetko ostatné: zariadenia ARM a počítače Mac, ktoré Omarchy podporuje, ako si ho vyskúšať vo virtuálnom stroji a komunitné projekty, ktoré ho posúvajú ďalej.

## Podporované zariadenia

| Zariadenie | Ako nainštalovať | Poznámky |
| --- | --- | --- |
| Počítače Mac s Apple Silicon (M1, M2, M3 a MacBook Neo) | Z macOS, popri macOS | Pozrite si [Omarchy pre Apple Silicon](05-mac-support.md#omarchy-for-apple-silicon) |
| Počítače Mac s Intelom | x86 ISO | Nahrádza macOS. Pozrite si [Počítače Mac s Intelom](05-mac-support.md#intel-macs) |
| Notebooky NVIDIA RTX Spark | ARM ISO | Pozrite si [nižšie](#nvidia-rtx-spark-laptops) |
| NVIDIA DGX Spark | ARM ISO | Pozrite si [nižšie](#nvidia-dgx-spark) |
| Notebooky so Snapdragonom | Snapdragon ISO | Pozrite si [nižšie](#snapdragon-laptops) |
| Raspberry Pi 4 Model B | ARM ISO | Bluetooth a displeje až do 1440p |

### NVIDIA RTX Spark laptops

ASUS ProArt P14 a Dell XPS 16 Creator Edition sú plne podporované. Nainštalujte pomocou ARM ISO, ako v časti [Inštalácia Omarchy](02-getting-started.md).

Najprv aktualizujte firmvér notebooku: na predprodukčnom firmvéri sa NVIDIA GPU nedokáže spustiť a pracovnú plochu namiesto toho vykresľuje procesor.

### NVIDIA DGX Spark

Na DGX Spark beží kompletná pracovná plocha Omarchy, takže môže byť vaším počítačom na každý deň aj krabicou na [lokálne modely](32-ai.md#local-models). Nainštalujte pomocou ARM ISO. Režim spánku a hibernácia sú na tomto zariadení vypnuté, pozrite si [napájanie, spánok a hibernáciu](37-system-sleep.md#nvidia-dgx-spark-and-other-gb10-machines).

### Snapdragon laptops

Nainštalujte pomocou Snapdragon ISO. Omarchy nainštaluje firmvér zvuku, batérie a grafiky pre váš model, takže funguje aj na zariadení, na ktorom nikdy nebol Windows.

Jednoznačnou voľbou sú **ASUS Zenbook A14** a **Zenbook A16**, hneď za nimi je **Lenovo Yoga Slim 7x**. Všetky overené modely:

| Generácia | Modely |
| --- | --- |
| Snapdragon X2 | Acer Swift Spin 14 AI; Anduril BlueChip; ASUS Zenbook A14 (UX3407NA) a Zenbook A16; HP OmniBook Ultra 14 a OmniBook X 14 (14-kr1); Lenovo ThinkPad T14s Gen 7, Yoga Slim 7x Gen 11 (14Q8Y11) a IdeaPad Slim 5 (15Q8Y11); Microsoft Surface Laptop 8 (13.8" a 15") a Surface Pro 12th Edition |
| Snapdragon X | Acer Aspire 16 AI; ASUS Zenbook A14 (UX3407QA/RA), Zenbook 14 (UX3480QA), Vivobook S 14, S 15 a S 16 a ProArt PZ13; Dell XPS 13 9345 (vrátane Googlebook) a Inspiron 14 5441; HP OmniBook X 14 (14-fe0), OmniBook 5 a OmniBook 3 (14-hz0 a 16-bz0); Lenovo Yoga Slim 7x (Gen 9, 14Q8X9), ThinkPad T14s Gen 6, IdeaPad Slim 5x a IdeaCentre Mini; Microsoft Surface Laptop 7 (13.8" a 15"), Surface Pro 11 a Surface Pro 12-inch; Samsung Galaxy Book4 Edge 14" a 16" |
| Snapdragon 7c+ | HP OmniBook 3 (16-ct0) |

Ďalšie informácie nájdete na [Are We ARM Yet?](https://arewearmyet.com/).

### Raspberry Pi 4

Na Raspberry Pi 4 Model B beží Omarchy z ARM ISO, s Bluetooth a displejmi až do 1440p.

## Virtuálne stroje

Virtuálny stroj (VM) vám umožní vyskúšať si Omarchy vnútri operačného systému, ktorý už používate, bez toho, aby ste si čokoľvek inštalovali na disk.

| Kde | Ako |
| --- | --- |
| Mac s Apple Silicon | [Try Omarchy](https://github.com/omacom/try-omarchy) spustí Omarchy vo virtuálnom stroji na každom Macu s Apple Silicon s macOS 15 alebo novším, bez toho, aby ste museli čokoľvek deliť na partície alebo inštalovať popri macOS |
| VirtualBox | [Omarchy spustíte aj v ňom](https://github.com/omacom/omarchy/discussions/176), ale výkon pravdepodobne nebude skvelý |
| VMware Workstation na Windows 11 | [Omarchy rozbehali aj v ňom](https://github.com/omacom/omarchy/discussions/572) |

Omarchy si môžete vyskúšať aj na skutočnom PC bez inštalácie: stlačte `Space` na uvítacej obrazovke inštalátora, ako je popísané v časti [Inštalácia Omarchy](02-getting-started.md).

## Komunitné projekty

Tieto projekty vytvárajú členovia komunity, nie samotné Omarchy.

### Steam Deck

Steam Deck beží na Archu, čo znamená, že Omarchy môžete spustiť aj na svojom Steam Decku. Altynbek Orumbayev má [kompletný inštalačný skript aj vysvetlenie, ako na to](https://github.com/aorumbayev/deckarchy). Aké je to super!

### NixOS

Omarchy je v skutočnosti Arch + Hyprland, ale Henry Sipp [preniesol podstatu tejto zostavy do NixOS](https://github.com/henrysipp/omarchy-nix). Takže ak vás už Nix úplne dostal, tu máte dobrý východiskový bod. Možno bude držať krok s najnovšími zmenami v Omarchy a možno nie, ale aj tak je to dosť super!

## Niečo iné!

Ak sa snažíte rozbehnúť Omarchy na konfigurácii, ktorá tu nie je popísaná, pridajte sa do kanála #omarchy-on-other na [komunitnom Discorde](https://discord.gg/tXFUdasqhY).
