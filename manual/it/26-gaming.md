# Gaming

Omarchy non è solo per la _pRoDUcTiVItY_, è anche per divertirsi, e cosa c'è di più divertente del gaming? Omarchy include un'intera suite di opzioni per giocare — Steam e RetroArch per il gioco nativo e retrò, Epic Games Launcher, Battle.net, Lutris e Heroic per gli store non Steam, Moonlight per lo streaming da PC, Xbox Cloud Gaming + NVIDIA GeForce NOW per il cloud, più l'intramontabile Minecraft.

Grazie all'incredibile lavoro di Valve sul [livello di compatibilità Proton](https://en.wikipedia.org/wiki/Proton_(software)), ora ci sono decine di migliaia di giochi moderni giocabili su Linux. Oh, e lo sapevi che [Steam Deck](https://store.steampowered.com/steamdeck/) usa davvero Arch!

Tutti gli installer per il gaming si trovano in _Install > Gaming_ nel menu di Omarchy (`Super + Space`). Se vuoi annullarne uno, usa _Remove > Gaming_. Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris e Heroic sono disponibili solo su macchine x86.

Mentre un gioco è attivo, il cursore del mouse si toglie di mezzo: si nasconde dopo un paio di secondi di inattività e ricompare quando muovi il mouse. Comodo quando giochi con un controller.

## Steam

Installa [Steam](https://store.steampowered.com/) selezionando _Install > Gaming > Steam_ dal menu di Omarchy (`Super + Space`).

Dopo averlo installato, potrai avviare Steam con `Super + Space`.

Tieni presente che Steam può impiegare 10-20 secondi ad avviarsi e non fornirà alcun feedback visivo durante il caricamento.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Installa [Epic Games Launcher](https://launcher.epicgames.com/) selezionando _Install > Gaming > Epic Games_ dal menu di Omarchy (`Super + Space`).

### Fortnite

Fortnite funziona su Omarchy nella beta Linux di Epic, su PC Intel e AMD con Secure Boot configurato:

1. Configura [Secure Boot](48-security.md#secure-boot).
2. Installa Epic Games Launcher, accedi e installa Fortnite.
3. Avvia Fortnite e segui eventuali prompt di Easy Anti-Cheat.

I tornei non sono ancora disponibili nella beta Linux. Vedi le [FAQ di Epic sulla beta Linux](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta).

## RetroArch

Installa [RetroArch](https://www.retroarch.com/) selezionando _Install > Gaming > RetroArch_ dal menu di Omarchy (`Super + Space`). Include il set completo di core libretro, quindi tutti i sistemi classici sono coperti.

RetroArch è completamente preconfigurato con il bellissimo shader CRT Royale per quel perfetto look retrò. Il suo menu è un tramonto in pixel art su una griglia neon, disegnato nei colori del tuo tema attuale, con la box art accanto a ogni gioco dopo che hai scansionato le tue ROM. Cambia tema e il menu seguirà la volta successiva che avvii RetroArch.

Per iniziare:

1. Metti i tuoi file BIOS in `~/Games/bios` e le tue ROM in `~/Games/roms`.
2. Avvia RetroArch con `Super + Space` e digitando `retro`.
3. Scansiona la directory `~/Games/roms` e sei pronto a giocare.

Puoi anche dare a un gioco preferito una sua voce nel launcher delle app con _Install > Gaming > RetroArch Game Launcher_, che ti permette di scegliere un core e una ROM e saltare direttamente nel gioco da `Super + Space`.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Installa la web app di Xbox Cloud Gaming selezionando _Install > Gaming > Xbox Cloud Gaming_ dal menu di Omarchy (`Super + Space`). È "solo" una web app per il servizio, ma si avvia rapidamente e funziona benissimo a 1080p.

Dove il servizio è disponibile, Fortnite è disponibile in streaming gratuitamente con un account Microsoft, e i piani Game Pass con cloud play sbloccano il resto del catalogo.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Installa il servizio di cloud gaming [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) selezionando _Install > Gaming > NVIDIA GeForce NOW_ dal menu di Omarchy (`Super + Space`). Un altro ottimo modo per giocare a titoli che non sono disponibili nativamente su Linux.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Installa Minecraft selezionando _Install > Gaming > Minecraft_ dal menu di Omarchy (`Super + Space`).

Come Steam, tieni presente che può volerci un po' dopo l'accesso o l'avvio prima che appaia la schermata successiva, e non riceverai alcun feedback mentre aspetti.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Controller Xbox

I controller Xbox funzionano e basta. Collegane uno con un cavo USB, o associalo via Bluetooth (`Super + Ctrl + B`).

Se un controller wireless continua a lampeggiare dopo l'associazione, esegui _Install > Gaming > Xbox Controllers_ dal menu di Omarchy (`Super + Space`) se è presente, poi dimentica il controller e associalo di nuovo. Anche altri dispositivi Bluetooth potrebbero dover essere associati di nuovo.

Se hai installato un altro kernel o hai impedito l'aggiornamento del kernel di Omarchy, _Install > Gaming > Xbox Controllers_ aggiunge il supporto Bluetooth da usare con Secure Boot disattivato. Per passare al driver firmato, torna a usare solo il kernel di Omarchy, lascialo aggiornare, poi esegui `omarchy install gaming xbox-controllers`.

## Moonlight (Streaming di giochi da un PC)

Installa il [client Moonlight](https://github.com/moonlight-stream/moonlight-qt) selezionando _Install > Gaming > Moonlight_ dal menu di Omarchy (`Super + Space`), e potrai trasmettere in streaming giochi da un PC Windows che esegue [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Se entrambe le macchine sono collegate via cavo, lo streaming sembra locale. Imposta la risoluzione nativa, 120Hz e il bitrate massimo, e potrai giocare a giochi solo per Windows come Valorant o Call of Duty dal tuo desktop Omarchy.

Puoi anche trasformare una macchina Omarchy nell'host eseguendo `omarchy install service sunshine`, che installa Sunshine e apre le porte di streaming di Moonlight per la tua LAN e Tailscale.

## Battle.net

Installa [Battle.net](https://eu.shop.battle.net/en-us) selezionando _Install > Gaming > Battle.net_ dal menu di Omarchy (`Super + Space`). Questo ti dà titoli come Diablo, Starcraft e World of Warcraft come installazione standalone che gira sotto GE-Proton — senza bisogno di Steam, Lutris o Heroic.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Giochi Windows)

Installa [Lutris](https://lutris.net/) selezionando _Install > Gaming > Lutris_ dal menu di Omarchy (`Super + Space`). Lutris è il modo per giocare ai giochi Windows da store come EA e Ubisoft Connect che non hanno un proprio installer sopra.

L'installazione è un po' macchinosa e a volte sembra che non stia succedendo nulla — sii paziente, sta lavorando in background.

## Heroic Launcher

Installa [Heroic Launcher](https://heroicgameslauncher.com/) selezionando _Install > Gaming > Heroic Launcher_ dal menu di Omarchy (`Super + Space`). Heroic è un launcher open-source per giochi da GOG e Amazon Prime Gaming, e può eseguire anche la tua libreria Epic Games.

Come Lutris, può sembrare lento e macchinoso durante l'installazione dei giochi. Dagli tempo.
