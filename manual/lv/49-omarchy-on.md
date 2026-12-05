# Omarchy uz...

### Apple Silicon Mac datoriem

Omarchy for Apple Silicon darbojas ar M1, M2 un M3 Mac datoriem un MacBook Neo, un to instalē līdzās macOS. Skatiet [Omarchy for Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon) Mac atbalsta nodaļā.

### Izmēģiniet Omarchy Mac datorā

[Izmēģiniet Omarchy](https://github.com/omacom/try-omarchy) palaiž Omarchy virtuālajā mašīnā jebkurā Apple Silicon Mac datorā ar macOS 15 vai jaunāku versiju, un jums nekas nav jāsadala nodalījumos vai jāinstalē līdzās macOS.

### NVIDIA RTX Spark klēpjdatori

ASUS ProArt P14 un Dell XPS 16 Creator Edition ir pilnībā atbalstīti. Instalējiet ar ARM ISO, kā aprakstīts sadaļā [Darba sākšana](02-getting-started.md). Vispirms atjauniniet klēpjdatora programmaparatūru: ar pirmizlaides programmaparatūru NVIDIA GPU nevar startēt, un darbvirsmu tā vietā zīmē procesors.

### NVIDIA DGX Spark

DGX Spark palaiž pilnu Omarchy darbvirsmu, tāpēc tas var būt gan jūsu ikdienas dators, gan kaste [lokālajiem modeļiem](17-ai.md#local-models). Instalējiet ar ARM ISO.

### Snapdragon klēpjdatori

Instalējiet ar Snapdragon ISO. Vislabāk atbalstīti ir ASUS Zenbook A14 un Zenbook A16, un Lenovo Yoga Slim 7x ir tūlīt aiz tiem. Darbojas arī šie: ASUS Zenbook 14, Vivobook S 15 un S 16, kā arī ProArt PZ13; Lenovo IdeaPad Slim 5x un IdeaCentre Mini; Microsoft Surface Laptop 7, Surface Laptop 8 un Surface Pro 11; HP OmniBook X 14 un OmniBook 3; Acer Aspire 16 AI; Samsung Galaxy Book4 Edge 14; un Anduril BlueChip. Vairāk skatiet [Are We ARM Yet?](https://arewearmyet.com/).

Omarchy instalē jūsu modelim paredzēto skaņas, akumulatora un grafikas programmaparatūru, tāpēc tas darbojas pat datorā, kurā nekad nav bijis Windows.

### Raspberry Pi 4

Raspberry Pi 4 Model B palaiž Omarchy no ARM ISO, ar Bluetooth un displejiem līdz 1440p.

### VirtualBox

VirtualBox ir populārs VM palaišanas rīks. [Arī tajā varat palaist Omarchy](https://github.com/omacom/omarchy/discussions/176). Taču veiktspēja, visticamāk, nebūs lieliska.

### VMware Workstation uz Windows 11

Vēl viens populārs VM palaišanas rīks Windows sistēmai. [Arī tajā Omarchy ir ticis iestatīts](https://github.com/omacom/omarchy/discussions/572).

### Steam Deck

Steam Deck darbojas ar Arch, kas nozīmē, ka varat palaist Omarchy savā Steam Deck. Altynbek Orumbayev ir izveidojis [pilnu iestatīšanas skriptu un skaidrojumu, kā to izdarīt](https://github.com/aorumbayev/deckarchy). Cik tas ir forši!

### NixOS

Omarchy patiesībā ir Arch + Hyprland, taču Henry Sipp ir [pārnēmis iestatījuma būtību uz NixOS](https://github.com/henrysipp/omarchy-nix). Tāpēc, ja esat nix-pilled, šis ir labs sākuma punkts. Tas var sekot līdzi un var nesekot līdzi jaunākajām Omarchy izmaiņām, taču tik un tā tas ir diezgan forši!

### Kaut kas cits!

Ja mēģināt panākt, lai Omarchy darbotos konfigurācijā, kas nav noklusējuma konfigurācija, jums vajadzētu pievienoties #omarchy-on-other kanālam [mūsu kopienas Discord](https://discord.gg/tXFUdasqhY).
