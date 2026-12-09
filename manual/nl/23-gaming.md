# Gaming

Omarchy is niet alleen voor _pRoDUcTiVItY_, het is er ook om lol te hebben, en wat is er leuker dan gaming? Dankzij het ongelooflijke werk van Valve aan [de Proton-compatibiliteitslaag](https://en.wikipedia.org/wiki/Proton_(software)), waarmee Windows-games op Linux draaien, zijn er hier nu tienduizenden speelbare moderne games. Oh, en wist je dat de [Steam Deck](https://store.steampowered.com/steamdeck/) eigenlijk Arch draait!

Elke gaming-installer vind je onder _Install > Gaming_ in het Omarchy-menu (`Super + Space`), en met _Remove > Gaming_ maak je ze allemaal weer ongedaan. Eenmaal geïnstalleerd start je ze door hun naam daar te typen, net als elke andere app.

| Installer | Waarvoor het is | Machines |
| --- | --- | --- |
| [Steam](#steam) | Je Steam-bibliotheek, met Windows-games die via Proton draaien | Alle |
| [Epic Games](#epic-games) | De Epic Games Launcher, inclusief Fortnite | alleen x86 |
| [Battle.net](#battlenet) | Diablo, Starcraft, World of Warcraft | alleen x86 |
| [Lutris](#lutris-windows-games) | Windows-games van winkels zoals EA en Ubisoft Connect | alleen x86 |
| [Heroic Launcher](#heroic-launcher) | GOG, Amazon Prime Gaming en je Epic-bibliotheek | alleen x86 |
| [RetroArch](#retroarch) | Emulatie van de klassieke systemen | Alle |
| [Minecraft](#minecraft) | Minecraft | alleen x86 |
| [Xbox Cloud Gaming](#xbox-cloud-gaming) | Cloudstreaming van Microsoft | Alle |
| [NVIDIA GeForce NOW](#nvidia-geforce-now) | Cloudstreaming van NVIDIA | alleen x86 |
| [Moonlight](#moonlight-game-streaming-from-a-pc) | Streamen vanaf je eigen gaming-pc | Alle |
| [Gaming Tools](#gaming-tools) | MangoHud, Gamescope en GameMode | Alle |
| [Xbox Controllers](#xbox-controllers) | Een oplossing voor draadloze controllers die niet willen koppelen | Alle |

Zolang een game de focus heeft, gaat de muiscursor uit de weg: hij verbergt zich na een paar seconden stilzitten en komt terug wanneer je de muis beweegt. Handig wanneer je met een controller speelt.

## Steam

Installeer [Steam](https://store.steampowered.com/) met _Install > Gaming > Steam_.

Houd er rekening mee dat Steam er 10-20 seconden over kan doen om op te starten en geen enkele visuele feedback geeft dat het aan het laden is.

![De Steam-winkel draaiend op Omarchy](images/gaming-steam.webp)

## Epic Games

Installeer de [Epic Games Launcher](https://launcher.epicgames.com/) met _Install > Gaming > Epic Games_.

### Fortnite

Fortnite draait op Omarchy in Epics Linux-bèta, op Intel- en AMD-pc's met Secure Boot ingesteld:

1. Stel [Secure Boot](49-security.md#secure-boot) in.
2. Installeer de Epic Games Launcher, meld je aan en installeer Fortnite.
3. Start Fortnite en volg eventuele prompts van Easy Anti-Cheat.

Toernooien zijn nog niet beschikbaar in de Linux-bèta. Zie [Epics FAQ over de Linux-bèta](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta).

## Battle.net

Installeer [Battle.net](https://eu.shop.battle.net/en-us) met _Install > Gaming > Battle.net_. Dit geeft je titels zoals Diablo, Starcraft en World of Warcraft als een zelfstandige installatie die draait onder GE-Proton (een community-build van Proton), dus je hebt geen Steam, Lutris of Heroic nodig.

![StarCraft draaiend via Battle.net](images/gaming-starcraft.webp)

## Lutris (Windows-games)

Installeer [Lutris](https://lutris.net/) met _Install > Gaming > Lutris_. Lutris is de manier om Windows-games te spelen van winkels zoals EA en Ubisoft Connect die hier geen eigen installer hebben.

De installatie is een beetje janky en het lijkt soms alsof er niets gebeurt. Wees gewoon geduldig, het werkt op de achtergrond.

## Heroic Launcher

Installeer de [Heroic Launcher](https://heroicgameslauncher.com/) met _Install > Gaming > Heroic Launcher_. Heroic is een open-source launcher voor games van GOG en Amazon Prime Gaming, en kan ook je Epic Games-bibliotheek draaien.

Net als Lutris kan het traag en janky aanvoelen tijdens het installeren van games. Geef het de tijd.

## RetroArch

Installeer [RetroArch](https://www.retroarch.com/) met _Install > Gaming > RetroArch_. Het wordt geleverd met de volledige set libretro-cores (de emulators zelf), dus alle klassieke systemen zijn gedekt.

RetroArch is volledig vooraf geconfigureerd met de prachtige CRT Royale-shader voor die perfecte retro-look. Het menu is een pixel-art zonsondergang boven een neonraster, getekend in de kleuren van je huidige thema, met box art naast elke game zodra je je ROMs hebt gescand. Wissel van thema en het menu volgt de volgende keer dat je RetroArch start.

Om aan de slag te gaan:

1. Zet je BIOS-bestanden in `~/Games/bios` en je ROMs in `~/Games/roms`.
2. Start RetroArch door op `Super + Space` te drukken en `retro` te typen.
3. Scan de map `~/Games/roms` en je bent klaar om te spelen.

Je kunt een favoriete game ook een eigen vermelding geven in het Omarchy-menu met _Install > Gaming > RetroArch Game Launcher_, waarmee je een core en een ROM kunt kiezen en rechtstreeks vanuit `Super + Space` in de game kunt springen.

![Een arcadegame draaiend in RetroArch met een CRT-filter](images/gaming-retroarch.webp)

## Minecraft

Installeer Minecraft met _Install > Gaming > Minecraft_.

Net als bij Steam kan het na het inloggen of opstarten even duren voordat het volgende scherm verschijnt, en je krijgt geen feedback terwijl je wacht.

![De Minecraft-launcher](images/gaming-minecraft.webp)

## Xbox Cloud Gaming

Installeer de Xbox Cloud Gaming-webapp met _Install > Gaming > Xbox Cloud Gaming_. Het is "gewoon" een webapp voor de dienst, maar hij start snel en draait geweldig op 1080p.

Waar de dienst beschikbaar is, streamt Fortnite gratis met een Microsoft-account, en Game Pass-abonnementen met cloudplay openen de rest van de catalogus.

![De Xbox Cloud Gaming-bibliotheek](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce NOW

Installeer de cloudgamingdienst [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) met _Install > Gaming > NVIDIA GeForce NOW_. Nog een geweldige manier om titels te spelen die niet native beschikbaar zijn op Linux.

![De NVIDIA GeForce NOW-gamebibliotheek](images/gaming-geforce-now.webp)

## Moonlight (Games streamen vanaf een pc)

Installeer de [Moonlight-client](https://github.com/moonlight-stream/moonlight-qt) met _Install > Gaming > Moonlight_, en je kunt games streamen vanaf een Windows-pc waarop [Sunshine](https://app.lizardbyte.dev/Sunshine/) draait.

Als beide machines bedraad zijn aangesloten, voelt de stream lokaal aan. Stel de native resolutie, 120Hz en de maximale bitrate in, en je kunt games die alleen voor Windows zijn, zoals Valorant of Call of Duty, spelen vanaf je Omarchy-desktop.

Je kunt van een Omarchy-machine ook de host maken door `omarchy install service sunshine` uit te voeren, waarmee Sunshine wordt geïnstalleerd en de Moonlight-streamingpoorten worden geopend voor je LAN en Tailscale.

## Gaming Tools

Installeer MangoHud, Gamescope en GameMode in één keer met _Install > Gaming > Gaming Tools_. Je gebruikt ze vanuit de startopties van een game in Steam of een andere launcher:

| Startoptie | Wat het doet |
| --- | --- |
| `MANGOHUD=1 %command%` | Toont een overlay met FPS en frametijden |
| `gamemoderun %command%` | Geeft de game CPU-prioriteit |
| `gamescope -f -- %command%` | Draait de game fullscreen in zijn eigen kleine compositor, geïsoleerd van de desktop |

Log uit en weer in na de installatie, zodat GameMode zijn prioriteitsboosts kan toepassen.

## Laptops met twee GPU's

Sommige gaminglaptops, zoals de ASUS ROG Zephyrus G14, hebben zowel een energiezuinige geïntegreerde GPU als een dedicated GPU voor games. Op die laptops heeft het Omarchy-menu een schakelaar onder _Trigger > Hardware_ (`Super + Ctrl + H`):

- _Switch to iGPU_ gebruikt alleen de geïntegreerde GPU en houdt de dedicated GPU uitgeschakeld. Dat is de optie voor batterijduur.
- _Switch to dGPU_ gaat terug naar de hybride modus, waarin de dedicated GPU beschikbaar is voor games.

Alleen de optie waarin je je niet bevindt, wordt getoond. Als je die kiest, wordt je gevraagd om te bevestigen en daarna opnieuw op te starten, omdat de wijziging pas effect heeft na een verse start. De eerste keer wordt ook de `supergfxctl`-tool geïnstalleerd die het schakelen doet.

Vanuit een terminal doet `omarchy device gpu hybrid` hetzelfde. Op een machine met één GPU staat de vermelding helemaal niet in het menu.

## Xbox Controllers

Xbox-controllers werken gewoon. Sluit er een aan met een USB-kabel, of koppel hem via Bluetooth (`Super + Ctrl + B`).

Als een draadloze controller na het koppelen blijft knipperen, voer dan _Install > Gaming > Xbox Controllers_ uit als dat er staat, vergeet daarna de controller en koppel hem opnieuw. Andere Bluetooth-apparaten moeten mogelijk ook opnieuw worden gekoppeld.

Als je een andere kernel hebt geïnstalleerd of Omarchy's kernel hebt tegengehouden van updates, voegt _Install > Gaming > Xbox Controllers_ Bluetooth-ondersteuning toe die alleen werkt met [Secure Boot](49-security.md#secure-boot) uitgeschakeld. Om over te schakelen naar de gesigneerde driver ga je terug naar alleen Omarchy's kernel, laat je die updaten en voer je daarna `omarchy install gaming xbox-controllers` uit.
