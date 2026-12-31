# Palaikoma aparatinė įranga ir virtualiosios mašinos

PC su Intel arba AMD procesoriumi Omarchy diegiate naudodami x86 ISO, kaip aprašyta skyriuje [Omarchy diegimas](02-getting-started.md). Šiame skyriuje aprašyta visa kita: Omarchy palaikomi ARM įrenginiai ir Mac kompiuteriai, kaip ją išbandyti virtualiojoje mašinoje ir bendruomenės projektai, kurie ją perkelia dar toliau.

## Palaikomi įrenginiai

| Įrenginys | Kaip diegti | Pastabos |
| --- | --- | --- |
| Apple Silicon Mac kompiuteriai (M1, M2, M3 ir MacBook Neo) | Iš macOS, šalia macOS | Žr. [Omarchy, skirtą Apple Silicon](05-mac-support.md#omarchy-for-apple-silicon) |
| Intel Mac kompiuteriai | x86 ISO | Pakeičia macOS. Žr. [Intel Mac kompiuteriai](05-mac-support.md#intel-macs) |
| NVIDIA RTX Spark nešiojamieji kompiuteriai | ARM ISO | Žr. [toliau](#nvidia-rtx-spark-laptops) |
| NVIDIA DGX Spark | ARM ISO | Žr. [toliau](#nvidia-dgx-spark) |
| Snapdragon nešiojamieji kompiuteriai | Snapdragon ISO | Žr. [toliau](#snapdragon-laptops) |
| Raspberry Pi 4 Model B | ARM ISO | Bluetooth ir ekranai iki 1440p |

### NVIDIA RTX Spark nešiojamieji kompiuteriai

ASUS ProArt P14 ir Dell XPS 16 Creator Edition yra visiškai palaikomi. Diekite naudodami ARM ISO, kaip skyriuje [Omarchy diegimas](02-getting-started.md).

Pirmiausia atnaujinkite nešiojamojo kompiuterio programinę aparatinę įrangą: naudojant priešleidiminę programinę aparatinę įrangą NVIDIA GPU negali paleistis, o darbalaukį vietoj jo piešia procesorius.

### NVIDIA DGX Spark

DGX Spark paleidžia visą Omarchy darbalaukį, todėl jis gali būti jūsų kasdienis kompiuteris ir kartu įrenginys, skirtas [vietiniams modeliams](32-ai.md#local-models). Diekite naudodami ARM ISO. Šiame įrenginyje pristabdymas ir snaudimo režimas yra išjungti, žr. [maitinimas, miegas ir snaudimo režimas](37-system-sleep.md#nvidia-dgx-spark-and-other-gb10-machines).

### Snapdragon nešiojamieji kompiuteriai

Diekite naudodami Snapdragon ISO. Omarchy įdiegia jūsų modeliui skirtą garso, baterijos ir grafikos programinę aparatinę įrangą, todėl ji veikia net įrenginyje, kuriame niekada nebuvo Windows.

Geriausi pasirinkimai yra **ASUS Zenbook A14** ir **Zenbook A16**, o iškart už jų – **Lenovo Yoga Slim 7x**. Visi patikrinti modeliai:

| Karta | Modeliai |
| --- | --- |
| Snapdragon X2 | Acer Swift Spin 14 AI; Anduril BlueChip; ASUS Zenbook A14 (UX3407NA) ir Zenbook A16; HP OmniBook Ultra 14 ir OmniBook X 14 (14-kr1); Lenovo ThinkPad T14s Gen 7 ir Yoga Slim 7 (14Q8Y11); Microsoft Surface Laptop 8 (13.8" ir 15") ir Surface Pro 12th Edition |
| Snapdragon X | Acer Aspire 16 AI; ASUS Zenbook A14 (UX3407QA/RA), Zenbook 14 (UX3480QA), Vivobook S 14, S 15 ir S 16 bei ProArt PZ13; Dell XPS 13 9345 (įskaitant Googlebook) ir Inspiron 14 5441; HP OmniBook X 14 (14-fe0), OmniBook 5 ir OmniBook 3; Lenovo Yoga Slim 7x, ThinkPad T14s Gen 6, IdeaPad Slim 5x ir IdeaCentre Mini; Microsoft Surface Laptop 7 (13.8" ir 15"), Surface Pro 11 ir Surface Pro 12-inch; Samsung Galaxy Book4 Edge 14" ir 16" |
| Snapdragon 7c+ | HP OmniBook 3 (16-ct0) |

Daugiau žr. [Are We ARM Yet?](https://arewearmyet.com/).

### Raspberry Pi 4

Raspberry Pi 4 Model B paleidžia Omarchy iš ARM ISO, su Bluetooth ir ekranais iki 1440p.

## Virtualiosios mašinos

Virtualioji mašina (VM) leidžia išbandyti Omarchy operacinėje sistemoje, kurią jau naudojate, nieko neįdiegiant į diską.

| Kur | Kaip |
| --- | --- |
| Apple Silicon Mac | [Išbandykite Omarchy](https://github.com/omacom/try-omarchy) paleidžia Omarchy virtualiojoje mašinoje bet kuriame Apple Silicon Mac su macOS 15 arba naujesne versija, nieko neskaidant ir nieko neįdiegiant šalia macOS |
| VirtualBox | [Omarchy galite paleisti ir jame](https://github.com/omacom/omarchy/discussions/176), bet našumas tikriausiai nebus puikus |
| VMware Workstation Windows 11 sistemoje | [Omarchy buvo įdiegta ir jame](https://github.com/omacom/omarchy/discussions/572) |

Omarchy galite išbandyti ir tikrame PC jos neįdiegdami: diegimo programos pasveikinimo ekrane paspauskite `Space`, kaip aprašyta skyriuje [Omarchy diegimas](02-getting-started.md).

## Bendruomenės projektai

Juos sukūrė bendruomenės nariai, o ne pati Omarchy.

### Steam Deck

Steam Deck veikia su Arch, o tai reiškia, kad savo Steam Deck galite paleisti Omarchy. Altynbek Orumbayev parengė [visą sąrankos scenarijų ir paaiškinimą, kaip tai padaryti](https://github.com/aorumbayev/deckarchy). Na, ar ne šaunu!

### NixOS

Omarchy iš esmės yra Arch + Hyprland, bet Henry Sipp [perkėlė pagrindinę šios sąrankos esmę į NixOS](https://github.com/henrysipp/omarchy-nix). Taigi, jei jau prarijote nix piliulę, čia yra geras atspirties taškas. Ji gali likti aktuali arba gali ne pagal naujausius Omarchy pakeitimus, bet vis tiek yra gana šauni!

## Kažkas kito!

Jei bandote paleisti Omarchy konfigūracijoje, kuri čia neaprašyta, prisijunkite prie #omarchy-on-other kanalo [bendruomenės Discord](https://discord.gg/tXFUdasqhY).
