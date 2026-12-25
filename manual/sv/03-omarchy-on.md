# Maskinvara som stöds & virtuella maskiner

På en PC med en Intel- eller AMD-processor installerar du Omarchy med x86-ISO:n som beskrivet i [Installera Omarchy](02-getting-started.md). Det här kapitlet täcker allt annat: ARM-maskinerna och Macarna som Omarchy stöder, hur du provar det i en virtuell maskin och communityprojekten som tar det vidare.

## Maskiner som stöds

| Maskin | Så installerar du | Noteringar |
| --- | --- | --- |
| Apple Silicon-Macar (M1, M2, M3 och MacBook Neo) | Från macOS, bredvid macOS | Se [Omarchy för Apple Silicon](05-mac-support.md#omarchy-for-apple-silicon) |
| Intel-Macar | x86-ISO | Ersätter macOS. Se [Intel-Macar](05-mac-support.md#intel-macs) |
| NVIDIA RTX Spark-bärbara datorer | ARM-ISO | Se [nedan](#nvidia-rtx-spark-laptops) |
| NVIDIA DGX Spark | ARM-ISO | Se [nedan](#nvidia-dgx-spark) |
| Snapdragon-bärbara datorer | Snapdragon-ISO | Se [nedan](#snapdragon-laptops) |
| Raspberry Pi 4 Model B | ARM-ISO | Bluetooth och skärmar upp till 1440p |

### NVIDIA RTX Spark-bärbara datorer

ASUS ProArt P14 och Dell XPS 16 Creator Edition stöds fullt ut. Installera med ARM-ISO:n, som i [Installera Omarchy](02-getting-started.md).

Uppdatera den bärbara datorns firmware först: på förhandsversioner av firmware kan NVIDIA GPU:n inte starta, och skrivbordet ritas av processorn i stället.

### NVIDIA DGX Spark

DGX Spark kör hela Omarchy-skrivbordet, så den kan vara din vardagsdator såväl som en burk för [lokala modeller](32-ai.md#local-models). Installera med ARM-ISO:n. Vila och dvala är avstängda på den här maskinen, se [ström, vila och dvala](37-system-sleep.md#nvidia-dgx-spark-and-other-gb10-machines).

### Snapdragon-bärbara datorer

Installera med Snapdragon-ISO:n. Omarchy installerar firmware för ljud, batteri och grafik för din modell, så det fungerar även på en maskin som aldrig har haft Windows på sig.

| Hur bra | Modeller |
| --- | --- |
| Bäst stöd | ASUS Zenbook A14 och Zenbook A16 |
| Tätt efter | Lenovo Yoga Slim 7x |
| Fungerar också | ASUS Zenbook 14, Vivobook S 15 och S 16 och ProArt PZ13; Lenovo IdeaPad Slim 5x och IdeaCentre Mini; Microsoft Surface Laptop 7, Surface Laptop 8 och Surface Pro 11; HP OmniBook X 14 och OmniBook 3; Acer Aspire 16 AI; Samsung Galaxy Book4 Edge 14; Anduril BlueChip |

Se [Are We ARM Yet?](https://arewearmyet.com/) för mer.

### Raspberry Pi 4

Raspberry Pi 4 Model B kör Omarchy från ARM-ISO:n, med Bluetooth och skärmar upp till 1440p.

## Virtuella maskiner

En virtuell maskin (VM) låter dig prova Omarchy inuti operativsystemet du redan kör, utan att installera något på din disk.

| Var | Hur |
| --- | --- |
| Apple Silicon-Mac | [Try Omarchy](https://github.com/omacom/try-omarchy) kör Omarchy i en virtuell maskin på valfri Apple Silicon-Mac med macOS 15 eller nyare, utan att du behöver partitionera eller installera något bredvid macOS |
| VirtualBox | [Du kan köra Omarchy inuti det också](https://github.com/omacom/omarchy/discussions/176), men prestandan blir antagligen inte särskilt bra |
| VMware Workstation på Windows 11 | [Omarchy har satts upp inuti det också](https://github.com/omacom/omarchy/discussions/572) |

Du kan också prova Omarchy på en riktig PC utan att installera den: tryck på `Space` på installerarens välkomstskärm, som beskrivet i [Installera Omarchy](02-getting-started.md).

## Communityprojekt

De här är gjorda av medlemmar i communityn, inte av Omarchy själv.

### Steam Deck

Steam Deck körs på Arch, vilket betyder att du kan köra Omarchy på din Steam Deck. Altynbek Orumbayev har [ett komplett installationsskript och en förklaring av hur du gör det](https://github.com/aorumbayev/deckarchy). Hur coolt är inte det!

### NixOS

Omarchy är egentligen Arch + Hyprland, men Henry Sipp har [porterat essensen av installationen till NixOS](https://github.com/henrysipp/omarchy-nix). Så om du har blivit nix-pilled är det här en bra startpunkt. Den kanske eller kanske inte hålls uppdaterad med de senaste Omarchy-ändringarna, men den är ganska cool ändå!

## Något annat!

Om du försöker få Omarchy att köra på en konfiguration som inte täcks här, gå med i #omarchy-on-other-kanalen på [communityns Discord](https://discord.gg/tXFUdasqhY).
