# Jocs

Omarchy no és només per a la _pRoDUcTiViTaT_, també és per divertir-se, i què hi ha més divertit que jugar? Omarchy inclou tot un conjunt d'opcions per jugar — Steam i RetroArch per jugar a jocs natius i retro, l'Epic Games Launcher, Battle.net, Lutris i Heroic per a botigues alienes a Steam, Moonlight per a la transmissió des del PC, Xbox Cloud Gaming + NVIDIA GeForce NOW per al núvol, a més de l'etern Minecraft.

Gràcies a la increïble feina de Valve amb [la capa de compatibilitat Proton](https://en.wikipedia.org/wiki/Proton_(software)), ara hi ha desenes de milers de jocs moderns jugables a Linux. Ah, i sabies que la [Steam Deck](https://store.steampowered.com/steamdeck/) en realitat funciona amb Arch!

Tots els instal·ladors de jocs es troben a _Install > Gaming_ al menú d'Omarchy (`Super + Space`). Si mai en vols desfer un, utilitza _Remove > Gaming_. Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris i Heroic s'ofereixen només en màquines x86.

Mentre un joc té el focus, el cursor del ratolí no fa nosa: s'amaga després d'uns segons quiet, i torna quan mous el ratolí. Pràctic quan jugues amb un comandament.

## Steam

Instal·la [Steam](https://store.steampowered.com/) seleccionant _Install > Gaming > Steam_ des del menú d'Omarchy (`Super + Space`).

Un cop l'hagis instal·lat, podràs iniciar Steam amb `Super + Space`.

Tingues en compte que Steam pot trigar 10-20 segons a iniciar-se, i no et donarà cap indicació visual que s'està carregant.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Instal·la l'[Epic Games Launcher](https://launcher.epicgames.com/) seleccionant _Install > Gaming > Epic Games_ des del menú d'Omarchy (`Super + Space`). És el llançador natiu de Linux d'Epic, encara en versió preliminar, i configura Proton per si sol la primera vegada que un joc de Windows el necessita. Els jocs que depenen de sistemes antitrampes, com Fortnite, encara no funcionen a Linux.

## RetroArch

Instal·la [RetroArch](https://www.retroarch.com/) seleccionant _Install > Gaming > RetroArch_ des del menú d'Omarchy (`Super + Space`). Inclou el conjunt complet de nuclis libretro, de manera que tots els sistemes clàssics queden coberts.

RetroArch ve completament preconfigurat amb el bonic shader CRT Royale per a aquell aspecte retro perfecte. El seu menú és una posta de sol en pixel-art sobre una quadrícula de neó, dibuixada amb els colors del teu tema actual, amb la caràtula al costat de cada joc un cop hagis escanejat les teves ROMs. Canvia de tema i el menú s'hi adaptarà la pròxima vegada que iniciïs RetroArch.

Per començar:

1. Deixa els fitxers de la BIOS a `~/Games/bios` i les teves ROMs a `~/Games/roms`.
2. Inicia RetroArch amb `Super + Space` i escrivint `retro`.
3. Escaneja el directori `~/Games/roms` i ja estaràs a punt per jugar.

També pots donar a un joc preferit la seva pròpia entrada al llançador d'aplicacions amb _Install > Gaming > RetroArch Game Launcher_, que et permet triar un nucli i una ROM, i saltar directament al joc des de `Super + Space`.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Instal·la l'aplicació web d'Xbox Cloud Gaming seleccionant _Install > Gaming > Xbox Cloud Gaming_ des del menú d'Omarchy (`Super + Space`). És «només» una aplicació web per al servei, però s'inicia ràpid i funciona molt bé a 1080p.

Si ja tens Xbox Game Pass, aquesta és una manera sòlida de jugar a Fortnite i altres títols que no pots executar de forma nativa a Linux.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Instal·la el servei de jocs al núvol [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) seleccionant _Install > Gaming > NVIDIA GeForce NOW_ des del menú d'Omarchy (`Super + Space`). Una altra manera fantàstica de jugar a títols que no estan disponibles de forma nativa a Linux.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Instal·la Minecraft seleccionant _Install > Gaming > Minecraft_ des del menú d'Omarchy (`Super + Space`).

Com amb Steam, tingues en compte que pot trigar una estona després d'iniciar sessió o engegar perquè aparegui la pantalla següent, i no rebràs cap indicació mentre esperes.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Comandaments d'Xbox

Instal·la el suport per a comandaments d'Xbox per Bluetooth seleccionant _Install > Gaming > Xbox Controllers_ des del menú d'Omarchy (`Super + Space`). Vincula els comandaments per Bluetooth (`Super + Ctrl + B`) i funcionaran en tots els teus jocs. No necessites això si simplement connectes el comandament amb un cable USB-C.

## Moonlight (transmissió de jocs des d'un PC)

Instal·la el [client Moonlight](https://github.com/moonlight-stream/moonlight-qt) seleccionant _Install > Gaming > Moonlight_ des del menú d'Omarchy (`Super + Space`), i podràs transmetre jocs des d'un PC amb Windows que executi [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Si tant la teva màquina Omarchy com el PC de jocs remot estan connectats per cable, l'experiència és indistingible de jugar localment. Puja la resolució fins a la nativa, fixa l'actualització a 120Hz i posa la taxa de bits al màxim — aquesta és la millor manera de jugar a shooters competitius com Fortnite a Linux.

També pots convertir una màquina Omarchy en l'amfitrió executant `omarchy install service sunshine`, que instal·la Sunshine i obre els ports de transmissió de Moonlight per a la teva LAN i Tailscale.

## Battle.net

Instal·la [Battle.net](https://eu.shop.battle.net/en-us) seleccionant _Install > Gaming > Battle.net_ des del menú d'Omarchy (`Super + Space`). Això et dona títols com Diablo, Starcraft i World of Warcraft com una instal·lació independent que funciona sota GE-Proton — sense necessitar Steam, Lutris ni Heroic.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (jocs de Windows)

Instal·la [Lutris](https://lutris.net/) seleccionant _Install > Gaming > Lutris_ des del menú d'Omarchy (`Super + Space`). Lutris és la manera de jugar a jocs de Windows de botigues com EA i Ubisoft Connect que no tenen el seu propi instal·lador més amunt.

La instal·lació és una mica precària i de vegades sembla que no passa res — tingues paciència, està treballant en segon pla.

## Heroic Launcher

Instal·la l'[Heroic Launcher](https://heroicgameslauncher.com/) seleccionant _Install > Gaming > Heroic Launcher_ des del menú d'Omarchy (`Super + Space`). Heroic és un llançador de codi obert per a jocs de GOG i Amazon Prime Gaming, i també pot executar la teva biblioteca d'Epic Games.

Com Lutris, pot semblar lent i precari mentre instal·la jocs. Dona-li temps.
