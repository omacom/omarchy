# Giochi

Omarchy non è solo per la _pRoDUtTiViTà_, è anche per divertirsi, e cosa c'è di più divertente dei giochi? Omarchy include un'intera suite di opzioni per il gaming — Steam e RetroArch per i giochi nativi e retrò, Epic Games Launcher, Battle.net, Lutris e Heroic per gli store diversi da Steam, Moonlight per lo streaming da PC, Xbox Cloud Gaming + NVIDIA GeForce NOW per il cloud, più l'intramontabile Minecraft.

Grazie all'incredibile lavoro di Valve su [il layer di compatibilità Proton](https://en.wikipedia.org/wiki/Proton_(software)), ora ci sono decine di migliaia di giochi moderni giocabili su Linux. Ah, e lo sapevi che [Steam Deck](https://store.steampowered.com/steamdeck/) usa proprio Arch!

Tutti gli installer per il gaming si trovano sotto _Installa > Giochi_ nel menu di Omarchy (`Super + Space`). Se vuoi annullare una di queste installazioni, usa _Rimuovi > Giochi_. Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris e Heroic sono offerti solo sulle macchine x86.

Mentre un gioco è attivo, il cursore del mouse si fa da parte: si nasconde dopo un paio di secondi in cui resta fermo e ricompare quando muovi il mouse. Comodo quando giochi con un controller.

## Steam

