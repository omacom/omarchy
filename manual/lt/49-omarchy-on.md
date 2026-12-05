# Omarchy ant...

### Apple Silicon Mac kompiuteriai

Omarchy, skirta Apple Silicon, veikia M1, M2 ir M3 Mac kompiuteriuose bei MacBook Neo ir įdiegiama šalia macOS. Žr. [Omarchy, skirtą Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon) Mac palaikymo skyriuje.

### Išbandykite Omarchy Mac kompiuteryje

[Try Omarchy](https://github.com/omacom/try-omarchy) paleidžia Omarchy virtualioje mašinoje bet kuriame Apple Silicon Mac su macOS 15 ar naujesne versija, nieko nereikia skaidyti į skaidinius ar diegti šalia macOS.

### NVIDIA RTX Spark nešiojamieji kompiuteriai

ASUS ProArt P14 ir Dell XPS 16 Creator Edition yra visiškai palaikomi. Diekite naudodami ARM ISO, kaip aprašyta [Darbo pradžioje](02-getting-started.md). Pirmiausia atnaujinkite nešiojamojo kompiuterio programinę aparatinę įrangą: naudojant išankstinio leidimo programinę aparatinę įrangą NVIDIA GPU negali pasileisti, o darbalaukį vietoj jo piešia procesorius.

### NVIDIA DGX Spark

DGX Spark paleidžia visą Omarchy darbalaukį, todėl gali būti ir jūsų kasdienis kompiuteris, ir įrenginys [vietiniams modeliams](17-ai.md#local-models). Diekite naudodami ARM ISO.

### Snapdragon nešiojamieji kompiuteriai

Diekite naudodami Snapdragon ISO. Geriausiai palaikomi ASUS Zenbook A14 ir Zenbook A16, o iškart už jų – Lenovo Yoga Slim 7x. Veikia ir šie: ASUS Zenbook 14, Vivobook S 15 ir S 16 bei ProArt PZ13; Lenovo IdeaPad Slim 5x ir IdeaCentre Mini; Microsoft Surface Laptop 7, Surface Laptop 8 ir Surface Pro 11; HP OmniBook X 14 ir OmniBook 3; Acer Aspire 16 AI; Samsung Galaxy Book4 Edge 14; ir Anduril BlueChip. Daugiau žr. [Are We ARM Yet?](https://arewearmyet.com/).

Omarchy įdiegia jūsų modeliui skirtą garso, akumuliatoriaus ir grafikos programinę aparatinę įrangą, todėl veikia net kompiuteryje, kuriame niekada nebuvo Windows.

### Raspberry Pi 4

Raspberry Pi 4 Model B paleidžia Omarchy iš ARM ISO, su Bluetooth ir ekranais iki 1440p.

### VirtualBox

VirtualBox yra populiari VM paleidimo programa. [Omarchy galite paleisti ir joje](https://github.com/omacom/omarchy/discussions/176). Tačiau našumas tikriausiai nebus puikus.

### VMware Workstation sistemoje Windows 11

Kita populiari VM paleidimo programa, skirta Windows. [Omarchy jau buvo įdiegta ir joje](https://github.com/omacom/omarchy/discussions/572).

### Steam Deck

Steam Deck veikia su Arch, o tai reiškia, kad Omarchy galite paleisti savo Steam Deck įrenginyje. Altynbek Orumbayev turi [visą diegimo scenarijų ir paaiškinimą, kaip tai padaryti](https://github.com/aorumbayev/deckarchy). Kaip tai šaunu!

### NixOS

Omarchy iš esmės yra Arch + Hyprland, tačiau Henry Sipp [perkėlė šios sąrankos esmę į NixOS](https://github.com/henrysipp/omarchy-nix). Taigi, jei jau esate nix-pilled, čia yra geras atspirties taškas. Ji gali atitikti naujausius Omarchy pakeitimus, o gali ir neatitikti, bet nepaisant to, tai gana šaunu!

### Kažkas kito!

Jei bandote paleisti Omarchy konfigūracijoje, kuri nėra numatytoji, turėtumėte prisijungti prie #omarchy-on-other kanalo [mūsų bendruomenės Discord](https://discord.gg/tXFUdasqhY).
