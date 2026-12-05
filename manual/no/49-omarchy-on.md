# Omarchy på ...

### Apple Silicon-Mac-er

Omarchy for Apple Silicon kjører på M1, M2 og M3 Mac-er og MacBook Neo, og installeres ved siden av macOS. Se [Omarchy for Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon) i kapittelet om Mac-støtte.

### Prøv Omarchy på en Mac

[Try Omarchy](https://github.com/omacom/try-omarchy) kjører Omarchy i en virtuell maskin på alle Apple Silicon-Mac-er med macOS 15 eller nyere, uten at du trenger å partisjonere noe eller installere noe ved siden av macOS.

### NVIDIA RTX Spark bærbare PC-er

ASUS ProArt P14 og Dell XPS 16 Creator Edition er fullt støttet. Installer med ARM ISO-en, som i [Kom i gang](02-getting-started.md). Oppdater fastvaren på den bærbare PC-en først: Med fastvare fra før lansering kan ikke NVIDIA GPU-en starte, og skrivebordet tegnes av prosessoren i stedet.

### NVIDIA DGX Spark

DGX Spark kjører hele Omarchy-skrivebordet, så den kan være hverdagsmaskinen din i tillegg til en maskin for [lokale modeller](17-ai.md#local-models). Installer med ARM ISO-en.

### Snapdragon bærbare PC-er

Installer med Snapdragon ISO-en. ASUS Zenbook A14 og Zenbook A16 er best støttet, med Lenovo Yoga Slim 7x rett bak. Disse fungerer også: ASUS Zenbook 14, Vivobook S 15 og S 16, og ProArt PZ13; Lenovo IdeaPad Slim 5x og IdeaCentre Mini; Microsoft Surface Laptop 7, Surface Laptop 8 og Surface Pro 11; HP OmniBook X 14 og OmniBook 3; Acer Aspire 16 AI; Samsung Galaxy Book4 Edge 14; og Anduril BlueChip. Se [Are We ARM Yet?](https://arewearmyet.com/) for mer.

Omarchy installerer fastvaren for lyd, batteri og grafikk for modellen din, så det fungerer selv på en maskin som aldri har hatt Windows på seg.

### Raspberry Pi 4

Raspberry Pi 4 Model B kjører Omarchy fra ARM ISO-en, med Bluetooth og skjermer opptil 1440p.

### VirtualBox

VirtualBox er et populært VM-program. [Du kan kjøre Omarchy inni det også](https://github.com/omacom/omarchy/discussions/176). Men ytelsen blir nok ikke all verden.

### VMware Workstation på Windows 11

Et annet populært VM-program for Windows. [Omarchy har blitt satt opp inni det også](https://github.com/omacom/omarchy/discussions/572).

### Steam Deck

Steam Deck kjører på Arch, som betyr at du kan kjøre Omarchy på Steam Deck-en din. Altynbek Orumbayev har [et fullt oppsettskript og en forklaring på hvordan du gjør det](https://github.com/aorumbayev/deckarchy). Hvor kult er ikke det!

### NixOS

Omarchy er egentlig Arch + Hyprland, men Henry Sipp har [overført essensen av oppsettet til NixOS](https://github.com/henrysipp/omarchy-nix). Så hvis du har blitt nix-pilled, er dette et godt utgangspunkt. Det holder seg kanskje eller kanskje ikke oppdatert med de siste Omarchy-endringene, men det er ganske kult uansett!

### Noe annet!

Hvis du prøver å få Omarchy til å kjøre på en konfigurasjon som ikke er standard, bør du bli med i #omarchy-on-other-kanalen på [Discord-fellesskapet vårt](https://discord.gg/tXFUdasqhY).
