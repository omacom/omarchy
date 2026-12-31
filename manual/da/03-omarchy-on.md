# Understøttet hardware & virtuelle maskiner

På en PC med en Intel- eller AMD-processor installerer du Omarchy med x86 ISO'en, som beskrevet i [Installation af Omarchy](02-getting-started.md). Dette kapitel dækker alt det andet: de ARM-maskiner og Macs, Omarchy understøtter, hvordan du prøver det i en virtuel maskine, og fællesskabsprojekterne, der tager det videre.

## Understøttede maskiner

| Maskine | Sådan installerer du | Noter |
| --- | --- | --- |
| Apple Silicon-Macs (M1, M2, M3 og MacBook Neo) | Fra macOS, ved siden af macOS | Se [Omarchy til Apple Silicon](05-mac-support.md#omarchy-for-apple-silicon) |
| Intel-Macs | x86 ISO | Erstatter macOS. Se [Intel-Macs](05-mac-support.md#intel-macs) |
| NVIDIA RTX Spark-bærbare | ARM ISO | Se [nedenfor](#nvidia-rtx-spark-laptops) |
| NVIDIA DGX Spark | ARM ISO | Se [nedenfor](#nvidia-dgx-spark) |
| Snapdragon-bærbare | Snapdragon ISO | Se [nedenfor](#snapdragon-laptops) |
| Raspberry Pi 4 Model B | ARM ISO | Bluetooth og skærme op til 1440p |

### NVIDIA RTX Spark-bærbare

ASUS ProArt P14 og Dell XPS 16 Creator Edition er fuldt understøttede. Installer med ARM ISO'en, som i [Installation af Omarchy](02-getting-started.md).

Opdater først den bærbare computers firmware: med pre-release-firmware kan NVIDIA GPU'en ikke starte, og skrivebordet tegnes i stedet af processoren.

### NVIDIA DGX Spark

DGX Spark kører det fulde Omarchy-skrivebord, så den kan være din hverdagscomputer såvel som en maskine til [lokale modeller](32-ai.md#local-models). Installer med ARM ISO'en. Slumre og dvale er slået fra på denne maskine, se [strøm, slumre og dvale](37-system-sleep.md#nvidia-dgx-spark-and-other-gb10-machines).

### Snapdragon-bærbare

Installer med Snapdragon ISO'en. Omarchy installerer lyd-, batteri- og grafikfirmwaren til din model, så det virker selv på en maskine, der aldrig har haft Windows på sig.

Topvalgene er **ASUS Zenbook A14** og **Zenbook A16**, med **Lenovo Yoga Slim 7x** lige efter. Alle verificerede modeller:

| Generation | Modeller |
| --- | --- |
| Snapdragon X2 | Acer Swift Spin 14 AI; Anduril BlueChip; ASUS Zenbook A14 (UX3407NA) og Zenbook A16; HP OmniBook Ultra 14 og OmniBook X 14 (14-kr1); Lenovo ThinkPad T14s Gen 7, Yoga Slim 7x Gen 11 (14Q8Y11) og IdeaPad Slim 5 (15Q8Y11); Microsoft Surface Laptop 8 (13.8" og 15") og Surface Pro 12th Edition |
| Snapdragon X | Acer Aspire 16 AI; ASUS Zenbook A14 (UX3407QA/RA), Zenbook 14 (UX3480QA), Vivobook S 14, S 15 og S 16 og ProArt PZ13; Dell XPS 13 9345 (inklusive Googlebook) og Inspiron 14 5441; HP OmniBook X 14 (14-fe0), OmniBook 5 og OmniBook 3 (14-hz0 og 16-bz0); Lenovo Yoga Slim 7x (Gen 9, 14Q8X9), ThinkPad T14s Gen 6, IdeaPad Slim 5x og IdeaCentre Mini; Microsoft Surface Laptop 7 (13.8" og 15"), Surface Pro 11 og Surface Pro 12-inch; Samsung Galaxy Book4 Edge 14" og 16" |
| Snapdragon 7c+ | HP OmniBook 3 (16-ct0) |

Se [Are We ARM Yet?](https://arewearmyet.com/) for mere.

### Raspberry Pi 4

Raspberry Pi 4 Model B kører Omarchy fra ARM ISO'en, med Bluetooth og skærme op til 1440p.

## Virtuelle maskiner

En virtuel maskine (VM) lader dig prøve Omarchy inde i det styresystem, du allerede kører, uden at installere noget på din disk.

| Hvor | Hvordan |
| --- | --- |
| Apple Silicon-Mac | [Try Omarchy](https://github.com/omacom/try-omarchy) kører Omarchy i en virtuel maskine på enhver Apple Silicon-Mac med macOS 15 eller nyere, uden at du skal partitionere eller installere noget ved siden af macOS |
| VirtualBox | [Du kan også køre Omarchy inde i det](https://github.com/omacom/omarchy/discussions/176), men ydeevnen bliver nok ikke fantastisk |
| VMware Workstation på Windows 11 | [Omarchy er også blevet sat op inde i det](https://github.com/omacom/omarchy/discussions/572) |

Du kan også prøve Omarchy på en rigtig PC uden at installere det: tryk på `Space` på installationsprogrammets velkomstskærm, som beskrevet i [Installation af Omarchy](02-getting-started.md).

## Fællesskabsprojekter

Disse er lavet af medlemmer af fællesskabet, ikke af Omarchy selv.

### Steam Deck

Steam Deck kører på Arch, hvilket betyder, at du kan køre Omarchy på din Steam Deck. Altynbek Orumbayev har [et komplet opsætningsscript og en forklaring på, hvordan du gør det](https://github.com/aorumbayev/deckarchy). Hvor sejt er det lige!

### NixOS

Omarchy er i bund og grund Arch + Hyprland, men Henry Sipp har [porteret essensen af opsætningen til NixOS](https://github.com/henrysipp/omarchy-nix). Så hvis du er blevet nix-pilled, er her et godt sted at starte. Det holder sig måske eller måske ikke opdateret med de seneste Omarchy-ændringer, men det er ret sejt alligevel!

## Noget andet!

Hvis du prøver at få Omarchy til at køre på en konfiguration, der ikke er dækket her, så hop ind i #omarchy-on-other-kanalen på [fællesskabets Discord](https://discord.gg/tXFUdasqhY).
