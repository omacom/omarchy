# Omarchy su...

### Mac Apple Silicon

Omarchy per Apple Silicon funziona sui Mac M1, M2 e M3 e sul MacBook Neo, e si installa accanto a macOS. Consulta [Omarchy per Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon) nel capitolo sul supporto Mac.

### Prova Omarchy su un Mac

[Prova Omarchy](https://github.com/omacom/try-omarchy) esegue Omarchy in una macchina virtuale su qualsiasi Mac Apple Silicon con macOS 15 o versioni successive, senza dover partizionare nulla né installare nulla accanto a macOS.

### Portatili NVIDIA RTX Spark

ASUS ProArt P14 e Dell XPS 16 Creator Edition sono completamente supportati. Installa con la ISO ARM, come descritto in [Per iniziare](02-getting-started.md). Aggiorna prima il firmware del portatile: con il firmware preliminare, la GPU NVIDIA non riesce ad avviarsi e il desktop viene invece disegnato dal processore.

### NVIDIA DGX Spark

Il DGX Spark esegue l'intero desktop Omarchy, quindi può essere il tuo computer di tutti i giorni oltre che una macchina per i [modelli locali](17-ai.md#local-models). Installa con la ISO ARM.

### Portatili Snapdragon

Installa con la ISO Snapdragon. ASUS Zenbook A14 e Zenbook A16 sono i meglio supportati, con il Lenovo Yoga Slim 7x subito dietro. Funzionano anche questi: ASUS Zenbook 14, Vivobook S 15 e S 16 e ProArt PZ13; Lenovo IdeaPad Slim 5x e IdeaCentre Mini; Microsoft Surface Laptop 7, Surface Laptop 8 e Surface Pro 11; HP OmniBook X 14 e OmniBook 3; Acer Aspire 16 AI; Samsung Galaxy Book4 Edge 14; e Anduril BlueChip. Per saperne di più, consulta [Are We ARM Yet?](https://arewearmyet.com/).

Omarchy installa il firmware audio, della batteria e grafico per il tuo modello, quindi funziona anche su una macchina su cui non è mai stato installato Windows.

### Raspberry Pi 4

Il Raspberry Pi 4 Model B esegue Omarchy dalla ISO ARM, con Bluetooth e display fino a 1440p.

### VirtualBox

VirtualBox è un popolare programma per eseguire VM. [Puoi eseguire Omarchy anche lì dentro](https://github.com/omacom/omarchy/discussions/176). Ma le prestazioni probabilmente non saranno granché.

### VMware Workstation su Windows 11

Un altro popolare programma per eseguire VM su Windows. [Anche Omarchy è stato configurato lì dentro](https://github.com/omacom/omarchy/discussions/572).

### Steam Deck

La Steam Deck funziona con Arch, il che significa che puoi eseguire Omarchy sulla tua Steam Deck. Altynbek Orumbayev ha preparato [uno script di configurazione completo e una spiegazione su come farlo](https://github.com/aorumbayev/deckarchy). Forte, vero!

### NixOS

Omarchy in realtà è Arch + Hyprland, ma Henry Sipp ha [portato l'essenza della configurazione su NixOS](https://github.com/henrysipp/omarchy-nix). Quindi, se sei stato nix-pilled, questo è un buon punto di partenza. Potrebbe restare aggiornato con le ultime modifiche di Omarchy oppure no, ma è comunque piuttosto figo!

### Qualcos'altro!

Se stai cercando di far funzionare Omarchy su una configurazione diversa da quella predefinita, dovresti unirti al canale #omarchy-on-other sul [Discord della nostra community](https://discord.gg/tXFUdasqhY).
