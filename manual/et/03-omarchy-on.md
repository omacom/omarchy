# Toetatud riistvara ja virtuaalmasinad

Intel või AMD protsessoriga arvutisse paigaldad Omarchy x86 ISO-ga, nagu on kirjeldatud jaotises [Omarchy paigaldamine](02-getting-started.md). Selles peatükis käsitletakse kõike muud: ARM masinaid ja Mace, mida Omarchy toetab, kuidas seda virtuaalmasinas proovida, ja kogukonna projekte, mis viivad seda veelgi kaugemale.

## Toetatud masinad

| Masin | Kuidas paigaldada | Märkused |
| --- | --- | --- |
| Apple Silicon Macid (M1, M2, M3 ja MacBook Neo) | macOS-ist, macOS-i kõrvale | Vt [Omarchy Apple Siliconile](05-mac-support.md#omarchy-for-apple-silicon) |
| Inteli Macid | x86 ISO | Asendab macOS-i. Vt [Inteli Macid](05-mac-support.md#intel-macs) |
| NVIDIA RTX Spark sülearvutid | ARM ISO | Vt [allpool](#nvidia-rtx-spark-laptops) |
| NVIDIA DGX Spark | ARM ISO | Vt [allpool](#nvidia-dgx-spark) |
| Snapdragoni sülearvutid | Snapdragon ISO | Vt [allpool](#snapdragon-laptops) |
| Raspberry Pi 4 Model B | ARM ISO | Bluetooth ja kuni 1440p ekraanid |

### NVIDIA RTX Spark sülearvutid

ASUS ProArt P14 ja Dell XPS 16 Creator Edition on täielikult toetatud. Paigalda ARM ISO-ga, nagu jaotises [Omarchy paigaldamine](02-getting-started.md).

Uuenda esmalt sülearvuti püsivara: väljalaskeeelse püsivaraga ei saa NVIDIA GPU käivituda ja töölauda joonistab selle asemel protsessor.

### NVIDIA DGX Spark

DGX Spark käitab täielikku Omarchy töölauda, nii et see võib olla nii sinu igapäevane arvuti kui ka masin [kohalike mudelite](32-ai.md#local-models) jaoks. Paigalda ARM ISO-ga. Peatamine ja talveuni on sellel masinal välja lülitatud, vt [toide, uni ja talveuni](37-system-sleep.md#nvidia-dgx-spark-and-other-gb10-machines).

### Snapdragoni sülearvutid

Paigalda Snapdragon ISO-ga. Omarchy paigaldab sinu mudeli jaoks heli-, aku- ja graafika püsivara, nii et see töötab isegi masinal, millel pole kunagi Windowsi olnud.

| Kui hästi | Mudelid |
| --- | --- |
| Kõige paremini toetatud | ASUS Zenbook A14 ja Zenbook A16 |
| Kohe järel | Lenovo Yoga Slim 7x |
| Töötavad samuti | ASUS Zenbook 14, Vivobook S 15 ja S 16 ning ProArt PZ13; Lenovo IdeaPad Slim 5x ja IdeaCentre Mini; Microsoft Surface Laptop 7, Surface Laptop 8 ja Surface Pro 11; HP OmniBook X 14 ja OmniBook 3; Acer Aspire 16 AI; Samsung Galaxy Book4 Edge 14; Anduril BlueChip |

Lisateavet leiad lehelt [Are We ARM Yet?](https://arewearmyet.com/).

### Raspberry Pi 4

Raspberry Pi 4 Model B käitab Omarchyt ARM ISO-lt, Bluetoothiga ja kuni 1440p ekraanidega.

## Virtuaalmasinad

Virtuaalmasin (VM) võimaldab sul proovida Omarchyt sinu juba kasutatava operatsioonisüsteemi sees, ilma midagi kettale paigaldamata.

| Kus | Kuidas |
| --- | --- |
| Apple Silicon Mac | [Try Omarchy](https://github.com/omacom/try-omarchy) käitab Omarchyt virtuaalmasinas igal Apple Silicon Macil, millel on macOS 15 või uuem, ilma et peaksid midagi partitsioneerima või macOS-i kõrvale paigaldama |
| VirtualBox | [Omarchyt saab käitada ka selle sees](https://github.com/omacom/omarchy/discussions/176), kuid jõudlus pole tõenäoliselt kuigi hea |
| VMware Workstation Windows 11-s | [Omarchy on üles seatud ka selle sisse](https://github.com/omacom/omarchy/discussions/572) |

Samuti saad Omarchyt proovida päris arvutis ilma seda paigaldamata: vajuta paigaldaja tervituskuval `Space`, nagu on kirjeldatud jaotises [Omarchy paigaldamine](02-getting-started.md).

## Kogukonna projektid

Need on teinud kogukonna liikmed, mitte Omarchy ise.

### Steam Deck

Steam Deck töötab Archil, mis tähendab, et saad Omarchyt käitada oma Steam Deckil. Altynbek Orumbayevil on [täielik paigaldusskript ja selgitus, kuidas seda teha](https://github.com/aorumbayev/deckarchy). Kui lahe see on!

### NixOS

Omarchy on tegelikult Arch + Hyprland, kuid Henry Sipp on [paigalduse olemuse NixOS-ile portinud](https://github.com/henrysipp/omarchy-nix). Nii et kui oled nix-pilled, siis siin on hea lähtepunkt. See võib, aga ei pruugi, püsida ajakohasena viimaste Omarchy muudatustega, kuid see on sellegipoolest päris lahe!

## Midagi muud!

Kui proovid Omarchyt käima saada konfiguratsioonil, mida siin ei käsitleta, liitu kanaliga #omarchy-on-other [kogukonna Discordis](https://discord.gg/tXFUdasqhY).
