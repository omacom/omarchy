# Gamen

Omarchy is niet alleen voor _pRoDUcTiVItY_, het is er ook om plezier te hebben, en wat is er leuker dan gamen? Omarchy wordt geleverd met een hele reeks gaming-opties — Steam en RetroArch voor native en retro spelen, de Epic Games Launcher, Battle.net, Lutris en Heroic voor winkels buiten Steam, Moonlight voor pc-streaming, Xbox Cloud Gaming + NVIDIA GeForce NOW voor cloudgaming, plus de tijdloze klassieker Minecraft.

Dankzij het ongelooflijke werk van Valve aan [de Proton-compatibiliteitslaag](https://en.wikipedia.org/wiki/Proton_(software)) zijn er nu tienduizenden moderne games speelbaar op Linux. Oh, en wist je dat de [Steam Deck](https://store.steampowered.com/steamdeck/) eigenlijk op Arch draait!

Alle gaming-installatieprogramma's staan onder _Install > Gaming_ in het Omarchy-menu (`Super + Space`). Als je er ooit een ongedaan wilt maken, gebruik je _Remove > Gaming_. Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris en Heroic worden alleen aangeboden op x86-machines.

## Steam

Installeer [Steam](https://store.steampowered.com/) door _Install > Gaming > Steam_ te selecteren in het Omarchy-menu (`Super + Space`).

Nadat je het hebt geïnstalleerd, kun je Steam starten met `Super + Space`.

Let op: het kan 10-20 seconden duren voordat Steam opstart, en je krijgt geen enkele visuele feedback dat het aan het laden is.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Installeer de [Epic Games Launcher](https://launcher.epicgames.com/) door _Install > Gaming > Epic Games_ te selecteren in het Omarchy-menu (`Super + Space`). Dit is Epics eigen native Linux-launcher, nog in preview, en hij stelt Proton zelf in de eerste keer dat een Windows-game dat nodig heeft. Games die afhankelijk zijn van anti-cheat, zoals Fortnite, draaien nog niet op Linux.

## RetroArch

Installeer [RetroArch](https://www.retroarch.com/) door _Install > Gaming > RetroArch_ te selecteren in het Omarchy-menu (`Super + Space`). Het wordt geleverd met de volledige set libretro-cores, zodat alle klassieke systemen gedekt zijn.

RetroArch is volledig vooraf geconfigureerd met de prachtige CRT Royale-shader voor die perfecte retro-uitstraling.

Om te beginnen:

1. Zet je BIOS-bestanden in `~/Games/bios` en je ROMs in `~/Games/roms`.
2. Start RetroArch met `Super + Space` en typ `retro`.
3. Scan de map `~/Games/roms` en je bent klaar om te spelen.

Je kunt een favoriet spel ook een eigen vermelding geven in de app-launcher met _Install > Gaming > RetroArch Game Launcher_, waarmee je een core en een ROM kiest en rechtstreeks vanuit `Super + Space` in het spel springt.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Installeer de Xbox Cloud Gaming-webapp door _Install > Gaming > Xbox Cloud Gaming_ te selecteren in het Omarchy-menu (`Super + Space`). Het is "gewoon" een webapp voor de service, maar hij start snel en draait geweldig op 1080p.

Als je al Xbox Game Pass hebt, is dit een degelijke manier om Fortnite en andere titels te spelen die je niet native op Linux kunt draaien.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Installeer de cloudgaming-service [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) door _Install > Gaming > NVIDIA GeForce NOW_ te selecteren in het Omarchy-menu (`Super + Space`). Nog een geweldige manier om titels te spelen die niet native beschikbaar zijn op Linux.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Installeer Minecraft door _Install > Gaming > Minecraft_ te selecteren in het Omarchy-menu (`Super + Space`).

Net als bij Steam, let op dat het een tijdje kan duren nadat je bent ingelogd of opgestart voordat het volgende scherm verschijnt, en je krijgt geen feedback terwijl je wacht.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Xbox-controllers

Installeer ondersteuning voor Bluetooth Xbox-controllers door _Install > Gaming > Xbox Controllers_ te selecteren in het Omarchy-menu (`Super + Space`). Koppel de controllers via Bluetooth (`Super + Ctrl + B`) en ze werken in al je games. Dit heb je niet nodig als je je controller gewoon met een USB-C-kabel bedraad aansluit.

## Moonlight (Games streamen vanaf een pc)

Installeer de [Moonlight-client](https://github.com/moonlight-stream/moonlight-qt) door _Install > Gaming > Moonlight_ te selecteren in het Omarchy-menu (`Super + Space`), en je kunt games streamen vanaf een Windows-pc met [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Als zowel je Omarchy-machine als de externe gaming-pc bedraad zijn aangesloten, is de ervaring niet te onderscheiden van lokaal spelen. Draai de resolutie op tot native, stel de verversing in op 120Hz en zet de bitrate op maximaal — dit is de beste manier om competitieve shooters zoals Fortnite op Linux te spelen.

Je kunt van een Omarchy-machine ook de host maken door `omarchy install service sunshine` uit te voeren, waarmee Sunshine wordt geïnstalleerd en de Moonlight-streamingpoorten worden geopend voor je LAN en Tailscale.

## Battle.net

Installeer [Battle.net](https://eu.shop.battle.net/en-us) door _Install > Gaming > Battle.net_ te selecteren in het Omarchy-menu (`Super + Space`). Dit geeft je titels als Diablo, Starcraft en World of Warcraft als een zelfstandige installatie die draait onder GE-Proton — geen Steam, Lutris of Heroic nodig.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Windows-games)

Installeer [Lutris](https://lutris.net/) door _Install > Gaming > Lutris_ te selecteren in het Omarchy-menu (`Super + Space`). Lutris is dé manier om Windows-games te spelen van winkels als EA en Ubisoft Connect die hierboven geen eigen installatieprogramma hebben.

De installatie is een beetje onbeholpen en het lijkt af en toe alsof er niets gebeurt — wees gewoon geduldig, het werkt op de achtergrond.

## Heroic Launcher

Installeer de [Heroic Launcher](https://heroicgameslauncher.com/) door _Install > Gaming > Heroic Launcher_ te selecteren in het Omarchy-menu (`Super + Space`). Heroic is een open-source launcher voor games van GOG en Amazon Prime Gaming, en hij kan ook je Epic Games-bibliotheek draaien.

Net als Lutris kan het traag en onbeholpen aanvoelen tijdens het installeren van games. Geef het wat tijd.
