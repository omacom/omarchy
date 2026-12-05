# Omarchy på...

### Apple Silicon-Macar

Omarchy för Apple Silicon körs på M1-, M2- och M3-Macar och MacBook Neo, och installeras bredvid macOS. Se [Omarchy för Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon) i kapitlet om Mac-stöd.

### Prova Omarchy på en Mac

[Prova Omarchy](https://github.com/omacom/try-omarchy) kör Omarchy i en virtuell maskin på alla Apple Silicon-Macar med macOS 15 eller nyare, utan att du behöver partitionera något eller installera något bredvid macOS.

### NVIDIA RTX Spark-bärbara datorer

ASUS ProArt P14 och Dell XPS 16 Creator Edition har fullt stöd. Installera med ARM ISO:n, som i [Kom igång](02-getting-started.md). Uppdatera den bärbara datorns firmware först: med förhandsversion av firmware kan NVIDIA GPU:n inte starta, och skrivbordet ritas av processorn i stället.

### NVIDIA DGX Spark

DGX Spark kör hela Omarchy-skrivbordet, så den kan vara din vardagsdator såväl som en burk för [lokala modeller](17-ai.md#local-models). Installera med ARM ISO:n.

### Snapdragon-bärbara datorer

Installera med Snapdragon ISO:n. ASUS Zenbook A14 och Zenbook A16 har bäst stöd, med Lenovo Yoga Slim 7x tätt efter. De här fungerar också: ASUS Zenbook 14, Vivobook S 15 och S 16, och ProArt PZ13; Lenovo IdeaPad Slim 5x och IdeaCentre Mini; Microsoft Surface Laptop 7, Surface Laptop 8, och Surface Pro 11; HP OmniBook X 14 och OmniBook 3; Acer Aspire 16 AI; Samsung Galaxy Book4 Edge 14; och Anduril BlueChip. Se [Are We ARM Yet?](https://arewearmyet.com/) för mer.

Omarchy installerar firmware för ljud, batteri och grafik för din modell, så det fungerar även på en maskin som aldrig har haft Windows på sig.

### Raspberry Pi 4

Raspberry Pi 4 Model B kör Omarchy från ARM ISO:n, med Bluetooth och skärmar upp till 1440p.

### VirtualBox

VirtualBox är ett populärt program för att köra VM:ar. [Du kan köra Omarchy i det också](https://github.com/omacom/omarchy/discussions/176). Men prestandan blir förmodligen inte särskilt bra.

### VMware Workstation på Windows 11

Ett annat populärt program för att köra VM:ar för Windows. [Omarchy har satts upp i det också](https://github.com/omacom/omarchy/discussions/572).

### Steam Deck

Steam Deck körs på Arch, vilket betyder att du kan köra Omarchy på din Steam Deck. Altynbek Orumbayev har [ett komplett installationsskript och en förklaring av hur du gör det](https://github.com/aorumbayev/deckarchy). Hur coolt är inte det!

### NixOS

Omarchy är egentligen Arch + Hyprland, men Henry Sipp har [porterat kärnan i uppsättningen till NixOS](https://github.com/henrysipp/omarchy-nix). Så om du har blivit nix-pilled är det här en bra startpunkt. Den håller sig kanske uppdaterad med de senaste Omarchy-ändringarna, eller kanske inte, men den är ganska cool ändå!

### Något annat!

Om du försöker få Omarchy att köra på en konfiguration som inte är standard bör du gå med i kanalen #omarchy-on-other på [vår community-Discord](https://discord.gg/tXFUdasqhY).
