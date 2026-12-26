# Podprta strojna oprema in navidezni stroji

Na PC-ju s procesorjem Intel ali AMD namestite Omarchy z ISO-jem x86, kot je opisano v [Namestitev sistema Omarchy](02-getting-started.md). To poglavje zajema vse ostalo: stroje ARM in Mace, ki jih Omarchy podpira, kako ga preizkusiti v navideznem stroju, in projekte skupnosti, ki gredo še korak dlje.

## Podprti stroji

| Stroj | Kako namestiti | Opombe |
| --- | --- | --- |
| Maci z Apple Silicon (M1, M2, M3 in MacBook Neo) | Iz sistema macOS, poleg sistema macOS | Glejte [Omarchy za Apple Silicon](05-mac-support.md#omarchy-for-apple-silicon) |
| Maci z Intel | ISO x86 | Nadomesti macOS. Glejte [Maci z Intel](05-mac-support.md#intel-macs) |
| Prenosniki NVIDIA RTX Spark | ISO ARM | Glejte [spodaj](#nvidia-rtx-spark-laptops) |
| NVIDIA DGX Spark | ISO ARM | Glejte [spodaj](#nvidia-dgx-spark) |
| Prenosniki Snapdragon | ISO Snapdragon | Glejte [spodaj](#snapdragon-laptops) |
| Raspberry Pi 4 Model B | ISO ARM | Bluetooth in zasloni do 1440p |

### Prenosniki NVIDIA RTX Spark

ASUS ProArt P14 in Dell XPS 16 Creator Edition sta v celoti podprta. Namestite z ISO-jem ARM, kot je opisano v [Namestitev sistema Omarchy](02-getting-started.md).

Najprej posodobite vdelano programsko opremo prenosnika: pri predizdajni vdelani programski opremi se GPU NVIDIA ne more zagnati, namizje pa namesto njega riše procesor.

### NVIDIA DGX Spark

DGX Spark poganja celotno namizje Omarchy, zato je lahko vaš vsakdanji računalnik in hkrati mašina za [lokalne modele](32-ai.md#local-models). Namestite z ISO-jem ARM. Zaustavitev in mirovanje sta na tem stroju izklopljena, glejte [napajanje, spanje in mirovanje](37-system-sleep.md#nvidia-dgx-spark-and-other-gb10-machines).

### Prenosniki Snapdragon

Namestite z ISO-jem Snapdragon. Omarchy namesti vdelano programsko opremo za zvok, baterijo in grafiko za vaš model, zato deluje tudi na stroju, na katerem nikoli ni bilo sistema Windows.

| Kako dobro | Modeli |
| --- | --- |
| Najbolje podprto | ASUS Zenbook A14 in Zenbook A16 |
| Tik za njimi | Lenovo Yoga Slim 7x |
| Delujejo tudi | ASUS Zenbook 14, Vivobook S 15 in S 16 ter ProArt PZ13; Lenovo IdeaPad Slim 5x in IdeaCentre Mini; Microsoft Surface Laptop 7, Surface Laptop 8 in Surface Pro 11; HP OmniBook X 14 in OmniBook 3; Acer Aspire 16 AI; Samsung Galaxy Book4 Edge 14; Anduril BlueChip |

Za več glejte [Are We ARM Yet?](https://arewearmyet.com/).

### Raspberry Pi 4

Raspberry Pi 4 Model B poganja Omarchy z ISO-ja ARM, z Bluetooth in zasloni do 1440p.

## Navidezni stroji

Navidezni stroj (VM) vam omogoča, da Omarchy preizkusite znotraj operacijskega sistema, ki ga že uporabljate, ne da bi karkoli namestili na svoj disk.

| Kje | Kako |
| --- | --- |
| Mac z Apple Silicon | [Try Omarchy](https://github.com/omacom/try-omarchy) poganja Omarchy v navideznem stroju na katerem koli Macu z Apple Silicon s sistemom macOS 15 ali novejšim, brez razdeljevanja diska ali nameščanja poleg sistema macOS |
| VirtualBox | [Omarchy lahko poganjate tudi znotraj tega](https://github.com/omacom/omarchy/discussions/176), vendar zmogljivost verjetno ne bo odlična |
| VMware Workstation v sistemu Windows 11 | [Omarchy so namestili tudi znotraj tega](https://github.com/omacom/omarchy/discussions/572) |

Omarchy lahko brez namestitve preizkusite tudi na pravem PC-ju: na pozdravnem zaslonu namestitvenega programa pritisnite `Space`, kot je opisano v [Namestitev sistema Omarchy](02-getting-started.md).

## Projekti skupnosti

Te so izdelali člani skupnosti, ne Omarchy sam.

### Steam Deck

Steam Deck poganja Arch, kar pomeni, da lahko Omarchy poganjate na svojem Steam Decku. Altynbek Orumbayev ima [celoten skript za namestitev in razlago, kako to storiti](https://github.com/aorumbayev/deckarchy). Kako kul je to!

### NixOS

Omarchy je v resnici Arch + Hyprland, vendar je Henry Sipp [bistvo namestitve prenesel na NixOS](https://github.com/henrysipp/omarchy-nix). Če ste torej nix-pilled, je to dobra izhodiščna točka. Morda bo ostal posodobljen z najnovejšimi spremembami sistema Omarchy, morda pa ne, a je kljub temu precej kul!

## Nekaj drugega!

Če poskušate Omarchy zagnati na konfiguraciji, ki tukaj ni zajeta, se pridružite kanalu #omarchy-on-other na [Discordu skupnosti](https://discord.gg/tXFUdasqhY).
