# Hranie hier

Omarchy nie je len na _pRoDUcTiVItY_, je aj na zábavu, a čo je zábavnejšie než hranie hier? Omarchy dodáva celú sadu herných možností — Steam a RetroArch na natívne a retro hranie, Epic Games Launcher, Battle.net, Lutris a Heroic na obchody mimo Steamu, Moonlight na streamovanie z PC, Xbox Cloud Gaming + NVIDIA GeForce NOW na cloudové hranie a k tomu nestarnúci Minecraft.

Vďaka neuveriteľnej práci Valve na [kompatibilitnej vrstve Proton](https://en.wikipedia.org/wiki/Proton_(software)) sú teraz na Linuxe hrateľné desaťtisíce moderných hier. Aha, a vedeli ste, že [Steam Deck](https://store.steampowered.com/steamdeck/) v skutočnosti beží na Archu!

Všetky herné inštalátory nájdete v menu Omarchy pod _Inštalovať > Hranie hier_ (`Super + Space`). Ak budete chcieť niektorý z nich niekedy odobrať, použite _Odstrániť > Hranie hier_. Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris a Heroic sa ponúkajú len na počítačoch x86.

## Steam

Nainštalujte [Steam](https://store.steampowered.com/) výberom _Inštalovať > Hranie hier > Steam_ z menu Omarchy (`Super + Space`).

Po nainštalovaní budete môcť Steam spustiť pomocou `Super + Space`.

Upozorňujeme, že spustenie Steamu môže trvať 10-20 sekúnd a nebude poskytovať žiadnu vizuálnu spätnú väzbu, že sa načítava.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Nainštalujte [Epic Games Launcher](https://launcher.epicgames.com/) výberom _Inštalovať > Hranie hier > Epic Games_ z menu Omarchy (`Super + Space`). Ide o vlastný natívny linuxový launcher od Epicu, stále vo verzii preview, a pri prvom spustení windowsovej hry, ktorá ho potrebuje, si sám nastaví Proton. Hry, ktoré sa spoliehajú na anti-cheat, ako Fortnite, na Linuxe zatiaľ nebežia.

## RetroArch

Nainštalujte [RetroArch](https://www.retroarch.com/) výberom _Inštalovať > Hranie hier > RetroArch_ z menu Omarchy (`Super + Space`). Dodáva sa s kompletnou sadou jadier libretro, takže sú pokryté všetky klasické systémy.

RetroArch je kompletne predkonfigurovaný s nádherným shaderom CRT Royale pre dokonalý retro vzhľad.

Ako začať:

1. Vložte svoje súbory BIOS do `~/Games/bios` a svoje ROM do `~/Games/roms`.
2. Spustite RetroArch pomocou `Super + Space` a napísaním `retro`.
3. Naskenujte priečinok `~/Games/roms` a môžete hrať.

Obľúbenej hre môžete dať aj vlastnú položku v spúšťači aplikácií pomocou _Inštalovať > Hranie hier > RetroArch Game Launcher_, ktorá vám umožní vybrať si jadro a ROM a skočiť rovno do hry z `Super + Space`.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Nainštalujte webovú aplikáciu Xbox Cloud Gaming výberom _Inštalovať > Hranie hier > Xbox Cloud Gaming_ z menu Omarchy (`Super + Space`). Je to „len“ webová aplikácia pre túto službu, ale rýchlo sa spúšťa a skvele beží v rozlíšení 1080p.

Ak už máte Xbox Game Pass, je to solídny spôsob, ako hrať Fortnite a ďalšie tituly, ktoré na Linuxe natívne nespustíte.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Nainštalujte cloudovú hernú službu [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) výberom _Inštalovať > Hranie hier > NVIDIA GeForce NOW_ z menu Omarchy (`Super + Space`). Ďalší skvelý spôsob, ako hrať tituly, ktoré nie sú natívne dostupné na Linuxe.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Nainštalujte Minecraft výberom _Inštalovať > Hranie hier > Minecraft_ z menu Omarchy (`Super + Space`).

Rovnako ako pri Steame upozorňujeme, že po prihlásení alebo spustení môže chvíľu trvať, kým sa zobrazí ďalšia obrazovka, a počas čakania nedostanete žiadnu spätnú väzbu.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Ovládače Xbox

Nainštalujte podporu pre ovládače Xbox cez Bluetooth výberom _Inštalovať > Hranie hier > Xbox Controllers_ z menu Omarchy (`Super + Space`). Spárujte ovládače cez Bluetooth (`Super + Ctrl + B`) a budú fungovať vo všetkých vašich hrách. Toto nepotrebujete, ak ovládač jednoducho pripájate káblom USB-C.

## Moonlight (Streamovanie hier z PC)

Nainštalujte [klienta Moonlight](https://github.com/moonlight-stream/moonlight-qt) výberom _Inštalovať > Hranie hier > Moonlight_ z menu Omarchy (`Super + Space`) a môžete streamovať hry z windowsového PC, na ktorom beží [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Ak sú váš počítač s Omarchy aj vzdialený herný počítač pripojené káblom, zážitok je na nerozoznanie od lokálneho hrania. Zvýšte rozlíšenie na natívne, nastavte obnovovaciu frekvenciu na 120Hz a bitrate na maximum — toto je najlepší spôsob, ako hrať súťažné strieľačky ako Fortnite na Linuxe.

Počítač s Omarchy môžete premeniť aj na hostiteľa spustením `omarchy install service sunshine`, čo nainštaluje Sunshine a otvorí streamovacie porty Moonlightu pre vašu LAN a Tailscale.

## Battle.net

Nainštalujte [Battle.net](https://eu.shop.battle.net/en-us) výberom _Inštalovať > Hranie hier > Battle.net_ z menu Omarchy (`Super + Space`). Získate tak tituly ako Diablo, Starcraft a World of Warcraft ako samostatnú inštaláciu bežiacu pod GE-Proton — bez potreby Steamu, Lutrisu alebo Heroicu.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Hry pre Windows)

Nainštalujte [Lutris](https://lutris.net/) výberom _Inštalovať > Hranie hier > Lutris_ z menu Omarchy (`Super + Space`). Lutris je spôsob, ako hrať windowsové hry z obchodov ako EA a Ubisoft Connect, ktoré vyššie nemajú vlastný inštalátor.

Inštalácia je trochu kostrbatá a občas to vyzerá, že sa nič nedeje — buďte len trpezliví, na pozadí to pracuje.

## Heroic Launcher

Nainštalujte [Heroic Launcher](https://heroicgameslauncher.com/) výberom _Inštalovať > Hranie hier > Heroic Launcher_ z menu Omarchy (`Super + Space`). Heroic je launcher s otvoreným zdrojovým kódom pre hry z GOG a Amazon Prime Gaming a dokáže spustiť aj vašu knižnicu z Epic Games.

Rovnako ako Lutris môže pri inštalácii hier pôsobiť pomalo a kostrbato. Dajte mu čas.
