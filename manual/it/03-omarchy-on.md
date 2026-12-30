# Hardware supportato e macchine virtuali

Su un PC con un processore Intel o AMD, installi Omarchy con la ISO x86 come descritto in [Installazione di Omarchy](02-getting-started.md). Questo capitolo copre tutto il resto: le macchine ARM e i Mac supportati da Omarchy, come provarlo in una macchina virtuale e i progetti della community che lo portano oltre.

## Macchine supportate

| Macchina | Come installare | Note |
| --- | --- | --- |
| Mac Apple Silicon (M1, M2, M3 e MacBook Neo) | Da macOS, accanto a macOS | Vedi [Omarchy per Apple Silicon](05-mac-support.md#omarchy-for-apple-silicon) |
| Mac Intel | ISO x86 | Sostituisce macOS. Vedi [Mac Intel](05-mac-support.md#intel-macs) |
| Laptop NVIDIA RTX Spark | ISO ARM | Vedi [sotto](#nvidia-rtx-spark-laptops) |
| NVIDIA DGX Spark | ISO ARM | Vedi [sotto](#nvidia-dgx-spark) |
| Laptop Snapdragon | ISO Snapdragon | Vedi [sotto](#snapdragon-laptops) |
| Raspberry Pi 4 Model B | ISO ARM | Bluetooth e display fino a 1440p |

### Laptop NVIDIA RTX Spark

L'ASUS ProArt P14 e il Dell XPS 16 Creator Edition sono pienamente supportati. Installa con la ISO ARM, come in [Installazione di Omarchy](02-getting-started.md).

Aggiorna prima il firmware del laptop: con un firmware pre-release la GPU NVIDIA non riesce ad avviarsi, e il desktop viene invece disegnato dal processore.

### NVIDIA DGX Spark

Il DGX Spark fa girare l'intero desktop Omarchy, quindi può essere il tuo computer di tutti i giorni oltre che una macchina per i [modelli locali](32-ai.md#local-models). Installa con la ISO ARM. Su questa macchina sospensione e ibernazione sono disattivate, vedi [alimentazione, sospensione e ibernazione](37-system-sleep.md#nvidia-dgx-spark-and-other-gb10-machines).

### Laptop Snapdragon

Installa con la ISO Snapdragon. Omarchy installa il firmware audio, della batteria e della grafica per il tuo modello, quindi funziona anche su una macchina su cui non c'è mai stato Windows.

| Livello di supporto | Modelli |
| --- | --- |
| Supportati meglio | ASUS Zenbook A14 e Zenbook A16 |
| Subito dietro | Lenovo Yoga Slim 7x |
| Funzionano anche | ASUS Zenbook 14, Vivobook S 15 e S 16, e ProArt PZ13; Lenovo IdeaPad Slim 5x e IdeaCentre Mini; Microsoft Surface Laptop 7, Surface Laptop 8 e Surface Pro 11; HP OmniBook X 14 e OmniBook 3; Acer Aspire 16 AI; Samsung Galaxy Book4 Edge 14; Anduril BlueChip |

Vedi [Are We ARM Yet?](https://arewearmyet.com/) per saperne di più.

### Raspberry Pi 4

Il Raspberry Pi 4 Model B fa girare Omarchy dalla ISO ARM, con Bluetooth e display fino a 1440p.

## Macchine virtuali

Una macchina virtuale (VM) ti permette di provare Omarchy dentro il sistema operativo che usi già, senza installare niente sul tuo disco.

| Dove | Come |
| --- | --- |
| Mac Apple Silicon | [Try Omarchy](https://github.com/omacom/try-omarchy) fa girare Omarchy in una macchina virtuale su qualsiasi Mac Apple Silicon con macOS 15 o più recente, senza niente da partizionare o installare accanto a macOS |
| VirtualBox | [Puoi far girare Omarchy anche lì dentro](https://github.com/omacom/omarchy/discussions/176), ma le prestazioni probabilmente non saranno granché |
| VMware Workstation su Windows 11 | [Omarchy è stato configurato anche lì dentro](https://github.com/omacom/omarchy/discussions/572) |

Puoi anche provare Omarchy su un vero PC senza installarlo: premi `Space` nella schermata di benvenuto dell'installer, come descritto in [Installazione di Omarchy](02-getting-started.md).

## Progetti della community

Questi sono realizzati da membri della community, non da Omarchy stessa.

### Steam Deck

Lo Steam Deck gira su Arch, il che significa che puoi far girare Omarchy sul tuo Steam Deck. Altynbek Orumbayev ha [uno script di configurazione completo e una spiegazione su come farlo](https://github.com/aorumbayev/deckarchy). Che figata!

### NixOS

Omarchy in realtà è Arch + Hyprland, ma Henry Sipp ha [portato l'essenza della configurazione su NixOS](https://github.com/henrysipp/omarchy-nix). Quindi, se sei stato nix-pilled, ecco un buon punto di partenza. Potrebbe o meno restare aggiornato con gli ultimi cambiamenti di Omarchy, ma è comunque piuttosto figo!

## Qualcos'altro!

Se stai cercando di far girare Omarchy su una configurazione non coperta qui, unisciti al canale #omarchy-on-other sul [Discord della community](https://discord.gg/tXFUdasqhY).
