# Palaikoma aparatinė įranga ir virtualiosios mašinos

Kompiuteryje su Intel arba AMD procesoriumi Omarchy įdiegiate naudodami x86 ISO, kaip aprašyta skyriuje [Omarchy diegimas](02-getting-started.md). Šiame skyriuje aptariama visa kita: Omarchy palaikomos ARM mašinos ir Mac kompiuteriai, kaip ją išbandyti virtualiojoje mašinoje ir bendruomenės projektai, kurie ją plėtoja toliau.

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

ASUS ProArt P14 ir Dell XPS 16 Creator Edition visiškai palaikomi. Įdiekite naudodami ARM ISO, kaip aprašyta skyriuje [Omarchy diegimas](02-getting-started.md).

Pirmiausia atnaujinkite nešiojamojo kompiuterio programinę aparatinę įrangą: naudojant iki išleidimo skirtą programinę aparatinę įrangą NVIDIA GPU negali paleistis, o darbalaukį vietoj jo piešia procesorius.

### NVIDIA DGX Spark

DGX Spark paleidžia visą Omarchy darbalaukį, todėl jis gali būti ir jūsų kasdienis kompiuteris, ir mašina [vietiniams modeliams](32-ai.md#local-models). Įdiekite naudodami ARM ISO. Šioje mašinoje pristabdymas ir užmigdymas išjungti, žr. [maitinimas, miego ir užmigdymo režimai](37-system-sleep.md#nvidia-dgx-spark-and-other-gb10-machines).

### Snapdragon nešiojamieji kompiuteriai

Įdiekite naudodami Snapdragon ISO. Omarchy įdiegia jūsų modeliui skirtą garso, akumuliatoriaus ir grafikos programinę aparatinę įrangą, todėl ji veikia net mašinoje, kurioje niekada nebuvo Windows.

Geriausi pasirinkimai – **ASUS Zenbook A14** ir **Zenbook A16**, o iškart už jų – **Lenovo Yoga Slim 7x**. Visi patvirtinti modeliai:

| Karta | Modeliai |
| --- | --- |
| Snapdragon X2 | Acer Swift Spin 14 AI; Anduril BlueChip; ASUS Zenbook A14 (UX3407NA) ir Zenbook A16; HP OmniBook Ultra 14 ir OmniBook X 14 (14-kr1); Lenovo ThinkPad T14s Gen 7, Yoga Slim 7x Gen 11 (14Q8Y11) ir IdeaPad Slim 5 (15Q8Y11); Microsoft Surface Laptop 8 (13.8" ir 15") ir Surface Pro 12th Edition |
| Snapdragon X | Acer Aspire 16 AI; ASUS Zenbook A14 (UX3407QA/RA), Zenbook 14 (UX3480QA), Vivobook S 14, S 15 ir S 16 bei ProArt PZ13; Dell XPS 13 9345 (įskaitant Googlebook) ir Inspiron 14 5441; HP OmniBook X 14 (14-fe0), OmniBook 5 ir OmniBook 3 (14-hz0 ir 16-bz0); Lenovo Yoga Slim 7x (Gen 9, 14Q8X9), ThinkPad T14s Gen 6, IdeaPad Slim 5x ir IdeaCentre Mini; Microsoft Surface Laptop 7 (13.8" ir 15"), Surface Pro 11 ir Surface Pro 12-inch; Samsung Galaxy Book4 Edge 14" ir 16" |
| Snapdragon 7c+ | HP OmniBook 3 (16-ct0) |

Daugiau žr. [Are We ARM Yet?](https://arewearmyet.com/).

### Raspberry Pi 4

Raspberry Pi 4 Model B paleidžia Omarchy iš ARM ISO, su Bluetooth ir ekranais iki 1440p.

## Virtualiosios mašinos

Virtualioji mašina (VM) leidžia išbandyti Omarchy operacinėje sistemoje, kurią jau naudojate, nieko neįdiegiant į diską.

| Kur | Kaip |
| --- | --- |
| Apple Silicon Mac | [Try Omarchy](https://github.com/omacom/try-omarchy) paleidžia Omarchy virtualiojoje mašinoje bet kuriame Apple Silicon Mac su macOS 15 arba naujesne versija, ir nieko nereikia nei skaidyti, nei diegti greta macOS |
| VirtualBox | [Omarchy galite paleisti ir jame](https://github.com/omacom/omarchy/discussions/176), bet našumas tikriausiai nebus puikus |
| VMware Workstation sistemoje Windows 11 | [Omarchy buvo įdiegta ir jame](https://github.com/omacom/omarchy/discussions/572) |

Omarchy galite išbandyti ir tikrame kompiuteryje jos neįdiegdami: diegimo programos pasveikinimo ekrane paspauskite `Space`, kaip aprašyta skyriuje [Omarchy diegimas](02-getting-started.md).

## Bendruomenės projektai

Juos kuria bendruomenės nariai, o ne pati Omarchy.

### Steam Deck

Steam Deck veikia su Arch, o tai reiškia, kad savo Steam Deck galite paleisti Omarchy. Altynbek Orumbayev turi [išsamų diegimo scenarijų ir paaiškinimą, kaip tai padaryti](https://github.com/aorumbayev/deckarchy). Na, ar ne šaunu!

### NixOS

Omarchy iš esmės yra Arch + Hyprland, bet Henry Sipp [perkėlė šios sąrankos esmę į NixOS](https://github.com/henrysipp/omarchy-nix). Taigi, jei jau esate nix-pilled, tai geras atspirties taškas. Ji gali likti, o gali ir nelikti atnaujinta pagal naujausius Omarchy pakeitimus, bet vis tiek yra gana šauni!

## Kažkas kito!

Jei bandote paleisti Omarchy konfigūracijoje, kuri čia neaptarta, prisijunkite prie #omarchy-on-other kanalo [bendruomenės Discord](https://discord.gg/tXFUdasqhY) serveryje.
