# Atbalstītā aparatūra un virtuālās mašīnas

Datorā ar Intel vai AMD procesoru Omarchy instalē ar x86 ISO, kā aprakstīts [Instalējot Omarchy](02-getting-started.md). Šajā nodaļā aprakstīts viss pārējais: ARM ierīces un Mac datori, ko Omarchy atbalsta, kā to izmēģināt virtuālajā mašīnā un kopienas projekti, kas to virza tālāk.

## Atbalstītās ierīces

| Ierīce | Kā instalēt | Piezīmes |
| --- | --- | --- |
| Apple Silicon Mac datori (M1, M2, M3 un MacBook Neo) | No macOS, blakus macOS | Skatiet [Omarchy Apple Silicon datoriem](05-mac-support.md#omarchy-for-apple-silicon) |
| Intel Mac datori | x86 ISO | Aizstāj macOS. Skatiet [Intel Mac datori](05-mac-support.md#intel-macs) |
| NVIDIA RTX Spark klēpjdatori | ARM ISO | Skatiet [zemāk](#nvidia-rtx-spark-laptops) |
| NVIDIA DGX Spark | ARM ISO | Skatiet [zemāk](#nvidia-dgx-spark) |
| Snapdragon klēpjdatori | Snapdragon ISO | Skatiet [zemāk](#snapdragon-laptops) |
| Raspberry Pi 4 Model B | ARM ISO | Bluetooth un displeji līdz 1440p |

### NVIDIA RTX Spark klēpjdatori

ASUS ProArt P14 un Dell XPS 16 Creator Edition ir pilnībā atbalstīti. Instalējiet ar ARM ISO, kā aprakstīts [Instalējot Omarchy](02-getting-started.md).

Vispirms atjauniniet klēpjdatora aparātprogrammatūru: ar pirmsizlaides aparātprogrammatūru NVIDIA GPU nevar startēt, un darbvirsmu tā vietā zīmē procesors.

### NVIDIA DGX Spark

DGX Spark darbina pilnu Omarchy darbvirsmu, tāpēc tas var būt gan jūsu ikdienas dators, gan kaste [lokālajiem modeļiem](32-ai.md#local-models). Instalējiet ar ARM ISO. Apturēšana un hibernācija šajā ierīcē ir izslēgtas, skatiet [barošana, miegs un hibernācija](37-system-sleep.md#nvidia-dgx-spark-and-other-gb10-machines).

### Snapdragon klēpjdatori

Instalējiet ar Snapdragon ISO. Omarchy instalē jūsu modeļa skaņas, akumulatora un grafikas aparātprogrammatūru, tāpēc tas darbojas pat ierīcē, kurā nekad nav bijis Windows.

| Cik labi | Modeļi |
| --- | --- |
| Vislabāk atbalstītie | ASUS Zenbook A14 un Zenbook A16 |
| Uzreiz aiz tiem | Lenovo Yoga Slim 7x |
| Darbojas arī | ASUS Zenbook 14, Vivobook S 15 un S 16, un ProArt PZ13; Lenovo IdeaPad Slim 5x un IdeaCentre Mini; Microsoft Surface Laptop 7, Surface Laptop 8 un Surface Pro 11; HP OmniBook X 14 un OmniBook 3; Acer Aspire 16 AI; Samsung Galaxy Book4 Edge 14; Anduril BlueChip |

Vairāk skatiet [Are We ARM Yet?](https://arewearmyet.com/).

### Raspberry Pi 4

Raspberry Pi 4 Model B darbina Omarchy no ARM ISO ar Bluetooth un displejiem līdz 1440p.

## Virtuālās mašīnas

Virtuālā mašīna (VM) ļauj izmēģināt Omarchy operētājsistēmā, ko jau lietojat, neko neinstalējot diskā.

| Kur | Kā |
| --- | --- |
| Apple Silicon Mac | [Try Omarchy](https://github.com/omacom/try-omarchy) darbina Omarchy virtuālajā mašīnā jebkurā Apple Silicon Mac datorā ar macOS 15 vai jaunāku versiju, neko nesadalot un neinstalējot blakus macOS |
| VirtualBox | [Omarchy var darbināt arī tajā](https://github.com/omacom/omarchy/discussions/176), bet veiktspēja, iespējams, nebūs lieliska |
| VMware Workstation operētājsistēmā Windows 11 | [Omarchy ir uzstādīts arī tajā](https://github.com/omacom/omarchy/discussions/572) |

Omarchy varat izmēģināt arī īstā datorā, to neinstalējot: instalētāja sveiciena ekrānā nospiediet `Space`, kā aprakstīts [Instalējot Omarchy](02-getting-started.md).

## Kopienas projekti

Tos veido kopienas dalībnieki, nevis pats Omarchy.

### Steam Deck

Steam Deck darbojas ar Arch, kas nozīmē, ka varat darbināt Omarchy savā Steam Deck. Altynbek Orumbayev ir [pilns uzstādīšanas skripts un skaidrojums, kā to izdarīt](https://github.com/aorumbayev/deckarchy). Cik tas ir forši!

### NixOS

Omarchy patiesībā ir Arch + Hyprland, bet Henry Sipp ir [pārcēlis šīs uzstādīšanas būtību uz NixOS](https://github.com/henrysipp/omarchy-nix). Tātad, ja esat kārtīgi ieķēries nix, te ir labs sākumpunkts. Tas var un var arī nesekot līdzi jaunākajām Omarchy izmaiņām, bet tik un tā ir diezgan forši!

## Kaut kas cits!

Ja mēģināt panākt, lai Omarchy darbotos konfigurācijā, kas šeit nav aprakstīta, pievienojieties #omarchy-on-other kanālam [kopienas Discord](https://discord.gg/tXFUdasqhY).
