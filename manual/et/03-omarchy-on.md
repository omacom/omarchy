# Toetatud riistvara ja virtuaalmasinad

Intel või AMD protsessoriga PC-le paigaldad Omarchy x86 ISO-ga, nagu on kirjeldatud jaotises [Omarchy paigaldamine](02-getting-started.md). See peatükk käsitleb kõike muud: ARM masinaid ja Mac-e, mida Omarchy toetab, ning seda, kuidas seda virtuaalmasinas proovida.

## Toetatud masinad

| Masin | Kuidas paigaldada | Märkused |
| --- | --- | --- |
| Apple Silicon Macid (M1, M2, M3 ja MacBook Neo) | macOS-ist, macOS-i kõrvale | Vt [Omarchy Apple Siliconile](05-mac-support.md#omarchy-for-apple-silicon) |
| Inteli Macid | x86 ISO | Asendab macOS-i. Vt [Inteli Macid](05-mac-support.md#intel-macs) |
| NVIDIA RTX Spark sülearvutid | ARM ISO | Vt [allpool](#nvidia-rtx-spark-laptops) |
| NVIDIA DGX Spark | ARM ISO | Vt [allpool](#nvidia-dgx-spark) |
| Snapdragon sülearvutid | Snapdragon ISO | Vt [allpool](#snapdragon-laptops) |
| Raspberry Pi 4 Model B | ARM ISO | Bluetooth ja ekraanid kuni 1440p |

### NVIDIA RTX Spark sülearvutid

ASUS ProArt P14 ja Dell XPS 16 Creator Edition on täielikult toetatud. Paigalda ARM ISO-ga, nagu jaotises [Omarchy paigaldamine](02-getting-started.md). Töötame selle kallal, et ka MSI, Lenovo ja HP RTX Spark masinad saaksid peagi sertifitseeritud.

Uuenda esmalt sülearvuti püsivara: eelversiooni püsivaraga ei saa NVIDIA GPU käivituda ja töölauda joonistab selle asemel protsessor.

### NVIDIA DGX Spark

DGX Spark käitab täielikku Omarchy töölauda, nii et see võib olla nii sinu igapäevane arvuti kui ka masin [kohalike mudelite](32-ai.md#local-models) jaoks. Paigalda ARM ISO-ga. Uinak ja talveuni on sellel masinal välja lülitatud, vt [toide, uni ja talveuni](37-system-sleep.md#nvidia-dgx-spark-and-other-gb10-machines).

### Snapdragon sülearvutid

Paigalda Snapdragon ISO-ga. Omarchy paigaldab sinu mudeli heli-, aku- ja graafika püsivara, nii et see töötab ka masinal, millel pole kunagi Windowsi olnud.

Lipulaeva valikud on **ASUS Zenbook A14** ja **Zenbook A16** ning **Lenovo Yoga Slim 7x**. Kõik kontrollitud mudelid:

| Põlvkond | Mudelid |
| --- | --- |
| Snapdragon X2 | Acer Swift Spin 14 AI; Anduril BlueChip; ASUS Zenbook A14 (UX3407NA) ja Zenbook A16; HP OmniBook Ultra 14 ja OmniBook X 14 (14-kr1); Lenovo ThinkPad T14s Gen 7, Yoga Slim 7x Gen 11 (14Q8Y11) ja IdeaPad Slim 5 (15Q8Y11); Microsoft Surface Laptop 8 (13.8" ja 15") ja Surface Pro 12th Edition |
| Snapdragon X | Acer Aspire 16 AI; ASUS Zenbook A14 (UX3407QA/RA), Zenbook 14 (UX3480QA), Vivobook S 14, S 15 ja S 16 ning ProArt PZ13; Dell XPS 13 9345 (sealhulgas Googlebook) ja Inspiron 14 5441; HP OmniBook X 14 (14-fe0), OmniBook 5 ja OmniBook 3 (14-hz0 ja 16-bz0); Lenovo Yoga Slim 7x (Gen 9, 14Q8X9), ThinkPad T14s Gen 6, IdeaPad Slim 5x ja IdeaCentre Mini; Microsoft Surface Laptop 7 (13.8" ja 15"), Surface Pro 11 ja Surface Pro 12-inch; Samsung Galaxy Book4 Edge 14" ja 16" |
| Snapdragon 7c+ | HP OmniBook 3 (16-ct0) |

Lisateavet leiad lehelt [Are We ARM Yet?](https://arewearmyet.com/).

### Raspberry Pi 4

Raspberry Pi 4 Model B käitab Omarchyt ARM ISO-ga, koos Bluetoothi ja kuni 1440p ekraanidega.

## Virtuaalmasinad

Virtuaalmasin (VM) võimaldab sul proovida Omarchyt operatsioonisüsteemi sees, mida juba kasutad, ilma et peaksid midagi kettale paigaldama.

| Kus | Kuidas |
| --- | --- |
| Apple Silicon Mac | [Try Omarchy](https://github.com/omacom/try-omarchy) käitab Omarchyt virtuaalmasinas igal Apple Silicon Macil, millel on macOS 15 või uuem, ilma et peaksid midagi partitsioneerima või macOS-i kõrvale paigaldama |
| VirtualBox | [Ka selles saab Omarchyt käitada](https://github.com/omacom/omarchy/discussions/176), aga jõudlus pole tõenäoliselt kuigi hea |
| VMware Workstation Windows 11-s | [Ka selle sisse on Omarchy üles seatud](https://github.com/omacom/omarchy/discussions/572) |

Kas kasutad juba Omarchyt? Omamox käitab selle sees veel Omarchy masinaid, mis on mugav millegi proovimiseks või agendile oma arvuti andmiseks. Paigalda see käsuga `omarchy pkg add omamox`, seejärel käivita `omarchy vm open`.

Omarchyt saab proovida ka päris PC peal ilma seda paigaldamata: vajuta paigaldaja tervituskuval `Space`, nagu on kirjeldatud jaotises [Omarchy paigaldamine](02-getting-started.md).

## Midagi muud!

Kui proovid Omarchyt käitada konfiguratsioonil, mida siin pole käsitletud, liitu [kogukonna Discordis](https://discord.gg/tXFUdasqhY) kanaliga #omarchy-on-other.
