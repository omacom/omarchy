# Podprta strojna oprema in navidezni stroji

Na PC-ju s procesorjem Intel ali AMD namestite Omarchy z x86 ISO, kot je opisano v [Namestitev Omarchy](02-getting-started.md). To poglavje zajema vse ostalo: stroje ARM in Mace, ki jih Omarchy podpira, kako ga preizkusiti v navideznem stroju, in projekte skupnosti, ki gredo še dlje.

## Podprti stroji

| Stroj | Kako namestiti | Opombe |
| --- | --- | --- |
| Maci z Apple Silicon (M1, M2, M3 in MacBook Neo) | Iz macOS, poleg macOS | Glej [Omarchy za Apple Silicon](05-mac-support.md#omarchy-for-apple-silicon) |
| Maci z Intel | x86 ISO | Nadomesti macOS. Glej [Maci z Intel](05-mac-support.md#intel-macs) |
| Prenosniki NVIDIA RTX Spark | ARM ISO | Glej [spodaj](#nvidia-rtx-spark-laptops) |
| NVIDIA DGX Spark | ARM ISO | Glej [spodaj](#nvidia-dgx-spark) |
| Prenosniki Snapdragon | Snapdragon ISO | Glej [spodaj](#snapdragon-laptops) |
| Raspberry Pi 4 Model B | ARM ISO | Bluetooth in zasloni do 1440p |

### NVIDIA RTX Spark laptops

ASUS ProArt P14 in Dell XPS 16 Creator Edition sta v celoti podprta. Namestite z ARM ISO, kot v [Namestitev Omarchy](02-getting-started.md).

Najprej posodobite vdelano programsko opremo prenosnika: pri predizdajni vdelani programski opremi se NVIDIA GPU ne more zagnati in namizje namesto njega riše procesor.

### NVIDIA DGX Spark

DGX Spark poganja celotno namizje Omarchy, zato je lahko vaš vsakdanji računalnik in tudi naprava za [lokalne modele](32-ai.md#local-models). Namestite z ARM ISO. Zaustavitev in mirovanje sta na tem stroju izklopljena, glej [napajanje, spanje in mirovanje](37-system-sleep.md#nvidia-dgx-spark-and-other-gb10-machines).

### Snapdragon laptops

Namestite s Snapdragon ISO. Omarchy namesti vdelano programsko opremo za zvok, baterijo in grafiko za vaš model, zato deluje tudi na stroju, na katerem nikoli ni bilo Windows.

Vodilna izbira sta **ASUS Zenbook A14** in **Zenbook A16**, takoj za njima pa **Lenovo Yoga Slim 7x**. Vsi preverjeni modeli:

| Generacija | Modeli |
| --- | --- |
| Snapdragon X2 | Acer Swift Spin 14 AI; Anduril BlueChip; ASUS Zenbook A14 (UX3407NA) in Zenbook A16; HP OmniBook Ultra 14 in OmniBook X 14 (14-kr1); Lenovo ThinkPad T14s Gen 7 in Yoga Slim 7 (14Q8Y11); Microsoft Surface Laptop 8 (13.8" in 15") in Surface Pro 12th Edition |
| Snapdragon X | Acer Aspire 16 AI; ASUS Zenbook A14 (UX3407QA/RA), Zenbook 14 (UX3480QA), Vivobook S 14, S 15 in S 16 ter ProArt PZ13; Dell XPS 13 9345 (vključno z Googlebook) in Inspiron 14 5441; HP OmniBook X 14 (14-fe0), OmniBook 5 in OmniBook 3; Lenovo Yoga Slim 7x, ThinkPad T14s Gen 6, IdeaPad Slim 5x in IdeaCentre Mini; Microsoft Surface Laptop 7 (13.8" in 15"), Surface Pro 11 in Surface Pro 12-inch; Samsung Galaxy Book4 Edge 14" in 16" |
| Snapdragon 7c+ | HP OmniBook 3 (16-ct0) |

Za več glej [Are We ARM Yet?](https://arewearmyet.com/).

### Raspberry Pi 4

Raspberry Pi 4 Model B poganja Omarchy z ARM ISO, z Bluetooth in zasloni do 1440p.

## Navidezni stroji

Navidezni stroj (VM) vam omogoča, da Omarchy preizkusite v operacijskem sistemu, ki ga že poganjate, brez nameščanja česar koli na disk.

| Kje | Kako |
| --- | --- |
| Mac z Apple Silicon | [Try Omarchy](https://github.com/omacom/try-omarchy) poganja Omarchy v navideznem stroju na vsakem Macu z Apple Silicon z macOS 15 ali novejšim, brez particioniranja ali nameščanja česar koli poleg macOS |
| VirtualBox | [Omarchy lahko poganjate tudi v njem](https://github.com/omacom/omarchy/discussions/176), vendar zmogljivost verjetno ne bo odlična |
| VMware Workstation na Windows 11 | [Omarchy je bil nastavljen tudi v njem](https://github.com/omacom/omarchy/discussions/572) |

Omarchy lahko preizkusite tudi na pravem PC-ju brez namestitve: pritisnite `Space` na pozdravnem zaslonu namestitvenega programa, kot je opisano v [Namestitev Omarchy](02-getting-started.md).

## Projekti skupnosti

Te so ustvarili člani skupnosti, ne Omarchy sam.

### Steam Deck

Steam Deck poganja Arch, kar pomeni, da lahko Omarchy poganjate na svojem Steam Decku. Altynbek Orumbayev ima [celoten namestitveni skript in razlago, kako to narediti](https://github.com/aorumbayev/deckarchy). Kako kul je to!

### NixOS

Omarchy je v resnici Arch + Hyprland, vendar je Henry Sipp [bistvo namestitve prenesel na NixOS](https://github.com/henrysipp/omarchy-nix). Če ste torej nix-pilled, je to dobra izhodiščna točka. Morda bo ostal posodobljen z najnovejšimi spremembami Omarchy, morda pa ne, vendar je vseeno precej kul!

## Nekaj drugega!

Če poskušate Omarchy zagnati na konfiguraciji, ki tukaj ni zajeta, se pridružite kanalu #omarchy-on-other na [Discordu skupnosti](https://discord.gg/tXFUdasqhY).
