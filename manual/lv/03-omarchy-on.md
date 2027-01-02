# Atbalstītā aparatūra un virtuālās mašīnas

Datorā ar Intel vai AMD procesoru Omarchy instalē ar x86 ISO, kā aprakstīts [Omarchy instalēšana](02-getting-started.md). Šajā nodaļā aprakstīts viss pārējais: ARM iekārtas un Mac datori, ko Omarchy atbalsta, kā arī tas, kā to izmēģināt virtuālajā mašīnā.

## Atbalstītās iekārtas

| Iekārta | Kā instalēt | Piezīmes |
| --- | --- | --- |
| Apple Silicon Mac datori (M1, M2, M3 un MacBook Neo) | No macOS, līdzās macOS | Skatiet [Omarchy priekš Apple Silicon](05-mac-support.md#omarchy-for-apple-silicon) |
| Intel Mac datori | x86 ISO | Aizstāj macOS. Skatiet [Intel Mac datori](05-mac-support.md#intel-macs) |
| NVIDIA RTX Spark klēpjdatori | ARM ISO | Skatiet [tālāk](#nvidia-rtx-spark-laptops) |
| NVIDIA DGX Spark | ARM ISO | Skatiet [tālāk](#nvidia-dgx-spark) |
| Snapdragon klēpjdatori | Snapdragon ISO | Skatiet [tālāk](#snapdragon-laptops) |
| Raspberry Pi 4 Model B | ARM ISO | Bluetooth un displeji līdz 1440p |

### NVIDIA RTX Spark klēpjdatori

ASUS ProArt P14 un Dell XPS 16 Creator Edition ir pilnībā atbalstīti. Instalējiet ar ARM ISO, kā aprakstīts [Omarchy instalēšana](02-getting-started.md). Mēs strādājam pie tā, lai drīzumā sertificētu arī MSI, Lenovo un HP RTX Spark iekārtas.

Vispirms atjauniniet klēpjdatora firmware: ar pirmsizlaides firmware NVIDIA GPU nevar startēt, un darbvirsmu tā vietā zīmē procesors.

### NVIDIA DGX Spark

DGX Spark darbina pilnu Omarchy darbvirsmu, tāpēc tas var būt gan jūsu ikdienas dators, gan kaste [lokālajiem modeļiem](32-ai.md#local-models). Instalējiet ar ARM ISO. Šajā iekārtā apturēšana un hibernācija ir izslēgta, skatiet [barošana, miegs un hibernācija](37-system-sleep.md#nvidia-dgx-spark-and-other-gb10-machines).

### Snapdragon klēpjdatori

Instalējiet ar Snapdragon ISO. Omarchy instalē jūsu modeļa skaņas, akumulatora un grafikas firmware, tāpēc tas darbojas pat iekārtā, kurā nekad nav bijis Windows.

Galvenās izvēles ir **ASUS Zenbook A14** un **Zenbook A16**, kā arī **Lenovo Yoga Slim 7x**. Visi pārbaudītie modeļi:

| Paaudze | Modeļi |
| --- | --- |
| Snapdragon X2 | Acer Swift Spin 14 AI; Anduril BlueChip; ASUS Zenbook A14 (UX3407NA) un Zenbook A16; HP OmniBook Ultra 14 un OmniBook X 14 (14-kr1); Lenovo ThinkPad T14s Gen 7, Yoga Slim 7x Gen 11 (14Q8Y11) un IdeaPad Slim 5 (15Q8Y11); Microsoft Surface Laptop 8 (13.8" un 15") un Surface Pro 12th Edition |
| Snapdragon X | Acer Aspire 16 AI; ASUS Zenbook A14 (UX3407QA/RA), Zenbook 14 (UX3480QA), Vivobook S 14, S 15 un S 16, kā arī ProArt PZ13; Dell XPS 13 9345 (ieskaitot Googlebook) un Inspiron 14 5441; HP OmniBook X 14 (14-fe0), OmniBook 5 un OmniBook 3 (14-hz0 un 16-bz0); Lenovo Yoga Slim 7x (Gen 9, 14Q8X9), ThinkPad T14s Gen 6, IdeaPad Slim 5x un IdeaCentre Mini; Microsoft Surface Laptop 7 (13.8" un 15"), Surface Pro 11 un Surface Pro 12-inch; Samsung Galaxy Book4 Edge 14" un 16" |
| Snapdragon 7c+ | HP OmniBook 3 (16-ct0) |

Plašāku informāciju skatiet [Are We ARM Yet?](https://arewearmyet.com/).

### Raspberry Pi 4

Raspberry Pi 4 Model B darbina Omarchy no ARM ISO, ar Bluetooth un displejiem līdz 1440p.

## Virtuālās mašīnas

Virtuālā mašīna (VM) ļauj izmēģināt Omarchy operētājsistēmā, kuru jau darbināt, neko neinstalējot savā diskā.

| Kur | Kā |
| --- | --- |
| Apple Silicon Mac | [Izmēģiniet Omarchy](https://github.com/omacom/try-omarchy) darbina Omarchy virtuālajā mašīnā jebkurā Apple Silicon Mac datorā ar macOS 15 vai jaunāku versiju, bez nepieciešamības sadalīt disku vai ko instalēt līdzās macOS |
| VirtualBox | [Omarchy var darbināt arī tajā](https://github.com/omacom/omarchy/discussions/176), taču veiktspēja, visticamāk, nebūs lieliska |
| VMware Workstation operētājsistēmā Windows 11 | [Arī tajā ir iestatīts Omarchy](https://github.com/omacom/omarchy/discussions/572) |

Jau lietojat Omarchy? Omamox tajā darbina vēl citas Omarchy iekārtas, kas ir noderīgi, lai kaut ko izmēģinātu vai piešķirtu aģentam savu datoru. Instalējiet to ar `omarchy pkg add omamox`, pēc tam palaidiet `omarchy vm open`.

Omarchy var izmēģināt arī īstā datorā, to neinstalējot: instalētāja sveiciena ekrānā nospiediet `Space`, kā aprakstīts [Omarchy instalēšana](02-getting-started.md).

## Kaut kas cits!

Ja mēģināt palaist Omarchy konfigurācijā, kas šeit nav aprakstīta, pievienojieties #omarchy-on-other kanālam [kopienas Discord](https://discord.gg/tXFUdasqhY).
