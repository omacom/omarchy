# Podržani hardver i virtualni strojevi

Na PC-ju s Intel ili AMD procesorom, Omarchy instalirate pomoću x86 ISO-a kako je opisano u [Instalacija Omarchyja](02-getting-started.md). Ovo poglavlje pokriva sve ostalo: ARM strojeve i Macove koje Omarchy podržava, kako ga isprobati u virtualnom stroju i projekte zajednice koji ga vode dalje.

## Podržani strojevi

| Stroj | Kako instalirati | Napomene |
| --- | --- | --- |
| Apple Silicon Macovi (M1, M2, M3 i MacBook Neo) | Iz macOS-a, uz macOS | Pogledajte [Omarchy za Apple Silicon](05-mac-support.md#omarchy-for-apple-silicon) |
| Intel Macovi | x86 ISO | Zamjenjuje macOS. Pogledajte [Intel Macovi](05-mac-support.md#intel-macs) |
| Prijenosna računala NVIDIA RTX Spark | ARM ISO | Pogledajte [u nastavku](#nvidia-rtx-spark-laptops) |
| NVIDIA DGX Spark | ARM ISO | Pogledajte [u nastavku](#nvidia-dgx-spark) |
| Prijenosna računala Snapdragon | Snapdragon ISO | Pogledajte [u nastavku](#snapdragon-laptops) |
| Raspberry Pi 4 Model B | ARM ISO | Bluetooth i zasloni do 1440p |

### Prijenosna računala NVIDIA RTX Spark

ASUS ProArt P14 i Dell XPS 16 Creator Edition u potpunosti su podržani. Instalirajte pomoću ARM ISO-a, kao u [Instalacija Omarchyja](02-getting-started.md).

Prvo ažurirajte firmware prijenosnog računala: na predizdanom firmwareu NVIDIA GPU se ne može pokrenuti, pa radnu površinu umjesto toga iscrtava procesor.

### NVIDIA DGX Spark

DGX Spark pokreće punu Omarchy radnu površinu, pa može biti vaše svakodnevno računalo, kao i stroj za [lokalne modele](32-ai.md#local-models). Instalirajte pomoću ARM ISO-a. Na ovom su stroju isključeni obustava i hibernacija, pogledajte [napajanje, spavanje i hibernaciju](37-system-sleep.md#nvidia-dgx-spark-and-other-gb10-machines).

### Prijenosna računala Snapdragon

Instalirajte pomoću Snapdragon ISO-a. Omarchy instalira firmware za zvuk, bateriju i grafiku za vaš model, pa radi čak i na stroju koji nikada nije imao Windows.

| Koliko dobro | Modeli |
| --- | --- |
| Najbolje podržani | ASUS Zenbook A14 i Zenbook A16 |
| Odmah iza njih | Lenovo Yoga Slim 7x |
| Također rade | ASUS Zenbook 14, Vivobook S 15 i S 16 te ProArt PZ13; Lenovo IdeaPad Slim 5x i IdeaCentre Mini; Microsoft Surface Laptop 7, Surface Laptop 8 i Surface Pro 11; HP OmniBook X 14 i OmniBook 3; Acer Aspire 16 AI; Samsung Galaxy Book4 Edge 14; Anduril BlueChip |

Za više informacija pogledajte [Are We ARM Yet?](https://arewearmyet.com/).

### Raspberry Pi 4

Raspberry Pi 4 Model B pokreće Omarchy s ARM ISO-a, uz Bluetooth i zaslone do 1440p.

## Virtualni strojevi

Virtualni stroj (VM) omogućuje vam da isprobate Omarchy unutar operacijskog sustava koji već koristite, bez instaliranja ičega na vaš disk.

| Gdje | Kako |
| --- | --- |
| Apple Silicon Mac | [Isprobajte Omarchy](https://github.com/omacom/try-omarchy) pokreće Omarchy u virtualnom stroju na bilo kojem Apple Silicon Macu s macOS-om 15 ili novijim, bez ikakvog particioniranja ili instaliranja uz macOS |
| VirtualBox | [Omarchy možete pokrenuti i u tome](https://github.com/omacom/omarchy/discussions/176), ali performanse vjerojatno neće biti sjajne |
| VMware Workstation na Windowsu 11 | [Omarchy je postavljen i u tome](https://github.com/omacom/omarchy/discussions/572) |

Omarchy možete isprobati i na pravom PC-ju bez instaliranja: pritisnite `Space` na početnom zaslonu instalacijskog programa, kako je opisano u [Instalacija Omarchyja](02-getting-started.md).

## Projekti zajednice

Njih su izradili članovi zajednice, a ne sam Omarchy.

### Steam Deck

Steam Deck radi na Archu, što znači da Omarchy možete pokrenuti na svom Steam Decku. Altynbek Orumbayev ima [potpunu skriptu za postavljanje i objašnjenje kako to učiniti](https://github.com/aorumbayev/deckarchy). Kako je to cool!

### NixOS

Omarchy je zapravo Arch + Hyprland, ali Henry Sipp je [bit postavke prenio na NixOS](https://github.com/henrysipp/omarchy-nix). Pa ako ste se navukli na Nix, evo dobre polazne točke. Možda će, a možda i neće ostati ažuran s najnovijim promjenama u Omarchyju, ali svejedno je prilično cool!

## Nešto drugo!

Ako pokušavate pokrenuti Omarchy na konfiguraciji koja ovdje nije obrađena, pridružite se kanalu #omarchy-on-other na [Discordu zajednice](https://discord.gg/tXFUdasqhY).
