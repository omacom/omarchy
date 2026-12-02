# Giochi

Omarchy non è solo per la _pRoDUTTiViTà_, è anche per divertirsi, e cosa c'è di più divertente che giocare? Omarchy include un'intera suite di opzioni per giocare — Steam e RetroArch per il gioco nativo e retrò, Epic Games Launcher, Battle.net, Lutris e Heroic per gli store non Steam, Moonlight per lo streaming da PC, Xbox Cloud Gaming + NVIDIA GeForce NOW per il cloud, più l'intramontabile Minecraft.

Grazie all'incredibile lavoro di Valve su [il livello di compatibilità Proton](https://en.wikipedia.org/wiki/Proton_(software)), ora ci sono decine di migliaia di giochi moderni giocabili su Linux. Oh, e lo sapevi che [Steam Deck](https://store.steampowered.com/steamdeck/) usa proprio Arch!

Tutti gli installer per i giochi si trovano in _Installa > Giochi_ nel menu di Omarchy (`Super + Space`). Se vuoi annullarne uno, usa _Rimuovi > Giochi_. Epic Games Launcher, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris e Heroic sono offerti solo su macchine x86.

## Steam

Installa [Steam](https://store.steampowered.com/) selezionando _Installa > Giochi > Steam_ dal menu di Omarchy (`Super + Space`).

Dopo averlo installato, potrai avviare Steam con `Super + Space`.

Nota che Steam può impiegare 10-20 secondi ad avviarsi e non fornirà alcun feedback visivo durante il caricamento.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Installa [Epic Games Launcher](https://launcher.epicgames.com/) selezionando _Installa > Giochi > Epic Games Launcher_ dal menu di Omarchy (`Super + Space`). È il launcher Linux nativo di Epic, ancora in anteprima, e configura Proton da solo la prima volta che un gioco Windows ne ha bisogno. I giochi che dipendono dall'anti-cheat, come Fortnite, non funzionano ancora su Linux.

## RetroArch

Installa [RetroArch](https://www.retroarch.com/) selezionando _Installa > Giochi > RetroArch_ dal menu di Omarchy (`Super + Space`). Include il set completo di core libretro, quindi tutti i sistemi classici sono coperti.

RetroArch è completamente preconfigurato con il bellissimo shader CRT Royale per quel perfetto look retrò.

Per iniziare:

1. Metti i tuoi file BIOS in `~/Games/bios` e le tue ROM in `~/Games/roms`.
2. Avvia RetroArch con `Super + Space` e digitando `retro`.
3. Scansiona la directory `~/Games/roms` e sei pronto a giocare.

Puoi anche dare a un gioco preferito una sua voce nel launcher delle app con _Installa > Giochi > RetroArch Game Launcher_, che ti permette di scegliere un core e una ROM e di saltare dritto nel gioco da `Super + Space`.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Installa l'app web di Xbox Cloud Gaming selezionando _Installa > Giochi > Xbox Cloud Gaming_ dal menu di Omarchy (`Super + Space`). È "solo" un'app web per il servizio, ma si avvia rapidamente e va alla grande a 1080p.

Se hai già Xbox Game Pass, questo è un modo valido per giocare a Fortnite e ad altri titoli che non puoi eseguire nativamente su Linux.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Installa il servizio di cloud gaming [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) selezionando _Installa > Giochi > NVIDIA GeForce NOW_ dal menu di Omarchy (`Super + Space`). Un altro ottimo modo per giocare a titoli che non sono disponibili nativamente su Linux.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Installa Minecraft selezionando _Installa > Giochi > Minecraft_ dal menu di Omarchy (`Super + Space`).

Come Steam, nota che può volerci un po' dopo l'accesso o l'avvio prima che appaia la schermata successiva, e non avrai alcun feedback mentre aspetti.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Controller Xbox

Installa il supporto per i controller Xbox Bluetooth selezionando _Installa > Giochi > Xbox Controllers_ dal menu di Omarchy (`Super + Space`). Associa i controller via Bluetooth (`Super + Ctrl + B`) e funzioneranno in tutti i tuoi giochi. Non ti serve se colleghi il controller con un cavo USB-C.

## Moonlight (Streaming di giochi da un PC)

Installa il [client Moonlight](https://github.com/moonlight-stream/moonlight-qt) selezionando _Installa > Giochi > Moonlight_ dal menu di Omarchy (`Super + Space`), e puoi trasmettere in streaming i giochi da un PC Windows con [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Se sia la tua macchina Omarchy sia il PC da gioco remoto sono collegati via cavo, l'esperienza è indistinguibile dal giocare in locale. Porta la risoluzione al valore nativo, imposta il refresh a 120Hz e massimizza il bitrate — questo è il modo migliore per giocare a sparatutto competitivi come Fortnite su Linux.

Puoi anche trasformare una macchina Omarchy nell'host eseguendo `omarchy install service sunshine`, che installa Sunshine e apre le porte di streaming di Moonlight per la tua LAN e Tailscale.

## Battle.net

Installa [Battle.net](https://eu.shop.battle.net/en-us) selezionando _Installa > Giochi > Battle.net_ dal menu di Omarchy (`Super + Space`). Questo ti dà titoli come Diablo, Starcraft e World of Warcraft come installazione autonoma che gira sotto GE-Proton — senza bisogno di Steam, Lutris o Heroic.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Giochi Windows)

Installa [Lutris](https://lutris.net/) selezionando _Installa > Giochi > Lutris_ dal menu di Omarchy (`Super + Space`). Lutris è il modo per giocare ai giochi Windows da store come EA e Ubisoft Connect che non hanno un loro installer qui sopra.

L'installazione è un po' traballante e a volte sembra che non stia succedendo nulla — sii paziente, sta lavorando in background.

## Heroic Launcher

Installa [Heroic Launcher](https://heroicgameslauncher.com/) selezionando _Installa > Giochi > Heroic Launcher_ dal menu di Omarchy (`Super + Space`). Heroic è un launcher open source per i giochi di GOG e Amazon Prime Gaming, e può eseguire anche la tua libreria Epic Games.

Come Lutris, può sembrare lento e traballante durante l'installazione dei giochi. Dagli tempo.
