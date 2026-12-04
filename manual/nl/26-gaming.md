# Gamen

Omarchy is er niet alleen voor _pRoDUcTiVItY_, het is er ook om lol te hebben, en wat is er leuker dan gamen? Omarchy wordt geleverd met een hele reeks game-opties — Steam en RetroArch voor native en retro spelen, de Epic Games Launcher, Battle.net, Lutris en Heroic voor winkels buiten Steam, Moonlight voor pc-streaming, Xbox Cloud Gaming + NVIDIA GeForce NOW voor cloud, plus de tijdloze klassieker Minecraft.

Dankzij het ongelooflijke werk van Valve aan [de Proton-compatibiliteitslaag](https://en.wikipedia.org/wiki/Proton_(software)) zijn er nu tienduizenden speelbare moderne games op Linux. Oh, en wist je dat de [Steam Deck](https://store.steampowered.com/steamdeck/) eigenlijk Arch draait!

Alle game-installatieprogramma's staan onder _Installeren > Gamen_ in het Omarchy-menu (`Super + Space`). Als je er ooit een ongedaan wilt maken, gebruik je _Verwijderen > Gamen_. Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris en Heroic worden alleen aangeboden op x86-machines.

Terwijl een game de focus heeft, gaat de muiscursor uit de weg: hij verbergt zich na een paar seconden stilzitten en komt terug wanneer je de muis beweegt. Handig wanneer je met een controller speelt.

## Steam

Installeer [Steam](https://store.steampowered.com/) door _Installeren > Gamen > Steam_ te selecteren in het Omarchy-menu (`Super + Space`).

Nadat je het hebt geïnstalleerd, kun je Steam starten met `Super + Space`.

Let op: het opstarten van Steam kan 10-20 seconden duren, en je krijgt geen enkele visuele feedback dat het aan het laden is.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Installeer de [Epic Games Launcher](https://launcher.epicgames.com/) door _Installeren > Gamen > Epic Games_ te selecteren in het Omarchy-menu (`Super + Space`). Dit is Epics eigen native Linux-launcher, nog in preview, en hij stelt Proton zelf in de eerste keer dat een Windows-game het nodig heeft. Games die afhankelijk zijn van anti-cheat, zoals Fortnite, draaien nog niet op Linux.

## RetroArch

Installeer [RetroArch](https://www.retroarch.com/) door _Installeren > Gamen > RetroArch_ te selecteren in het Omarchy-menu (`Super + Space`). Hij wordt geleverd met de volledige set libretro-cores, dus alle klassieke systemen zijn gedekt.

RetroArch is volledig vooraf geconfigureerd met de prachtige CRT Royale-shader voor die perfecte retro-uitstraling. Het menu is een pixel-art zonsondergang boven een neonraster, getekend in de kleuren van je huidige thema, met boxart naast elke game nadat je je ROM's hebt gescand. Wissel van thema en het menu volgt de volgende keer dat je RetroArch start.

Om te beginnen:

1. Zet je BIOS-bestanden in `~/Games/bios` en je ROM's in `~/Games/roms`.
2. Start RetroArch met `Super + Space` en typ `retro`.
3. Scan de map `~/Games/roms` en je bent klaar om te spelen.

Je kunt een favoriete game ook een eigen vermelding in de app-launcher geven met _Installeren > Gamen > RetroArch Game Launcher_, waarmee je een core en een ROM kunt kiezen en rechtstreeks vanuit `Super + Space` in de game kunt springen.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Installeer de Xbox Cloud Gaming-webapp door _Installeren > Gamen > Xbox Cloud Gaming_ te selecteren in het Omarchy-menu (`Super + Space`). Het is "slechts" een webapp voor de dienst, maar hij start snel op en draait geweldig op 1080p.

Als je Xbox Game Pass al hebt, is dit een solide manier om Fortnite en andere titels te spelen die je niet native op Linux kunt draaien.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Installeer de cloudgamingdienst [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) door _Installeren > Gamen > NVIDIA GeForce NOW_ te selecteren in het Omarchy-menu (`Super + Space`). Een andere geweldige manier om titels te spelen die niet native beschikbaar zijn op Linux.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Installeer Minecraft door _Installeren > Gamen > Minecraft_ te selecteren in het Omarchy-menu (`Super + Space`).

Net als bij Steam kan het even duren voordat na het inloggen of opstarten het volgende scherm verschijnt, en je krijgt geen feedback terwijl je wacht.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Xbox-controllers

Installeer ondersteuning voor Bluetooth Xbox-controllers door _Installeren > Gamen > Xbox Controllers_ te selecteren in het Omarchy-menu (`Super + Space`). Koppel de controllers via Bluetooth (`Super + Ctrl + B`) en ze werken in al je games. Je hebt dit niet nodig als je je controller gewoon met een USB-C-kabel bedraad aansluit.

## Moonlight (games streamen vanaf een pc)

Installeer de [Moonlight-client](https://github.com/moonlight-stream/moonlight-qt) door _Installeren > Gamen > Moonlight_ te selecteren in het Omarchy-menu (`Super + Space`), en je kunt games streamen vanaf een Windows-pc waarop [Sunshine](https://app.lizardbyte.dev/Sunshine/) draait.

Als zowel je Omarchy-machine als de externe gaming-pc bedraad zijn aangesloten, is de ervaring niet te onderscheiden van lokaal spelen. Zet de resolutie op native, stel de verversingssnelheid in op 120Hz en zet de bitrate op maximaal — dit is de beste manier om competitieve shooters zoals Fortnite op Linux te spelen.

Je kunt van een Omarchy-machine ook de host maken door `omarchy install service sunshine` uit te voeren, wat Sunshine installeert en de Moonlight-streamingpoorten opent voor je LAN en Tailscale.

## Battle.net

Installeer [Battle.net](https://eu.shop.battle.net/en-us) door _Installeren > Gamen > Battle.net_ te selecteren in het Omarchy-menu (`Super + Space`). Hiermee krijg je titels zoals Diablo, Starcraft en World of Warcraft als een zelfstandige installatie die draait onder GE-Proton — geen Steam, Lutris of Heroic nodig.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Windows-games)

Installeer [Lutris](https://lutris.net/) door _Installeren > Gamen > Lutris_ te selecteren in het Omarchy-menu (`Super + Space`). Lutris is dé manier om Windows-games te spelen uit winkels zoals EA en Ubisoft Connect die hierboven geen eigen installatieprogramma hebben.

De installatie verloopt een beetje houterig en het lijkt soms alsof er niets gebeurt — heb gewoon geduld, hij werkt op de achtergrond.

## Heroic Launcher

Installeer de [Heroic Launcher](https://heroicgameslauncher.com/) door _Installeren > Gamen > Heroic Launcher_ te selecteren in het Omarchy-menu (`Super + Space`). Heroic is een open-source launcher voor games van GOG en Amazon Prime Gaming, en hij kan ook je Epic Games-bibliotheek draaien.

Net als bij Lutris kan hij traag en houterig aanvoelen tijdens het installeren van games. Geef hem de tijd.
