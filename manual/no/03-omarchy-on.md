# Støttet maskinvare og virtuelle maskiner

På en PC med en Intel- eller AMD-prosessor installerer du Omarchy med x86 ISO-en, som beskrevet i [Installere Omarchy](02-getting-started.md). Dette kapittelet dekker alt annet: ARM-maskinene og Macene Omarchy støtter, hvordan du prøver den i en virtuell maskin, og fellesskapsprosjektene som tar den videre.

## Støttede maskiner

| Maskin | Slik installerer du | Merknader |
| --- | --- | --- |
| Apple Silicon-Macer (M1, M2, M3 og MacBook Neo) | Fra macOS, ved siden av macOS | Se [Omarchy for Apple Silicon](05-mac-support.md#omarchy-for-apple-silicon) |
| Intel-Macer | x86 ISO | Erstatter macOS. Se [Intel Macs](05-mac-support.md#intel-macs) |
| Bærbare PC-er med NVIDIA RTX Spark | ARM ISO | Se [nedenfor](#nvidia-rtx-spark-laptops) |
| NVIDIA DGX Spark | ARM ISO | Se [nedenfor](#nvidia-dgx-spark) |
| Bærbare PC-er med Snapdragon | Snapdragon ISO | Se [nedenfor](#snapdragon-laptops) |
| Raspberry Pi 4 Model B | ARM ISO | Bluetooth og skjermer opptil 1440p |

### Bærbare PC-er med NVIDIA RTX Spark

ASUS ProArt P14 og Dell XPS 16 Creator Edition er fullt støttet. Installer med ARM ISO-en, som i [Installere Omarchy](02-getting-started.md).

Oppdater fastvaren på den bærbare PC-en først: med forhåndsutgitt fastvare kan ikke NVIDIA GPU-en starte, og skrivebordet tegnes av prosessoren i stedet.

### NVIDIA DGX Spark

DGX Spark kjører det komplette Omarchy-skrivebordet, så den kan være hverdagmaskinen din i tillegg til en boks for [lokale modeller](32-ai.md#local-models). Installer med ARM ISO-en. Dvale og hvilemodus er slått av på denne maskinen, se [strøm, søvn og dvale](37-system-sleep.md#nvidia-dgx-spark-and-other-gb10-machines).

### Bærbare PC-er med Snapdragon

Installer med Snapdragon ISO-en. Omarchy installerer fastvare for lyd, batteri og grafikk for modellen din, så den fungerer selv på en maskin som aldri har hatt Windows på seg.

Flaggskipvalgene er **ASUS Zenbook A14** og **Zenbook A16**, med **Lenovo Yoga Slim 7x** rett bak. Alle verifiserte modeller:

| Generasjon | Modeller |
| --- | --- |
| Snapdragon X2 | Acer Swift Spin 14 AI; Anduril BlueChip; ASUS Zenbook A14 (UX3407NA) og Zenbook A16; HP OmniBook Ultra 14 og OmniBook X 14 (14-kr1); Lenovo ThinkPad T14s Gen 7 og Yoga Slim 7 (14Q8Y11); Microsoft Surface Laptop 8 (13.8" og 15") og Surface Pro 12th Edition |
| Snapdragon X | Acer Aspire 16 AI; ASUS Zenbook A14 (UX3407QA/RA), Zenbook 14 (UX3480QA), Vivobook S 14, S 15 og S 16, og ProArt PZ13; Dell XPS 13 9345 (inkludert Googlebook) og Inspiron 14 5441; HP OmniBook X 14 (14-fe0), OmniBook 5 og OmniBook 3; Lenovo Yoga Slim 7x, ThinkPad T14s Gen 6, IdeaPad Slim 5x og IdeaCentre Mini; Microsoft Surface Laptop 7 (13.8" og 15"), Surface Pro 11 og Surface Pro 12-inch; Samsung Galaxy Book4 Edge 14" og 16" |
| Snapdragon 7c+ | HP OmniBook 3 (16-ct0) |

Se [Are We ARM Yet?](https://arewearmyet.com/) for mer.

### Raspberry Pi 4

Raspberry Pi 4 Model B kjører Omarchy fra ARM ISO-en, med Bluetooth og skjermer opptil 1440p.

## Virtuelle maskiner

En virtuell maskin (VM) lar deg prøve Omarchy i operativsystemet du allerede kjører, uten å installere noe på disken din.

| Hvor | Slik gjør du |
| --- | --- |
| Apple Silicon Mac | [Try Omarchy](https://github.com/omacom/try-omarchy) kjører Omarchy i en virtuell maskin på enhver Apple Silicon Mac med macOS 15 eller nyere, uten at du trenger å partisjonere noe eller installere noe ved siden av macOS |
| VirtualBox | [Du kan kjøre Omarchy i den også](https://github.com/omacom/omarchy/discussions/176), men ytelsen blir antagelig ikke særlig god |
| VMware Workstation på Windows 11 | [Omarchy er også satt opp i den](https://github.com/omacom/omarchy/discussions/572) |

Du kan også prøve Omarchy på en ekte PC uten å installere den: trykk på `Space` på velkomstskjermen til installasjonsprogrammet, som beskrevet i [Installere Omarchy](02-getting-started.md).

## Fellesskapsprosjekter

Disse er laget av medlemmer av fellesskapet, ikke av Omarchy selv.

### Steam Deck

Steam Deck kjører Arch, og det betyr at du kan kjøre Omarchy på Steam Deck-en din. Altynbek Orumbayev har [et komplett oppsettskript og en forklaring på hvordan du gjør det](https://github.com/aorumbayev/deckarchy). Hvor kult er ikke det!

### NixOS

Omarchy er egentlig Arch + Hyprland, men Henry Sipp har [portet kjernen i oppsettet til NixOS](https://github.com/henrysipp/omarchy-nix). Så hvis du har blitt nix-pilled, er dette et godt utgangspunkt. Det holder seg kanskje oppdatert med de nyeste Omarchy-endringene, eller kanskje ikke, men det er ganske kult uansett!

## Noe annet!

Hvis du prøver å få Omarchy til å kjøre på en konfigurasjon som ikke dekkes her, bli med i kanalen #omarchy-on-other på [Discord-fellesskapet](https://discord.gg/tXFUdasqhY).
