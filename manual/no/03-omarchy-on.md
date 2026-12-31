# Støttet maskinvare og virtuelle maskiner

På en PC med en Intel- eller AMD-prosessor installerer du Omarchy med x86 ISO-en som beskrevet i [Installere Omarchy](02-getting-started.md). Dette kapittelet dekker alt annet: ARM-maskinene og Mac-ene Omarchy støtter, hvordan du kan prøve det i en virtuell maskin, og fellesskapsprosjektene som tar det videre.

## Støttede maskiner

| Maskin | Slik installerer du | Merknader |
| --- | --- | --- |
| Apple Silicon-Mac-er (M1, M2, M3 og MacBook Neo) | Fra macOS, ved siden av macOS | Se [Omarchy for Apple Silicon](05-mac-support.md#omarchy-for-apple-silicon) |
| Intel-Mac-er | x86 ISO | Erstatter macOS. Se [Intel-Mac-er](05-mac-support.md#intel-macs) |
| NVIDIA RTX Spark-bærbare | ARM ISO | Se [nedenfor](#nvidia-rtx-spark-laptops) |
| NVIDIA DGX Spark | ARM ISO | Se [nedenfor](#nvidia-dgx-spark) |
| Snapdragon-bærbare | Snapdragon ISO | Se [nedenfor](#snapdragon-laptops) |
| Raspberry Pi 4 Model B | ARM ISO | Bluetooth og skjermer opptil 1440p |

### NVIDIA RTX Spark laptops

ASUS ProArt P14 og Dell XPS 16 Creator Edition støttes fullt ut. Installer med ARM ISO-en, som i [Installere Omarchy](02-getting-started.md).

Oppdater fastvaren på den bærbare først: med forhåndsutgitt fastvare kan ikke NVIDIA GPU-en starte, og skrivebordet tegnes av prosessoren i stedet.

### NVIDIA DGX Spark

DGX Spark kjører det fullstendige Omarchy-skrivebordet, så den kan være hverdagdatamaskinen din i tillegg til en boks for [lokale modeller](32-ai.md#local-models). Installer med ARM ISO-en. Hvilemodus og dvalemodus er slått av på denne maskinen, se [strøm, hvilemodus og dvalemodus](37-system-sleep.md#nvidia-dgx-spark-and-other-gb10-machines).

### Snapdragon laptops

Installer med Snapdragon ISO-en. Omarchy installerer fastvaren for lyd, batteri og grafikk for modellen din, så det fungerer selv på en maskin som aldri har hatt Windows på seg.

| Hvor godt | Modeller |
| --- | --- |
| Best støttet | ASUS Zenbook A14 og Zenbook A16 |
| Rett bak | Lenovo Yoga Slim 7x |
| Fungerer også | ASUS Zenbook 14, Vivobook S 15 og S 16, og ProArt PZ13; Lenovo IdeaPad Slim 5x og IdeaCentre Mini; Microsoft Surface Laptop 7, Surface Laptop 8 og Surface Pro 11; HP OmniBook X 14 og OmniBook 3; Acer Aspire 16 AI; Samsung Galaxy Book4 Edge 14; Anduril BlueChip |

Se [Are We ARM Yet?](https://arewearmyet.com/) for mer.

### Raspberry Pi 4

Raspberry Pi 4 Model B kjører Omarchy fra ARM ISO-en, med Bluetooth og skjermer opptil 1440p.

## Virtuelle maskiner

En virtuell maskin (VM) lar deg prøve Omarchy inne i operativsystemet du allerede kjører, uten å installere noe på disken din.

| Hvor | Hvordan |
| --- | --- |
| Apple Silicon Mac | [Try Omarchy](https://github.com/omacom/try-omarchy) kjører Omarchy i en virtuell maskin på enhver Apple Silicon Mac med macOS 15 eller nyere, uten at du trenger å partisjonere eller installere noe ved siden av macOS |
| VirtualBox | [Du kan kjøre Omarchy inne i det også](https://github.com/omacom/omarchy/discussions/176), men ytelsen blir sannsynligvis ikke særlig god |
| VMware Workstation på Windows 11 | [Omarchy har blitt satt opp inne i det også](https://github.com/omacom/omarchy/discussions/572) |

Du kan også prøve Omarchy på en ekte PC uten å installere det: trykk på `Space` på velkomstskjermen til installasjonsprogrammet, som beskrevet i [Installere Omarchy](02-getting-started.md).

## Fellesskapsprosjekter

Disse er laget av medlemmer av fellesskapet, ikke av Omarchy selv.

### Steam Deck

Steam Deck kjører på Arch, noe som betyr at du kan kjøre Omarchy på Steam Deck-en din. Altynbek Orumbayev har [et fullstendig oppsettskript og en forklaring på hvordan du gjør det](https://github.com/aorumbayev/deckarchy). Hvor kult er ikke det!

### NixOS

Omarchy er egentlig Arch + Hyprland, men Henry Sipp har [portert essensen av oppsettet til NixOS](https://github.com/henrysipp/omarchy-nix). Så hvis du har blitt nix-pilled, er dette et godt utgangspunkt. Det holder seg kanskje oppdatert med de nyeste Omarchy-endringene, og kanskje ikke, men det er ganske kult uansett!

## Noe annet!

Hvis du prøver å få Omarchy til å kjøre på en konfigurasjon som ikke dekkes her, bli med i kanalen #omarchy-on-other på [fellesskapets Discord](https://discord.gg/tXFUdasqhY).
