# Støttet maskinvare og virtuelle maskiner

På en PC med en Intel- eller AMD-prosessor installerer du Omarchy med x86 ISO-en, som beskrevet i [Installere Omarchy](02-getting-started.md). Dette kapittelet dekker alt det andre: ARM-maskinene og Mac-ene Omarchy støtter, og hvordan du prøver det i en virtuell maskin.

## Støttede maskiner

| Maskin | Hvordan installere | Merknader |
| --- | --- | --- |
| Apple Silicon Mac-er (M1, M2, M3 og MacBook Neo) | Fra macOS, ved siden av macOS | Se [Omarchy for Apple Silicon](05-mac-support.md#omarchy-for-apple-silicon) |
| Intel Mac-er | x86 ISO | Erstatter macOS. Se [Intel Mac-er](05-mac-support.md#intel-macs) |
| NVIDIA RTX Spark-bærbare | ARM ISO | Se [nedenfor](#nvidia-rtx-spark-laptops) |
| NVIDIA DGX Spark | ARM ISO | Se [nedenfor](#nvidia-dgx-spark) |
| Snapdragon-bærbare | Snapdragon ISO | Se [nedenfor](#snapdragon-laptops) |
| Raspberry Pi 4 Model B | ARM ISO | Bluetooth og skjermer opptil 1440p |

### NVIDIA RTX Spark-bærbare

ASUS ProArt P14 og Dell XPS 16 Creator Edition er fullt støttet. Installer med ARM ISO-en, som i [Installere Omarchy](02-getting-started.md). Vi jobber også med å få RTX Spark-maskinene fra MSI, Lenovo og HP sertifisert snart.

Oppdater fastvaren på den bærbare først: med forhåndsutgitt fastvare kan ikke NVIDIA GPU-en starte, og skrivebordet tegnes av prosessoren i stedet.

### NVIDIA DGX Spark

DGX Spark kjører hele Omarchy-skrivebordet, så den kan være hverdagmaskinen din i tillegg til en boks for [lokale modeller](32-ai.md#local-models). Installer med ARM ISO-en. Hvilemodus og dvalemodus er slått av på denne maskinen, se [strøm, hvilemodus og dvalemodus](37-system-sleep.md#nvidia-dgx-spark-and-other-gb10-machines).

### Snapdragon-bærbare

Installer med Snapdragon ISO-en. Omarchy installerer fastvaren for lyd, batteri og grafikk for modellen din, så det fungerer selv på en maskin som aldri har hatt Windows på seg.

De fremste valgene er **ASUS Zenbook A14** og **Zenbook A16**, og **Lenovo Yoga Slim 7x**. Alle verifiserte modeller:

| Generasjon | Modeller |
| --- | --- |
| Snapdragon X2 | Acer Swift Spin 14 AI; Anduril BlueChip; ASUS Zenbook A14 (UX3407NA) og Zenbook A16; HP OmniBook Ultra 14 og OmniBook X 14 (14-kr1); Lenovo ThinkPad T14s Gen 7, Yoga Slim 7x Gen 11 (14Q8Y11) og IdeaPad Slim 5 (15Q8Y11); Microsoft Surface Laptop 8 (13.8\" og 15\") og Surface Pro 12th Edition |
| Snapdragon X | Acer Aspire 16 AI; ASUS Zenbook A14 (UX3407QA/RA), Zenbook 14 (UX3480QA), Vivobook S 14, S 15 og S 16, og ProArt PZ13; Dell XPS 13 9345 (inkludert Googlebook) og Inspiron 14 5441; HP OmniBook X 14 (14-fe0), OmniBook 5 og OmniBook 3 (14-hz0 og 16-bz0); Lenovo Yoga Slim 7x (Gen 9, 14Q8X9), ThinkPad T14s Gen 6, IdeaPad Slim 5x og IdeaCentre Mini; Microsoft Surface Laptop 7 (13.8\" og 15\"), Surface Pro 11 og Surface Pro 12-inch; Samsung Galaxy Book4 Edge 14\" og 16\" |
| Snapdragon 7c+ | HP OmniBook 3 (16-ct0) |

Se [Are We ARM Yet?](https://arewearmyet.com/) for mer.

### Raspberry Pi 4

Raspberry Pi 4 Model B kjører Omarchy fra ARM ISO-en, med Bluetooth og skjermer opptil 1440p.

## Virtuelle maskiner

En virtuell maskin (VM) lar deg prøve Omarchy inni operativsystemet du allerede kjører, uten å installere noe på disken din.

| Hvor | Hvordan |
| --- | --- |
| Apple Silicon Mac | [Prøv Omarchy](https://github.com/omacom/try-omarchy) kjører Omarchy i en virtuell maskin på enhver Apple Silicon Mac med macOS 15 eller nyere, uten at du må partisjonere noe eller installere noe ved siden av macOS |
| VirtualBox | [Du kan kjøre Omarchy inni der også](https://github.com/omacom/omarchy/discussions/176), men ytelsen blir sannsynligvis ikke særlig god |
| VMware Workstation på Windows 11 | [Omarchy har også blitt satt opp inni det](https://github.com/omacom/omarchy/discussions/572) |

Er du allerede på Omarchy? Omamox kjører flere Omarchy-maskiner inni det, noe som er praktisk når du vil prøve noe ut eller gi en agent en egen datamaskin. Installer det med `omarchy pkg add omamox`, og kjør deretter `omarchy vm open`.

Du kan også prøve Omarchy på en ekte PC uten å installere det: trykk på `Space` på velkomstskjermen til installasjonsprogrammet, som beskrevet i [Installere Omarchy](02-getting-started.md).

## Noe annet!

Hvis du prøver å få Omarchy til å kjøre på en konfigurasjon som ikke dekkes her, kan du bli med i #omarchy-on-other-kanalen på [Discord-fellesskapet](https://discord.gg/tXFUdasqhY).
