# Gaming

Omarchy non è solo per la _pRoDUcTiVItY_, è anche per divertirsi, e cosa c'è di più divertente del gaming? Grazie all'incredibile lavoro di Valve su [il livello di compatibilità Proton](https://en.wikipedia.org/wiki/Proton_(software)), che permette ai giochi Windows di girare su Linux, ora qui ci sono decine di migliaia di giochi moderni giocabili. Oh, e sapevi che [Steam Deck](https://store.steampowered.com/steamdeck/) usa davvero Arch!

Tutti i programmi di installazione per i giochi si trovano sotto _Install > Gaming_ nel menu di Omarchy (`Super + Space`), e _Remove > Gaming_ rimuove ognuno di essi. Una volta installato, avvii ciascuno di essi digitandone il nome lì, come qualsiasi altra app.

| Programma di installazione | A cosa serve | Macchine |
| --- | --- | --- |
| [Steam](#steam) | La tua libreria Steam, con i giochi Windows che girano tramite Proton | Tutti |
| [Epic Games](#epic-games) | Il launcher Epic Games, incluso Fortnite | solo x86 |
| [Battle.net](#battlenet) | Diablo, Starcraft, World of Warcraft | solo x86 |
| [Lutris](#lutris-windows-games) | Giochi Windows da store come EA e Ubisoft Connect | solo x86 |
| [Heroic Launcher](#heroic-launcher) | GOG, Amazon Prime Gaming e la tua libreria Epic | solo x86 |
| [RetroArch](#retroarch) | Emulazione dei sistemi classici | Tutti |
| [Minecraft](#minecraft) | Minecraft | solo x86 |
| [Xbox Cloud Gaming](#xbox-cloud-gaming) | Streaming cloud da Microsoft | Tutti |
| [NVIDIA GeForce NOW](#nvidia-geforce-now) | Streaming cloud da NVIDIA | solo x86 |
| [Moonlight](#moonlight-game-streaming-from-a-pc) | Streaming dal tuo PC da gaming | Tutti |
| [Xbox Controllers](#xbox-controllers) | Una correzione per i controller wireless che non si associano | Tutti |

Mentre un gioco è attivo, il cursore del mouse si toglie di mezzo: si nasconde dopo un paio di secondi di inattività e ricompare quando muovi il mouse. Utile quando giochi con un controller.

## Steam

Installa [Steam](https://store.steampowered.com/) con _Install > Gaming > Steam_.

Tieni presente che Steam può impiegare 10-20 secondi ad avviarsi e non fornirà alcun riscontro visivo durante il caricamento.

![Lo store Steam in esecuzione su Omarchy](images/gaming-steam.webp)

## Epic Games

Installa [Epic Games Launcher](https://launcher.epicgames.com/) con _Install > Gaming > Epic Games_.

### Fortnite

Fortnite gira su Omarchy nella beta Linux di Epic, su PC Intel e AMD con Secure Boot configurato:

1. Configura [Secure Boot](49-security.md#secure-boot).
2. Installa Epic Games Launcher, accedi e installa Fortnite.
3. Avvia Fortnite e segui eventuali istruzioni di Easy Anti-Cheat.

I tornei non sono ancora disponibili nella beta Linux. Consulta le [FAQ sulla beta Linux di Epic](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta).

## Battle.net

Installa [Battle.net](https://eu.shop.battle.net/en-us) con _Install > Gaming > Battle.net_. In questo modo avrai titoli come Diablo, Starcraft e World of Warcraft come installazione autonoma eseguita con GE-Proton (una build comunitaria di Proton), quindi non servono Steam, Lutris o Heroic.

![StarCraft in esecuzione tramite Battle.net](images/gaming-starcraft.webp)

## Lutris (giochi Windows)

Installa [Lutris](https://lutris.net/) con _Install > Gaming > Lutris_. Lutris è il modo per giocare ai giochi Windows da store come EA e Ubisoft Connect che qui non hanno un proprio programma di installazione.

L'installazione è un po' traballante e a volte sembra che non stia succedendo nulla. Sii paziente, sta lavorando in background.

## Heroic Launcher

Installa [Heroic Launcher](https://heroicgameslauncher.com/) con _Install > Gaming > Heroic Launcher_. Heroic è un launcher open source per giochi da GOG e Amazon Prime Gaming, e può eseguire anche la tua libreria Epic Games.

Come Lutris, può sembrare lento e traballante durante l'installazione dei giochi. Dagli tempo.

## RetroArch

Installa [RetroArch](https://www.retroarch.com/) con _Install > Gaming > RetroArch_. Include il set completo di core libretro (gli emulatori stessi), quindi tutti i sistemi classici sono coperti.

RetroArch è completamente preconfigurato con il bellissimo shader CRT Royale per quel perfetto look retrò. Il suo menu è un tramonto in pixel art su una griglia neon, disegnato nei colori del tuo tema attuale, con la box art accanto a ogni gioco una volta che hai scansionato le tue ROM. Cambia tema e il menu si adeguerà al prossimo avvio di RetroArch.

Per iniziare:

1. Metti i tuoi file BIOS in `~/Games/bios` e le tue ROM in `~/Games/roms`.
2. Avvia RetroArch premendo `Super + Space` e digitando `retro`.
3. Scansiona la directory `~/Games/roms` e sei pronto a giocare.

Puoi anche dare a un gioco preferito una propria voce nel menu di Omarchy con _Install > Gaming > RetroArch Game Launcher_, che ti permette di scegliere un core e una ROM e di passare direttamente al gioco da `Super + Space`.

![Un gioco arcade in esecuzione in RetroArch con un filtro CRT](images/gaming-retroarch.webp)

## Minecraft

Installa Minecraft con _Install > Gaming > Minecraft_.

Come Steam, può volerci un po' dopo l'accesso o l'avvio prima che compaia la schermata successiva, e non riceverai alcun riscontro durante l'attesa.

![Il launcher di Minecraft](images/gaming-minecraft.webp)

## Xbox Cloud Gaming

Installa la web app Xbox Cloud Gaming con _Install > Gaming > Xbox Cloud Gaming_. È "solo" una web app per il servizio, ma si avvia rapidamente e gira benissimo a 1080p.

Dove il servizio è disponibile, Fortnite è disponibile in streaming gratis con un account Microsoft, e gli abbonamenti Game Pass con cloud play aprono il resto del catalogo.

![La libreria Xbox Cloud Gaming](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce NOW

Installa il servizio di cloud gaming [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) con _Install > Gaming > NVIDIA GeForce NOW_. Un altro ottimo modo per giocare a titoli non disponibili nativamente su Linux.

![La libreria di giochi NVIDIA GeForce NOW](images/gaming-geforce-now.webp)

## Moonlight (streaming di giochi da un PC)

Installa il [client Moonlight](https://github.com/moonlight-stream/moonlight-qt) con _Install > Gaming > Moonlight_, e potrai trasmettere in streaming giochi da un PC Windows con [Sunshine](https://app.lizardbyte.dev/Sunshine/) in esecuzione.

Se entrambe le macchine sono collegate via cavo, lo streaming sembra locale. Imposta la risoluzione nativa, 120Hz e il bitrate massimo, e potrai giocare a giochi solo per Windows come Valorant o Call of Duty dal tuo desktop Omarchy.

Puoi anche trasformare una macchina Omarchy nell'host eseguendo `omarchy install service sunshine`, che installa Sunshine e apre le porte di streaming di Moonlight per la tua LAN e Tailscale.

## Portatili con due GPU

Alcuni portatili da gaming, come l'ASUS ROG Zephyrus G14, hanno sia una GPU integrata a basso consumo sia una dedicata per i giochi. Su quelli, il menu di Omarchy ha un interruttore sotto _Trigger > Hardware_ (`Super + Ctrl + H`):

- _Switch to iGPU_ usa solo la GPU integrata e mantiene spenta quella dedicata. È quello per la durata della batteria.
- _Switch to dGPU_ torna alla modalità ibrida, in cui la GPU dedicata è disponibile per i giochi.

Viene mostrata solo quella in cui non ti trovi. Selezionandola ti viene chiesta una conferma, poi il sistema si riavvia, perché la modifica ha effetto solo con un avvio nuovo. La prima volta, installa anche lo strumento `supergfxctl` che effettua il passaggio.

Da un terminale, `omarchy device gpu hybrid` fa la stessa cosa. Su una macchina con una sola GPU, la voce non è affatto presente nel menu.

## Controller Xbox

I controller Xbox funzionano e basta. Collegane uno con un cavo USB, o associalo via Bluetooth (`Super + Ctrl + B`).

Se un controller wireless continua a lampeggiare dopo l'associazione, esegui _Install > Gaming > Xbox Controllers_ se è presente, poi dimentica il controller e associalo di nuovo. Anche altri dispositivi Bluetooth potrebbero dover essere associati di nuovo.

Se hai installato un altro kernel o hai bloccato gli aggiornamenti del kernel di Omarchy, _Install > Gaming > Xbox Controllers_ aggiunge un supporto Bluetooth che funziona solo con [Secure Boot](49-security.md#secure-boot) disattivato. Per passare al driver firmato, torna a usare solo il kernel di Omarchy, lascialo aggiornare, poi esegui `omarchy install gaming xbox-controllers`.
