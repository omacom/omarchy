# Omarchy na ...

### Maci z Apple Silicon

Omarchy za Apple Silicon deluje na Macih M1, M2 in M3 ter na MacBooku Neo in se namesti ob macOS. Glejte [Omarchy za Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon) v poglavju o podpori za Mac.

### Preizkusite Omarchy na Macu

[Preizkusite Omarchy](https://github.com/omacom/try-omarchy) poganja Omarchy v navideznem stroju na katerem koli Macu z Apple Silicon z macOS 15 ali novejšim, ne da bi morali kar koli razdeljevati na particije ali nameščati ob macOS.

### Prenosniki NVIDIA RTX Spark

Prenosnika ASUS ProArt P14 in Dell XPS 16 Creator Edition sta v celoti podprta. Namestite z ARM ISO, kot je opisano v poglavju [Začetek](02-getting-started.md). Najprej posodobite vdelano programsko opremo prenosnika: s predizdajno vdelano programsko opremo se NVIDIA GPU ne more zagnati, namizje pa namesto njega riše procesor.

### NVIDIA DGX Spark

DGX Spark poganja celotno namizje Omarchy, zato je lahko vaš vsakdanji računalnik in hkrati naprava za [lokalne modele](17-ai.md#local-models). Namestite z ARM ISO.

### Prenosniki Snapdragon

Namestite s Snapdragon ISO. Najbolje podprta sta ASUS Zenbook A14 in Zenbook A16, takoj za njima pa je Lenovo Yoga Slim 7x. Delujejo tudi ti: ASUS Zenbook 14, Vivobook S 15 in S 16 ter ProArt PZ13; Lenovo IdeaPad Slim 5x in IdeaCentre Mini; Microsoft Surface Laptop 7, Surface Laptop 8 in Surface Pro 11; HP OmniBook X 14 in OmniBook 3; Acer Aspire 16 AI; Samsung Galaxy Book4 Edge 14; ter Anduril BlueChip. Za več informacij glejte [Are We ARM Yet?](https://arewearmyet.com/).

Omarchy namesti vdelano programsko opremo za zvok, baterijo in grafiko za vaš model, zato deluje tudi na napravi, na kateri nikoli ni bilo sistema Windows.

### Raspberry Pi 4

Raspberry Pi 4 Model B poganja Omarchy z ARM ISO, z Bluetoothom in zasloni do 1440p.

### VirtualBox

VirtualBox je priljubljen program za poganjanje VM. [Omarchy lahko poganjate tudi v njem](https://github.com/omacom/omarchy/discussions/176). A zmogljivost verjetno ne bo odlična.

### VMware Workstation v sistemu Windows 11

Še en priljubljen program za poganjanje VM za Windows. [Omarchy so namestili tudi v njem](https://github.com/omacom/omarchy/discussions/572).

### Steam Deck

Steam Deck poganja Arch, kar pomeni, da lahko Omarchy poganjate tudi na svojem Steam Decku. Altynbek Orumbayev ima [celoten namestitveni skript in razlago, kako to narediti](https://github.com/aorumbayev/deckarchy). Kako kul je to!

### NixOS

Omarchy je v resnici Arch + Hyprland, a Henry Sipp je [bistvo namestitve prenesel na NixOS](https://github.com/henrysipp/omarchy-nix). Če vas je Nix že povsem prevzel, je to dobro izhodišče. Morda bo ostal posodobljen z najnovejšimi spremembami Omarchyja, morda pa ne, a je kljub temu precej kul!

### Nekaj drugega!

Če poskušate Omarchy zagnati na konfiguraciji, ki ni privzeta, se pridružite kanalu #omarchy-on-other na [našem Discordu skupnosti](https://discord.gg/tXFUdasqhY).
