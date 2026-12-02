# Giochi

Omarchy non è solo per la _pRoDuTtIvItÀ_, è anche per divertirsi, e cosa c'è di più divertente del gaming? Omarchy include un'intera suite di opzioni per giocare — Steam e RetroArch per il gioco nativo e retrò, l'Epic Games Launcher, Battle.net, Lutris e Heroic per gli store non Steam, Moonlight per lo streaming da PC, Xbox Cloud Gaming + NVIDIA GeForce NOW per il cloud, più l'intramontabile Minecraft.

Grazie all'incredibile lavoro di Valve sul [layer di compatibilità Proton](https://en.wikipedia.org/wiki/Proton_(software)), oggi ci sono decine di migliaia di giochi moderni giocabili su Linux. Oh, e sapevi che lo [Steam Deck](https://store.steampowered.com/steamdeck/) in realtà usa Arch!

Tutti gli installer per il gaming si trovano in _Install > Gaming_ nel menu di Omarchy (`Super + Space`). Se vuoi annullarne uno, usa _Remove > Gaming_. Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris e Heroic sono disponibili solo su macchine x86.

## Steam

Installa [Steam](https://store.steampowered.com/) selezionando _Install > Gaming > Steam_ dal menu di Omarchy (`Super + Space`).

Dopo averlo installato, potrai avviare Steam con `Super + Space`.

Tieni presente che Steam può impiegare 10-20 secondi ad avviarsi e non fornirà alcun feedback visivo durante il caricamento.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Installa l'[Epic Games Launcher](https://launcher.epicgames.com/) selezionando _Install > Gaming > Epic Games_ dal menu di Omarchy (`Super + Space`). È il launcher Linux nativo ufficiale di Epic, ancora in preview, e configura Proton da solo la prima volta che un gioco Windows ne ha bisogno. I giochi che si basano sull'anti-cheat, come Fortnite, non funzionano ancora su Linux.

## RetroArch

Installa [RetroArch](https://www.retroarch.com/) selezionando _Install > Gaming > RetroArch_ dal menu di Omarchy (`Super + Space`). Include il set completo di core libretro, quindi tutti i sistemi classici sono coperti.

RetroArch è completamente preconfigurato con il bellissimo shader CRT Royale per quel perfetto look retrò.

Per iniziare:

1. Metti i tuoi file BIOS in `~/Games/bios` e le tue ROM in `~/Games/roms`.
2. Avvia RetroArch con `Super + Space` e digitando `retro`.
3. Scansiona la directory `~/Games/roms` e sei pronto a giocare.

Puoi anche dare a un gioco preferito una voce dedicata nel launcher delle app con _Install > Gaming > RetroArch Game Launcher_, che ti permette di scegliere un core e una ROM e di passare direttamente al gioco da `Super + Space`.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Installa la web app Xbox Cloud Gaming selezionando _Install > Gaming > Xbox Cloud Gaming_ dal menu di Omarchy (`Super + Space`). È "solo" una web app per il servizio, ma si avvia rapidamente e funziona alla grande a 1080p.

Se hai già Xbox Game Pass, è un modo valido per giocare a Fortnite e ad altri titoli che non puoi eseguire nativamente su Linux.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Installa il servizio di cloud gaming [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) selezionando _Install > Gaming > NVIDIA GeForce NOW_ dal menu di Omarchy (`Super + Space`). Un altro ottimo modo per giocare a titoli che non sono disponibili nativamente su Linux.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Installa Minecraft selezionando _Install > Gaming > Minecraft_ dal menu di Omarchy (`Super + Space`).

Come Steam, tieni presente che dopo l'accesso o l'avvio può volerci un po' prima che appaia la schermata successiva, e non riceverai alcun feedback mentre aspetti.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Xbox Controllers

Installa il supporto per i controller Xbox Bluetooth selezionando _Install > Gaming > Xbox Controllers_ dal menu di Omarchy (`Super + Space`). Abbina i controller via Bluetooth (`Super + Ctrl + B`) e funzioneranno in tutti i tuoi giochi. Non ti serve se colleghi semplicemente il controller con un cavo USB-C.

## Moonlight (Streaming di giochi da un PC)

Installa il [client Moonlight](https://github.com/moonlight-stream/moonlight-qt) selezionando _Install > Gaming > Moonlight_ dal menu di Omarchy (`Super + Space`), e potrai trasmettere in streaming i giochi da un PC Windows che esegue [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Se sia la tua macchina Omarchy sia il PC da gaming remoto sono collegati via cavo, l'esperienza è indistinguibile dal gioco in locale. Porta la risoluzione al valore nativo, imposta l'aggiornamento a 120Hz e porta il bitrate al massimo — è il modo migliore per giocare su Linux a shooter competitivi come Fortnite.

Puoi anche trasformare una macchina Omarchy nell'host eseguendo `omarchy install service sunshine`, che installa Sunshine e apre le porte di streaming di Moonlight per la tua LAN e Tailscale.

## Battle.net

Installa [Battle.net](https://eu.shop.battle.net/en-us) selezionando _Install > Gaming > Battle.net_ dal menu di Omarchy (`Super + Space`). Ti offre titoli come Diablo, Starcraft e World of Warcraft come installazione autonoma eseguita con GE-Proton — senza bisogno di Steam, Lutris o Heroic.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Giochi Windows)

Installa [Lutris](https://lutris.net/) selezionando _Install > Gaming > Lutris_ dal menu di Omarchy (`Super + Space`). Lutris è il modo per giocare ai giochi Windows di store come EA e Ubisoft Connect che non hanno un proprio installer qui sopra.

L'installazione è un po' traballante e a tratti sembra che non stia succedendo nulla — sii paziente, sta lavorando in background.

## Heroic Launcher

Installa l'[Heroic Launcher](https://heroicgameslauncher.com/) selezionando _Install > Gaming > Heroic Launcher_ dal menu di Omarchy (`Super + Space`). Heroic è un launcher open-source per i giochi di GOG e Amazon Prime Gaming, e può eseguire anche la tua libreria Epic Games.

Come Lutris, può sembrare lento e traballante durante l'installazione dei giochi. Dagli tempo.
