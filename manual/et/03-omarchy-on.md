# Toetatud riistvara ja virtuaalmasinad

Intel või AMD protsessoriga PC-arvutil paigaldad Omarchy x86 ISO-ga, nagu on kirjeldatud jaotises [Omarchy paigaldamine](02-getting-started.md). See peatükk käsitleb kõike muud: ARM-masinaid ja Mace, mida Omarchy toetab, kuidas seda virtuaalmasinas proovida, ja kogukonna projekte, mis viivad seda veel kaugemale.

## Toetatud masinad

| Masin | Kuidas paigaldada | Märkused |
| --- | --- | --- |
| Apple Silicon Macid (M1, M2, M3 ja MacBook Neo) | macOS-ist, macOS-i kõrvale | Vaata [Omarchy Apple Siliconile](05-mac-support.md#omarchy-for-apple-silicon) |
| Intel Macid | x86 ISO | Asendab macOS-i. Vaata [Intel Macid](05-mac-support.md#intel-macs) |
| NVIDIA RTX Spark sülearvutid | ARM ISO | Vaata [allpool](#nvidia-rtx-spark-laptops) |
| NVIDIA DGX Spark | ARM ISO | Vaata [allpool](#nvidia-dgx-spark) |
| Snapdragon sülearvutid | Snapdragon ISO | Vaata [allpool](#snapdragon-laptops) |
| Raspberry Pi 4 Model B | ARM ISO | Bluetooth ja kuni 1440p ekraanid |

### NVIDIA RTX Spark sülearvutid

ASUS ProArt P14 ja Dell XPS 16 Creator Edition on täielikult toetatud. Paigalda ARM ISO-ga, nagu jaotises [Omarchy paigaldamine](02-getting-started.md).

Uuenda esmalt sülearvuti püsivara: eelversiooni püsivaraga ei saa NVIDIA GPU käivituda ja töölauda joonistab selle asemel protsessor.

### NVIDIA DGX Spark

DGX Spark käitab täielikku Omarchy töölauda, nii et see võib olla nii su igapäevaarvuti kui ka kast [kohalike mudelite](32-ai.md#local-models) jaoks. Paigalda ARM ISO-ga. Peatamine ja talveuni on sellel masinal välja lülitatud, vaata [toide, uni ja talveuni](37-system-sleep.md#nvidia-dgx-spark-and-other-gb10-machines).

### Snapdragon sülearvutid

Paigalda Snapdragon ISO-ga. Omarchy paigaldab su mudeli jaoks heli-, aku- ja graafikapüsivara, nii et see töötab isegi masinal, millel pole kunagi Windowsit olnud.

Lipulaevavalikud on **ASUS Zenbook A14** ja **Zenbook A16**, **Lenovo Yoga Slim 7x** kohe nende kannul. Kõik kontrollitud mudelid:

| Põlvkond | Mudelid |
| --- | --- |
| Snapdragon X2 | Acer Swift Spin 14 AI; Anduril BlueChip; ASUS Zenbook A14 (UX3407NA) ja Zenbook A16; HP OmniBook Ultra 14 ja OmniBook X 14 (14-kr1); Lenovo ThinkPad T14s Gen 7 ja Yoga Slim 7 (14Q8Y11); Microsoft Surface Laptop 8 (13.8" ja 15") ja Surface Pro 12th Edition |
| Snapdragon X | Acer Aspire 16 AI; ASUS Zenbook A14 (UX3407QA/RA), Zenbook 14 (UX3480QA), Vivobook S 14, S 15 ja S 16 ning ProArt PZ13; Dell XPS 13 9345 (sealhulgas Googlebook) ja Inspiron 14 5441; HP OmniBook X 14 (14-fe0), OmniBook 5 ja OmniBook 3; Lenovo Yoga Slim 7x, ThinkPad T14s Gen 6, IdeaPad Slim 5x ja IdeaCentre Mini; Microsoft Surface Laptop 7 (13.8" ja 15"), Surface Pro 11 ja Surface Pro 12-inch; Samsung Galaxy Book4 Edge 14" ja 16" |
| Snapdragon 7c+ | HP OmniBook 3 (16-ct0) |

Lisateavet leiad lehelt [Are We ARM Yet?](https://arewearmyet.com/).

### Raspberry Pi 4

Raspberry Pi 4 Model B käitab Omarchy't ARM ISO-ga, koos Bluetoothi ja kuni 1440p ekraanidega.

## Virtuaalmasinad

Virtuaalmasin (VM) võimaldab sul Omarchy't proovida operatsioonisüsteemi sees, mida juba kasutad, ilma et peaksid midagi oma kettale paigaldama.

| Kus | Kuidas |
| --- | --- |
| Apple Silicon Mac | [Try Omarchy](https://github.com/omacom/try-omarchy) käitab Omarchy't virtuaalmasinas igal Apple Silicon Macil, kus on macOS 15 või uuem, ilma et peaksid midagi partitsioneerima või macOS-i kõrvale paigaldama |
| VirtualBox | [Saad Omarchy't käitada ka selle sees](https://github.com/omacom/omarchy/discussions/176), aga jõudlus pole ilmselt kuigi hea |
| VMware Workstation Windows 11-s | [Omarchy on üles seatud ka selle sees](https://github.com/omacom/omarchy/discussions/572) |

Saad Omarchy't proovida ka päris PC-arvutil ilma seda paigaldamata: vajuta paigaldaja tervituskuval `Space`, nagu on kirjeldatud jaotises [Omarchy paigaldamine](02-getting-started.md).

## Kogukonna projektid

Neid on teinud kogukonna liikmed, mitte Omarchy ise.

### Steam Deck

Steam Deck töötab Archil, mis tähendab, et saad Omarchy't käitada oma Steam Deckil. Altynbek Orumbayevil on [täielik seadistusskript ja selgitus, kuidas seda teha](https://github.com/aorumbayev/deckarchy). Kui lahe see on!

### NixOS

Omarchy on tegelikult Arch + Hyprland, aga Henry Sipp on [selle seadistuse olemuse NixOS-ile portinud](https://github.com/henrysipp/omarchy-nix). Nii et kui oled nix-pilled, on siin hea lähtepunkt. See võib, aga ei pruugi püsida uusimate Omarchy muudatustega ajakohane, aga see on sellegipoolest päris lahe!

## Midagi muud!

Kui proovid Omarchy't tööle saada konfiguratsioonil, mida siin pole käsitletud, liitu kanaliga #omarchy-on-other [kogukonna Discordis](https://discord.gg/tXFUdasqhY).