Installa [Steam](https://store.steampowered.com/) selezionando _Installa > Giochi > Steam_ dal menu di Omarchy (`Super + Space`).

Dopo averlo installato, potrai avviare Steam con `Super + Space`.

Tieni presente che Steam può impiegare 10-20 secondi ad avviarsi e non fornirà alcun feedback visivo durante il caricamento.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Installa [Epic Games Launcher](https://launcher.epicgames.com/) selezionando _Installa > Giochi > Epic Games_ dal menu di Omarchy (`Super + Space`).

### Fortnite

Fortnite gira su Omarchy nella beta per Linux di Epic, sui PC Intel e AMD con Secure Boot configurato:

1. Configura [Secure Boot](48-security.md#secure-boot).
2. Installa Epic Games Launcher, accedi e installa Fortnite.
3. Avvia Fortnite e segui le eventuali indicazioni di Easy Anti-Cheat.

I tornei non sono ancora disponibili nella beta per Linux. Consulta le [FAQ di Epic sulla beta per Linux](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta).

## RetroArch

Installa [RetroArch](https://www.retroarch.com/) selezionando _Installa > Giochi > RetroArch_ dal menu di Omarchy (`Super + Space`). Include il set completo di core libretro, quindi tutti i sistemi classici sono coperti.

RetroArch è completamente preconfigurato con il bellissimo shader CRT Royale per un perfetto look retrò. Il suo menu è un tramonto in pixel art sopra una griglia al neon, disegnato con i colori del tuo tema attuale, con la box art accanto a ogni gioco dopo che hai scansionato le tue ROM. Cambia tema e il menu seguirà il cambiamento al prossimo avvio di RetroArch.

Per iniziare:

1. Inserisci i file BIOS in `~/Games/bios` e le ROM in `~/Games/roms`.
2. Avvia RetroArch con `Super + Space` e digitando `retro`.
3. Scansiona la directory `~/Games/roms` e sarai pronto a giocare.

Puoi anche dare a un gioco preferito una voce dedicata nell'app launcher con _Installa > Giochi > RetroArch Game Launcher_, che ti permette di scegliere un core e una ROM e di passare direttamente al gioco da `Super + Space`.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Installa la web app Xbox Cloud Gaming selezionando _Installa > Giochi > Xbox Cloud Gaming_ dal menu di Omarchy (`Super + Space`). È "solo" una web app per il servizio, ma si avvia rapidamente e funziona benissimo a 1080p.

Dove il servizio è disponibile, Fortnite si gioca in streaming gratuitamente con un account Microsoft, e i piani Game Pass con cloud play sbloccano il resto del catalogo.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Installa il servizio di cloud gaming [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) selezionando _Installa > Giochi > NVIDIA GeForce NOW_ dal menu di Omarchy (`Super + Space`). Un altro ottimo modo per giocare a titoli che non sono disponibili nativamente su Linux.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Installa Minecraft selezionando _Installa > Giochi > Minecraft_ dal menu di Omarchy (`Super + Space`).

Come Steam, tieni presente che dopo l'accesso o l'avvio può volerci un po' prima che compaia la schermata successiva, e non riceverai alcun feedback durante l'attesa.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Controller Xbox

I controller Xbox funzionano e basta. Collegane uno con un cavo USB o abbinalo tramite Bluetooth (`Super + Ctrl + B`).

Se un controller wireless continua a lampeggiare dopo l'abbinamento, esegui _Installa > Giochi > Controller Xbox_ dal menu di Omarchy (`Super + Space`), se è presente, quindi rimuovi il controller e abbinalo di nuovo. Potrebbe essere necessario abbinare di nuovo anche altri dispositivi Bluetooth.

Se hai installato un altro kernel o hai impedito l'aggiornamento del kernel di Omarchy, _Installa > Giochi > Controller Xbox_ aggiunge il supporto Bluetooth da usare con Secure Boot disattivato. Per passare al driver firmato, torna a usare solo il kernel di Omarchy, lascia che si aggiorni, quindi esegui `omarchy install gaming xbox-controllers`.

## Strumenti per il gaming

Installa MangoHud, Gamescope e GameMode in un colpo solo selezionando _Installa > Giochi > Strumenti per il gaming_ dal menu di Omarchy (`Super + Space`). Usali dalle opzioni di avvio di un gioco in Steam o in un altro launcher: `MANGOHUD=1 %command%` mostra un overlay con FPS e tempi dei frame, `gamemoderun %command%` dà priorità CPU al gioco e `gamescope -f -- %command%` lo esegue nel suo micro-compositor dedicato. Dopo l'installazione, disconnettiti e accedi di nuovo affinché GameMode possa applicare i suoi miglioramenti di priorità.

## Moonlight (Streaming di giochi da un PC)

Installa il [client Moonlight](https://github.com/moonlight-stream/moonlight-qt) selezionando _Installa > Giochi > Moonlight_ dal menu di Omarchy (`Super + Space`) e potrai trasmettere in streaming i giochi da un PC Windows che esegue [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Se entrambe le macchine sono collegate via cavo, lo streaming sembra locale. Imposta la risoluzione nativa, 120Hz e il bitrate massimo e potrai giocare dal tuo desktop Omarchy a giochi disponibili solo su Windows, come Valorant o Call of Duty.

Puoi anche trasformare una macchina Omarchy nell'host eseguendo `omarchy install service sunshine`, che installa Sunshine e apre le porte per lo streaming Moonlight sulla tua LAN e su Tailscale.

## Battle.net

Installa [Battle.net](https://eu.shop.battle.net/en-us) selezionando _Installa > Giochi > Battle.net_ dal menu di Omarchy (`Super + Space`). Avrai così titoli come Diablo, Starcraft e World of Warcraft in un'installazione autonoma eseguita con GE-Proton — senza bisogno di Steam, Lutris o Heroic.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Giochi Windows)

Installa [Lutris](https://lutris.net/) selezionando _Installa > Giochi > Lutris_ dal menu di Omarchy (`Super + Space`). Lutris è il modo per giocare ai giochi Windows di store come EA e Ubisoft Connect che non hanno un installer dedicato qui sopra.

L'installazione è un po' traballante e a volte sembra che non stia succedendo niente — sii paziente, sta lavorando in background.

## Heroic Launcher

Installa [Heroic Launcher](https://heroicgameslauncher.com/) selezionando _Installa > Giochi > Heroic Launcher_ dal menu di Omarchy (`Super + Space`). Heroic è un launcher open-source per i giochi di GOG e Amazon Prime Gaming e può eseguire anche la tua libreria Epic Games.

Come Lutris, può sembrare lento e traballante durante l'installazione dei giochi. Dagli tempo.
