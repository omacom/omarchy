# Palaikoma aparatinė įranga ir virtualios mašinos

Kompiuteryje su Intel arba AMD procesoriumi Omarchy įdiegiate naudodami x86 ISO, kaip aprašyta skyriuje [Omarchy diegimas](02-getting-started.md). Šiame skyriuje aptariama visa kita: Omarchy palaikomos ARM mašinos ir Mac kompiuteriai, kaip ją išbandyti virtualioje mašinoje ir bendruomenės projektai, kurie ją plėtoja toliau.

## Palaikomos mašinos

| Mašina | Kaip įdiegti | Pastabos |
| --- | --- | --- |
| Apple Silicon Mac kompiuteriai (M1, M2, M3 ir MacBook Neo) | Iš macOS, greta macOS | Žr. [Omarchy, skirtą Apple Silicon](05-mac-support.md#omarchy-for-apple-silicon) |
| Intel Mac kompiuteriai | x86 ISO | Pakeičia macOS. Žr. [Intel Mac kompiuteriai](05-mac-support.md#intel-macs) |
| NVIDIA RTX Spark nešiojamieji kompiuteriai | ARM ISO | Žr. [toliau](#nvidia-rtx-spark-laptops) |
| NVIDIA DGX Spark | ARM ISO | Žr. [toliau](#nvidia-dgx-spark) |
| Snapdragon nešiojamieji kompiuteriai | Snapdragon ISO | Žr. [toliau](#snapdragon-laptops) |
| Raspberry Pi 4 Model B | ARM ISO | Bluetooth ir ekranai iki 1440p |

### NVIDIA RTX Spark nešiojamieji kompiuteriai

ASUS ProArt P14 ir Dell XPS 16 Creator Edition yra visiškai palaikomi. Įdiekite naudodami ARM ISO, kaip aprašyta skyriuje [Omarchy diegimas](02-getting-started.md).

Pirmiausia atnaujinkite nešiojamojo kompiuterio programinę aparatinę įrangą: naudojant iki galutinio išleidimo skirtą programinę aparatinę įrangą NVIDIA GPU negali paleistis, o darbalaukį vietoj jo piešia procesorius.

### NVIDIA DGX Spark

DGX Spark paleidžia visą Omarchy darbalaukį, todėl gali būti tiek jūsų kasdienis kompiuteris, tiek [vietiniams modeliams](32-ai.md#local-models) skirta mašina. Įdiekite naudodami ARM ISO. Pristabdymas ir sulaikymas šioje mašinoje yra išjungti, žr. [maitinimas, miegas ir sulaikymas](37-system-sleep.md#nvidia-dgx-spark-and-other-gb10-machines).

### Snapdragon nešiojamieji kompiuteriai

Įdiekite naudodami Snapdragon ISO. Omarchy įdiegia jūsų modeliui skirtą garso, baterijos ir grafikos programinę aparatinę įrangą, todėl ji veikia net mašinoje, kurioje niekada nebuvo įdiegta Windows.

| Kaip gerai | Modeliai |
| --- | --- |
| Palaikomi geriausiai | ASUS Zenbook A14 ir Zenbook A16 |
| Iškart po jų | Lenovo Yoga Slim 7x |
| Taip pat veikia | ASUS Zenbook 14, Vivobook S 15 ir S 16 bei ProArt PZ13; Lenovo IdeaPad Slim 5x ir IdeaCentre Mini; Microsoft Surface Laptop 7, Surface Laptop 8 ir Surface Pro 11; HP OmniBook X 14 ir OmniBook 3; Acer Aspire 16 AI; Samsung Galaxy Book4 Edge 14; Anduril BlueChip |

Daugiau žr. [Are We ARM Yet?](https://arewearmyet.com/).

### Raspberry Pi 4

Raspberry Pi 4 Model B paleidžia Omarchy iš ARM ISO, su Bluetooth ir ekranais iki 1440p.

## Virtualios mašinos

Virtuali mašina (VM) leidžia išbandyti Omarchy operacinėje sistemoje, kurią jau naudojate, nieko neįdiegiant į diską.

| Kur | Kaip |
| --- | --- |
| Apple Silicon Mac | [Try Omarchy](https://github.com/omacom/try-omarchy) paleidžia Omarchy virtualioje mašinoje bet kuriame Apple Silicon Mac kompiuteryje su macOS 15 arba naujesne versija, nieko neskaidant ir nieko nediegiant greta macOS |
| VirtualBox | [Omarchy galite paleisti ir jame](https://github.com/omacom/omarchy/discussions/176), bet našumas tikriausiai nebus itin geras |
| VMware Workstation ant Windows 11 | [Omarchy buvo įdiegta ir jame](https://github.com/omacom/omarchy/discussions/572) |

Omarchy galite išbandyti ir tikrame kompiuteryje jos nediegdami: diegimo programos pasveikinimo ekrane paspauskite `Space`, kaip aprašyta skyriuje [Omarchy diegimas](02-getting-started.md).

## Bendruomenės projektai

Juos kuria bendruomenės nariai, o ne pati Omarchy.

### Steam Deck

Steam Deck veikia Arch pagrindu, o tai reiškia, kad savo Steam Deck galite paleisti Omarchy. Altynbek Orumbayev turi [visą diegimo scenarijų ir paaiškinimą, kaip tai padaryti](https://github.com/aorumbayev/deckarchy). Na kaip šaunu!

### NixOS

Omarchy iš esmės yra Arch + Hyprland, bet Henry Sipp [perkėlė šios sąrankos esmę į NixOS](https://github.com/henrysipp/omarchy-nix). Tad jei jau esate nix-pilled, štai gera pradinė vieta. Ji gali likti aktuali arba ne pagal naujausius Omarchy pokyčius, bet vis tiek yra gana šauni!

## Kažkas kito!

Jei bandote paleisti Omarchy konfigūracijoje, kuri čia neaprašyta, prisijunkite prie #omarchy-on-other kanalo [bendruomenės Discord](https://discord.gg/tXFUdasqhY).
