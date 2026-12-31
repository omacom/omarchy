# Støttet maskinvare og virtuelle maskiner

På en PC med en Intel- eller AMD-prosessor installerer du Omarchy med x86 ISO-en, som beskrevet i [Installere Omarchy](02-getting-started.md). Dette kapitlet dekker alt annet: ARM-maskinene og Mac-ene Omarchy støtter, hvordan du prøver det i en virtuell maskin, og fellesskapsprosjektene som tar det videre.

## Maskiner som støttes

| Maskin | Slik installerer du | Merknader |
| --- | --- | --- |
| Apple Silicon-Macer (M1, M2, M3 og MacBook Neo) | Fra macOS, ved siden av macOS | Se [Omarchy for Apple Silicon](05-mac-support.md#omarchy-for-apple-silicon) |
| Intel-Macer | x86 ISO | Erstatter macOS. Se [Intel-Macer](05-mac-support.md#intel-macs) |
| NVIDIA RTX Spark-bærbare datamaskiner | ARM ISO | Se [nedenfor](#nvidia-rtx-spark-laptops) |
| NVIDIA DGX Spark | ARM ISO | Se [nedenfor](#nvidia-dgx-spark) |
| Snapdragon-bærbare datamaskiner | Snapdragon ISO | Se [nedenfor](#snapdragon-laptops) |
| Raspberry Pi 4 Model B | ARM ISO | Bluetooth og skjermer opptil 1440p |

### NVIDIA RTX Spark laptops

ASUS ProArt P14 og Dell XPS 16 Creator Edition støttes fullt ut. Installer med ARM ISO-en, som i [Installere Omarchy](02-getting-started.md).

Oppdater fastvaren på den bærbare datamaskinen først: med fastvare fra før lansering kan ikke NVIDIA GPU-en starte, og skrivebordet tegnes av prosessoren i stedet.

### NVIDIA DGX Spark

DGX Spark kjører det komplette Omarchy-skrivebordet, så den kan være hverdagmaskinen din i tillegg til en maskin for [lokale modeller](32-ai.md#local-models). Installer med ARM ISO-en. Dvale og hvilemodus er slått av på denne maskinen, se [strøm, hvile og dvale](37-system-sleep.md#nvidia-dgx-spark-and-other-gb10-machines).

### Snapdragon laptops

Installer med Snapdragon ISO-en. Omarchy installerer fastvaren for lyd, batteri og grafikk for modellen din, så det fungerer selv på en maskin som aldri har hatt Windows på seg.

Toppvalgene er **ASUS Zenbook A14** og **Zenbook A16**, med **Lenovo Yoga Slim 7x** rett bak. Alle verifiserte modeller:

| Generasjon | Modeller |
| --- | --- |
| Snapdragon X2 | Acer Swift Spin 14 AI; Anduril BlueChip; ASUS Zenbook A14 (UX3407NA) og Zenbook A16; HP OmniBook Ultra 14 og OmniBook X 14 (14-kr1); Lenovo ThinkPad T14s Gen 7, Yoga Slim 7x Gen 11 (14Q8Y11) og IdeaPad Slim 5 (15Q8Y11); Microsoft Surface Laptop 8 (13.8" og 15") og Surface Pro 12th Edition |
| Snapdragon X | Acer Aspire 16 AI; ASUS Zenbook A14 (UX3407QA/RA), Zenbook 14 (UX3480QA), Vivobook S 14, S 15 og S 16, og ProArt PZ13; Dell XPS 13 9345 (inkludert Googlebook) og Inspiron 14 5441; HP OmniBook X 14 (14-fe0), OmniBook 5 og OmniBook 3 (14-hz0 og 16-bz0); Lenovo Yoga Slim 7x (Gen 9, 14Q8X9), ThinkPad T14s Gen 6, IdeaPad Slim 5x og IdeaCentre Mini; Microsoft Surface Laptop 7 (13.8" og 15"), Surface Pro 11 og Surface Pro 12-inch; Samsung Galaxy Book4 Edge 14" og 16" |
| Snapdragon 7c+ | HP OmniBook 3 (16-ct0) |

Se [Are We ARM Yet?](https://arewearmyet.com/) for mer.

### Raspberry Pi 4

Raspberry Pi 4 Model B kjører Omarchy fra ARM ISO-en, med Bluetooth og skjermer opptil 1440p.

## Virtuelle maskiner

En virtuell maskin (VM) lar deg prøve Omarchy i operativsystemet du allerede kjører, uten å installere noe på disken din.

| Hvor | Slik |
| --- | --- |
| Apple Silicon Mac | [Try Omarchy](https://github.com/omacom/try-omarchy) kjører Omarchy i en virtuell maskin på alle Apple Silicon-Macer med macOS 15 eller nyere, uten at du må partisjonere noe eller installere noe ved siden av macOS |
| VirtualBox | [Du kan kjøre Omarchy inni der også](https://github.com/omacom/omarchy/discussions/176), men ytelsen blir sannsynligvis ikke særlig god |
| VMware Workstation på Windows 11 | [Omarchy har også blitt satt opp inni der](https://github.com/omacom/omarchy/discussions/572) |

Du kan også prøve Omarchy på en ekte PC uten å installere det: trykk på `Space` på velkomstskjermen til installasjonsprogrammet, som beskrevet i [Installere Omarchy](02-getting-started.md).

## Fellesskapsprosjekter

Disse er laget av medlemmer av fellesskapet, ikke av Omarchy selv.

### Steam Deck

Steam Deck kjører Arch, og det betyr at du kan kjøre Omarchy på Steam Deck-en din. Altynbek Orumbayev har [et komplett oppsettskript og en forklaring på hvordan du gjør det](https://github.com/aorumbayev/deckarchy). Hvor kult er ikke det!

### NixOS

Omarchy er egentlig Arch + Hyprland, men Henry Sipp har [overført essensen av oppsettet til NixOS](https://github.com/henrysipp/omarchy-nix). Så hvis du har blitt nix-pilled, er dette et godt utgangspunkt. Det holder seg kanskje oppdatert med de nyeste Omarchy-endringene, og det holder seg kanskje ikke, men det er ganske kult uansett!

## Noe annet!

Hvis du prøver å få Omarchy til å kjøre på en konfigurasjon som ikke dekkes her, kan du bli med i kanalen #omarchy-on-other på [fellesskapets Discord](https://discord.gg/tXFUdasqhY).
