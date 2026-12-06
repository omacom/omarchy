# Jocs

Omarchy no és només per a la _pRoDUcTiVItAt_, també és per divertir-se, i què hi ha més divertit que jugar? Gràcies a la feina increïble de Valve amb [la capa de compatibilitat Proton](https://en.wikipedia.org/wiki/Proton_(software)), que permet que els jocs de Windows funcionin a Linux, ara hi ha desenes de milers de jocs moderns jugables aquí. Ah, i sabies que la [Steam Deck](https://store.steampowered.com/steamdeck/) en realitat funciona amb Arch!

Tots els instal·ladors de jocs es troben a _Install > Gaming_ del menú d'Omarchy (`Super + Space`), i _Remove > Gaming_ desfa qualsevol d'ells. Un cop instal·lat, inicies cadascun escrivint-ne el nom allà, com qualsevol altra aplicació.

| Instal·lador | Per a què serveix | Màquines |
| --- | --- | --- |
| [Steam](#steam) | La teva biblioteca de Steam, amb els jocs de Windows funcionant mitjançant Proton | Totes |
| [Epic Games](#epic-games) | L'Epic Games Launcher, inclòs Fortnite | Només x86 |
| [Battle.net](#battlenet) | Diablo, Starcraft, World of Warcraft | Només x86 |
| [Lutris](#lutris-windows-games) | Jocs de Windows de botigues com EA i Ubisoft Connect | Només x86 |
| [Heroic Launcher](#heroic-launcher) | GOG, Amazon Prime Gaming i la teva biblioteca d'Epic | Només x86 |
| [RetroArch](#retroarch) | Emulació dels sistemes clàssics | Totes |
| [Minecraft](#minecraft) | Minecraft | Només x86 |
| [Xbox Cloud Gaming](#xbox-cloud-gaming) | Transmissió al núvol de Microsoft | Totes |
| [NVIDIA GeForce NOW](#nvidia-geforce-now) | Transmissió al núvol de NVIDIA | Només x86 |
| [Moonlight](#moonlight-game-streaming-from-a-pc) | Transmissió des del teu propi PC de jocs | Totes |
| [Gaming Tools](#gaming-tools) | MangoHud, Gamescope i GameMode | Totes |
| [Xbox Controllers](#xbox-controllers) | Una solució per als controladors sense fil que no s'emparellen | Totes |

Mentre un joc té el focus, el cursor del ratolí es fa a un costat: s'amaga després d'un parell de segons sense moure's, i torna quan mous el ratolí. Molt pràctic quan jugues amb un controlador.

## Steam

Instal·la [Steam](https://store.steampowered.com/) amb _Install > Gaming > Steam_.

Tingues en compte que Steam pot trigar 10-20 segons a iniciar-se, i no donarà cap senyal visual que s'està carregant.

![La botiga de Steam funcionant a Omarchy](images/gaming-steam.webp)

## Epic Games

Instal·la l'[Epic Games Launcher](https://launcher.epicgames.com/) amb _Install > Gaming > Epic Games_.

### Fortnite

Fortnite funciona a Omarchy amb la beta per a Linux d'Epic, en PC amb Intel i AMD amb Secure Boot configurat:

1. Configura [Secure Boot](49-security.md#secure-boot).
2. Instal·la l'Epic Games Launcher, inicia sessió i instal·la Fortnite.
3. Inicia Fortnite i segueix qualsevol indicació d'Easy Anti-Cheat.

Els tornejos encara no estan disponibles a la beta per a Linux. Consulta les [preguntes freqüents de la beta per a Linux d'Epic](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta).

## Battle.net

Instal·la [Battle.net](https://eu.shop.battle.net/en-us) amb _Install > Gaming > Battle.net_. Això et dona títols com Diablo, Starcraft i World of Warcraft com una instal·lació independent que funciona amb GE-Proton (una versió comunitària de Proton), de manera que no cal Steam, Lutris ni Heroic.

![StarCraft funcionant mitjançant Battle.net](images/gaming-starcraft.webp)

## Lutris (jocs de Windows)

Instal·la [Lutris](https://lutris.net/) amb _Install > Gaming > Lutris_. Lutris és la manera de jugar a jocs de Windows de botigues com EA i Ubisoft Connect que no tenen el seu propi instal·lador aquí.

La instal·lació és una mica precària i sembla que de vegades no passa res. Sigues pacient, està funcionant en segon pla.

## Heroic Launcher

Instal·la l'[Heroic Launcher](https://heroicgameslauncher.com/) amb _Install > Gaming > Heroic Launcher_. Heroic és un llançador de codi obert per a jocs de GOG i Amazon Prime Gaming, i també pot executar la teva biblioteca d'Epic Games.

Com Lutris, pot semblar lent i precari mentre instal·la jocs. Dona-li temps.

## RetroArch

Instal·la [RetroArch](https://www.retroarch.com/) amb _Install > Gaming > RetroArch_. Ve amb el conjunt complet de nuclis libretro (els emuladors en si), de manera que tots els sistemes clàssics estan coberts.

RetroArch ve completament preconfigurat amb el bonic shader CRT Royale per a aquell aspecte retro perfecte. El seu menú és una posta de sol en pixel art sobre una quadrícula de neó, dibuixada amb els colors del teu tema actual, amb la caràtula al costat de cada joc un cop hagis escanejat les teves ROMs. Canvia de tema i el menú el seguirà la propera vegada que iniciïs RetroArch.

Per començar:

1. Deixa els teus fitxers BIOS a `~/Games/bios` i les teves ROMs a `~/Games/roms`.
2. Llança RetroArch prement `Super + Space` i escrivint `retro`.
3. Escaneja el directori `~/Games/roms` i ja estàs a punt per jugar.

També pots donar a un joc preferit la seva pròpia entrada al menú d'Omarchy amb _Install > Gaming > RetroArch Game Launcher_, que et permet triar un nucli i una ROM, i saltar directament al joc des de `Super + Space`.

![Un joc arcade funcionant a RetroArch amb un filtre CRT](images/gaming-retroarch.webp)

## Minecraft

Instal·la Minecraft amb _Install > Gaming > Minecraft_.

Com Steam, pot trigar una estona després d'iniciar sessió o de posar-se en marxa fins que aparegui la pantalla següent, i no rebràs cap senyal mentre esperes.

![El llançador de Minecraft](images/gaming-minecraft.webp)

## Xbox Cloud Gaming

Instal·la l'aplicació web d'Xbox Cloud Gaming amb _Install > Gaming > Xbox Cloud Gaming_. És «només» una aplicació web per al servei, però s'inicia ràpidament i funciona molt bé a 1080p.

On el servei està disponible, Fortnite es transmet gratuïtament amb un compte de Microsoft, i els plans de Game Pass amb joc al núvol obren la resta del catàleg.

![La biblioteca d'Xbox Cloud Gaming](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce NOW

Instal·la el servei de jocs al núvol [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) amb _Install > Gaming > NVIDIA GeForce NOW_. Una altra manera fantàstica de jugar a títols que no estan disponibles nativament a Linux.

![La biblioteca de jocs de NVIDIA GeForce NOW](images/gaming-geforce-now.webp)

## Moonlight (transmissió de jocs des d'un PC)

Instal·la el [client Moonlight](https://github.com/moonlight-stream/moonlight-qt) amb _Install > Gaming > Moonlight_, i podràs transmetre jocs des d'un PC amb Windows que executi [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Si les dues màquines estan connectades per cable, la transmissió sembla local. Configura la resolució nativa, 120Hz i la taxa de bits màxima, i podràs jugar a jocs només per a Windows com Valorant o Call of Duty des del teu escriptori Omarchy.

També pots convertir una màquina Omarchy en l'amfitrió executant `omarchy install service sunshine`, que instal·la Sunshine i obre els ports de transmissió de Moonlight per a la teva LAN i Tailscale.

## Gaming Tools

Instal·la MangoHud, Gamescope i GameMode tot d'una amb _Install > Gaming > Gaming Tools_. Els fas servir des de les opcions de llançament d'un joc a Steam o en un altre llançador:

| Opció de llançament | Què fa |
| --- | --- |
| `MANGOHUD=1 %command%` | Mostra una superposició amb els FPS i els temps de fotograma |
| `gamemoderun %command%` | Dona prioritat de CPU al joc |
| `gamescope -f -- %command%` | Executa el joc a pantalla completa en el seu propi compositor petit, aïllat de l'escriptori |

Tanca la sessió i torna a entrar-hi després d'instal·lar perquè GameMode pugui aplicar els seus augments de prioritat.

## Portàtils amb dues GPUs

Alguns portàtils de jocs, com l'ASUS ROG Zephyrus G14, tenen tant una GPU integrada de baix consum com una de dedicada per als jocs. En aquests, el menú d'Omarchy té un commutador a _Trigger > Hardware_ (`Super + Ctrl + H`):

- _Switch to iGPU_ utilitza només la GPU integrada i manté apagada la dedicada. Aquesta és l'opció per a la durada de la bateria.
- _Switch to dGPU_ torna al mode híbrid, en què la GPU dedicada està disponible per als jocs.

Només es mostra aquella en què no ets. Triar-la et demana que ho confirmis i després es reinicia, perquè el canvi només té efecte amb un inici nou. La primera vegada, també instal·la l'eina `supergfxctl` que fa el canvi.

Des d'un terminal, `omarchy device gpu hybrid` fa el mateix. En una màquina amb una sola GPU, l'entrada no apareix al menú en absolut.

## Xbox Controllers

Els controladors d'Xbox simplement funcionen. Connecta'n un amb un cable USB, o emparella'l per Bluetooth (`Super + Ctrl + B`).

Si un controlador sense fil continua parpellejant després d'emparellar-lo, executa _Install > Gaming > Xbox Controllers_ si hi és, després oblida el controlador i torna'l a emparellar. És possible que altres dispositius Bluetooth també s'hagin de tornar a emparellar.

Si has instal·lat un altre kernel o has impedit que el kernel d'Omarchy s'actualitzi, _Install > Gaming > Xbox Controllers_ afegeix compatibilitat Bluetooth que només funciona amb [Secure Boot](49-security.md#secure-boot) desactivat. Per canviar al controlador signat, torna només al kernel d'Omarchy, deixa que s'actualitzi i després executa `omarchy install gaming xbox-controllers`.
