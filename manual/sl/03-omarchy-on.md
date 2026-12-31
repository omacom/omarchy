# Podprta strojna oprema in virtualni stroji

Na PC z Intelovim ali AMD-jevim procesorjem Omarchy namestite z ISO x86, kot je opisano v [Namestitev Omarchy](02-getting-started.md). To poglavje pokriva vse ostalo: stroje ARM in Mace, ki jih Omarchy podpira, kako ga preizkusiti v virtualnem stroju, in projekte skupnosti, ki ga peljejo še dlje.

## Podprti stroji

| Stroj | Kako namestiti | Opombe |
| --- | --- | --- |
| Maci z Apple Silicon (M1, M2, M3 in MacBook Neo) | Iz macOS, ob macOS | Glejte [Omarchy za Apple Silicon](05-mac-support.md#omarchy-for-apple-silicon) |
| Maci z Intelom | ISO x86 | Nadomesti macOS. Glejte [Maci z Intelom](05-mac-support.md#intel-macs) |
| Prenosniki NVIDIA RTX Spark | ISO ARM | Glejte [spodaj](#nvidia-rtx-spark-laptops) |
| NVIDIA DGX Spark | ISO ARM | Glejte [spodaj](#nvidia-dgx-spark) |
| Prenosniki Snapdragon | ISO Snapdragon | Glejte [spodaj](#snapdragon-laptops) |
| Raspberry Pi 4 Model B | ISO ARM | Bluetooth in zasloni do 1440p |

### Prenosniki NVIDIA RTX Spark

ASUS ProArt P14 in Dell XPS 16 Creator Edition sta v celoti podprta. Namestite z ISO ARM, kot v [Namestitev Omarchy](02-getting-started.md).

Najprej posodobite vdelano programsko opremo prenosnika: pri vdelani programski opremi pred izdajo se NVIDIA GPU ne more zagnati in namizje namesto njega riše procesor.

### NVIDIA DGX Spark

DGX Spark poganja celotno namizje Omarchy, zato je lahko vaš vsakdanji računalnik in hkrati stroj za [lokalne modele](32-ai.md#local-models). Namestite z ISO ARM. Spanje in mirovanje sta na tem stroju izklopljena, glejte [napajanje, spanje in mirovanje](37-system-sleep.md#nvidia-dgx-spark-and-other-gb10-machines).

### Prenosniki Snapdragon

Namestite z ISO Snapdragon. Omarchy namesti vdelano programsko opremo za zvok, baterijo in grafiko za vaš model, zato deluje tudi na stroju, na katerem nikoli ni bilo Windows.

Vodilni izbiri sta **ASUS Zenbook A14** in **Zenbook A16**, takoj za njima pa je **Lenovo Yoga Slim 7x**. Vsi preverjeni modeli:

| Generacija | Modeli |
| --- | --- |
| Snapdragon X2 | Acer Swift Spin 14 AI; Anduril BlueChip; ASUS Zenbook A14 (UX3407NA) in Zenbook A16; HP OmniBook Ultra 14 in OmniBook X 14 (14-kr1); Lenovo ThinkPad T14s Gen 7, Yoga Slim 7x Gen 11 (14Q8Y11) in IdeaPad Slim 5 (15Q8Y11); Microsoft Surface Laptop 8 (13.8" in 15") in Surface Pro 12th Edition |
| Snapdragon X | Acer Aspire 16 AI; ASUS Zenbook A14 (UX3407QA/RA), Zenbook 14 (UX3480QA), Vivobook S 14, S 15 in S 16 ter ProArt PZ13; Dell XPS 13 9345 (vključno z Googlebook) in Inspiron 14 5441; HP OmniBook X 14 (14-fe0), OmniBook 5 in OmniBook 3 (14-hz0 in 16-bz0); Lenovo Yoga Slim 7x (Gen 9, 14Q8X9), ThinkPad T14s Gen 6, IdeaPad Slim 5x in IdeaCentre Mini; Microsoft Surface Laptop 7 (13.8" in 15"), Surface Pro 11 in Surface Pro 12-inch; Samsung Galaxy Book4 Edge 14" in 16" |
| Snapdragon 7c+ | HP OmniBook 3 (16-ct0) |

Za več glejte [Are We ARM Yet?](https://arewearmyet.com/).

### Raspberry Pi 4

Raspberry Pi 4 Model B poganja Omarchy z ISO ARM, z Bluetooth in zasloni do 1440p.

## Virtualni stroji

Virtualni stroj (VM) vam omogoča, da Omarchy preizkusite znotraj operacijskega sistema, ki ga že poganjate, ne da bi kar koli namestili na svoj disk.

| Kje | Kako |
| --- | --- |
| Mac z Apple Silicon | [Preizkusite Omarchy](https://github.com/omacom/try-omarchy) poganja Omarchy v virtualnem stroju na vsakem Macu z Apple Silicon z macOS 15 ali novejšim, pri čemer vam ni treba ničesar razdeljevati ali nameščati ob macOS |
| VirtualBox | [Omarchy lahko poganjate tudi znotraj tega](https://github.com/omacom/omarchy/discussions/176), vendar zmogljivost verjetno ne bo odlična |
| VMware Workstation na Windows 11 | [Omarchy je bil nastavljen tudi znotraj tega](https://github.com/omacom/omarchy/discussions/572) |

Omarchy lahko preizkusite tudi na pravem PC, ne da bi ga namestili: na pozdravnem zaslonu namestitvenega programa pritisnite `Space`, kot je opisano v [Namestitev Omarchy](02-getting-started.md).

## Projekti skupnosti

Te izdelujejo člani skupnosti, ne Omarchy sam.

### Steam Deck

Steam Deck poganja Arch, kar pomeni, da lahko Omarchy poganjate na svojem Steam Decku. Altynbek Orumbayev ima [celoten skript za namestitev in razlago, kako to narediti](https://github.com/aorumbayev/deckarchy). Kako kul je to!

### NixOS

Omarchy je v resnici Arch + Hyprland, vendar je Henry Sipp [bistvo namestitve prenesel na NixOS](https://github.com/henrysipp/omarchy-nix). Če ste torej postali nix-pilled, je to dobro izhodišče. Morda bo sledil najnovejšim spremembam Omarchy, morda pa ne, a je vseeno precej kul!

## Nekaj drugega!

Če poskušate Omarchy zagnati na konfiguraciji, ki tukaj ni pokrita, se pridružite kanalu #omarchy-on-other na [Discordu skupnosti](https://discord.gg/tXFUdasqhY).
