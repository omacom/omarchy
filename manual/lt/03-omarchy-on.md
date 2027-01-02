# Palaikoma aparatinė įranga ir virtualios mašinos

Kompiuteryje su Intel arba AMD procesoriumi Omarchy įdiegsite su x86 ISO, kaip aprašyta skyriuje [Omarchy diegimas](02-getting-started.md). Šiame skyriuje aptariama visa kita: Omarchy palaikomos ARM mašinos ir Mac kompiuteriai bei būdas ją išbandyti virtualioje mašinoje.

## Palaikomos mašinos

| Mašina | Kaip įdiegti | Pastabos |
| --- | --- | --- |
| Apple Silicon Mac kompiuteriai (M1, M2, M3 ir MacBook Neo) | Iš macOS, šalia macOS | Žr. [Omarchy, skirtą Apple Silicon](05-mac-support.md#omarchy-for-apple-silicon) |
| Intel Mac kompiuteriai | x86 ISO | Pakeičia macOS. Žr. [Intel Mac kompiuteriai](05-mac-support.md#intel-macs) |
| NVIDIA RTX Spark nešiojamieji kompiuteriai | ARM ISO | Žr. [toliau](#nvidia-rtx-spark-laptops) |
| NVIDIA DGX Spark | ARM ISO | Žr. [toliau](#nvidia-dgx-spark) |
| Snapdragon nešiojamieji kompiuteriai | Snapdragon ISO | Žr. [toliau](#snapdragon-laptops) |
| Raspberry Pi 4 Model B | ARM ISO | Bluetooth ir ekranai iki 1440p |

### NVIDIA RTX Spark nešiojamieji kompiuteriai

ASUS ProArt P14 ir Dell XPS 16 Creator Edition yra visiškai palaikomi. Įdiekite su ARM ISO, kaip aprašyta skyriuje [Omarchy diegimas](02-getting-started.md). Taip pat dirbame, kad netrukus būtų sertifikuotos ir MSI, Lenovo ir HP RTX Spark mašinos.

Pirmiausia atnaujinkite nešiojamojo kompiuterio programinę aparatinę įrangą: su išankstinio leidimo programine aparatine įranga NVIDIA GPU negali paleistis, o darbalaukį vietoj jo piešia procesorius.

### NVIDIA DGX Spark

DGX Spark paleidžia visą Omarchy darbalaukį, todėl gali būti ir jūsų kasdienis kompiuteris, ir mašina [vietiniams modeliams](32-ai.md#local-models). Įdiekite su ARM ISO. Šioje mašinoje pristabdymas ir užmigdymas yra išjungti, žr. [maitinimas, miego režimas ir užmigdymas](37-system-sleep.md#nvidia-dgx-spark-and-other-gb10-machines).

### Snapdragon nešiojamieji kompiuteriai

Įdiekite su Snapdragon ISO. Omarchy įdiegia jūsų modeliui skirtą garso, akumuliatoriaus ir grafikos programinę aparatinę įrangą, todėl veikia net mašinoje, kurioje niekada nebuvo Windows.

Geriausi pasirinkimai yra **ASUS Zenbook A14** ir **Zenbook A16** bei **Lenovo Yoga Slim 7x**. Visi patikrinti modeliai:

| Karta | Modeliai |
| --- | --- |
| Snapdragon X2 | Acer Swift Spin 14 AI; Anduril BlueChip; ASUS Zenbook A14 (UX3407NA) ir Zenbook A16; HP OmniBook Ultra 14 ir OmniBook X 14 (14-kr1); Lenovo ThinkPad T14s Gen 7, Yoga Slim 7x Gen 11 (14Q8Y11) ir IdeaPad Slim 5 (15Q8Y11); Microsoft Surface Laptop 8 (13.8" ir 15") ir Surface Pro 12th Edition |
| Snapdragon X | Acer Aspire 16 AI; ASUS Zenbook A14 (UX3407QA/RA), Zenbook 14 (UX3480QA), Vivobook S 14, S 15 ir S 16 bei ProArt PZ13; Dell XPS 13 9345 (įskaitant Googlebook) ir Inspiron 14 5441; HP OmniBook X 14 (14-fe0), OmniBook 5 ir OmniBook 3 (14-hz0 ir 16-bz0); Lenovo Yoga Slim 7x (Gen 9, 14Q8X9), ThinkPad T14s Gen 6, IdeaPad Slim 5x ir IdeaCentre Mini; Microsoft Surface Laptop 7 (13.8" ir 15"), Surface Pro 11 ir Surface Pro 12-inch; Samsung Galaxy Book4 Edge 14" ir 16" |
| Snapdragon 7c+ | HP OmniBook 3 (16-ct0) |

Daugiau žr. [Are We ARM Yet?](https://arewearmyet.com/).

### Raspberry Pi 4

Raspberry Pi 4 Model B paleidžia Omarchy iš ARM ISO, su Bluetooth ir ekranais iki 1440p.

## Virtualios mašinos

Virtuali mašina (VM) leidžia išbandyti Omarchy operacinėje sistemoje, kurią jau naudojate, nieko neįdiegiant į diską.

| Kur | Kaip |
| --- | --- |
| Apple Silicon Mac | [Try Omarchy](https://github.com/omacom/try-omarchy) paleidžia Omarchy virtualioje mašinoje bet kuriame Apple Silicon Mac su macOS 15 ar naujesne versija, nieko neskaidant ir nieko neįdiegiant šalia macOS |
| VirtualBox | [Omarchy galite paleisti ir joje](https://github.com/omacom/omarchy/discussions/176), bet našumas tikriausiai nebus didelis |
| VMware Workstation sistemoje Windows 11 | [Omarchy taip pat buvo įdiegta ir joje](https://github.com/omacom/omarchy/discussions/572) |

Jau naudojate Omarchy? Omamox joje paleidžia daugiau Omarchy mašinų, o tai patogu norint ką nors išbandyti arba suteikti agentui nuosavą kompiuterį. Įdiekite ją komanda `omarchy pkg add omamox`, tada paleiskite `omarchy vm open`.

Omarchy galite išbandyti ir tikrame kompiuteryje jos neįdiegdami: diegimo programos pasveikinimo ekrane paspauskite `Space`, kaip aprašyta skyriuje [Omarchy diegimas](02-getting-started.md).

## Dar kažkas kita!

Jei bandote paleisti Omarchy konfigūracijoje, kuri čia neaptarta, prisijunkite prie #omarchy-on-other kanalo [bendruomenės Discord](https://discord.gg/tXFUdasqhY).
