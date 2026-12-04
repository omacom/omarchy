# Jocs

Omarchy no és només per a la _pRoDuCtIvItAt_, també és per divertir-se, i què hi ha de més divertit que jugar? Omarchy inclou tota una sèrie d'opcions per jugar — Steam i RetroArch per a jocs natius i retro, l'Epic Games Launcher, Battle.net, Lutris i Heroic per a botigues que no són Steam, Moonlight per a la transmissió des del PC, Xbox Cloud Gaming + NVIDIA GeForce NOW per jugar al núvol, a més de l'etern Minecraft.

Gràcies a la feina increïble de Valve amb [la capa de compatibilitat Proton](https://en.wikipedia.org/wiki/Proton_(software)), ara hi ha desenes de milers de jocs moderns jugables a Linux. Ah, i sabies que la [Steam Deck](https://store.steampowered.com/steamdeck/) en realitat funciona amb Arch!

Tots els instal·ladors de jocs es troben a _Instal·la > Jocs_ al menú d'Omarchy (`Super + Space`). Si mai en vols desfer un, fes servir _Elimina > Jocs_. Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris i Heroic només s'ofereixen en màquines x86.

Mentre un joc té el focus, el cursor del ratolí no fa nosa: s'amaga després d'un parell de segons sense moure's i torna quan mous el ratolí. És molt pràctic quan jugues amb un comandament.

## Steam

Instal·la [Steam](https://store.steampowered.com/) seleccionant _Instal·la > Jocs > Steam_ al menú d'Omarchy (`Super + Space`).

Un cop l'hagis instal·lat, podràs obrir Steam amb `Super + Space`.

Tingues en compte que Steam pot trigar entre 10 i 20 segons a engegar-se i que no et donarà cap indicació visual que s'està carregant.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Instal·la l'[Epic Games Launcher](https://launcher.epicgames.com/) seleccionant _Instal·la > Jocs > Epic Games_ al menú d'Omarchy (`Super + Space`). És el llançador natiu per a Linux de la mateixa Epic, encara en versió prèvia, i configura Proton tot sol la primera vegada que un joc de Windows el necessita. Els jocs que depenen d'un sistema antitrampa, com Fortnite, encara no funcionen a Linux.

## RetroArch

Instal·la [RetroArch](https://www.retroarch.com/) seleccionant _Instal·la > Jocs > RetroArch_ al menú d'Omarchy (`Super + Space`). Ve amb el conjunt complet de nuclis libretro, així que tots els sistemes clàssics hi estan coberts.

RetroArch ve completament preconfigurat amb el preciós shader CRT Royale per aconseguir aquell aspecte retro perfecte.

Per començar:

1. Deixa els fitxers de BIOS a `~/Games/bios` i les ROMs a `~/Games/roms`.
2. Obre RetroArch amb `Super + Space` i escrivint `retro`.
3. Escaneja el directori `~/Games/roms` i ja estaràs a punt per jugar.

També pots donar a un joc preferit la seva pròpia entrada al llançador d'aplicacions amb _Instal·la > Jocs > Llançador de jocs de RetroArch_, que et permet triar un nucli i una ROM, i saltar directament al joc des de `Super + Space`.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Instal·la l'aplicació web Xbox Cloud Gaming seleccionant _Instal·la > Jocs > Xbox Cloud Gaming_ al menú d'Omarchy (`Super + Space`). És "només" una aplicació web per al servei, però s'obre de pressa i funciona de meravella a 1080p.

Si ja tens Xbox Game Pass, és una manera molt sòlida de jugar a Fortnite i a altres títols que no pots executar de forma nativa a Linux.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Instal·la el servei de jocs al núvol [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) seleccionant _Instal·la > Jocs > NVIDIA GeForce NOW_ al menú d'Omarchy (`Super + Space`). Una altra manera fantàstica de jugar a títols que no estan disponibles de forma nativa a Linux.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Instal·la Minecraft seleccionant _Instal·la > Jocs > Minecraft_ al menú d'Omarchy (`Super + Space`).

Com amb Steam, tingues en compte que pot passar una bona estona després d'iniciar-hi sessió o d'engegar-lo fins que aparegui la pantalla següent, i que no rebràs cap indicació mentre esperes.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Comandaments Xbox

Instal·la el suport per a comandaments Xbox amb Bluetooth seleccionant _Instal·la > Jocs > Comandaments Xbox_ al menú d'Omarchy (`Super + Space`). Vincula els comandaments via Bluetooth (`Super + Ctrl + B`) i funcionaran en tots els teus jocs. No et cal si simplement connectes el comandament per cable amb un cable USB-C.

## Moonlight (transmissió de jocs des d'un PC)

Instal·la el [client Moonlight](https://github.com/moonlight-stream/moonlight-qt) seleccionant _Instal·la > Jocs > Moonlight_ al menú d'Omarchy (`Super + Space`), i podràs transmetre jocs des d'un PC amb Windows que executi [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Si tant la teva màquina amb Omarchy com el PC remot de jocs estan connectats per cable, l'experiència és indistingible de jugar localment. Puja la resolució fins a la nativa, posa la freqüència d'actualització a 120Hz i augmenta la taxa de bits al màxim — és la millor manera de jugar a shooters competitius com Fortnite a Linux.

També pots convertir una màquina amb Omarchy en l'amfitrió executant `omarchy install service sunshine`, que instal·la Sunshine i obre els ports de transmissió de Moonlight per a la teva LAN i Tailscale.

## Battle.net

Instal·la [Battle.net](https://eu.shop.battle.net/en-us) seleccionant _Instal·la > Jocs > Battle.net_ al menú d'Omarchy (`Super + Space`). Això et dona títols com Diablo, Starcraft i World of Warcraft com una instal·lació independent que funciona amb GE-Proton — no cal Steam, Lutris ni Heroic.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (jocs de Windows)

Instal·la [Lutris](https://lutris.net/) seleccionant _Instal·la > Jocs > Lutris_ al menú d'Omarchy (`Super + Space`). Lutris és la manera de jugar a jocs de Windows de botigues com EA i Ubisoft Connect que no tenen el seu propi instal·lador més amunt.

La instal·lació és una mica precària i de vegades sembla que no passa res — tingues paciència, està treballant en segon pla.

## Heroic Launcher

Instal·la el [Heroic Launcher](https://heroicgameslauncher.com/) seleccionant _Instal·la > Jocs > Heroic Launcher_ al menú d'Omarchy (`Super + Space`). Heroic és un llançador de codi obert per a jocs de GOG i Amazon Prime Gaming, i també pot executar la teva biblioteca d'Epic Games.

Com Lutris, pot semblar lent i precari mentre instal·la jocs. Dona-li temps.
