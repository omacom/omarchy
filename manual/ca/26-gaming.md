# Jocs

Omarchy no és només per a la _pRoDUcTiVItY_, també és per divertir-se, i què hi ha més divertit que jugar? Omarchy inclou tota una suite d'opcions per jugar — Steam i RetroArch per jugar a jocs natius i retro, l'Epic Games Launcher, Battle.net, Lutris i Heroic per a botigues alienes a Steam, Moonlight per fer streaming des del PC, Xbox Cloud Gaming + NVIDIA GeForce NOW per al núvol, a més de l'etern Minecraft.

Gràcies a la feina increïble de Valve amb [la capa de compatibilitat Proton](https://en.wikipedia.org/wiki/Proton_(software)), ara hi ha desenes de milers de jocs moderns jugables a Linux. Ah, i sabies que la [Steam Deck](https://store.steampowered.com/steamdeck/) en realitat funciona amb Arch!

Tots els instal·ladors de jocs es troben a _Install > Gaming_ al menú d'Omarchy (`Super + Space`). Si mai vols desfer-ne un, fes servir _Remove > Gaming_. Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris i Heroic només s'ofereixen en màquines x86.

## Steam

Instal·la [Steam](https://store.steampowered.com/) seleccionant _Install > Gaming > Steam_ al menú d'Omarchy (`Super + Space`).

Un cop l'hagis instal·lat, podràs iniciar Steam amb `Super + Space`.

Tingues en compte que Steam pot trigar entre 10 i 20 segons a iniciar-se, i no mostrarà cap indicació visual que s'està carregant.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Instal·la l'[Epic Games Launcher](https://launcher.epicgames.com/) seleccionant _Install > Gaming > Epic Games_ al menú d'Omarchy (`Super + Space`). És el llançador natiu de Linux d'Epic, encara en versió prèvia, i configura Proton automàticament la primera vegada que un joc de Windows el necessita. Els jocs que depenen de sistemes antitrampes, com Fortnite, encara no funcionen a Linux.

## RetroArch

Instal·la [RetroArch](https://www.retroarch.com/) seleccionant _Install > Gaming > RetroArch_ al menú d'Omarchy (`Super + Space`). Ve amb el conjunt complet de nuclis libretro, així que cobreix tots els sistemes clàssics.

RetroArch ve completament preconfigurat amb el bonic shader CRT Royale per aconseguir aquell aspecte retro perfecte.

Per començar:

1. Deixa els fitxers de BIOS a `~/Games/bios` i les ROM a `~/Games/roms`.
2. Inicia RetroArch amb `Super + Space` i escrivint `retro`.
3. Escaneja el directori `~/Games/roms` i ja estaràs a punt per jugar.

També pots donar al teu joc preferit una entrada pròpia al llançador d'aplicacions amb _Install > Gaming > RetroArch Game Launcher_, que et permet triar un nucli i una ROM, i entrar directament al joc des de `Super + Space`.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Instal·la l'aplicació web d'Xbox Cloud Gaming seleccionant _Install > Gaming > Xbox Cloud Gaming_ al menú d'Omarchy (`Super + Space`). És «només» una aplicació web per al servei, però s'inicia ràpid i funciona molt bé a 1080p.

Si ja tens Xbox Game Pass, és una bona manera de jugar a Fortnite i altres títols que no pots executar nativament a Linux.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Instal·la el servei de jocs al núvol [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) seleccionant _Install > Gaming > NVIDIA GeForce NOW_ al menú d'Omarchy (`Super + Space`). Una altra manera fantàstica de jugar a títols que no estan disponibles nativament a Linux.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Instal·la Minecraft seleccionant _Install > Gaming > Minecraft_ al menú d'Omarchy (`Super + Space`).

Com Steam, tingues en compte que pot trigar una estona després d'iniciar sessió o d'engegar perquè aparegui la pantalla següent, i no rebràs cap indicació mentre esperes.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Controladors d'Xbox

Instal·la la compatibilitat amb controladors Xbox per Bluetooth seleccionant _Install > Gaming > Xbox Controllers_ al menú d'Omarchy (`Super + Space`). Vincula els controladors per Bluetooth (`Super + Ctrl + B`) i funcionaran en tots els teus jocs. No necessites això si simplement connectes el controlador per cable amb un cable USB-C.

## Moonlight (streaming de jocs des d'un PC)

Instal·la el [client Moonlight](https://github.com/moonlight-stream/moonlight-qt) seleccionant _Install > Gaming > Moonlight_ al menú d'Omarchy (`Super + Space`), i podràs fer streaming de jocs des d'un PC amb Windows que executi [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Si tant la màquina amb Omarchy com el PC de jocs remot estan connectats per cable, l'experiència és indistingible de jugar localment. Puja la resolució a la nativa, ajusta la freqüència d'actualització a 120Hz i posa la taxa de bits al màxim — és la millor manera de jugar a shooters competitius com Fortnite a Linux.

També pots convertir una màquina amb Omarchy en amfitrió executant `omarchy install service sunshine`, que instal·la Sunshine i obre els ports de streaming de Moonlight per a la teva LAN i Tailscale.

## Battle.net

Instal·la [Battle.net](https://eu.shop.battle.net/en-us) seleccionant _Install > Gaming > Battle.net_ al menú d'Omarchy (`Super + Space`). Això et dona accés a títols com Diablo, Starcraft i World of Warcraft com a instal·lació independent que funciona amb GE-Proton — sense necessitat de Steam, Lutris ni Heroic.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (jocs de Windows)

Instal·la [Lutris](https://lutris.net/) seleccionant _Install > Gaming > Lutris_ al menú d'Omarchy (`Super + Space`). Lutris és la manera de jugar a jocs de Windows de botigues com EA i Ubisoft Connect que no tenen el seu propi instal·lador més amunt.

La instal·lació és una mica precària i de vegades sembla que no passa res — tingues paciència, està treballant en segon pla.

## Heroic Launcher

Instal·la l'[Heroic Launcher](https://heroicgameslauncher.com/) seleccionant _Install > Gaming > Heroic Launcher_ al menú d'Omarchy (`Super + Space`). Heroic és un llançador de codi obert per a jocs de GOG i Amazon Prime Gaming, i també pot executar la teva biblioteca d'Epic Games.

Com Lutris, pot semblar lent i precari mentre instal·la jocs. Dona-li temps.
