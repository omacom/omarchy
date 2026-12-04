# Gamen

Omarchy is niet alleen voor _pRoDuCtIvItEiT_, het is ook om plezier te hebben, en wat is er leuker dan gamen? Omarchy wordt geleverd met een hele reeks game-opties — Steam en RetroArch voor native en retro spelen, de Epic Games Launcher, Battle.net, Lutris en Heroic voor winkels buiten Steam, Moonlight voor pc-streaming, Xbox Cloud Gaming + NVIDIA GeForce NOW voor de cloud, plus de tijdloze Minecraft.

Dankzij het ongelooflijke werk van Valve aan [de Proton-compatibiliteitslaag](https://en.wikipedia.org/wiki/Proton_(software)) zijn er nu tienduizenden speelbare moderne games op Linux. Oh, en wist je dat de [Steam Deck](https://store.steampowered.com/steamdeck/) eigenlijk Arch draait!

Alle game-installers staan onder _Install > Gaming_ in het Omarchy-menu (`Super + Space`). Als je er ooit een ongedaan wilt maken, gebruik je _Remove > Gaming_. Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris en Heroic worden alleen aangeboden op x86-machines.

Terwijl een game de focus heeft, gaat de muiscursor uit de weg: hij verbergt zich na een paar seconden stil te hebben gezeten en komt terug wanneer je de muis beweegt. Handig wanneer je met een controller speelt.

## Steam

Installeer [Steam](https://store.steampowered.com/) door _Install > Gaming > Steam_ te selecteren in het Omarchy-menu (`Super + Space`).

Nadat je het hebt geïnstalleerd, kun je Steam starten met `Super + Space`.

Let op: Steam kan er 10-20 seconden over doen om op te starten, en het geeft geen enkele visuele feedback dat het aan het laden is.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Installeer de [Epic Games Launcher](https://launcher.epicgames.com/) door _Install > Gaming > Epic Games_ te selecteren in het Omarchy-menu (`Super + Space`).

### Fortnite

Fortnite draait op Omarchy in Epic's Linux-bèta, op Intel- en AMD-pc's waarop Secure Boot is ingesteld:

1. Stel [Secure Boot](48-security.md#secure-boot) in.
2. Installeer de Epic Games Launcher, log in en installeer Fortnite.
3. Start Fortnite en volg eventuele Easy Anti-Cheat-prompts.

Toernooien zijn nog niet beschikbaar in de Linux-bèta. Zie [Epic's veelgestelde vragen over de Linux-bèta](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta).

## RetroArch

Installeer [RetroArch](https://www.retroarch.com/) door _Install > Gaming > RetroArch_ te selecteren in het Omarchy-menu (`Super + Space`). Het wordt geleverd met de volledige set libretro-cores, dus alle klassieke systemen zijn gedekt.

RetroArch is volledig vooraf geconfigureerd met de prachtige CRT Royale-shader voor die perfecte retrolook. Het menu is een zonsondergang in pixel-art boven een neonraster, getekend in de kleuren van je huidige thema, met boxart naast elke game zodra je je ROMs hebt gescand. Wissel van thema en het menu volgt de volgende keer dat je RetroArch start.

Om aan de slag te gaan:

1. Zet je BIOS-bestanden in `~/Games/bios` en je ROMs in `~/Games/roms`.
2. Start RetroArch met `Super + Space` en typ `retro`.
3. Scan de map `~/Games/roms` en je bent klaar om te spelen.

Je kunt een favoriete game ook een eigen vermelding geven in de app-launcher met _Install > Gaming > RetroArch Game Launcher_, waarmee je een core en een ROM kunt kiezen en rechtstreeks vanuit `Super + Space` in de game kunt springen.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Installeer de Xbox Cloud Gaming-webapp door _Install > Gaming > Xbox Cloud Gaming_ te selecteren in het Omarchy-menu (`Super + Space`). Het is "slechts" een webapp voor de dienst, maar hij start snel en draait geweldig op 1080p.

Waar de dienst beschikbaar is, streamt Fortnite gratis met een Microsoft-account, en Game Pass-abonnementen met cloudplay openen de rest van de catalogus.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Installeer de cloudgamingdienst [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) door _Install > Gaming > NVIDIA GeForce NOW_ te selecteren in het Omarchy-menu (`Super + Space`). Nog een geweldige manier om titels te spelen die niet native beschikbaar zijn op Linux.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Installeer Minecraft door _Install > Gaming > Minecraft_ te selecteren in het Omarchy-menu (`Super + Space`).

Net als bij Steam moet je er rekening mee houden dat het even kan duren na het inloggen of opstarten voordat het volgende scherm verschijnt, en je krijgt geen enkele feedback terwijl je wacht.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Xbox Controllers

Xbox-controllers werken gewoon. Sluit er een aan met een USB-kabel of koppel hem via Bluetooth (`Super + Ctrl + B`).

Als een draadloze controller blijft knipperen na het koppelen, voer je _Install > Gaming > Xbox Controllers_ uit vanuit het Omarchy-menu (`Super + Space`) als dat er is, vergeet je de controller vervolgens en koppel je hem opnieuw. Andere Bluetooth-apparaten moeten mogelijk ook opnieuw worden gekoppeld.

Als je een andere kernel hebt geïnstalleerd of de kernel van Omarchy hebt tegengehouden bij updates, voegt _Install > Gaming > Xbox Controllers_ Bluetooth-ondersteuning toe voor gebruik met Secure Boot uitgeschakeld. Om over te schakelen naar de ondertekende driver, ga je terug naar alleen de kernel van Omarchy, laat je die bijwerken en voer je vervolgens `omarchy install gaming xbox-controllers` uit.

## Moonlight (Games streamen vanaf een pc)

Installeer de [Moonlight-client](https://github.com/moonlight-stream/moonlight-qt) door _Install > Gaming > Moonlight_ te selecteren in het Omarchy-menu (`Super + Space`), en je kunt games streamen vanaf een Windows-pc waarop [Sunshine](https://app.lizardbyte.dev/Sunshine/) draait.

Als beide machines bedraad zijn verbonden, voelt de stream lokaal aan. Stel de native resolutie, 120Hz en de maximale bitrate in, en je kunt games die alleen voor Windows zijn, zoals Valorant of Call of Duty, spelen vanaf je Omarchy-desktop.

Je kunt van een Omarchy-machine ook de host maken door `omarchy install service sunshine` uit te voeren, waarmee Sunshine wordt geïnstalleerd en de Moonlight-streamingpoorten worden geopend voor je LAN en Tailscale.

## Battle.net

Installeer [Battle.net](https://eu.shop.battle.net/en-us) door _Install > Gaming > Battle.net_ te selecteren in het Omarchy-menu (`Super + Space`). Dit geeft je titels zoals Diablo, Starcraft en World of Warcraft als een zelfstandige installatie die draait onder GE-Proton — geen Steam, Lutris of Heroic nodig.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Windows-games)

Installeer [Lutris](https://lutris.net/) door _Install > Gaming > Lutris_ te selecteren in het Omarchy-menu (`Super + Space`). Lutris is dé manier om Windows-games te spelen van winkels zoals EA en Ubisoft Connect die hierboven geen eigen installer hebben.

De installatie is een beetje gammel en ziet er soms uit alsof er niets gebeurt — heb gewoon geduld, het werkt op de achtergrond.

## Heroic Launcher

Installeer de [Heroic Launcher](https://heroicgameslauncher.com/) door _Install > Gaming > Heroic Launcher_ te selecteren in het Omarchy-menu (`Super + Space`). Heroic is een open-source launcher voor games van GOG en Amazon Prime Gaming, en hij kan ook je Epic Games-bibliotheek draaien.

Net als Lutris kan het tijdens het installeren van games traag en gammel aanvoelen. Geef het wat tijd.
