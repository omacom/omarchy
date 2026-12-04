# Jocs

Omarchy no és només per a la _pRoDUcTiVItAt_, també és per divertir-se, i què hi ha més divertit que jugar? Omarchy inclou tot un conjunt d'opcions per jugar — Steam i RetroArch per al joc natiu i retro, l'Epic Games Launcher, Battle.net, Lutris i Heroic per a botigues que no són de Steam, Moonlight per a la transmissió des del PC, Xbox Cloud Gaming + NVIDIA GeForce NOW per al joc al núvol, a més de l'etern Minecraft.

Gràcies a la increïble feina de Valve amb [la capa de compatibilitat Proton](https://en.wikipedia.org/wiki/Proton_(software)), ara hi ha desenes de milers de jocs moderns jugables a Linux. Ah, i sabies que la [Steam Deck](https://store.steampowered.com/steamdeck/) en realitat funciona amb Arch!

Tots els instal·ladors de jocs són a _Install > Gaming_ al menú d'Omarchy (`Super + Space`). Si mai en vols desfer un, fes servir _Remove > Gaming_. Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris i Heroic només s'ofereixen en màquines x86.

Mentre un joc té el focus, el cursor del ratolí no fa nosa: s'amaga al cap d'un parell de segons de quedar-se quiet, i torna quan mous el ratolí. Molt útil quan jugues amb un comandament.

## Steam

Instal·la [Steam](https://store.steampowered.com/) triant _Install > Gaming > Steam_ al menú d'Omarchy (`Super + Space`).

Un cop l'hagis instal·lat, podràs obrir Steam amb `Super + Space`.

Tingues en compte que Steam pot trigar 10-20 segons a arrencar, i no et donarà cap indici visual que s'està carregant.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Instal·la l'[Epic Games Launcher](https://launcher.epicgames.com/) triant _Install > Gaming > Epic Games_ al menú d'Omarchy (`Super + Space`).

### Fortnite

Fortnite funciona a Omarchy amb la beta per a Linux d'Epic, en PC amb Intel i AMD amb Secure Boot configurat:

1. Configura [Secure Boot](48-security.md#secure-boot).
2. Instal·la l'Epic Games Launcher, inicia la sessió i instal·la Fortnite.
3. Inicia Fortnite i segueix les indicacions d'Easy Anti-Cheat que apareguin.

Els tornejos encara no estan disponibles a la beta per a Linux. Consulta [les preguntes freqüents de la beta per a Linux d'Epic](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta).

## RetroArch

Instal·la [RetroArch](https://www.retroarch.com/) triant _Install > Gaming > RetroArch_ al menú d'Omarchy (`Super + Space`). Inclou el conjunt complet de nuclis libretro, així que tots els sistemes clàssics queden coberts.

RetroArch ve totalment preconfigurat amb el preciós shader CRT Royale per a aquell aspecte retro perfecte. El seu menú és una posta de sol en pixel art sobre una graella de neó, dibuixada amb els colors del teu tema actual, amb la caràtula al costat de cada joc un cop hagis escanejat les teves ROMs. Canvia de tema i el menú el seguirà la propera vegada que iniciïs RetroArch.

Per començar:

1. Deixa els fitxers BIOS a `~/Games/bios` i les ROMs a `~/Games/roms`.
2. Obre RetroArch amb `Super + Space` i escrivint `retro`.
3. Escaneja el directori `~/Games/roms` i ja estaràs a punt per jugar.

També pots donar a un joc preferit la seva pròpia entrada al llançador d'aplicacions amb _Install > Gaming > RetroArch Game Launcher_, que et permet triar un nucli i una ROM, i saltar directament al joc des de `Super + Space`.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Instal·la l'aplicació web Xbox Cloud Gaming triant _Install > Gaming > Xbox Cloud Gaming_ al menú d'Omarchy (`Super + Space`). És "només" una aplicació web per al servei, però arrenca de pressa i funciona molt bé a 1080p.

On el servei està disponible, Fortnite es transmet gratis amb un compte de Microsoft, i els plans de Game Pass amb joc al núvol obren la resta del catàleg.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Instal·la el servei de joc al núvol [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) triant _Install > Gaming > NVIDIA GeForce NOW_ al menú d'Omarchy (`Super + Space`). Una altra manera fantàstica de jugar a títols que no estan disponibles de forma nativa a Linux.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Instal·la Minecraft triant _Install > Gaming > Minecraft_ al menú d'Omarchy (`Super + Space`).

Com Steam, tingues en compte que pot trigar una estona després d'iniciar la sessió o d'arrencar perquè aparegui la pantalla següent, i no tindràs cap indici mentre esperes.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Comandaments Xbox

Els comandaments Xbox funcionen sense més. Connecta'n un amb un cable USB, o vincula'l per Bluetooth (`Super + Ctrl + B`).

Si un comandament sense fil continua parpellejant després de vincular-lo, executa _Install > Gaming > Xbox Controllers_ des del menú d'Omarchy (`Super + Space`) si hi és, després oblida el comandament i torna'l a vincular. És possible que altres dispositius Bluetooth també s'hagin de tornar a vincular.

Si has instal·lat un altre nucli o has impedit que el nucli d'Omarchy s'actualitzi, _Install > Gaming > Xbox Controllers_ afegeix compatibilitat amb Bluetooth per fer-lo servir amb Secure Boot desactivat. Per passar al controlador signat, torna només al nucli d'Omarchy, deixa que s'actualitzi i després executa `omarchy install gaming xbox-controllers`.

## Eines de joc

Instal·la MangoHud, Gamescope i GameMode d'una sola vegada triant _Install > Gaming > Gaming Tools_ al menú d'Omarchy (`Super + Space`). Fes-los servir des de les opcions d'inici d'un joc a Steam o en un altre llançador: `MANGOHUD=1 %command%` mostra una superposició amb els FPS i els temps de fotograma, `gamemoderun %command%` dona prioritat de CPU al joc, i `gamescope -f -- %command%` l'executa en el seu propi microcompositor. Tanca la sessió i torna a entrar-hi després d'instal·lar-les perquè GameMode pugui aplicar els seus augments de prioritat.

## Moonlight (transmissió de jocs des d'un PC)

Instal·la el [client Moonlight](https://github.com/moonlight-stream/moonlight-qt) triant _Install > Gaming > Moonlight_ al menú d'Omarchy (`Super + Space`), i podràs transmetre jocs des d'un PC amb Windows que executi [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Si totes dues màquines estan connectades per cable, la transmissió sembla local. Configura la resolució nativa, 120Hz i la taxa de bits màxima, i podràs jugar a jocs només per a Windows com Valorant o Call of Duty des del teu escriptori Omarchy.

També pots convertir una màquina Omarchy en l'amfitriona executant `omarchy install service sunshine`, que instal·la Sunshine i obre els ports de transmissió de Moonlight per a la teva LAN i Tailscale.

## Battle.net

Instal·la [Battle.net](https://eu.shop.battle.net/en-us) triant _Install > Gaming > Battle.net_ al menú d'Omarchy (`Super + Space`). Això et dona títols com Diablo, Starcraft i World of Warcraft com a instal·lació independent que funciona amb GE-Proton — sense necessitat de Steam, Lutris ni Heroic.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (jocs de Windows)

Instal·la [Lutris](https://lutris.net/) triant _Install > Gaming > Lutris_ al menú d'Omarchy (`Super + Space`). Lutris és la manera de jugar a jocs de Windows de botigues com EA i Ubisoft Connect que no tenen el seu propi instal·lador més amunt.

La instal·lació és una mica precària i de vegades sembla que no passa res — tingues paciència, està treballant en segon pla.

## Heroic Launcher

Instal·la l'[Heroic Launcher](https://heroicgameslauncher.com/) triant _Install > Gaming > Heroic Launcher_ al menú d'Omarchy (`Super + Space`). Heroic és un llançador de codi obert per a jocs de GOG i Amazon Prime Gaming, i també pot executar la teva biblioteca d'Epic Games.

Com Lutris, pot semblar lent i precari mentre instal·la jocs. Dona-li temps.
