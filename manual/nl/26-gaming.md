# Gaming

Omarchy is niet alleen voor _pRoDUcTiVItY_, het is er ook om lol te hebben, en wat is er leuker dan gaming? Omarchy wordt geleverd met een hele reeks gaming-opties — Steam en RetroArch voor native en retro spelen, de Epic Games Launcher, Battle.net, Lutris en Heroic voor stores buiten Steam, Moonlight voor pc-streaming, Xbox Cloud Gaming + NVIDIA GeForce NOW voor cloud, plus de tijdloze Minecraft.

Dankzij het ongelooflijke werk van Valve aan [de proton-compatibiliteitslaag](https://en.wikipedia.org/wiki/Proton_(software)) zijn er nu tienduizenden speelbare moderne games op Linux. Oh, en wist je dat de [Steam Deck](https://store.steampowered.com/steamdeck/) eigenlijk op Arch draait!

Alle gaming-installatieprogramma's staan onder _Install > Gaming_ in het Omarchy-menu (`Super + Space`). Als je er ooit een ongedaan wilt maken, gebruik je _Remove > Gaming_. Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris en Heroic worden alleen aangeboden op x86-machines.

Zolang een game de focus heeft, gaat de muiscursor uit de weg: hij verdwijnt na een paar seconden stilstaan en komt terug zodra je de muis beweegt. Handig als je met een controller speelt.

## Steam

Installeer [Steam](https://store.steampowered.com/) door _Install > Gaming > Steam_ te selecteren in het Omarchy-menu (`Super + Space`).

Nadat je het hebt geïnstalleerd, kun je Steam starten met `Super + Space`.

Let op dat Steam er 10-20 seconden over kan doen om op te starten, en dat je geen visuele feedback krijgt dat het aan het laden is.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Installeer de [Epic Games Launcher](https://launcher.epicgames.com/) door _Install > Gaming > Epic Games_ te selecteren in het Omarchy-menu (`Super + Space`).

### Fortnite

Fortnite draait op Omarchy in de Linux-bèta van Epic, op Intel- en AMD-pc's met Secure Boot ingesteld:

1. Stel [Secure Boot](48-security.md#secure-boot) in.
2. Installeer de Epic Games Launcher, log in en installeer Fortnite.
3. Start Fortnite en volg eventuele prompts van Easy Anti-Cheat.

Toernooien zijn nog niet beschikbaar in de Linux-bèta. Zie de [FAQ over de Linux-bèta van Epic](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta).

## RetroArch

Installeer [RetroArch](https://www.retroarch.com/) door _Install > Gaming > RetroArch_ te selecteren in het Omarchy-menu (`Super + Space`). Het wordt geleverd met de volledige set libretro-cores, dus alle klassieke systemen zijn gedekt.

RetroArch is volledig vooraf geconfigureerd met de prachtige CRT Royale-shader voor die perfecte retro-look. Het menu is een pixel-art zonsondergang boven een neonraster, getekend in de kleuren van je huidige thema, met box art naast elke game zodra je je ROMs hebt gescand. Wissel van thema en het menu volgt de volgende keer dat je RetroArch start.

Om aan de slag te gaan:

1. Zet je BIOS-bestanden in `~/Games/bios` en je ROMs in `~/Games/roms`.
2. Start RetroArch met `Super + Space` en typ `retro`.
3. Scan de map `~/Games/roms` en je bent klaar om te spelen.

Je kunt een favoriete game ook een eigen vermelding geven in de app launcher met _Install > Gaming > RetroArch Game Launcher_, waarmee je een core en een ROM kunt kiezen en rechtstreeks vanuit `Super + Space` in de game kunt springen.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Installeer de webapp van Xbox Cloud Gaming door _Install > Gaming > Xbox Cloud Gaming_ te selecteren in het Omarchy-menu (`Super + Space`). Het is "gewoon" een webapp voor de service, maar hij start snel en draait prima op 1080p.

Waar de service beschikbaar is, streamt Fortnite gratis met een Microsoft-account, en Game Pass-abonnementen met cloudplay openen de rest van de catalogus.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Installeer de cloudgamingservice [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) door _Install > Gaming > NVIDIA GeForce NOW_ te selecteren in het Omarchy-menu (`Super + Space`). Nog een geweldige manier om titels te spelen die niet native beschikbaar zijn op Linux.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Installeer Minecraft door _Install > Gaming > Minecraft_ te selecteren in het Omarchy-menu (`Super + Space`).

Net als bij Steam, let op dat het even kan duren na het inloggen of opstarten voordat het volgende scherm verschijnt, en dat je geen feedback krijgt terwijl je wacht.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Xbox-controllers

Xbox-controllers werken gewoon. Sluit er een aan met een USB-kabel, of koppel hem via Bluetooth (`Super + Ctrl + B`).

Als een draadloze controller na het koppelen blijft knipperen, voer dan _Install > Gaming > Xbox Controllers_ uit vanuit het Omarchy-menu (`Super + Space`) als dat er staat, vergeet de controller vervolgens en koppel hem opnieuw. Andere Bluetooth-apparaten moeten misschien ook opnieuw worden gekoppeld.

Als je een andere kernel hebt geïnstalleerd of de kernel van Omarchy hebt uitgesloten van updates, voegt _Install > Gaming > Xbox Controllers_ Bluetooth-ondersteuning toe voor gebruik met Secure Boot uitgeschakeld. Om over te schakelen naar de ondertekende driver, ga je terug naar alleen de kernel van Omarchy, laat je die bijwerken en voer je vervolgens `omarchy install gaming xbox-controllers` uit.

## Gaming-tools

Installeer MangoHud, Gamescope en GameMode in één keer door _Install > Gaming > Gaming Tools_ te selecteren in het Omarchy-menu (`Super + Space`). Gebruik ze vanuit de startopties van een game in Steam of een andere launcher: `MANGOHUD=1 %command%` toont een overlay met FPS en frametijden, `gamemoderun %command%` geeft de game CPU-prioriteit, en `gamescope -f -- %command%` draait hem in zijn eigen micro-compositor. Log uit en weer in na het installeren, zodat GameMode zijn prioriteitsboosts kan toepassen.

## Moonlight (Games streamen vanaf een pc)

Installeer de [Moonlight-client](https://github.com/moonlight-stream/moonlight-qt) door _Install > Gaming > Moonlight_ te selecteren in het Omarchy-menu (`Super + Space`), en je kunt games streamen vanaf een Windows-pc waarop [Sunshine](https://app.lizardbyte.dev/Sunshine/) draait.

Als beide machines bedraad zijn aangesloten, voelt de stream lokaal aan. Stel native resolutie, 120Hz en maximale bitrate in, en je kunt Windows-only games zoals Valorant of Call of Duty spelen vanaf je Omarchy-desktop.

Je kunt van een Omarchy-machine ook de host maken door `omarchy install service sunshine` uit te voeren, waarmee Sunshine wordt geïnstalleerd en de Moonlight-streamingpoorten worden geopend voor je LAN en Tailscale.

## Battle.net

Installeer [Battle.net](https://eu.shop.battle.net/en-us) door _Install > Gaming > Battle.net_ te selecteren in het Omarchy-menu (`Super + Space`). Dit geeft je titels zoals Diablo, Starcraft en World of Warcraft als losse installatie die draait onder GE-Proton — geen Steam, Lutris of Heroic nodig.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Windows-games)

Installeer [Lutris](https://lutris.net/) door _Install > Gaming > Lutris_ te selecteren in het Omarchy-menu (`Super + Space`). Lutris is dé manier om Windows-games te spelen van stores zoals EA en Ubisoft Connect die hierboven geen eigen installatieprogramma hebben.

De installatie is een beetje rommelig en het lijkt soms alsof er niets gebeurt — heb gewoon geduld, het werkt op de achtergrond.

## Heroic Launcher

Installeer de [Heroic Launcher](https://heroicgameslauncher.com/) door _Install > Gaming > Heroic Launcher_ te selecteren in het Omarchy-menu (`Super + Space`). Heroic is een open-source launcher voor games van GOG en Amazon Prime Gaming, en hij kan ook je Epic Games-bibliotheek draaien.

Net als Lutris kan het traag en rommelig aanvoelen tijdens het installeren van games. Geef het de tijd.
