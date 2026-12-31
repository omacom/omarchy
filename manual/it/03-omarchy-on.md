# Hardware supportato e macchine virtuali

Su un PC con un processore Intel o AMD, installi Omarchy con la ISO x86 come descritto in [Installare Omarchy](02-getting-started.md). Questo capitolo copre tutto il resto: le macchine ARM e i Mac supportati da Omarchy, come provarlo in una macchina virtuale e i progetti della community che lo portano oltre.

## Macchine supportate

| Macchina | Come installare | Note |
| --- | --- | --- |
| Mac Apple Silicon (M1, M2, M3 e MacBook Neo) | Da macOS, accanto a macOS | Vedi [Omarchy per Apple Silicon](05-mac-support.md#omarchy-for-apple-silicon) |
| Mac Intel | ISO x86 | Sostituisce macOS. Vedi [Mac Intel](05-mac-support.md#intel-macs) |
| Laptop NVIDIA RTX Spark | ISO ARM | Vedi [sotto](#nvidia-rtx-spark-laptops) |
| NVIDIA DGX Spark | ISO ARM | Vedi [sotto](#nvidia-dgx-spark) |
| Laptop Snapdragon | ISO Snapdragon | Vedi [sotto](#snapdragon-laptops) |
| Raspberry Pi 4 Model B | ISO ARM | Bluetooth e schermi fino a 1440p |

### Laptop NVIDIA RTX Spark

ASUS ProArt P14 e Dell XPS 16 Creator Edition sono completamente supportati. Installa con la ISO ARM, come in [Installare Omarchy](02-getting-started.md).

Aggiorna prima il firmware del laptop: con un firmware preliminare la GPU NVIDIA non riesce ad avviarsi e il desktop viene disegnato dal processore.

### NVIDIA DGX Spark

DGX Spark esegue il desktop Omarchy completo, quindi può essere il tuo computer di tutti i giorni oltre che una macchina per i [modelli locali](32-ai.md#local-models). Installa con la ISO ARM. Sospensione e ibernazione sono disattivate su questa macchina, vedi [alimentazione, sospensione e ibernazione](37-system-sleep.md#nvidia-dgx-spark-and-other-gb10-machines).

### Laptop Snapdragon

Installa con la ISO Snapdragon. Omarchy installa il firmware audio, della batteria e grafico per il tuo modello, quindi funziona anche su una macchina su cui Windows non è mai stato installato.

Le scelte di punta sono **ASUS Zenbook A14** e **Zenbook A16**, con **Lenovo Yoga Slim 7x** subito dietro. Tutti i modelli verificati:

| Generazione | Modelli |
| --- | --- |
| Snapdragon X2 | Acer Swift Spin 14 AI; Anduril BlueChip; ASUS Zenbook A14 (UX3407NA) e Zenbook A16; HP OmniBook Ultra 14 e OmniBook X 14 (14-kr1); Lenovo ThinkPad T14s Gen 7, Yoga Slim 7x Gen 11 (14Q8Y11) e IdeaPad Slim 5 (15Q8Y11); Microsoft Surface Laptop 8 (13.8" e 15") e Surface Pro 12th Edition |
| Snapdragon X | Acer Aspire 16 AI; ASUS Zenbook A14 (UX3407QA/RA), Zenbook 14 (UX3480QA), Vivobook S 14, S 15 e S 16, e ProArt PZ13; Dell XPS 13 9345 (incluso Googlebook) e Inspiron 14 5441; HP OmniBook X 14 (14-fe0), OmniBook 5 e OmniBook 3 (14-hz0 e 16-bz0); Lenovo Yoga Slim 7x (Gen 9, 14Q8X9), ThinkPad T14s Gen 6, IdeaPad Slim 5x e IdeaCentre Mini; Microsoft Surface Laptop 7 (13.8" e 15"), Surface Pro 11 e Surface Pro 12-inch; Samsung Galaxy Book4 Edge 14" e 16" |
| Snapdragon 7c+ | HP OmniBook 3 (16-ct0) |

Vedi [Are We ARM Yet?](https://arewearmyet.com/) per saperne di più.

### Raspberry Pi 4

Raspberry Pi 4 Model B esegue Omarchy dalla ISO ARM, con Bluetooth e schermi fino a 1440p.

## Macchine virtuali

Una macchina virtuale (VM) ti permette di provare Omarchy all'interno del sistema operativo che usi già, senza installare nulla sul disco.

| Dove | Come |
| --- | --- |
| Mac Apple Silicon | [Try Omarchy](https://github.com/omacom/try-omarchy) esegue Omarchy in una macchina virtuale su qualsiasi Mac Apple Silicon con macOS 15 o successivo, senza dover partizionare nulla né installare nulla accanto a macOS |
| VirtualBox | [Puoi eseguire Omarchy anche lì dentro](https://github.com/omacom/omarchy/discussions/176), ma le prestazioni probabilmente non saranno un granché |
| VMware Workstation su Windows 11 | [Anche Omarchy è stato configurato lì dentro](https://github.com/omacom/omarchy/discussions/572) |

Puoi anche provare Omarchy su un vero PC senza installarlo: premi `Space` nella schermata di benvenuto dell'installer, come descritto in [Installare Omarchy](02-getting-started.md).

## Progetti della community

Sono realizzati da membri della community, non da Omarchy stessa.

### Steam Deck

Steam Deck gira su Arch, il che significa che puoi eseguire Omarchy sulla tua Steam Deck. Altynbek Orumbayev ha [uno script di configurazione completo e una spiegazione su come farlo](https://github.com/aorumbayev/deckarchy). Forte, no!

### NixOS

Omarchy in realtà è Arch + Hyprland, ma Henry Sipp ha [portato l'essenza della configurazione su NixOS](https://github.com/henrysipp/omarchy-nix). Quindi, se sei stato nix-pilled, questo è un buon punto di partenza. Potrebbe restare aggiornato o meno con le ultime modifiche di Omarchy, ma è comunque piuttosto figo!

## Qualcos'altro!

Se stai cercando di far funzionare Omarchy su una configurazione non coperta qui, unisciti al canale #omarchy-on-other sul [Discord della community](https://discord.gg/tXFUdasqhY).
