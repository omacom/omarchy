# Omarchy på...

### Macs med Apple Silicon

Omarchy til Apple Silicon kører på M1-, M2- og M3-Macs og MacBook Neo og installeres ved siden af macOS. Se [Omarchy til Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon) i kapitlet om Mac-support.

### Prøv Omarchy på en Mac

[Prøv Omarchy](https://github.com/omacom/try-omarchy) kører Omarchy i en virtuel maskine på enhver Mac med Apple Silicon med macOS 15 eller nyere, uden at du skal partitionere noget eller installere noget ved siden af macOS.

### Bærbare med NVIDIA RTX Spark

ASUS ProArt P14 og Dell XPS 16 Creator Edition er fuldt understøttet. Installer med ARM ISO, som i [Kom godt i gang](02-getting-started.md). Opdater den bærbare computers firmware først: med pre-release-firmware kan NVIDIA GPU'en ikke starte, og skrivebordet tegnes af processoren i stedet.

### NVIDIA DGX Spark

DGX Spark kører det fulde Omarchy-skrivebord, så den kan være din hverdagscomputer såvel som en maskine til [lokale modeller](17-ai.md#local-models). Installer med ARM ISO.

### Bærbare med Snapdragon

Installer med Snapdragon ISO. ASUS Zenbook A14 og Zenbook A16 er bedst understøttet, med Lenovo Yoga Slim 7x lige efter. Disse virker også: ASUS Zenbook 14, Vivobook S 15 og S 16 samt ProArt PZ13; Lenovo IdeaPad Slim 5x og IdeaCentre Mini; Microsoft Surface Laptop 7, Surface Laptop 8 og Surface Pro 11; HP OmniBook X 14 og OmniBook 3; Acer Aspire 16 AI; Samsung Galaxy Book4 Edge 14; og Anduril BlueChip. Se [Are We ARM Yet?](https://arewearmyet.com/) for mere.

Omarchy installerer lyd-, batteri- og grafikfirmwaren til din model, så det virker selv på en maskine, der aldrig har haft Windows på sig.

### Raspberry Pi 4

Raspberry Pi 4 Model B kører Omarchy fra ARM ISO med Bluetooth og skærme op til 1440p.

### VirtualBox

VirtualBox er et populært VM-program. [Du kan også køre Omarchy i det](https://github.com/omacom/omarchy/discussions/176). Men ydeevnen bliver nok ikke fantastisk.

### VMware Workstation på Windows 11

Et andet populært VM-program til Windows. [Omarchy er også blevet sat op i det](https://github.com/omacom/omarchy/discussions/572).

### Steam Deck

Steam Deck kører på Arch, hvilket betyder, at du kan køre Omarchy på din Steam Deck. Altynbek Orumbayev har [et komplet opsætningsscript og en forklaring på, hvordan man gør](https://github.com/aorumbayev/deckarchy). Hvor sejt er det lige!

### NixOS

Omarchy er i virkeligheden Arch + Hyprland, men Henry Sipp har [porteret essensen af opsætningen til NixOS](https://github.com/henrysipp/omarchy-nix). Så hvis du er blevet nix-pilled, er her et godt sted at starte. Det bliver måske eller måske ikke holdt opdateret med de seneste Omarchy-ændringer, men det er ret sejt alligevel!

### Noget andet!

Hvis du prøver at få Omarchy til at køre på en konfiguration, der ikke er standarden, bør du joine kanalen #omarchy-on-other på [vores community-Discord](https://discord.gg/tXFUdasqhY).
