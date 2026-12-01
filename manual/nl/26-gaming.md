# Gaming

Omarchy is niet alleen voor _pRoDUcTiVItY_, het is er ook om plezier te hebben, en wat is er leuker dan gaming? Omarchy wordt geleverd met een hele reeks gamingopties — Steam en RetroArch voor native en retro spelen, de Epic Games Launcher, Battle.net, Lutris en Heroic voor winkels buiten Steam, Moonlight voor pc-streaming, Xbox Cloud Gaming + NVIDIA GeForce NOW voor de cloud, plus het tijdloze Minecraft.

Dankzij het ongelooflijke werk van Valve aan [de proton-compatibiliteitslaag](https://en.wikipedia.org/wiki/Proton_(software)) zijn er nu tienduizenden speelbare moderne games op Linux. Oh, en wist je dat de [Steam Deck](https://store.steampowered.com/steamdeck/) eigenlijk Arch draait!

Alle gaming-installatieprogramma's staan onder _Install > Gaming_ in het Omarchy-menu (`Super + Space`). Als je er ooit een ongedaan wilt maken, gebruik je _Remove > Gaming_. Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris en Heroic worden alleen op x86-machines aangeboden.

## Steam

Installeer [Steam](https://store.steampowered.com/) door _Install > Gaming > Steam_ te selecteren in het Omarchy-menu (`Super + Space`).

Nadat je het hebt geïnstalleerd, kun je Steam starten met `Super + Space`.

Let op dat Steam er 10-20 seconden over kan doen om op te starten, en dat je geen enkele visuele feedback krijgt dat het aan het laden is.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Installeer de [Epic Games Launcher](https://launcher.epicgames.com/) door _Install > Gaming > Epic Games_ te selecteren in het Omarchy-menu (`Super + Space`). Dit is de eigen native Linux-launcher van Epic, nog in preview, en hij stelt Proton zelf in zodra een Windows-game het voor het eerst nodig heeft. Games die afhankelijk zijn van anti-cheat, zoals Fortnite, draaien nog niet op Linux.

## RetroArch

Installeer [RetroArch](https://www.retroarch.com/) door _Install > Gaming > RetroArch_ te selecteren in het Omarchy-menu (`Super + Space`). Het wordt geleverd met de volledige set libretro-cores, dus alle klassieke systemen zijn gedekt.

RetroArch is volledig vooraf geconfigureerd met de prachtige CRT Royale-shader voor die perfecte retro-look.

Om aan de slag te gaan:

1. Zet je BIOS-bestanden in `~/Games/bios` en je ROMs in `~/Games/roms`.
2. Start RetroArch met `Super + Space` en typ `retro`.
3. Scan de map `~/Games/roms` en je bent klaar om te spelen.

Je kunt een favoriete game ook een eigen vermelding in de app launcher geven met _Install > Gaming > RetroArch Game Launcher_, waarmee je een core en een ROM kiest en rechtstreeks vanuit `Super + Space` in de game springt.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Installeer de Xbox Cloud Gaming-webapp door _Install > Gaming > Xbox Cloud Gaming_ te selecteren in het Omarchy-menu (`Super + Space`). Het is "gewoon" een webapp voor de service, maar hij start snel en draait geweldig op 1080p.

Als je al Xbox Game Pass hebt, is dit een solide manier om Fortnite en andere titels te spelen die je niet native op Linux kunt draaien.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Installeer de cloudgamingservice [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) door _Install > Gaming > NVIDIA GeForce NOW_ te selecteren in het Omarchy-menu (`Super + Space`). Nog een geweldige manier om titels te spelen die niet native beschikbaar zijn op Linux.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Installeer Minecraft door _Install > Gaming > Minecraft_ te selecteren in het Omarchy-menu (`Super + Space`).

Net als bij Steam, let op dat het even kan duren na het inloggen of opstarten voordat het volgende scherm verschijnt, en dat je geen feedback krijgt terwijl je wacht.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Xbox-controllers

Installeer ondersteuning voor Bluetooth Xbox-controllers door _Install > Gaming > Xbox Controllers_ te selecteren in het Omarchy-menu (`Super + Space`). Koppel de controllers via Bluetooth (`Super + Ctrl + B`) en ze werken in al je games. Je hebt dit niet nodig als je je controller gewoon bedraad aansluit met een USB-C-kabel.

## Moonlight (Games streamen vanaf een pc)

Installeer de [Moonlight client](https://github.com/moonlight-stream/moonlight-qt) door _Install > Gaming > Moonlight_ te selecteren in het Omarchy-menu (`Super + Space`), en je kunt games streamen vanaf een Windows-pc die [Sunshine](https://app.lizardbyte.dev/Sunshine/) draait.

Als zowel je Omarchy-machine als de externe gaming-pc bedraad zijn aangesloten, is de ervaring niet te onderscheiden van lokaal spelen. Zet de resolutie omhoog naar native, stel de verversingssnelheid in op 120Hz en zet de bitrate op maximaal — dit is de beste manier om competitieve shooters zoals Fortnite op Linux te spelen.

Je kunt van een Omarchy-machine ook de host maken door `omarchy install service sunshine` uit te voeren, waarmee Sunshine wordt geïnstalleerd en de Moonlight-streamingpoorten worden geopend voor je LAN en Tailscale.

## Battle.net

Installeer [Battle.net](https://eu.shop.battle.net/en-us) door _Install > Gaming > Battle.net_ te selecteren in het Omarchy-menu (`Super + Space`). Dit geeft je titels als Diablo, Starcraft en World of Warcraft als zelfstandige installatie die draait onder GE-Proton — geen Steam, Lutris of Heroic nodig.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Windows-games)

Installeer [Lutris](https://lutris.net/) door _Install > Gaming > Lutris_ te selecteren in het Omarchy-menu (`Super + Space`). Lutris is de manier om Windows-games te spelen uit winkels zoals EA en Ubisoft Connect die hierboven geen eigen installatieprogramma hebben.

De installatie is een beetje hakkelig en het lijkt soms alsof er niets gebeurt — wees gewoon geduldig, hij werkt op de achtergrond.

## Heroic Launcher

Installeer de [Heroic Launcher](https://heroicgameslauncher.com/) door _Install > Gaming > Heroic Launcher_ te selecteren in het Omarchy-menu (`Super + Space`). Heroic is een open-source launcher voor games van GOG en Amazon Prime Gaming, en hij kan ook je Epic Games-bibliotheek draaien.

Net als Lutris kan hij traag en hakkelig aanvoelen tijdens het installeren van games. Geef het de tijd.
