# Videojocs

Omarchy no és només per a la _pRoDUcTiVItY_, també és per divertir-se, i què hi ha més divertit que jugar a videojocs? Omarchy inclou tot un conjunt d'opcions per jugar — Steam i RetroArch per jugar a jocs natius i retro, l'Epic Games Launcher, Battle.net, Lutris i Heroic per a botigues que no són Steam, Moonlight per a la transmissió des d'un PC, Xbox Cloud Gaming + NVIDIA GeForce NOW per al núvol, a més de l'etern Minecraft.

Gràcies a la increïble feina de Valve amb [la capa de compatibilitat Proton](https://en.wikipedia.org/wiki/Proton_(software)), ara hi ha desenes de milers de jocs moderns jugables a Linux. Ah, i sabies que la [Steam Deck](https://store.steampowered.com/steamdeck/) en realitat funciona amb Arch!

Tots els instal·ladors de videojocs es troben a _Instal·la > Videojocs_ del menú d'Omarchy (`Super + Space`). Si mai en vols desfer un, utilitza _Elimina > Videojocs_. L'Epic Games Launcher, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris i Heroic només s'ofereixen en màquines x86.

## Steam

Instal·la [Steam](https://store.steampowered.com/) seleccionant _Instal·la > Videojocs > Steam_ del menú d'Omarchy (`Super + Space`).

Després d'instal·lar-lo, podràs iniciar Steam amb `Super + Space`.

Tingues en compte que Steam pot trigar entre 10 i 20 segons a iniciar-se, i no mostrarà cap indicació visual que s'està carregant.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Instal·la l'[Epic Games Launcher](https://launcher.epicgames.com/) seleccionant _Instal·la > Videojocs > Epic Games Launcher_ del menú d'Omarchy (`Super + Space`). Aquest és el llançador natiu propi d'Epic per a Linux, encara en fase preliminar, i configura Proton tot sol la primera vegada que un joc de Windows el necessita. Els jocs que depenen d'un sistema antitrampes, com Fortnite, encara no funcionen a Linux.

## RetroArch

Instal·la [RetroArch](https://www.retroarch.com/) seleccionant _Instal·la > Videojocs > RetroArch_ del menú d'Omarchy (`Super + Space`). Inclou el conjunt complet de nuclis libretro, de manera que tots els sistemes clàssics hi són coberts.

RetroArch ve completament preconfigurat amb el bonic shader CRT Royale per aconseguir aquell aspecte retro perfecte.

Per començar:

1. Deixa els fitxers de la BIOS a `~/Games/bios` i les ROM a `~/Games/roms`.
2. Inicia RetroArch amb `Super + Space` i escrivint `retro`.
3. Escaneja el directori `~/Games/roms` i ja estaràs a punt per jugar.

També pots donar a un joc preferit la seva pròpia entrada al llançador d'aplicacions amb _Instal·la > Videojocs > RetroArch Game Launcher_, que et permet triar un nucli i una ROM, i saltar directament al joc des de `Super + Space`.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Instal·la l'aplicació web de Xbox Cloud Gaming seleccionant _Instal·la > Videojocs > Xbox Cloud Gaming_ del menú d'Omarchy (`Super + Space`). És «només» una aplicació web per al servei, però s'inicia ràpidament i funciona molt bé a 1080p.

Si ja tens Xbox Game Pass, aquesta és una manera sòlida de jugar a Fortnite i a altres títols que no pots executar de manera nativa a Linux.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Instal·la el servei de jocs al núvol [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) seleccionant _Instal·la > Videojocs > NVIDIA GeForce NOW_ del menú d'Omarchy (`Super + Space`). Una altra manera excel·lent de jugar a títols que no estan disponibles de manera nativa a Linux.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Instal·la Minecraft seleccionant _Instal·la > Videojocs > Minecraft_ del menú d'Omarchy (`Super + Space`).

Com amb Steam, tingues en compte que pot trigar una estona després d'iniciar la sessió o d'arrencar perquè aparegui la pantalla següent, i no rebràs cap indicació mentre esperes.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Comandaments de Xbox

Instal·la el suport per als comandaments de Xbox amb Bluetooth seleccionant _Instal·la > Videojocs > Comandaments de Xbox_ del menú d'Omarchy (`Super + Space`). Vincula els comandaments mitjançant Bluetooth (`Super + Ctrl + B`) i funcionaran en tots els teus jocs. No necessites això si simplement connectes el comandament amb un cable USB-C.

## Moonlight (Transmissió de jocs des d'un PC)

Instal·la el [client Moonlight](https://github.com/moonlight-stream/moonlight-qt) seleccionant _Instal·la > Videojocs > Moonlight_ del menú d'Omarchy (`Super + Space`), i podràs transmetre jocs des d'un PC amb Windows que executi [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Si tant la teva màquina amb Omarchy com el PC de jocs remot estan connectats per cable, l'experiència és indistingible de jugar localment. Augmenta la resolució fins a la nativa, ajusta la freqüència d'actualització a 120Hz i posa la taxa de bits al màxim — aquesta és la millor manera de jugar a shooters competitius com Fortnite a Linux.

També pots convertir una màquina amb Omarchy en l'amfitrió executant `omarchy install service sunshine`, que instal·la Sunshine i obre els ports de transmissió de Moonlight per a la teva LAN i Tailscale.

## Battle.net

Instal·la [Battle.net](https://eu.shop.battle.net/en-us) seleccionant _Instal·la > Videojocs > Battle.net_ del menú d'Omarchy (`Super + Space`). Això et dona títols com Diablo, Starcraft i World of Warcraft com una instal·lació independent que s'executa amb GE-Proton — sense necessitat de Steam, Lutris ni Heroic.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Jocs de Windows)

Instal·la [Lutris](https://lutris.net/) seleccionant _Instal·la > Videojocs > Lutris_ del menú d'Omarchy (`Super + Space`). Lutris és la manera de jugar a jocs de Windows de botigues com EA i Ubisoft Connect que no tenen el seu propi instal·lador més amunt.

La instal·lació és una mica tosca i de vegades sembla que no està passant res — simplement tingues paciència, està treballant en segon pla.

## Heroic Launcher

Instal·la el [Heroic Launcher](https://heroicgameslauncher.com/) seleccionant _Instal·la > Videojocs > Heroic Launcher_ del menú d'Omarchy (`Super + Space`). Heroic és un llançador de codi obert per a jocs de GOG i Amazon Prime Gaming, i també pot executar la teva biblioteca d'Epic Games.

Com Lutris, pot semblar lent i tosc mentre instal·la jocs. Dona-li temps.
