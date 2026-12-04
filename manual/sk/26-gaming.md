# Hranie

Omarchy nie je len na _pRoDUcTiVItY_, je aj na zábavu, a čo je zábavnejšie než hranie hier? Omarchy dodáva celú sadu herných možností — Steam a RetroArch na natívne a retro hranie, Epic Games Launcher, Battle.net, Lutris a Heroic pre obchody mimo Steamu, Moonlight na streamovanie z PC, Xbox Cloud Gaming + NVIDIA GeForce NOW na cloud a k tomu nestarnúci Minecraft.

Vďaka neuveriteľnej práci Valve na [kompatibilnej vrstve Proton](https://en.wikipedia.org/wiki/Proton_(software)) sú dnes na Linuxe hrateľné desiatky tisíc moderných hier. Aha, a vedeli ste, že [Steam Deck](https://store.steampowered.com/steamdeck/) v skutočnosti beží na Archu!

Všetky herné inštalátory nájdete v menu Omarchy v časti _Install > Gaming_ (`Super + Space`). Ak niektorý budete chcieť niekedy vrátiť späť, použite _Remove > Gaming_. Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris a Heroic sa ponúkajú len na počítačoch x86.

Kým má fokus hra, kurzor myši ustúpi z cesty: po pár sekundách nečinnosti sa skryje a vráti sa, keď myšou pohnete. Praktické, keď hráte s ovládačom.

## Steam

Nainštalujte si [Steam](https://store.steampowered.com/) výberom položky _Install > Gaming > Steam_ z menu Omarchy (`Super + Space`).

Po nainštalovaní budete môcť Steam spustiť pomocou `Super + Space`.

Majte na pamäti, že spustenie Steamu môže trvať 10-20 sekúnd a nebude poskytovať žiadnu vizuálnu spätnú väzbu, že sa načítava.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Nainštalujte si [Epic Games Launcher](https://launcher.epicgames.com/) výberom položky _Install > Gaming > Epic Games_ z menu Omarchy (`Super + Space`). Je to vlastný natívny linuxový launcher Epicu, zatiaľ v ukážkovej verzii, a pri prvej potrebe windowsovej hry si sám nastaví Proton. Hry, ktoré sa spoliehajú na anti-cheat, ako Fortnite, na Linuxe zatiaľ nebežia.

## RetroArch

Nainštalujte si [RetroArch](https://www.retroarch.com/) výberom položky _Install > Gaming > RetroArch_ z menu Omarchy (`Super + Space`). Dodáva sa s kompletnou sadou jadier libretro, takže sú pokryté všetky klasické systémy.

RetroArch je plne predkonfigurovaný s krásnym shaderom CRT Royale pre ten dokonalý retro vzhľad.

Ako začať:

1. Dropnite svoje BIOS súbory do `~/Games/bios` a svoje ROM do `~/Games/roms`.
2. Spustite RetroArch pomocou `Super + Space` a napísaním `retro`.
3. Naskenujte adresár `~/Games/roms` a môžete hrať.

Svojej obľúbenej hre môžete dať aj vlastnú položku v spúšťači aplikácií pomocou _Install > Gaming > RetroArch Game Launcher_, ktorý vám umožní vybrať jadro a ROM a skočiť rovno do hry z `Super + Space`.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Nainštalujte si webovú aplikáciu Xbox Cloud Gaming výberom položky _Install > Gaming > Xbox Cloud Gaming_ z menu Omarchy (`Super + Space`). Je to „len“ webová aplikácia pre túto službu, ale rýchlo sa spúšťa a skvele beží v rozlíšení 1080p.

Ak už máte Xbox Game Pass, je to solídny spôsob, ako hrať Fortnite a ďalšie tituly, ktoré na Linuxe natívne nespustíte.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Nainštalujte si cloudovú hernú službu [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) výberom položky _Install > Gaming > NVIDIA GeForce NOW_ z menu Omarchy (`Super + Space`). Ďalší skvelý spôsob, ako hrať tituly, ktoré na Linuxe natívne nie sú dostupné.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Nainštalujte si Minecraft výberom položky _Install > Gaming > Minecraft_ z menu Omarchy (`Super + Space`).

Podobne ako pri Steame majte na pamäti, že po prihlásení alebo spustení môže chvíľu trvať, kým sa objaví ďalšia obrazovka, a počas čakania nedostanete žiadnu spätnú väzbu.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Ovládače Xbox

Nainštalujte si podporu pre Bluetooth ovládače Xbox výberom položky _Install > Gaming > Xbox Controllers_ z menu Omarchy (`Super + Space`). Spárujte ovládače cez Bluetooth (`Super + Ctrl + B`) a budú fungovať vo všetkých vašich hrách. Toto nepotrebujete, ak ovládač pripájate len napevno káblom USB-C.

## Moonlight (streamovanie hier z PC)

Nainštalujte si [klienta Moonlight](https://github.com/moonlight-stream/moonlight-qt) výberom položky _Install > Gaming > Moonlight_ z menu Omarchy (`Super + Space`) a môžete streamovať hry z windowsového PC, na ktorom beží [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Ak sú váš počítač s Omarchy aj vzdialený herný počítač pripojené káblom, zážitok sa nedá odlíšiť od lokálneho hrania. Zvýšte rozlíšenie na natívne, nastavte obnovovaciu frekvenciu na 120Hz a bitrate na maximum — toto je najlepší spôsob, ako na Linuxe hrať kompetitívne strieľačky ako Fortnite.

Z počítača s Omarchy môžete urobiť hostiteľa aj spustením `omarchy install service sunshine`, čo nainštaluje Sunshine a otvorí streamovacie porty Moonlightu pre vašu LAN a Tailscale.

## Battle.net

Nainštalujte si [Battle.net](https://eu.shop.battle.net/en-us) výberom položky _Install > Gaming > Battle.net_ z menu Omarchy (`Super + Space`). Tak získate tituly ako Diablo, Starcraft a World of Warcraft ako samostatnú inštaláciu bežiacu pod GE-Proton — bez potreby Steamu, Lutrisu alebo Heroicu.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (hry pre Windows)

Nainštalujte si [Lutris](https://lutris.net/) výberom položky _Install > Gaming > Lutris_ z menu Omarchy (`Super + Space`). Lutris je spôsob, ako hrať windowsové hry z obchodov ako EA a Ubisoft Connect, ktoré vyššie nemajú vlastný inštalátor.

Inštalácia je trochu kostrbatá a občas to vyzerá, že sa nič nedeje — buďte len trpezliví, na pozadí to pracuje.

## Heroic Launcher

Nainštalujte si [Heroic Launcher](https://heroicgameslauncher.com/) výberom položky _Install > Gaming > Heroic Launcher_ z menu Omarchy (`Super + Space`). Heroic je open-source launcher pre hry z GOG a Amazon Prime Gaming a dokáže spustiť aj vašu knižnicu z Epic Games.

Podobne ako Lutris môže pri inštalácii hier pôsobiť pomaly a kostrbato. Dajte mu čas.
