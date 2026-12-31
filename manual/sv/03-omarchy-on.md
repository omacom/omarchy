# Hårdvara och virtuella maskiner som stöds

På en PC med en Intel- eller AMD-processor installerar du Omarchy med x86 ISO som beskrivs i [Installera Omarchy](02-getting-started.md). Det här kapitlet täcker allt annat: ARM-maskinerna och Mac-datorerna som Omarchy stöder, hur du provar det i en virtuell maskin och communityprojekten som tar det vidare.

## Maskiner som stöds

| Maskin | Så installerar du | Noteringar |
| --- | --- | --- |
| Apple Silicon-Macar (M1, M2, M3 och MacBook Neo) | Från macOS, bredvid macOS | Se [Omarchy för Apple Silicon](05-mac-support.md#omarchy-for-apple-silicon) |
| Intel-Macar | x86 ISO | Ersätter macOS. Se [Intel-Macar](05-mac-support.md#intel-macs) |
| NVIDIA RTX Spark-bärbara datorer | ARM ISO | Se [nedan](#nvidia-rtx-spark-laptops) |
| NVIDIA DGX Spark | ARM ISO | Se [nedan](#nvidia-dgx-spark) |
| Snapdragon-bärbara datorer | Snapdragon ISO | Se [nedan](#snapdragon-laptops) |
| Raspberry Pi 4 Model B | ARM ISO | Bluetooth och skärmar upp till 1440p |

### NVIDIA RTX Spark-bärbara datorer

ASUS ProArt P14 och Dell XPS 16 Creator Edition stöds fullt ut. Installera med ARM ISO, som i [Installera Omarchy](02-getting-started.md).

Uppdatera den bärbara datorns firmware först: med förhandsversionen av firmware kan NVIDIA GPU inte starta, och skrivbordet ritas av processorn i stället.

### NVIDIA DGX Spark

DGX Spark kör hela Omarchy-skrivbordet, så den kan vara din vardagsdator såväl som en burk för [lokala modeller](32-ai.md#local-models). Installera med ARM ISO. Viloläge och dvala är avstängda på den här maskinen, se [ström, sömn och dvala](37-system-sleep.md#nvidia-dgx-spark-and-other-gb10-machines).

### Snapdragon-bärbara datorer

Installera med Snapdragon ISO. Omarchy installerar firmware för ljud, batteri och grafik för din modell, så det fungerar även på en maskin som aldrig har haft Windows på sig.

Flaggskeppsvalen är **ASUS Zenbook A14** och **Zenbook A16**, med **Lenovo Yoga Slim 7x** tätt efter. Alla verifierade modeller:

| Generation | Modeller |
| --- | --- |
| Snapdragon X2 | Acer Swift Spin 14 AI; Anduril BlueChip; ASUS Zenbook A14 (UX3407NA) och Zenbook A16; HP OmniBook Ultra 14 och OmniBook X 14 (14-kr1); Lenovo ThinkPad T14s Gen 7, Yoga Slim 7x Gen 11 (14Q8Y11) och IdeaPad Slim 5 (15Q8Y11); Microsoft Surface Laptop 8 (13.8" och 15") och Surface Pro 12th Edition |
| Snapdragon X | Acer Aspire 16 AI; ASUS Zenbook A14 (UX3407QA/RA), Zenbook 14 (UX3480QA), Vivobook S 14, S 15 och S 16, och ProArt PZ13; Dell XPS 13 9345 (inklusive Googlebook) och Inspiron 14 5441; HP OmniBook X 14 (14-fe0), OmniBook 5 och OmniBook 3 (14-hz0 och 16-bz0); Lenovo Yoga Slim 7x (Gen 9, 14Q8X9), ThinkPad T14s Gen 6, IdeaPad Slim 5x och IdeaCentre Mini; Microsoft Surface Laptop 7 (13.8" och 15"), Surface Pro 11 och Surface Pro 12-inch; Samsung Galaxy Book4 Edge 14" och 16" |
| Snapdragon 7c+ | HP OmniBook 3 (16-ct0) |

Se [Are We ARM Yet?](https://arewearmyet.com/) för mer.

### Raspberry Pi 4

Raspberry Pi 4 Model B kör Omarchy från ARM ISO, med Bluetooth och skärmar upp till 1440p.

## Virtuella maskiner

En virtuell maskin (VM) låter dig prova Omarchy inuti operativsystemet du redan kör, utan att installera något på din disk.

| Var | Så gör du |
| --- | --- |
| Apple Silicon-Mac | [Prova Omarchy](https://github.com/omacom/try-omarchy) kör Omarchy i en virtuell maskin på alla Apple Silicon-Macar med macOS 15 eller nyare, utan att du behöver partitionera eller installera något bredvid macOS |
| VirtualBox | [Du kan köra Omarchy inuti det också](https://github.com/omacom/omarchy/discussions/176), men prestandan blir förmodligen inte särskilt bra |
| VMware Workstation på Windows 11 | [Omarchy har satts upp inuti det också](https://github.com/omacom/omarchy/discussions/572) |

Du kan också prova Omarchy på en riktig PC utan att installera det: tryck på `Space` på installerarens välkomstskärm, som beskrivs i [Installera Omarchy](02-getting-started.md).

## Communityprojekt

De här är gjorda av medlemmar i communityn, inte av Omarchy själv.

### Steam Deck

Steam Deck kör Arch, vilket betyder att du kan köra Omarchy på din Steam Deck. Altynbek Orumbayev har [ett komplett installationsskript och en förklaring av hur du gör det](https://github.com/aorumbayev/deckarchy). Hur coolt är inte det!

### NixOS

Omarchy är egentligen Arch + Hyprland, men Henry Sipp har [porterat kärnan i upplägget till NixOS](https://github.com/henrysipp/omarchy-nix). Så om du har blivit nix-pilled är det här en bra startpunkt. Det kanske eller kanske inte håller sig uppdaterat med de senaste Omarchy-förändringarna, men det är rätt coolt ändå!

## Något annat!

Om du försöker få Omarchy att köra på en konfiguration som inte täcks här, gå med i kanalen #omarchy-on-other på [communityns Discord](https://discord.gg/tXFUdasqhY).
