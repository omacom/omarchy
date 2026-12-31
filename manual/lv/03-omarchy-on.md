# Atbalstītā aparatūra un virtuālās mašīnas

Personālajā datorā ar Intel vai AMD procesoru jūs instalējat Omarchy ar x86 ISO, kā aprakstīts [Omarchy instalēšana](02-getting-started.md). Šajā nodaļā aprakstīts viss pārējais: ARM iekārtas un Mac datori, ko Omarchy atbalsta, kā to izmēģināt virtuālajā mašīnā un kopienas projekti, kas to virza tālāk.

## Atbalstītās iekārtas

| Iekārta | Kā instalēt | Piezīmes |
| --- | --- | --- |
| Apple Silicon Mac datori (M1, M2, M3 un MacBook Neo) | No macOS, līdzās macOS | Skatiet [Omarchy priekš Apple Silicon](05-mac-support.md#omarchy-for-apple-silicon) |
| Intel Mac datori | x86 ISO | Aizstāj macOS. Skatiet [Intel Mac datori](05-mac-support.md#intel-macs) |
| NVIDIA RTX Spark klēpjdatori | ARM ISO | Skatiet [zemāk](#nvidia-rtx-spark-laptops) |
| NVIDIA DGX Spark | ARM ISO | Skatiet [zemāk](#nvidia-dgx-spark) |
| Snapdragon klēpjdatori | Snapdragon ISO | Skatiet [zemāk](#snapdragon-laptops) |
| Raspberry Pi 4 Model B | ARM ISO | Bluetooth un displeji līdz 1440p |

### NVIDIA RTX Spark klēpjdatori

ASUS ProArt P14 un Dell XPS 16 Creator Edition ir pilnībā atbalstīti. Instalējiet ar ARM ISO, kā norādīts [Omarchy instalēšana](02-getting-started.md).

Vispirms atjauniniet klēpjdatora programmaparatūru: ar pirmsizlaides programmaparatūru NVIDIA GPU nevar startēt, un darbvirsmu tā vietā zīmē procesors.

### NVIDIA DGX Spark

DGX Spark darbina pilnu Omarchy darbvirsmu, tāpēc tas var būt jūsu ikdienas dators, kā arī iekārta [lokālajiem modeļiem](32-ai.md#local-models). Instalējiet ar ARM ISO. Šajā iekārtā apturēšana un hibernācija ir izslēgtas, skatiet [enerģija, miegs un hibernācija](37-system-sleep.md#nvidia-dgx-spark-and-other-gb10-machines).

### Snapdragon klēpjdatori

Instalējiet ar Snapdragon ISO. Omarchy instalē jūsu modeļa skaņas, akumulatora un grafikas programmaparatūru, tāpēc tas darbojas pat iekārtā, kurā nekad nav bijis Windows.

Galvenās izvēles ir **ASUS Zenbook A14** un **Zenbook A16**, un tūlīt aiz tiem ir **Lenovo Yoga Slim 7x**. Visi pārbaudītie modeļi:

| Paaudze | Modeļi |
| --- | --- |
| Snapdragon X2 | Acer Swift Spin 14 AI; Anduril BlueChip; ASUS Zenbook A14 (UX3407NA) un Zenbook A16; HP OmniBook Ultra 14 un OmniBook X 14 (14-kr1); Lenovo ThinkPad T14s Gen 7, Yoga Slim 7x Gen 11 (14Q8Y11) un IdeaPad Slim 5 (15Q8Y11); Microsoft Surface Laptop 8 (13.8" un 15") un Surface Pro 12th Edition |
| Snapdragon X | Acer Aspire 16 AI; ASUS Zenbook A14 (UX3407QA/RA), Zenbook 14 (UX3480QA), Vivobook S 14, S 15 un S 16, un ProArt PZ13; Dell XPS 13 9345 (tostarp Googlebook) un Inspiron 14 5441; HP OmniBook X 14 (14-fe0), OmniBook 5 un OmniBook 3 (14-hz0 un 16-bz0); Lenovo Yoga Slim 7x (Gen 9, 14Q8X9), ThinkPad T14s Gen 6, IdeaPad Slim 5x un IdeaCentre Mini; Microsoft Surface Laptop 7 (13.8" un 15"), Surface Pro 11 un Surface Pro 12-inch; Samsung Galaxy Book4 Edge 14" un 16" |
| Snapdragon 7c+ | HP OmniBook 3 (16-ct0) |

Plašāku informāciju skatiet [Are We ARM Yet?](https://arewearmyet.com/).

### Raspberry Pi 4

Raspberry Pi 4 Model B darbina Omarchy no ARM ISO, ar Bluetooth un displejiem līdz 1440p.

## Virtuālās mašīnas

Virtuālā mašīna (VM) ļauj jums izmēģināt Omarchy operētājsistēmā, ko jau lietojat, neko neinstalējot savā diskā.

| Kur | Kā |
| --- | --- |
| Apple Silicon Mac | [Izmēģiniet Omarchy](https://github.com/omacom/try-omarchy) darbina Omarchy virtuālajā mašīnā jebkurā Apple Silicon Mac datorā ar macOS 15 vai jaunāku versiju, un nekas nav jāsadala nodalījumos vai jāinstalē līdzās macOS |
| VirtualBox | [Omarchy var darbināt arī tajā](https://github.com/omacom/omarchy/discussions/176), taču veiktspēja, visticamāk, nebūs lieliska |
| VMware Workstation operētājsistēmā Windows 11 | [Omarchy ir iestatīts arī tajā](https://github.com/omacom/omarchy/discussions/572) |

Omarchy var izmēģināt arī īstā personālajā datorā, to neinstalējot: instalētāja sveiciena ekrānā nospiediet `Space`, kā aprakstīts [Omarchy instalēšana](02-getting-started.md).

## Kopienas projekti

Tos veido kopienas dalībnieki, nevis pats Omarchy.

### Steam Deck

Steam Deck darbojas ar Arch, kas nozīmē, ka varat darbināt Omarchy savā Steam Deck. Altynbek Orumbayev ir [pilns iestatīšanas skripts un paskaidrojums, kā to izdarīt](https://github.com/aorumbayev/deckarchy). Cik tas ir forši!

### NixOS

Omarchy patiesībā ir Arch + Hyprland, taču Henry Sipp ir [pārnesis šīs iestatīšanas būtību uz NixOS](https://github.com/henrysipp/omarchy-nix). Tāpēc, ja esat nix-pilled, šis ir labs sākumpunkts. Tas var sekot līdzi jaunākajām Omarchy izmaiņām vai arī nesekot, taču tas tik un tā ir diezgan forši!

## Vēl kaut kas!

Ja mēģināt panākt, lai Omarchy darbotos konfigurācijā, kas šeit nav aprakstīta, pievienojieties #omarchy-on-other kanālam [kopienas Discord](https://discord.gg/tXFUdasqhY).
