# Omarchy ... peal

### Apple Silicon Macid

Apple Siliconile mõeldud Omarchy töötab M1, M2 ja M3 Macidel ning MacBook Neol ja installitakse macOS-i kõrvale. Vaata Maci toe peatükist jaotist [Omarchy Apple Siliconile](44-mac-support.md#omarchy-for-apple-silicon).

### Proovi Omarchyt Macil

[Proovi Omarchyt](https://github.com/omacom/try-omarchy) käitab Omarchyt virtuaalmasinas igal Apple Silicon Macil, millel on macOS 15 või uuem, ilma et peaksid midagi partitsioneerima või macOS-i kõrvale installima.

### NVIDIA RTX Spark sülearvutid

ASUS ProArt P14 ja Dell XPS 16 Creator Edition on täielikult toetatud. Installi ARM ISO-ga, nagu on kirjeldatud jaotises [Alustamine](02-getting-started.md). Uuenda esmalt sülearvuti püsivara: eelversiooni püsivaraga ei saa NVIDIA GPU käivituda ja töölauda joonistab selle asemel protsessor.

### NVIDIA DGX Spark

DGX Spark käitab täielikku Omarchy töölauda, nii et see võib olla nii su igapäevane arvuti kui ka masin [kohalike mudelite](17-ai.md#local-models) jaoks. Installi ARM ISO-ga.

### Snapdragon sülearvutid

Installi Snapdragon ISO-ga. ASUS Zenbook A14 ja Zenbook A16 on kõige paremini toetatud ning Lenovo Yoga Slim 7x jääb neist napilt maha. Töötavad ka need: ASUS Zenbook 14, Vivobook S 15 ja S 16 ning ProArt PZ13; Lenovo IdeaPad Slim 5x ja IdeaCentre Mini; Microsoft Surface Laptop 7, Surface Laptop 8 ja Surface Pro 11; HP OmniBook X 14 ja OmniBook 3; Acer Aspire 16 AI; Samsung Galaxy Book4 Edge 14; ja Anduril BlueChip. Lisateavet vaata lehelt [Are We ARM Yet?](https://arewearmyet.com/).

Omarchy installib sinu mudeli jaoks heli-, aku- ja graafika püsivara, nii et see töötab ka masinal, millel pole kunagi Windowsi olnud.

### Raspberry Pi 4

Raspberry Pi 4 Model B käitab Omarchyt ARM ISO-lt, koos Bluetoothi ja kuni 1440p ekraanidega.

### VirtualBox

VirtualBox on populaarne VM-i käitaja. [Ka selles saad Omarchyt käitada](https://github.com/omacom/omarchy/discussions/176). Aga jõudlus pole ilmselt kuigi hea.

### VMware Workstation Windows 11-s

Veel üks populaarne VM-i käitaja Windowsile. [Ka selle sees on Omarchy tööle pandud](https://github.com/omacom/omarchy/discussions/572).

### Steam Deck

Steam Deck töötab Archil, mis tähendab, et saad Omarchyt käitada ka oma Steam Deckil. Altynbek Orumbayevil on [täielik seadistusskript ja selgitus, kuidas seda teha](https://github.com/aorumbayev/deckarchy). Kui lahe see on!

### NixOS

Omarchy on tegelikult Arch + Hyprland, aga Henry Sipp on [seadistuse olemuse NixOS-ile portinud](https://github.com/henrysipp/omarchy-nix). Nii et kui oled nix-pilled, on see hea lähtepunkt. See võib, aga ei pruugi, Omarchy viimaste muudatustega sammu pidada, aga see on sellegipoolest päris lahe!

### Midagi muud!

Kui proovid Omarchyt tööle saada konfiguratsioonil, mis pole vaikeseadistus, peaksid liituma #omarchy-on-other kanaliga [meie kogukonna Discordis](https://discord.gg/tXFUdasqhY).
