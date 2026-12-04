# Giochi

Omarchy non è solo per la _pRoDUTtIvItÀ_, è anche per divertirsi, e cosa c'è di più divertente dei giochi? Omarchy include un'intera suite di opzioni per giocare — Steam e RetroArch per i giochi nativi e retrò, Epic Games Launcher, Battle.net, Lutris ed Heroic per gli store diversi da Steam, Moonlight per lo streaming da PC, Xbox Cloud Gaming + NVIDIA GeForce NOW per il cloud, più l'intramontabile Minecraft.

Grazie all'incredibile lavoro di Valve su [il livello di compatibilità Proton](https://en.wikipedia.org/wiki/Proton_(software)), ora ci sono decine di migliaia di giochi moderni giocabili su Linux. Oh, e sapevi che [Steam Deck](https://store.steampowered.com/steamdeck/) usa davvero Arch!

Tutti i programmi di installazione dei giochi si trovano in _Install > Gaming_ nel menu di Omarchy (`Super + Space`). Se vuoi annullarne uno, usa _Remove > Gaming_. Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris ed Heroic sono disponibili solo su macchine x86.

Quando un gioco è in primo piano, il cursore del mouse si toglie di mezzo: si nasconde dopo un paio di secondi di inattività e ricompare quando muovi il mouse. Comodo quando giochi con un controller.

## Steam

Installa [Steam](https://store.steampowered.com/) selezionando _Install > Gaming > Steam_ dal menu di Omarchy (`Super + Space`).

Dopo averlo installato, potrai avviare Steam con `Super + Space`.

Tieni presente che Steam può impiegare 10-20 secondi ad avviarsi e non fornirà alcun riscontro visivo durante il caricamento.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Installa [Epic Games Launcher](https://launcher.epicgames.com/) selezionando _Install > Gaming > Epic Games_ dal menu di Omarchy (`Super + Space`). È il launcher Linux nativo di Epic, ancora in anteprima, e configura Proton da solo la prima volta che un gioco Windows ne ha bisogno. I giochi che dipendono da sistemi anti-cheat, come Fortnite, non funzionano ancora su Linux.

## RetroArch

Installa [RetroArch](https://www.retroarch.com/) selezionando _Install > Gaming > RetroArch_ dal menu di Omarchy (`Super + Space`). Include la serie completa di core libretro, quindi tutti i sistemi classici sono coperti.

RetroArch è completamente preconfigurato con il bellissimo shader CRT Royale per un perfetto look retrò. Il suo menu è un tramonto in pixel art su una griglia neon, disegnato con i colori del tuo tema attuale, con la box art accanto a ogni gioco dopo aver scansionato le tue ROM. Cambia tema e il menu si adatterà al successivo avvio di RetroArch.

Per iniziare:

1. Inserisci i file BIOS in `~/Games/bios` e le ROM in `~/Games/roms`.
2. Avvia RetroArch con `Super + Space` e digitando `retro`.
3. Scansiona la directory `~/Games/roms` e sei pronto a giocare.

Puoi anche dare a un gioco preferito una sua voce nel launcher delle applicazioni con _Install > Gaming > RetroArch Game Launcher_, che ti permette di scegliere un core e una ROM e di entrare subito nel gioco da `Super + Space`.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Installa la web app Xbox Cloud Gaming selezionando _Install > Gaming > Xbox Cloud Gaming_ dal menu di Omarchy (`Super + Space`). È "solo" una web app per il servizio, ma si avvia rapidamente e funziona alla grande a 1080p.

Se hai già Xbox Game Pass, questo è un ottimo modo per giocare a Fortnite e ad altri titoli che non puoi eseguire nativamente su Linux.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Installa il servizio di cloud gaming [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) selezionando _Install > Gaming > NVIDIA GeForce NOW_ dal menu di Omarchy (`Super + Space`). Un altro ottimo modo per giocare a titoli non disponibili nativamente su Linux.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Installa Minecraft selezionando _Install > Gaming > Minecraft_ dal menu di Omarchy (`Super + Space`).

Come Steam, tieni presente che dopo l'accesso o l'avvio può volerci un po' prima che appaia la schermata successiva, e non riceverai alcun riscontro durante l'attesa.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Controller Xbox

Installa il supporto per i controller Xbox Bluetooth selezionando _Install > Gaming > Xbox Controllers_ dal menu di Omarchy (`Super + Space`). Abbina i controller tramite Bluetooth (`Super + Ctrl + B`) e funzioneranno in tutti i tuoi giochi. Non ti serve se colleghi semplicemente il controller con un cavo USB-C.

## Moonlight (streaming di giochi da un PC)

Installa il [client Moonlight](https://github.com/moonlight-stream/moonlight-qt) selezionando _Install > Gaming > Moonlight_ dal menu di Omarchy (`Super + Space`), e potrai trasmettere in streaming i giochi da un PC Windows con [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Se sia la tua macchina Omarchy sia il PC da gaming remoto sono collegati via cavo, l'esperienza è indistinguibile dal gioco in locale. Porta la risoluzione al livello nativo, imposta la frequenza di aggiornamento a 120Hz e alza il bitrate al massimo — questo è il modo migliore per giocare su Linux a sparatutto competitivi come Fortnite.

Puoi anche trasformare una macchina Omarchy nell'host eseguendo `omarchy install service sunshine`, che installa Sunshine e apre le porte di streaming di Moonlight per la tua LAN e Tailscale.

## Battle.net

Installa [Battle.net](https://eu.shop.battle.net/en-us) selezionando _Install > Gaming > Battle.net_ dal menu di Omarchy (`Super + Space`). Questo ti dà titoli come Diablo, Starcraft e World of Warcraft in un'installazione autonoma eseguita con GE-Proton — senza bisogno di Steam, Lutris o Heroic.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (giochi Windows)

Installa [Lutris](https://lutris.net/) selezionando _Install > Gaming > Lutris_ dal menu di Omarchy (`Super + Space`). Lutris è il modo per giocare ai giochi Windows di store come EA e Ubisoft Connect che non hanno un proprio programma di installazione qui sopra.

L'installazione è un po' macchinosa e a volte sembra che non stia succedendo nulla — abbi pazienza, sta lavorando in background.

## Heroic Launcher

Installa [Heroic Launcher](https://heroicgameslauncher.com/) selezionando _Install > Gaming > Heroic Launcher_ dal menu di Omarchy (`Super + Space`). Heroic è un launcher open source per i giochi di GOG e Amazon Prime Gaming, e può eseguire anche la tua libreria Epic Games.

Come Lutris, può sembrare lento e macchinoso durante l'installazione dei giochi. Dagli tempo.
